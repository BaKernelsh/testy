db.createCollection("customer")
db.customer.createIndex({"customer_id": 1}, {name: "i_customer_id"})
db.customer.createIndex({"warehouse_id": 1}, {name: "i_customer_warehouse_id"})
sh.shardCollection("normal.customer", {warehouse_id: "hashed"})


db.createCollection("warehouse")
db.warehouse.createIndex({"warehouse_id": 1}, {name: "i_warehouse_id"})
sh.shardCollection("normal.warehouse", {warehouse_id: "hashed"}) 


db.createCollection("order")
db.order.createIndex({"warehouse_id": 1, "order_id": 1})
sh.shardCollection("normal.order", {warehouse_id: "hashed"})


db.createCollection("newOrder")
db.newOrder.createIndex({"warehouse_id": 1, "order_id": 1})
sh.shardCollection("normal.newOrder", {warehouse_id: "hashed"})


db.createCollection("orderLine")
db.orderLine.createIndex({"warehouse_id": 1, "order_id": 1})
sh.shardCollection("normal.orderLine", {warehouse_id: "hashed"})


db.createCollection("stock")
db.stock.createIndex({"warehouse_id": 1, "book_id": 1})
sh.shardCollection("normal.stock", {warehouse_id: "hashed"})


db.createCollection("book")
db.book.createIndex({"book_id": 1})
db.book.createIndex({"releaseDate": -1})
sh.shardCollection("normal.book", {book_id: "hashed"})


db.createCollection("bookReview")
db.bookReview.createIndex({"book_id": 1})
db.stock.dropIndex("book_id_1")


db.createCollection("bookView")
db.bookView.createIndex({"customer_id": 1})
sh.shardCollection("normal.bookView", {"customer_id": "hashed"})


db.createCollection("author")
db.author.createIndex({"author_id": 1})


db.createCollection("bookAuthor")
db.bookAuthor.createIndex({"author_id": 1})
db.bookAuthor.createIndex({"book_id": 1})
sh.shardCollection("normal.bookAuthor", {book_id: "hashed"})


db.createCollection("publisher")
db.publisher.createIndex({"publisher_id": 1})


db.createCollection("headquarters")
db.headquarters.createIndex({"publisher_id": 1})
