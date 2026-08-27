# WordPress WooCommerce Flutter App

<video src="https://github.com/user-attachments/assets/0566b712-9708-4309-9e6a-e54f91d8d07c" width="100%" controls preload="metadata"></video>

A Flutter e-commerce application tailored for **WordPress & WooCommerce** stores. Features localized Persian UI (Shamsi dates, custom fonts, formatted numbers), JWT authentication, server-backed cart, and **ZarinPal** payment gateway integration via in-app WebView.

---

## ✨ Key Features

* **Authentication & Session:** JWT-based login, registration, and encrypted session persistence.
* **Catalog & Search:** Category browsing, product filtering, dynamic banners, and HTML description rendering.
* **Cart & Shipping:** Real-time server-backed cart synchronization, checkout flow, and multi-address management.
* **ZarinPal Payments:** Complete payment lifecycle (Authority request ➔ WebView checkout ➔ Payment verification ➔ Auto WooCommerce order creation).
* **User Profile:** Full order history with Jalali dates, localized currency formatting, and offline/error handling states.

---

## 🔌 Integrated APIs

* **WooCommerce REST API:** Fetching products, category structures, customer profiles, and placing final orders.
* **WordPress JWT Auth:** Secure user login via `jwt-auth/v1/token` to handle authenticated user requests.
* **Custom Store Endpoints:** Custom routes for cart operations (`addtocart`, `cart`, `clearcart`) and address synchronization.
* **ZarinPal REST API:** Authority request, payment gateway initiation, callback handling, and transaction verification.

---

## 🛠 Tech Stack

| Layer / Utility | Choice / Package |
| :--- | :--- |
| **State Management** | `provider` (`Shopprovider`, `Catalogprovider`, `Paymentprovider`) |
| **Networking** | `dio` (with custom interceptors & error mapping) |
| **Payment & Web** | ZarinPal REST API + `flutter_inappwebview` |
| **Storage & Security** | `flutter_secure_storage` + `flutter_dotenv` |
| **UI & Utilities** | `cached_network_image`, `flutter_widget_from_html`, `shamsi_date`, `intl` |

---

## 📂 Architecture Overview

Built using imperative navigation (`Navigator`) with a modular layer structure inside `lib/`:

* **`ui/`**: Application screens (Home, Catalog, Cart, Auth, Profile, Checkout).
* **`providers/`**: State management and business logic orchestration.
* **`api/`**: Network clients for WooCommerce, JWT Auth, Custom Cart, and ZarinPal.
* **`db/`**: Local session management and secure storage implementations.
* **`constants/` & `utils/`**: Env configs, global themes, custom dialogs, and reusable widgets.