FROM node:18-alpine

RUN apk update

WORKDIR /app

COPY package*.json ./
COPY tsconfig.json ./
COPY .env ./

COPY src /app/src

RUN ls -a

RUN yarn install
RUN yarn build

EXPOSE 3000

CMD [ "yarn", "start" ]
