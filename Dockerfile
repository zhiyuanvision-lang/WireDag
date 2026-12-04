FROM node:22-alpine
WORKDIR /workspace
RUN npm install -g wiredag-mcp@latest
ENTRYPOINT ["wiredag", "mcp"]
