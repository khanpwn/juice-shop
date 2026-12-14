# AFTER: hardened Juice Shop image.
# Two stages: a big "workshop" image to BUILD the app, and a tiny image to RUN it.
# Only the finished app is carried from the workshop to the final image.

# ---------- Stage 1: build ----------
FROM node:24 AS installer
COPY . /juice-shop
WORKDIR /juice-shop
ARG NPM_VERSION=11.19.1
RUN npm install -g npm@${NPM_VERSION}
RUN npm install -g typescript@^6.0.3
# BLANK D4: install production dependencies only, skip the development ones.
# Hint: npm's name for that group is 3 letters.
RUN npm ci --omit=dev
RUN rm -rf frontend/node_modules frontend/.angular frontend/src/assets
# Writable folders for the non-root user (65532) we switch to below
RUN mkdir logs && chown -R 65532 logs \
 && chgrp -R 0 ftp/ frontend/dist/ logs/ data/ i18n/ \
 && chmod -R g=u ftp/ frontend/dist/ logs/ data/ i18n/
RUN rm ftp/legal.md || true
RUN rm i18n/*.json || true

# ---------- Stage 2: run ----------
# "Distroless" = only Node.js and the files it needs. No shell, no package
# manager, no curl: an attacker who gets in has almost no tools to use.
# BLANK D1: the word in the heading above, all lowercase.
FROM gcr.io/distroless/nodejs24-debian13
WORKDIR /juice-shop
# BLANK D2: copy ONLY the built app out of stage 1. What did we NAME stage 1?
# Hint: look for "AS" on the first FROM line.
COPY --from=installer --chown=65532:0 /juice-shop .
# BLANK D3: run as an unprivileged user, never root. Which user ID?
# Hint: the same number we gave ownership of logs/ to in stage 1.
USER 65532
EXPOSE 3000
CMD ["/juice-shop/build/app.js"]
