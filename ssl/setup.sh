# Create private key (4096-bit RSA)
openssl genrsa -out rootCA.key 4096

# Create self-signed Root CA certificate (valid 10 years)
openssl req -x509 -new -nodes -key rootCA.key -sha256 -days 3650 -out rootCA.crt -subj "/C=FR/ST=Normandy/L=Rouen/O=MATMUT/OU=IT/CN=MyRootCA"

# Generate one private key for all servers
openssl genrsa -out appdb.key 2048

# Create a CSR
openssl req -new -key appdb.key -out appdb.csr -subj "/C=FR/ST=Normandy/L=Rouen/O=MATMUT/OU=IT/CN=SRVPMONGOO01.matmut.fr"

# Sign the CSR with the Root CA
openssl x509 -req -in appdb.csr -CA rootCA.crt -CAkey rootCA.key -CAcreateserial -out appdb.crt -days 365 -sha256 -extfile v3-appdb.ext

# Create a single .pfx
openssl pkcs12 -export -out appdb.pfx -inkey appdb.key -in appdb.crt -certfile rootCA.crt -name "MongoDB ReplicaSet Certificate" -password pass:password

# Generate a 2048-bit private key for the client
openssl genrsa -out client.key 2048

# Create a Certificate Signing Request (CSR) for the client
openssl req -new -key client.key -out client.csr -subj "/C=FR/ST=Normandy/L=Rouen/O=MATMUT/OU=IT/CN=*.matmut.fr"

# Sign the CSR with the Root CA
openssl x509 -req -in client.csr -CA rootCA.crt -CAkey rootCA.key -CAcreateserial -out client.crt -days 365 -sha256 -extfile v3-client.ext

# Create a PEM file for the client
cat client.key client.crt > client.pem

cp servers.pfx ../control/playbook/resources/appdb.pfx