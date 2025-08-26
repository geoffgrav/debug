# Debug Container & Useful Commands

## Run Custom Debug Container


docker run -it --rm --name debug --network storage --network frontend ghcr.io/geoffgrav/debug:latest /bin/bash

Sample: Docker Compose

  debug:
    image: ghcr.io/geoffgrav/debug:latest
    container_name: debug
    command: sleep infinity
    networks:
      - default
      - storage
      - frontend
    stdin_open: true
    tty: true

## Redis Commands (from inside the container)

redis-cli -h redis -p 6379  
AUTH p@ssw0rd  
keys *  
get <key>  

## MongoDB

mongosh mongodb://gio_apim_mongodb:27017

## Elasticsearch

curl -X GET http://elasticsearch:9200/_cat/indices?v  
curl -X GET http://elasticsearch:9200/_search?q=some_query  

## Ingress Troubleshooting

kubectl describe ingress  
kubectl get ingress  
kubectl logs -l app.kubernetes.io/name=nginx-ingress  

## Docker Networks

docker network ls  
docker inspect <network_name>

## Other Useful Debug Flags

docker run --rm -it --network storage busybox sh

# Docker Compose

debug:  
  image: my-custom-debug  
  container_name: debug  
  command: sleep infinity  
  networks:  
    - default  
    - storage  
    - frontend  
  stdin_open: true  
  tty: true

# Tools Overview

## MongoDB Tools

mongo  
mongoexport  
mongoimport  
mongostat  

## Elasticsearch Tools

curl  
http (httpie)  
jq  

Example:

http GET http://gio_apim_elasticsearch:9200/_cat/indices

## Redis Tools

redis-cli  

Examples:

redis-cli -h redis-apim-master ping  
redis-cli -h redis-apim-master keys '*'

## Networking / Ingress Tools

curl  
http  
telnet  
ping  
dig  
nslookup  
netcat (nc)  

Examples:

ping gio_apim_gateway  
telnet gio_apim_gateway 8082  
curl http://gio_apim_gateway:8082/

## System Utilities

bash  
wget  
gnupg  
jq  
apt  
less  
grep  
cat  
ls

# Elasticsearch Commands

# 1. List all indices
curl -s http://localhost:9200/_cat/indices?v

# 2. Check cluster health
curl -s http://localhost:9200/_cluster/health?pretty

# 3. Search recent documents in all indices
curl -s http://localhost:9200/_search?pretty -H 'Content-Type: application/json' -d '
{
  "query": { "match_all": {} },
  "size": 10,
  "sort": [{ "@timestamp": "desc" }]
}'

# 4. Search logs by a keyword
curl -s http://localhost:9200/logs*/_search?pretty -H 'Content-Type: application/json' -d '
{
  "query": {
    "match": {
      "message": "error"
    }
  },
  "size": 10
}'

# 5. Search logs within the last hour
curl -s http://localhost:9200/logs*/_search?pretty -H 'Content-Type: application/json' -d '
{
  "query": {
    "range": {
      "@timestamp": {
        "gte": "now-1h",
        "lte": "now"
      }
    }
  },
  "sort": [{ "@timestamp": "desc" }],
  "size": 10
}'

# 6. Get a document by ID
curl -s http://localhost:9200/logs*/_doc/DOCUMENT_ID?pretty

# 7. View mapping of an index
curl -s http://localhost:9200/logs*/_mapping?pretty

# 8. Get top 10 most requested paths
curl -s http://localhost:9200/logs*/_search?pretty -H 'Content-Type: application/json' -d '
{
  "size": 0,
  "aggs": {
    "top_paths": {
      "terms": {
        "field": "request.path.keyword",
        "size": 10
      }
    }
  }
}'

# 9. Find logs with status >= 400
curl -s http://localhost:9200/logs*/_search?pretty -H 'Content-Type: application/json' -d '
{
  "query": {
    "range": {
      "client-response.status": {
        "gte": 400
      }
    }
  },
  "size": 10,
  "sort": [{ "@timestamp": "desc" }]
}'

# 10. Find logs containing exceptions
curl -s http://localhost:9200/logs*/_search?pretty -H 'Content-Type: application/json' -d '
{
  "query": {
    "match_phrase": {
      "message": "Exception"
    }
  },
  "size": 5,
  "sort": [{ "@timestamp": "desc" }]
}'

# Redis Commands

# 1. Ping the Redis server
redis-cli ping

# 2. Check server info and stats
redis-cli info

# 3. List all keys (careful in production!)
redis-cli keys '*'

# 4. Get value of a specific key
redis-cli get YOUR_KEY

# 5. Check memory usage
redis-cli memory stats

# 6. List connected clients
redis-cli client list

# 7. Monitor live commands (debug mode)
redis-cli monitor

# 8. Get TTL (Time To Live) of a key
redis-cli ttl YOUR_KEY

# 9. Flush all keys (WARNING: Destructive)
redis-cli flushall

# 10. Check Redis configuration
redis-cli config get *

# MongoDB Commands

mongosh --host gio_apim_mongodb

// Show all databases
show dbs

// Switch to Gravitee DB (usually 'gravitee')
use gravitee

// Show all collections
show collections

// Find all documents in a collection (e.g., apis)
db.apis.find().limit(5).pretty()

// Count documents in a collection
db.applications.countDocuments()

// Query users by email
db.users.find({ email: /@/ }).pretty()

// Show indexes for a collection
db.apis.getIndexes()

// Find subscriptions for a specific API
db.subscriptions.find({ api: "API_ID" }).pretty()

// Dump all environments
db.environments.find().pretty()

// Show replica set status (if applicable)
rs.status()

# NGINX Ingress Commands

# 1. Get Ingress controller pod name
kubectl get pods -n ingress-nginx

# 2. Tail logs of ingress controller
kubectl logs -n ingress-nginx POD_NAME -f

# 3. Describe an Ingress resource
kubectl describe ingress YOUR_INGRESS -n YOUR_NAMESPACE

# 4. Get all ingress resources in all namespaces
kubectl get ingress --all-namespaces

# 5. Check which service is exposed by the ingress
kubectl get svc -n ingress-nginx

# 6. Exec into the NGINX ingress pod
kubectl exec -it -n ingress-nginx POD_NAME -- /bin/sh

# 7. Check the generated NGINX config (inside pod)
cat /etc/nginx/nginx.conf

# 8. Test DNS resolution of a hostname inside pod
nslookup api.my-domain.com

# 9. Curl an internal service to test routing
curl -H "Host: api.my-domain.com" http://localhost

# 10. Check status of TLS certs from cert-manager (if used)
kubectl describe certificate -A
