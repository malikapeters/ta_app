```markdown
# Bio-Oil Web-Based Ordering System

A web-based ordering system that allows distributors to place orders for Bio-Oil
products and enables Union Swiss administrators to configure distributors and their pricing.

---

## Setup Instructions

### Ruby Version Required
This application requires Ruby 3.3.6

To check your Ruby version, open your terminal and type:

    ruby -v

### How To Install Dependencies

1. Open VSCode and connect to WSL Ubuntu (Windows device)
2. Open the terminal in VSCode using Ctrl and the backtick key
3. Clone the repository:

        git clone https://github.com/malikapeters/ta_app.git

4. Move into the project directory:

        cd ta_app

5. Install dependencies:

        bundle install

### How To Setup The Database

Option 1 - All in one command (recommended):

    rails db:setup

Option 2 - Step by step:

    rails db:create
    rails db:migrate
    rails db:seed

### Environment Variables
No additional environment variables are required.
The application uses SQLite3 which is configured out of the box.

---

## How To Run The Application

Start the application by typing the following in your terminal:

    rails server

Access the application in your browser at:

    http://localhost:3000

---

## Login Credentials

Admin Account:

    Username: admin
    Password: password
    Role:     Admin

Distributor Accounts:

    Username: sa_user
    Password: password
    Role:     Distributor (SA Distributor - ZAR)

    Username: uk_user
    Password: password
    Role:     Distributor (UK Distributor - GBP)

### Newly Added Distributors
When an admin adds a new distributor, a user account is automatically created.
The username is derived from the country name entered in the create distributor form.

    Format:   country_name + "_user"
    Password: password (default)

Examples:
    Country: USA     → Username: usa_user     / Password: password
    Country: France  → Username: france_user  / Password: password

---

## Application Overview

### Application Structure
The application follows the standard Ruby on Rails MVC architecture:

    app/
      controllers/
        admin/
          base_controller.rb          # Enforces login and admin role for all admin pages
          dashboard_controller.rb     # Admin dashboard summary
          distributors_controller.rb  # CRUD for distributors
          products_controller.rb      # CRUD for products
          skus_controller.rb          # CRUD for SKUs
        application_controller.rb     # Authentication helpers shared across all controllers
        orders_controller.rb          # Handles the distributor ordering workflow
        sessions_controller.rb        # Handles login and logout
        skus_controller.rb            # Handles distributor product viewing
      models/
        user.rb                       # Admin and distributor user accounts
        distributor.rb                # Distributor companies
        product.rb                    # Bio-Oil products
        sku.rb                        # Intersection of products and distributors with pricing
        order.rb                      # Orders with auto-generated order number and delivery date
        order_line_item.rb            # Individual SKU quantities within an order
      views/
        admin/                        # Admin dashboard and management views
        orders/                       # Order placement and order history views
        sessions/                     # Login page
        skus/                         # Distributor product listing views
        layouts/                      # Shared application layout and navbar

### Key Features Implemented

Authentication
- Custom session-based authentication without external gems
- Two user roles: admin and distributor
- Role-based access control protecting all pages
- Admins are redirected to the admin dashboard after login
- Distributors are redirected to their orders page after login

Admin Features
- Dashboard showing summary counts of distributors, products, SKUs and orders
- Full create, read, update and delete functionality for distributors, products and SKUs
- Product dropdown on SKU creation form populated from existing products
- Distributor dropdown on SKU creation form populated from existing distributors
- Automatically creates a user account when a new distributor is added
- Automatically deletes user accounts when a distributor is removed

Distributor Features
- View available products and pricing specific to their account
- Place orders with real-time pallet calculations (1 pallet = 4800 units)
- Real-time grand total updating as quantities change
- View full order history with individual order details

Ordering System
- Unique order numbers auto-generated in format ORD01, ORD02, etc.
- Required delivery date must be a future date
- Increment and decrement buttons for pallet quantities per SKU
- Real-time calculation of:
    - Total units per SKU (pallets x 4800)
    - Total cost per SKU (total units x price per unit)
    - Grand total for the entire order
- Validation prevents zero-value orders from being submitted

Validation and Error Handling
- Order numbers are unique
- Delivery date must be in the future
- Pallet quantities cannot be negative or zero
- Orders must contain at least one product with a quantity greater than zero
- Distributors can only view and order their own SKUs
- A product can only have one SKU per distributor
- User-friendly error messages displayed on all forms

---

## Additional Features

Auto User Creation
When an admin creates a new distributor, a user account is automatically
created with the username derived from the country name to keep naming consistent
across the system. The default password is set to 'password'.

Auto User Deletion
When an admin deletes a distributor, all associated user accounts are automatically
deleted, preventing orphaned accounts from remaining in the system.

N+1 Query Prevention
Rails includes is used to eager load associations and prevent N+1 database
queries in views that loop through multiple records. For example, loading SKUs
with their associated products in a single query rather than one query per SKU.

SKU Uniqueness
Enforced at both the model validation level and the database index level to
prevent duplicate SKUs for the same product and distributor combination. This
means the same product cannot be added twice for the same distributor.

Navy Blue Styling
Custom CSS applied over Bootstrap 5 with a consistent navy blue colour scheme
throughout the application to give it a professional and clean appearance.

---

## Database Design

The application uses six tables:

    users             Stores admin and distributor user accounts
    distributors      Represents distributor companies with currency information
    products          Represents Bio-Oil physical products
    skus              Intersection of products and distributors with pricing
    orders            Distributor orders with unique order numbers and delivery dates
    order_line_items  Individual SKU quantities and costs within an order

Relationships:
- A distributor has many users, SKUs and orders
- A product has many SKUs
- A SKU belongs to a product and a distributor
- An order belongs to a distributor and has many order line items
- An order line item belongs to an order and a SKU

---

## Notes

- Passwords are stored as plain text as permitted by the assignment brief.
  In a production application, bcrypt would be used for password encryption.
- SQLite3 is used for simplicity as permitted by the assignment brief.
  MySQL or PostgreSQL would be more appropriate for a production environment.

---