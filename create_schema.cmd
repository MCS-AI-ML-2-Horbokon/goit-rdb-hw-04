docker cp "C:/Homework/goit-rdb-hw-04/create_schema.sql" demo:/tmp/create_schema.sql
docker exec demo bash -c "mysql --local-infile=1 < /tmp/create_schema.sql"
