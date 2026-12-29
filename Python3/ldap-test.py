from ldap3 import Server, Connection

server = Server("ldap.forumsys.com", port=389)
conn = Connection(server, "uid=tesla,dc=example,dc=com", "password", auto_bind=True)
conn.search("dc=example,dc=com", "(uid=tesla)", attributes=["cn", "mail"])
print(conn.entries)
