FROM wordpress:php8.3-fpm

# Install ImageMagick and Ghostscript (PDF thumbnail support)
RUN apt-get update && apt-get install -y --no-install-recommends \
        imagemagick \
        ghostscript \
    && rm -rf /var/lib/apt/lists/*

# Enable imagick - the base image already ships with the extension pre-installed.
# Fall back to pecl only if the .so is somehow missing.
RUN docker-php-ext-enable imagick 2>/dev/null \
    || { pecl install imagick && docker-php-ext-enable imagick; }

# PHP runtime overrides
COPY php/custom.ini /usr/local/etc/php/conf.d/wp-custom.ini

# ImageMagick policy: resource limits + allow PDF/PS/EPS for WP media handling
COPY php/imagemagick-policy.xml /etc/ImageMagick-6/policy.xml
