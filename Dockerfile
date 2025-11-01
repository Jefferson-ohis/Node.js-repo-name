#base image
FROM node:20.17.0-alpine

#working directory
WORKDIR /app

#copy package files
COPY package*.json /app/

#install dependencies
RUN npm install

#copy files
COPY . .

#expose port
EXPOSE 3000

#start the application
CMD ["node", "index.js"]
