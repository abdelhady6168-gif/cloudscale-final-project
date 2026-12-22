# Small official nginx image
FROM nginx:alpine

# Our server settings (adds the /health endpoint)
COPY app/nginx.conf /etc/nginx/conf.d/default.conf

# Our web page
COPY app/index.html /usr/share/nginx/html/index.html

EXPOSE 80
