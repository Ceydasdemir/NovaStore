# NovaStore Catalog (Flutter)

A small product catalog app for a fictional online shop. Browse products in a grid, search and filter them, open a product page, and add items to a cart. It is written with plain Flutter and Dart, with no extra packages (only `material.dart` and the SDK itself).

The products are the same ones used in my NovaStore SQL project.

## What the app does

- **Home page:** banner, search box, category chips and a `GridView` of product cards
- **Product detail page:** big picture, price, stock, description and an "Add to cart" button
- **Cart page:** change quantities, see the total, and check out (a simulation, nothing is sent anywhere)
- Quick "+" button on every product card, and a cart counter on the bag icon that updates live
- Pages are connected with named routes, and the selected product is sent to the detail page as a route argument
- Products are read from a JSON file in `assets/data/` and turned into `Product` objects with `fromJson`
- The layout adapts to the screen: 2 columns on a phone, more columns on a wide screen

## Flutter version

Flutter 3.50.3 (stable channel). Any Flutter 3.10 or newer should work, because the app uses `ListenableBuilder` and `Badge`.

## How to run

You need the Flutter SDK and either an Android emulator, a phone, or Chrome.

```bash
git clone https://github.com/Ceydasdemir/nova-catalog.git
cd nova-catalog
flutter pub get
flutter run
```

To run it in the browser instead, use `flutter run -d chrome`.

The repo already contains the `android`, `ios` and `web` folders. If they are missing, create them once with:

```bash
flutter create --project-name nova_catalog --platforms=android,ios,web .
```

## Project structure

```
lib/
  main.dart                  app setup, theme and named routes
  models/                    product.dart (fromJson / toJson), cart.dart (state)
  data/                      product_repository.dart (reads the JSON asset)
  pages/                     home_page, product_detail_page, cart_page
  widgets/                   product_card, cart_button, content_width
  utils/                     format.dart (price text)
assets/
  data/products.json         the product list
  images/                    product pictures and banner
screenshots/                 screenshots of the app
```

## Screenshots

| Home | Category filter | Product detail |
|---|---|---|
| ![Home](screenshots/01-home.png) | ![Filter](screenshots/02-filter-clothing.png) | ![Detail](screenshots/03-product-detail.png) |

| Added to cart | Cart | Checkout |
|---|---|---|
| ![Added](screenshots/04-added-to-cart.png) | ![Cart](screenshots/05-cart.png) | ![Checkout](screenshots/06-checkout.png) |
