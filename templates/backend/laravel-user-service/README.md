# Laravel User Service API

A minimal, production-ready Laravel API service for user authentication and profile management.

## Features

-   User registration with name, email, and password
-   User login with token-based authentication (Laravel Sanctum)
-   Protected user profile endpoints (GET and PUT)
-   MySQL database
-   Docker support
-   Kubernetes-ready

## Tech Stack

-   Laravel 11.x
-   PHP 8.2+
-   MySQL 8.0
-   Laravel Sanctum for API authentication

## Environment Variables

Copy `.env.example` to `.env` and configure:

```env
APP_PORT=8000
DB_HOST=mysql
DB_PORT=3306
DB_DATABASE=user_service_db
DB_USERNAME=user
DB_PASSWORD=secret
```

## Running with Docker

### Build the image:

```bash
docker build -t laravel-user-service .
```

### Run with Docker Compose (recommended):

Create a `docker-compose.yml`:

```yaml
version: "3.8"
services:
    app:
        build: .
        ports:
            - "8000:8000"
        environment:
            - DB_HOST=mysql
            - DB_DATABASE=user_service_db
            - DB_USERNAME=user
            - DB_PASSWORD=secret
        depends_on:
            - mysql

    mysql:
        image: mysql:8.0
        environment:
            MYSQL_DATABASE: user_service_db
            MYSQL_USER: user
            MYSQL_PASSWORD: secret
            MYSQL_ROOT_PASSWORD: rootsecret
        ports:
            - "3306:3306"
        volumes:
            - mysql_data:/var/lib/mysql

volumes:
    mysql_data:
```

Then run:

```bash
docker-compose up
```

## Running Migrations

Inside the container:

```bash
php artisan migrate
```

Or if using docker-compose:

```bash
docker-compose exec app php artisan migrate
```

## API Endpoints

### Public Endpoints

#### Register

```http
POST /api/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123"
}
```

Response:

```json
{
    "message": "User registered successfully",
    "user": {
        "id": 1,
        "name": "John Doe",
        "email": "john@example.com"
    },
    "token": "1|abc123..."
}
```

#### Login

```http
POST /api/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "password123"
}
```

Response:

```json
{
    "message": "Login successful",
    "user": {
        "id": 1,
        "name": "John Doe",
        "email": "john@example.com"
    },
    "token": "2|xyz789..."
}
```

### Protected Endpoints (Require Authentication)

Add the token to your requests:

```
Authorization: Bearer {token}
```

#### Get Profile

```http
GET /api/profile
Authorization: Bearer {token}
```

Response:

```json
{
    "user": {
        "id": 1,
        "name": "John Doe",
        "email": "john@example.com",
        "avatar_url": null
    }
}
```

#### Update Profile

```http
PUT /api/profile
Authorization: Bearer {token}
Content-Type: application/json

{
  "name": "John Updated",
  "avatar_url": "https://example.com/avatar.jpg"
}
```

Response:

```json
{
    "message": "Profile updated successfully",
    "user": {
        "id": 1,
        "name": "John Updated",
        "email": "john@example.com",
        "avatar_url": "https://example.com/avatar.jpg"
    }
}
```

## Local Development

1. Install dependencies:

```bash
composer install
```

2. Copy environment file:

```bash
cp .env.example .env
```

3. Generate application key:

```bash
php artisan key:generate
```

4. Run migrations:

```bash
php artisan migrate
```

5. Start the server:

```bash
php artisan serve --host=0.0.0.0 --port=8000
```

## Kubernetes Deployment

The application is designed to run in Kubernetes. Key considerations:

-   Database connection uses `DB_HOST=mysql` (service name)
-   Health check available at `/up`
-   Migrations run automatically on container start
-   Stateless design (tokens stored in database)

Example Kubernetes deployment files can be added based on your cluster configuration.

## License

MIT
