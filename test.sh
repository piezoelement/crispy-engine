#!/usr/bin/env bash

echo "=== ТЕСТ 1: Прямые запросы (один nginx) ==="
echo "1.1. nginx1 -> app"
curl -s http://localhost:8081/direct-app | python3 -m json.tool
echo ""
echo "1.2. nginx2 -> app"
curl -s http://localhost:8082/direct-app | python3 -m json.tool
echo ""
echo "1.3. nginx3 -> app"
curl -s http://localhost:8083/ | python3 -m json.tool
echo ""

echo "=== ТЕСТ 2: Цепочки из нескольких nginx ==="
echo "2.1. nginx1 -> nginx2 -> nginx3 -> app"
curl -s http://localhost:8081/ | python3 -m json.tool
echo ""
echo "2.2. nginx2 -> nginx3 -> app"
curl -s http://localhost:8082/ | python3 -m json.tool
echo ""
echo "2.3. nginx1 -> nginx3 -> app"
curl -s http://localhost:8081/direct-nginx3 | python3 -m json.tool
echo ""

echo "=== ТЕСТ 3: Защита от подделки заголовка ==="
echo "3.1. Попытка подделки (один nginx)"
curl -s -H "X-Forwarded-For: 10.10.10.10" http://localhost:8083/ | python3 -m json.tool
echo ""
echo "3.2. Попытка подделки (цепочка)"
curl -s -H "X-Forwarded-For: 192.168.1.100" http://localhost:8081/ | python3 -m json.tool
echo ""
echo "3.3. Попытка подделки нескольких IP"
curl -s -H "X-Forwarded-For: 10.0.0.1, 10.0.0.2, 10.0.0.3" http://localhost:8082/ | python3 -m json.tool
echo ""

echo "=== ТЕСТ 4: Сводка X-Forwarded-For ==="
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
