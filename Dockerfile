FROM nginx:alpine
RUN printf 'server {\n  listen 8080;\n  location / {\n    add_header Content-Type text/plain;\n    return 200 "Deployed by Destesi Deploy \xF0\x9F\x9A\x80 \xE2\x80\x94 live on AWS Fargate\n";\n  }\n}\n' > /etc/nginx/conf.d/default.conf
EXPOSE 8080
