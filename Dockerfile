# Production-ready Dockerfile for ERP Batik Madura (Render / Railway / Cloud PaaS)
FROM php:8.2-cli-alpine

# Install system dependencies, PostgreSQL/SQLite libs, and Node.js for Vite build
RUN apk add --no-cache \
    bash \
    curl \
    git \
    nodejs \
    npm \
    libpng-dev \
    libzip-dev \
    libpq-dev \
    sqlite-dev \
    zip \
    unzip \
    icu-dev \
    oniguruma-dev

# Install PHP extensions required by Laravel, PostgreSQL, and SQLite
RUN docker-php-ext-install \
    pdo \
    pdo_sqlite \
    pdo_pgsql \
    pgsql \
    pdo_mysql \
    bcmath \
    gd \
    intl \
    opcache \
    zip

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

# Copy dependency manifests and install PHP & Node packages
COPY composer.json composer.lock package.json package-lock.json ./
RUN composer install --no-dev --no-scripts --no-autoloader --prefer-dist \
    && npm ci

# Copy application source code
COPY . .

# Build frontend assets (Tailwind CSS v4 + Alpine.js) and optimize autoloader
RUN npm run build \
    && rm -rf node_modules \
    && composer dump-autoload --optimize

# Prepare entrypoint & permissions
RUN sed -i 's/\r$//' /var/www/html/docker-entrypoint.sh \
    && chmod +x /var/www/html/docker-entrypoint.sh \
    && mkdir -p /var/www/html/storage/framework/{sessions,views,cache} /var/www/html/storage/logs /var/www/html/bootstrap/cache \
    && chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache /var/www/html/database

EXPOSE 8000

ENTRYPOINT ["/var/www/html/docker-entrypoint.sh"]
