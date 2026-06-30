FROM nginx:1.27-alpine
RUN addgroup -S nginx && adduser -S -G nginx nginx
COPY --chown=nginx:nginx . /usr/share/nginx/html/
COPY --chown=nginx:nginx nginx.conf /etc/nginx/conf.d/default.conf
USER nginx
EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]
