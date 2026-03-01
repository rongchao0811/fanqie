import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:zerker/zerker.dart';
import 'dart:async';
import '../../utils/device.dart';
import '../../utils/iap_manager.dart';
import '../../generated/l10n.dart';
import '../../ui/widget/tipsui.dart';

class IosIapWigdet extends StatefulWidget {
  @override
  _WidgetState createState() => _WidgetState();
}

class _WidgetState extends State<IosIapWigdet> {
  StreamSubscription<dynamic>? _subscription;
  final String _kProductId = IAPManager.ProductId;
  final Set<String> _kIds = <String>{IAPManager.ProductId};
  String success = "";
  String failed = "";
  String cancel = "";

  @override
  void initState() {
    if (Device.isIos() || Device.isMacOS()) {
      super.initState();
      ZKBus.on("Buying", buying);
      ZKBus.on("Restore", restore);
      _addStoreListener();
    }
  }

  /// 发起购买
  void buying() async {
    TipsUI.showLoading();
    var productDetails = await _getProductInfo();
    if (productDetails != null) {
      InAppPurchase.instance.buyNonConsumable(
          purchaseParam: PurchaseParam(productDetails: productDetails));
    }
  }

  void restore() async {
    var productDetails = await _getProductInfo();
    if (productDetails != null) {
      TipsUI.showLoadingWithTime(1000);
      await InAppPurchase.instance.restorePurchases();
    }
  }

  /// 加载商品信息
  Future<dynamic> _getProductInfo() async {
    if (IAPManager.productDetails != null) return IAPManager.productDetails;

    final bool isAvailable = await InAppPurchase.instance.isAvailable();
    // 如果不可用
    if (!isAvailable) {
      ZKBus.emit("StoreFailed");
      TipsUI.showError(failed);
      return null;
    }

    final ProductDetailsResponse productDetailResponse =
        await InAppPurchase.instance.queryProductDetails(_kIds);
    if (productDetailResponse.error != null ||
        productDetailResponse.productDetails.isEmpty) {
      TipsUI.showError(failed);
      ZKBus.emit("StoreFailed");
      return null;
    }

    IAPManager.productDetails = productDetailResponse.productDetails[0];
    return IAPManager.productDetails;
  }

  /// 侦听购买结果
  void _addStoreListener() {
    final Stream purchaseUpdated = InAppPurchase.instance.purchaseStream;
    _subscription = purchaseUpdated.listen((purchaseDetailsList) {
      _listenToPurchaseUpdated(purchaseDetailsList);
    }, onDone: () {
      _subscription!.cancel();
    }, onError: (error) {
      TipsUI.showError(failed);
    });
  }

  /// 拿到购买的结果
  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    purchaseDetailsList.forEach((PurchaseDetails purchaseDetails) async {
      PurchaseStatus status = purchaseDetails.status;

      /// 1. 购买中
      if (status == PurchaseStatus.pending) {
      }

      /// 2. 取消
      else if (status == PurchaseStatus.canceled) {
        TipsUI.showError(cancel);
        ZKBus.emit("StoreFailed");
      }

      /// 3. 错误
      else if (status == PurchaseStatus.error) {
        print(purchaseDetails.error!);
        TipsUI.showError(failed);
        ZKBus.emit("StoreFailed");
      }

      /// 4. 购买成功
      else if (status == PurchaseStatus.purchased ||
          status == PurchaseStatus.restored) {
        if (purchaseDetails.productID == _kProductId) {
          TipsUI.showSuccess(success);
          IAPManager.setBought();
          IAPManager.store(_kProductId);
          ZKBus.emit("StoreSuccess");
        } else {
          print(purchaseDetails);
          TipsUI.showError(failed);
          ZKBus.emit("StoreFailed");
        }
      }

      /// 结束购买器
      if (purchaseDetails.pendingCompletePurchase) {
        _completeIAP(purchaseDetails);
      }
    });
  }

  /// 购买完结
  void _completeIAP(PurchaseDetails purchaseDetails) async {
    await InAppPurchase.instance.completePurchase(purchaseDetails);
  }

  @override
  void dispose() {
    super.dispose();
    if (Device.isIos() || Device.isMacOS()) {
      TipsUI.dismiss();
      _subscription?.cancel();
      _subscription = null;
      _kIds.clear();
      ZKBus.off("Buying", buying);
      ZKBus.off("Restore", restore);
    }
  }

  @override
  Widget build(BuildContext context) {
    success = S.of(context).iap_store_success;
    failed = S.of(context).iap_store_failed;
    cancel = S.of(context).iap_store_cancel;
    TipsUI.initWithContext(context);

    return const SizedBox.shrink();
  }
}
