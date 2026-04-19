FROM nginx:alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf

COPY styles.css /usr/share/nginx/html/static/styles.css

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]