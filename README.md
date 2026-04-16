# Game Hub - Local Game Management System

A Ruby on Rails application for managing and monitoring a local collection of web-based games with an admin panel.

## Features

- **Admin Authentication**: Secure login system with bcrypt password hashing
- **Dashboard**: Admin panel showing game statistics and management options
- **Game Collection**: Supports 6 different games:
  - Zeeslag (Battleship)
  - Galgje (Hangman)
  - Dammen (Checkers)
  - Memory
  - Tic Tac Toe
  - Woordzoeker (Word Search)
- **Modern UI**: Dark theme with orange/gold accents using Tailwind CSS

## Getting Started

### Prerequisites

- Ruby 3.2.3
- Rails 8.1.3
- SQLite3
- Node.js (for asset compilation)

### Installation

1. **Install Dependencies**
   ```bash
   bundle install
   ```

2. **Database Setup**
   ```bash
   rails db:migrate
   rails db:seed  # Creates default admin user
   ```

3. **Start the Server**
   ```bash
   rails server
   ```

4. **Access the Application**
   - Open http://localhost:3000 in your browser
   - Login with: `admin@gamehub.com` / `password123`

## Default Admin Credentials

- **Email**: admin@gamehub.com
- **Password**: password123

## Project Structure

```
game_hub/
├── app/
│   ├── controllers/     # SessionsController, DashboardController
│   ├── models/         # User model with authentication
│   ├── views/          # Login and dashboard views
│   └── assets/         # Stylesheets and JavaScript
├── config/
│   ├── routes.rb       # Application routes
│   └── database.yml    # Database configuration
├── db/
│   ├── migrate/        # Database migrations
│   └── seeds.rb        # Default data
└── public/             # Static assets
```

## Technologies Used

- **Ruby on Rails 8.1.3**: Web framework
- **SQLite3**: Database
- **bcrypt**: Password hashing
- **Tailwind CSS**: Styling (via import maps)
- **Puma**: Web server

## Development

### Running Tests
```bash
rails test
```

### Code Quality
```bash
rubocop
brakeman
```

## Deployment

This application is configured for deployment with Kamal and includes:
- Docker support
- Production asset compilation
- Background job processing with Solid Queue
- Caching with Solid Cache

## License

This project is part of a local game site management system.

* Deployment instructions

* ...
