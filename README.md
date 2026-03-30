## BIO OIL WEB-BASED ORDERING SYSTEM
This web-based system allows distributors to place orders for Bio-Oil products and enables Union Swiss administrators to configure distributors and their pricing

## SETUP INSTRUCTIONS 
Ruby Version Required: 
Ruby 3.3.6
To check your Ruby version, open your devices terminal and type:
	ruby -v

How To Install Dependencies Using Terminal:
1. Open VSCode and Connect to WSL Ubuntu (Windows Device)
2. In VSCode, open the terminal (Ctrl + `) 
3. Clone the repository given by typing:
	git clone https://github.com/malikapeters/ta_app.git
4. Move into the directory of the Technical Assignment application by typing:
	cd ta_app
5. Install dependencies by typing:
	bundle install

How To Setup The Database Using Terminal:
Now that all the dependencies have been installed, we can continue to setup the database
OPTION 1
1. Setup the database by typing:
	rails db:setup
OPTION 2
1. Create the database by typing:
	rails db:create
2. Run all migrations by typing:
	rails db:migrate
3. Seed the database with test data from seed.rb by typing:
	rails db:seed

Environment Variables:
No additional environment variables required
The application uses SQLite3 which is configured out of the box

## HOW TO RUN THE APPLICATION

Command To Start The Application:
In terminal, start the application by typing the following:
	rails server

URL To Access The Application:
1. Access the application in your browser using:
	http://localhost:3000

Login Credentials
Username	Password	Role
admin		password	admin
sa_user		password	distributor
uk_user		password	distributor

Any newly added distributor, will have the username in the form of country name + "_user" and a default password of 'password'. The country name is retrieved from the create distributor form which admin controls. 
Example: Country:  USA
	 Username: usa_user
	 Password: password
Example: Country:  France
         Username: france_user
         Password: password

## APPLICATION OVERVIEW

Application Structure:
The application follows the Ruby On Rails MVC Structure:

app/
  controllers/
    admin/          # Admin controllers for managing dashboard, distributors, products, SKUs
    application_controller.rb  # Authentication helpers
    dashboard_controller.rb    # Dashboard for distributor
    orders_controller.rb       # Distributor ordering workflow
    sessions_controller.rb     # Login and logout
    skus_controller.rb         # Distributor SKU viewing
  models/
    user.rb             # Admin and distributor users
    distributor.rb      # Distributor companies
    product.rb          # Bio-Oil products
    sku.rb              # Product/distributor pricing intersection
    order.rb            # Distributor orders
    order_line_item.rb  # Individual SKUs within an order
  views/
    admin/          # Admin dashboard views
    dashboard/      # Distributor dashboard views
    orders/         # Order placement and history views
    sessions/       # Login page
    skus/           # Distributor product views
    layouts/        # General layout the application

Key Features Implemented:
Authentication
- Custom session-based authentication
- Two user roles: admin and distributor
- Role-based access control on all pages

Admin Features
- Dashboard showing counts of distributors, products, SKUs and orders
- Automatically creates a user account when a new distributor is added
- Automatically deletes user accounts when a distributor is removed

Distributor Features
- View available products and pricing specific to their account
- Place orders with real-time pallet calculations
- Real-time grand total updating as quantities change
- View order history

Ordering System
- Unique order numbers auto-generated in format ORD01, ORD02, etc.
- Required delivery date must be a future date
- Orders by pallets with increment and decrement buttons
- Real-time calculation of total units, cost per SKU and grand total
- Validation prevents zero-value orders from being submitted

Validation and Error Handling
- Order numbers are unique
- Delivery date must be in the future
- Pallet quantities cannot be negative
- Orders must contain at least one product
- Distributors can only view and order their own SKUs
- A product can only have one SKU per distributor
- User-friendly error messages displayed on all forms

## ADDITIONAL FEATURES

Auto User Creation
- When an admin creates a new distributor, a user account is automatically 
created with the username derived from the country name

Auto User Deletion
- When an admin deletes a distributor, all associated user accounts are 
automatically deleted preventing orphaned accounts

N+1 Query Prevention
- Used Rails `includes` to eager load associations and prevent N+1 
database queries in views that loop through records

SKU Uniqueness
- Enforced at both the model validation level and database index level 
to prevent duplicate SKUs for the same product and distributor combination