import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import 'package:wordpress_app/models/woocomerce/addtocart_request_modal.dart';
import 'package:wordpress_app/models/woocomerce/cart_response_modal.dart';
import 'package:wordpress_app/models/woocomerce/customer_details_model.dart';
import 'package:wordpress_app/models/woocomerce/order_model.dart';
import 'package:wordpress_app/models/woocomerce/products_categories_modal.dart';

import '../api/auth_services.dart';
import '../api/product_services.dart' show ProductServices, AppException;
import '../models/woocomerce/product.dart' show Product;

class LoadingKeys {
  static const String categories = 'categories';
  static const String allProducts = 'allProducts';
  static const String productsByCat = 'productsByCat';
  static const String addcart = 'addcart';
  static const String search = "Search";
  static const String fetchcartItems = "fetchcartItems";
  static const String getCustomerDetails = "getCustomerDetails";
  static const String updateCustomerDetails = "updateCustomerDetails";
  static const String getOrders = "getOrders";
}

enum HomeState { loading, success, error, empty }

class Shopprovider extends ChangeNotifier {
  ProductServices? productServices;
  Auhtservices? authservice;
  Shopprovider({required this.productServices, required this.authservice});

  final Map<String, bool> _loadings = {
    LoadingKeys.categories: false,
    LoadingKeys.allProducts: false,
    LoadingKeys.productsByCat: false,
    LoadingKeys.addcart: false,
    LoadingKeys.search: false,
    LoadingKeys.fetchcartItems: false,
    LoadingKeys.getCustomerDetails: false,
    LoadingKeys.updateCustomerDetails: false,
    LoadingKeys.getOrders: false
  };

  bool isLoading(String key) => _loadings[key] ?? false;

  bool __noInternet = false;

  // Getter برای خواندن متغیر در UI
  bool get noInternet => __noInternet;

  set _noInternet(bool value) {
    if (__noInternet == value) return;
    __noInternet = value;
    notifyListeners();
  }

  void _setLoading(String key, bool value) {
    _loadings[key] = value;
    notifyListeners();
  }

  final Set<int> _updatingProductIds = {};
  bool isProductUpdating(int productID) =>
      _updatingProductIds.contains(productID);

  HomeState _state = HomeState.loading;

  HomeState get state => _state;
  set state(HomeState value) {
    if (_state == value) return;
    _state = value;
    notifyListeners();
    debugPrint("State changed to: $value");
  }

  List<Product> _products = [];
  List<Product> get products => _products;

  List<Product> _productsbycat = [];
  List<Product> get productsbycat => _productsbycat;

  List<CartItem> _cartitems = [];
  List<CartItem> get cartitems => _cartitems;

  List<OrderModel> _allOrders = [];
  List<OrderModel> get allOrders => _allOrders;

  String _catID = '';
  String get catID => _catID;
  set catID(String value) {
    _catID = value;
    notifyListeners();
  }

  // محاسبه محاسبه ایمن قیمت کل بدون ریسک Crash روی Null
  int get totalprice {
    if (_cartitems.isEmpty) return 0;
    double total = 0;
    for (var p in _cartitems) {
      total += p.lineTotal ?? p.lineSubtotal ?? 0;
    }
    return total.toInt();
  }

  CustomerDetailsModel? _customerDetailsModel;
  CustomerDetailsModel? get customerDetailsModel => _customerDetailsModel;

  CustomerDetailsModel? _selectedAddress;
  CustomerDetailsModel? get defaultAddresse => _selectedAddress;
  set defaultAddresse(CustomerDetailsModel? model) {
    _selectedAddress = model;
    notifyListeners();
  }

  List<CustomerDetailsModel> _addresse = <CustomerDetailsModel>[];
  List<CustomerDetailsModel> get addresse => _addresse;

  int getProductQuantity(int productId) {
    final item = _cartitems.firstWhereOrNull((e) => e.productId == productId);
    return item?.quantity ?? 0;
  }

  List<ProductCategory> _productCategory = [];
  List<ProductCategory> get productCategory => _productCategory;

  String _message = "";
  String get message => _message;

  Future<void> getallcategories() async {
    if (_productCategory.isNotEmpty) return;
    _noInternet = false;
    _setLoading(LoadingKeys.categories, true);

    try {
      var service = productServices ?? ProductServices();
      var retres = await service.getCategories();
      if (retres.isNotEmpty) {
        _productCategory = retres;
        _catID = _productCategory[0].categoryId.toString();
        state = HomeState.success;
        await getproductsbycat();
      } else {
        state = HomeState.empty;
      }
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e) {
      state = HomeState.error;
      _message = "خطای ناشناخته در دریافت دسته‌بندی‌ها";
    } finally {
      _setLoading(LoadingKeys.categories, false);
      notifyListeners();
    }
  }

