FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY stranger.html /usr/share/nginx/html/stranger.html
EXPOSE 80
