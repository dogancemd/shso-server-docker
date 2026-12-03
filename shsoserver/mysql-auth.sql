-- The bundled JDBC driver requires native authentication for Compose connections.
ALTER USER 'root'@'%' IDENTIFIED WITH mysql_native_password BY 'root';