  Future<void> getallproducts() async {
    if (_products.isNotEmpty) return;
    _setLoading(LoadingKeys.allProducts, true);
    _noInternet = false;

    try {
      var service = productServices ?? ProductServices();
      var retres = await service.getproducts();
      if (retres.isNotEmpty) {
        _products = retres;
        state = HomeState.success;
      } else {
        if (_productCategory.isEmpty) {
          state = HomeState.empty;
        }
      }
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e) {
      state = HomeState.error;
      _message = "خطای ناشناخته در دریافت محصولات";
    } finally {
      _setLoading(LoadingKeys.allProducts, false);
      notifyListeners();
    }
  }

  Future<void> getproductsbycat() async {
    _setLoading(LoadingKeys.productsByCat, true);
    _noInternet = false;
    _productsbycat.clear();

    try {
      var service = productServices ?? ProductServices();
      var retres = await service.getCategoryID(_catID);
      if (retres.isNotEmpty) {
        _productsbycat = retres;
        state = HomeState.success;
      } else {
        _message = "لیست محصولات این دسته خالی است";
        state = HomeState.empty;
      }
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e) {
      state = HomeState.error;
      _message = "خطا در دریافت محصولات دسته";
    } finally {
      _setLoading(LoadingKeys.productsByCat, false);
      notifyListeners();
    }
  }

  Future<void> addTocart(CartProducts newproduct) async {
    debugPrint(
        "🚀 [addTocart] Started for Product ID: ${newproduct.productId}");

    if (_loadings[LoadingKeys.addcart] == true) return;
    if (newproduct.productId != null &&
        _updatingProductIds.contains(newproduct.productId)) return;

    _setLoading(LoadingKeys.addcart, true);
    _noInternet = false;

    AddtocartRequestModal reqmodal = AddtocartRequestModal();
    List<CartProducts> productsToSend = _cartitems
        .map((e) => CartProducts(productId: e.productId, quantity: e.quantity))
        .toList();

    productsToSend.removeWhere((p) => p.productId == newproduct.productId);
    productsToSend.add(newproduct);
    reqmodal.products = productsToSend;

    try {
      if (newproduct.productId != null) {
        _updatingProductIds.add(newproduct.productId!);
      }

      var service = productServices ?? ProductServices();
      var cartResmodel = await service.addtocart(reqmodal);

      if (cartResmodel != null && cartResmodel.data != null) {
        _cartitems = cartResmodel.data!;
        debugPrint("✅ [addTocart] Success! Items Count: ${_cartitems.length}");
        _message = "به سبد خرید اضافه شد";
        state = HomeState.success;
      } else {
        state = HomeState.error;
        _message = "خطا در دریافت پاسخ سبد خرید";
      }
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e, stack) {
      debugPrint("💥 [addTocart] Error: $e\n$stack");
      state = HomeState.error;
      _message = "ارور در سبد خرید";
    } finally {
      if (newproduct.productId != null) {
        _updatingProductIds.remove(newproduct.productId!);
      }
      _setLoading(LoadingKeys.addcart, false);
      notifyListeners();
    }
  }

  Future<void> fetchCartItems() async {
    debugPrint("🚀 [fetchCartItems] Fetching cart items...");

    if (products.isEmpty) {
      return await initHome();
    }
    if (_loadings[LoadingKeys.fetchcartItems] == true) return;

    _setLoading(LoadingKeys.fetchcartItems, true);
    _noInternet = false;

    try {
      var service = productServices ?? ProductServices();
      var res = await service.getcartitems();
      if (res.data != null && res.data!.isNotEmpty) {
        _cartitems.clear();
        _cartitems.addAll(res.data!);
        state = HomeState.success;
      } else {
        _cartitems.clear();
        state = HomeState.empty;
      }
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e, stack) {
      debugPrint("💥 [fetchCartItems] Error: $e\n$stack");
      state = HomeState.error;
      _message = "ارور در لیست سبد خرید";
    } finally {
      _setLoading(LoadingKeys.fetchcartItems, false);
      notifyListeners();
    }
  }

  Future<void> initHome() async {
    state = HomeState.loading;
    notifyListeners();
    try {
      await Future.wait([
        getallproducts(),
        getallcategories(),
      ]);
    } catch (e, stack) {
      debugPrint("💥 [initHome] Error: $e\n$stack");
    }
  }

