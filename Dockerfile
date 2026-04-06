 STEP 1: Choose a base image
#   "FROM" tells Docker: start from this existing image.
#   nginx:alpine is the official nginx web server built on
#   a tiny Alpine Linux OS (~5 MB). Perfect for a webserver.
FROM nginx:alpine

# STEP 2: Set the working directory inside the container
#   All subsequent commands run from this folder.
WORKDIR /usr/share/nginx/html

# STEP 3: Remove the default nginx welcome page
#   We replace it with our own HTML file.
RUN rm -f index.html

# STEP 4: Copy our custom HTML into the container
#   Left side  = path on your local machine (where you run docker build)
#   Right side = destination inside the container
COPY index.html .

# STEP 5: Expose port 80
#   Tells Docker this container listens on port 80 (HTTP).
#   This is documentation AND allows -p flag mapping at runtime.
EXPOSE 80

# STEP 6: Start nginx in the foreground
#   "daemon off" keeps nginx running so Docker doesn't exit.
CMD ["nginx", "-g", "daemon off;"]
