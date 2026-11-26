# SafeDriveInternLocalShop

REQUIREMENTS
Module 	What to build
Pages
•	Home, About, Products, Product Detail, Contact, and a custom 404 page
•	Shared header, footer, and navigation on every page
•	Mobile menu that opens and closes
Product catalog
•	Load products from products.json using fetch()
•	Product card: image, name, price, short note, stock label
•	Search by name, filter by category, sort by price
•	Product detail page opened by a query string such as product.html?id=12
Contact
•	Form with name, phone, message, and client-side validation
•	Send the form through the form service and show a success message
•	Click-to-call and WhatsApp buttons
•	Embedded map, opening hours, and address
Shop information	
•	Shop name, logo, story, photos, and social links
•	Hours that show 'Open now' or 'Closed' based on the current time
SEO and speed	
•	Title, meta description, and Open Graph tags on every page
•	sitemap.xml and robots.txt
•	Lazy-loaded and compressed images
•	Lighthouse score above 90
Extras
•	Dark mode toggle
•	Wishlist saved in localStorage
•	Image gallery with lightbox
•	Multi-language switch (English and Tamil)

TECHSTACK 
Framework	          Flutter Web 	Builds the website from widgets 
Language	          Dart (3.14, bundled with Flutter)
Json                products.json, fetched at runtime	No database. The owner edits one file 
EmailJS             Sends contact messages without writing a backend
Netlify	            fast, HTTPS included, handles deep links and the 404 page
Tools               Git, VS Code, Chrome DevTools, Lighthouse	Version control, coding, debugging, and the speed and score checks

