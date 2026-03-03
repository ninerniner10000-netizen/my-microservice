# 1. Use an existing image of Node.js as our starting point
FROM node:18-alpine

# 2. Create a folder inside the container to hold our code
WORKDIR /app

# 3. Copy the 'package.json' file so Docker knows what libraries to install
COPY package*.json ./

# 4. Tell the container to install those libraries
RUN npm install

# 5. Copy the rest of your app's code (like index.js) into the container
COPY . .

# 6. Tell the container which port to use (we used 3000 in index.js)
EXPOSE 3000

# 7. The command to actually start the app when the container opens
CMD ["npm", "start"]