  fetchShippingDetal() async {
    _customerDetailsModel ??= CustomerDetailsModel();
    _setLoading(LoadingKeys.getCustomerDetails, true);
    _noInternet = false;

    try {
      _customerDetailsModel = await authservice?.getCustomerDetails();
      state = HomeState.success;
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e, stack) {
      debugPrint("💥 [fetchShippingDetal] Error: $e\n$stack");
      state = HomeState.error;
      _message = "خطا در گرفتن اطلاعات کاربر";
    } finally {
      _setLoading(LoadingKeys.getCustomerDetails, false);
      notifyListeners();
    }
  }

  updatecustomerDetailsModel(CustomerDetailsModel customerDetailsModel) async {
    _customerDetailsModel ??= CustomerDetailsModel();
    _setLoading(LoadingKeys.updateCustomerDetails, true);
    _noInternet = false;

    try {
      _customerDetailsModel =
          await authservice?.updateCustomerDetails(customerDetailsModel);
      state = HomeState.success;
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e, stack) {
      debugPrint("💥 [updatecustomerDetailsModel] Error: $e\n$stack");
      state = HomeState.error;
      _message = "خطا در اپدیت اطلاعات کاربر";
    } finally {
      _setLoading(LoadingKeys.updateCustomerDetails, false);
      notifyListeners();
    }
  }

  getaddresse() async {
    _setLoading(LoadingKeys.updateCustomerDetails, true);
    _noInternet = false;

    try {
      _addresse = await authservice?.getCustomerAddresses() ?? [];
      state = HomeState.success;
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e, stack) {
      debugPrint("💥 [getaddresse] Error: $e\n$stack");
      state = HomeState.error;
      _message = "خطا در دریافت آدرس‌ها";
    } finally {
      _setLoading(LoadingKeys.updateCustomerDetails, false);
      notifyListeners();
    }
  }

  removeAddresses(CustomerDetailsModel customerDetailsModel) async {
    addresse.remove(customerDetailsModel);
    _setLoading(LoadingKeys.updateCustomerDetails, true);
    _noInternet = false;

    try {
      await authservice?.updateCustomerAddresses(addresse);
      state = HomeState.success;
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e, stack) {
      debugPrint("💥 [removeAddresses] Error: $e\n$stack");
      state = HomeState.error;
      _message = "خطا در حذف آدرس";
    } finally {
      _setLoading(LoadingKeys.updateCustomerDetails, false);
      notifyListeners();
    }
  }

  addAddresses(CustomerDetailsModel customerDetailsModel) async {
    addresse.add(customerDetailsModel);
    _setLoading(LoadingKeys.updateCustomerDetails, true);
    _noInternet = false;

    try {
      await authservice?.updateCustomerAddresses(addresse);
      state = HomeState.success;
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e, stack) {
      debugPrint("💥 [addAddresses] Error: $e\n$stack");
      state = HomeState.error;
      _message = "خطا در افزودن آدرس";
    } finally {
      _setLoading(LoadingKeys.updateCustomerDetails, false);
      notifyListeners();
    }
  }

  Future<void> saveOrUpdateAddress(
      CustomerDetailsModel updatedModel, bool isUpdate) async {
    _setLoading(LoadingKeys.updateCustomerDetails, true);
    _noInternet = false;

    try {
      if (isUpdate) {
        int index = _addresse
            .indexWhere((a) => a.id != null && a.id == updatedModel.id);
        if (index != -1) {
          _addresse[index] = updatedModel;
        }
      } else {
        _addresse.add(updatedModel);
      }

      var result = await authservice?.updateCustomerAddresses(_addresse);
      if (result != null) {
        _addresse = result;
      }

      state = HomeState.success;
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e, stack) {
      debugPrint("💥 [saveOrUpdateAddress] Error: $e\n$stack");
      state = HomeState.error;
    } finally {
      _setLoading(LoadingKeys.updateCustomerDetails, false);
      notifyListeners();
    }
  }

  cleancardList() async {
    var service = productServices ?? ProductServices();
    await service.clearcartitems();
    _cartitems.clear();
    notifyListeners();
  }

  Future<void> getAllorder() async {
    _setLoading(LoadingKeys.getOrders, true);
    _noInternet = false;

    try {
      var service = productServices ?? ProductServices();
      var retres = await service.getAllOrders();
      if (retres.isNotEmpty) {
        _allOrders = retres;
        state = HomeState.success;
      } else {
        _allOrders = [];
        _message = "لیست سفارشات خالیست";
        state = HomeState.empty;
      }
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      state = HomeState.error;
      _message = e.message;
    } catch (e) {
      state = HomeState.error;
      _message = "خطا در دریافت لیست سفارشات";
    } finally {
      _setLoading(LoadingKeys.getOrders, false);
    }
  }
}
