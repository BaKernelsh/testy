HOST=$1
PORT=$2

CONN="--host=$HOST:$PORT"

mongoimport --db=normal --collection=book --type=csv --file=book_noheader.csv --stopOnError --fieldFile=book_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=warehouse --type=csv --file=warehouse_noheader.csv --stopOnError --fieldFile=warehouse_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=customer --type=csv --file=customer_noheader.csv --stopOnError --fieldFile=customer_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=order --type=csv --file=order_noheader.csv --stopOnError --fieldFile=order_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=newOrder --type=csv --file=newOrder_noheader.csv --stopOnError --fieldFile=newOrder_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=orderLine --type=csv --file=orderLine_noheader.csv --stopOnError --fieldFile=orderLine_fields.txt --columnsHaveTypes --maintainInsertionOrder --ignoreBlanks $CONN
mongoimport --db=normal --collection=stock --type=csv --file=stock_noheader.csv --stopOnError --fieldFile=stock_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=bookReview --type=csv --file=bookReview_noheader.csv --stopOnError --fieldFile=bookReview_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=bookView --type=csv --file=bookView_noheader.csv --stopOnError --fieldFile=bookView_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=author --type=csv --file=author_noheader.csv --stopOnError --fieldFile=author_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=bookAuthor --type=csv --file=bookAuthor_noheader.csv --stopOnError --fieldFile=bookAuthor_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=publisher --type=csv --file=publisher_noheader.csv --stopOnError --fieldFile=publisher_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN
mongoimport --db=normal --collection=headquarters --type=csv --file=headquarters_noheader.csv --stopOnError --fieldFile=headquarters_fields.txt --columnsHaveTypes --maintainInsertionOrder $CONN


echo "db.warehouse.updateMany({'taxRate': {$exists: false}}, {$set: {'taxRate': 0.08}})"
echo "db.orderLine.updateMany({'amount': {$exists: false}}, {$set: {'amount': null}})"