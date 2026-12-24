# Local Shop Showcase

A fast, simple website for a small local shop. It shows the shop details, the
products and the contact information. The shop owner updates the products by
editing one file, `web/products.json`.

Built with Flutter Web. Hosted on Netlify. The contact form uses EmailJS.

## Run it on your computer

```
flutter pub get
flutter run -d chrome
```

## Add a new product (3 steps)

1. **Add the photo.** Put a small photo (under about 100 KB) in `web/images/`,
   for example `web/images/p25.jpg`.
2. **Add the product.** Open `web/products.json`. Copy one product block, paste it
   after the last one, and change the values. Give it an `id` nobody else uses.
3. **Save and publish.** Upload the site to Netlify again. Refresh the website
   and the new product is there. You do not need to rebuild the app.

```json
{
  "id": 25,
  "name": "Plain Cake (500 g)",
  "category": "Cakes",
  "price": 350,
  "image": "images/p25.jpg",
  "inStock": true,
  "description": "A simple soft cake. Maximum 200 characters."
}
```

### Rules for products.json (one wrong mark breaks the list)

- Use double quotes `"` only. Never single quotes.
- Put a comma between products, but **not** after the last one.
- Write `true` or `false` in small letters, without quotes.
- Write the price as a plain number like `350`. Not `"350"` and not `₹350`.
- Every product needs its own `id`.
- The `image` path must match a real file in `web/images/`.
- `description`: 200 characters at most.
- To mark a product sold out, change `"inStock"` to `false`.

If a product has wrong data, the website skips that product and shows the rest.
If the whole file cannot be read, the website shows a message and a "Try again" button.

## Change the shop details

Open `web/shop.json`. It holds the name, logo, story, address, phone, WhatsApp
number, photos, social links and opening hours.

- `whatsapp`: digits only, with the country code, like `919876543210`.
- `hours`: write the time as `"08:00"` and `"20:00"` (24-hour). For a closed
  day write `null` instead of the times.

## Set up the contact form (EmailJS)

1. Make an account at emailjs.com.
2. Add an **Email Service** and connect the owner's email account.
3. Make an **Email Template**. Use these three names in the template:
   `{{from_name}}`, `{{phone}}`, `{{message}}`. Set the "To email" to the owner.
4. Open `lib/config/emailjs_config.dart` and paste your **Service ID**,
   **Template ID** and **Public Key**.
5. In your EmailJS dashboard, turn on the protections it offers (allowed
   websites, rate limits, reCAPTCHA). Check which ones your plan includes.
6. Send a test message from the Contact page.

The public key is visible in the page, that is normal. Never put a private key
or a password in the code.

Until step 4 is done, the Contact page shows "The contact form is not set up yet".

## Search engines and sharing

1. Open `index_head_snippet.html`, change the words and the address.
2. Paste it inside `<head>` of `web/index.html` (replace the old title and
   description lines).
3. Change `YOUR-SITE.netlify.app` in `web/sitemap.xml` and `web/robots.txt`.

## Put it on the internet (Netlify)

```
flutter build web
```

Drag the `build/web` folder to https://app.netlify.com/drop .
Check that `build/web` has the files `_redirects` and `_headers`. They make
shared links and page refresh work, and add security headers. If they are
missing, copy them from `web/` into `build/web` by hand.

## What the website remembers

In the visitor's browser only: the language, light or dark mode, and the saved
products. After 3 minutes without activity (10 minutes if the tab is hidden) a
"Session timed out" message appears, and the visitor taps Continue. The shop
data reloads itself every 10 minutes while the page stays open.
