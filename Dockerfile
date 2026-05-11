FROM node:20

WORKDIR /app

# 依存関係定義を先にコピー
COPY package*.json ./

RUN npm install

# 残りのソース
COPY . .

EXPOSE 5173

CMD ["npm", "run", "dev", "--", "--host"]