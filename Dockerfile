# 1. Base image: nginx on Alpine Linux (small = less attack surface, faster pulls)
FROM nginx:stable-alpine

# 2. Metadata
LABEL maintainer="Gabzy" \
      description="Demo static site - Docker > ECR > EC2"

# 3. Copy our site into nginx's web root (this layer changes most often, so it comes last)
COPY index.html /usr/share/nginx/html/index.html

# 4. Documentation only: the container listens on 80 (publishing is done with -p at run time)
EXPOSE 80

# 5. Docker checks the container is really serving, not just "running"
HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -qO- http://localhost/ >/dev/null || exit 1
