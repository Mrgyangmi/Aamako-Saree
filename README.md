**Live site: https://aamako-saree.onrender.com**

AAMAKO SAREE
============

Online saree shop (Node.js + Express + MySQL).

Collections (menu.html):
1. Yo Saree lagaye paxi lastai dami dekhinxau
2. Yo Saree ma chwakha Dekhinxeu
3. Timile launai parne Saree
4. Hot Saree

Each collection has 4 sarees = 16 sarees
(photos: frontend/assets/sarees/saree-01.JPG ... saree-16.JPG).

Setup (local)
-------------
1. Database banaune:
     mysql -u root -p < schema.sql
   Yo le "aamako_saree" database, tables ra 16 saree ko data banauchha.

2. .env.example lai copy garera .env banaune ra MySQL password halne:
     cp .env.example .env

3. Run:
     npm install
     node index.js
   Browser ma kholne: http://localhost:3000

API
---
/categories, /sarees, /sarees/:id, /users, /login, /addresses,
/orders, /order-items, /payments, /reviews, /favorites,
/delivery-drivers, /deliveries

.env file kahile pani GitHub ma commit nagarnus.

Made by Mrgyangmi - https://github.com/Mrgyangmi
