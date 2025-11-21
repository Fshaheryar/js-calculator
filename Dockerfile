# Use lightweight nginx to serve static files
FROM nginx:alpine
# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*
# Copy current folder content to nginx www
COPY . /usr/share/nginx/html
# Expose http port
EXPOSE 80
# Start nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
