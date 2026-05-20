#!/usr/bin/env bash

echo "nginx1 -> app"
curl -s http://localhost:8081/direct-app | python3 -m json.tool
echo ""
echo "nginx2 -> app"
curl -s http://localhost:8082/direct-app | python3 -m json.tool
echo ""
echo "nginx3 -> app"
curl -s http://localhost:8083/ | python3 -m json.tool
echo ""

echo "nginx1 -> nginx2 -> nginx3 -> app"
curl -s http://localhost:8081/ | python3 -m json.tool
echo ""
echo "nginx2 -> nginx3 -> app"
curl -s http://localhost:8082/ | python3 -m json.tool
echo ""
echo "nginx1 -> nginx3 -> app"
curl -s http://localhost:8081/direct-nginx3 | python3 -m json.tool
echo ""

echo "nginx1 -> app:"
curl -s http://localhost:8081/direct-app | python3 -c "import sys,json; print(json.load(sys.stdin)['X-Forwarded-For'])"
echo "nginx2 -> app:"
curl -s http://localhost:8082/direct-app | python3 -c "import sys,json; print(json.load(sys.stdin)['X-Forwarded-For'])"
echo "nginx3 -> app:"
curl -s http://localhost:8083/ | python3 -c "import sys,json; print(json.load(sys.stdin)['X-Forwarded-For'])"
echo "nginx1 -> nginx2 -> nginx3 -> app:"
curl -s http://localhost:8081/ | python3 -c "import sys,json; print(json.load(sys.stdin)['X-Forwarded-For'])"
echo "nginx2 -> nginx3 -> app:"
curl -s http://localhost:8082/ | python3 -c "import sys,json; print(json.load(sys.stdin)['X-Forwarded-For'])"

echo ""
echo "=== Тестирование завершено ==="
