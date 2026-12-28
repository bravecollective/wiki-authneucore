#FROM php:8.1-alpine
FROM php:8.6-alpine

RUN apk update \
    # for gmp \
    && apk add --no-cache gmp-dev \
    # for mbstring \
    && apk add --no-cache oniguruma-dev

RUN --mount=type=bind,from=ghcr.io/php/pie:bin,source=/pie,target=/usr/local/bin/pie \
    if [ "$(printf '%s\n' "${PHP_VERSION}" "8.6.0" | sort -V | head -n1)" = "8.6.0" ]; then \
        # PHP >= 8.6.0 \
        docker-php-ext-install gmp mbstring; \
    else \
        docker-php-ext-install gmp; \
    fi

COPY --from=composer:2.11 /usr/bin/composer /usr/bin/composer
