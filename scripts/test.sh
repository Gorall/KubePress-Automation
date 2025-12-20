#!/bin/bash

echo "🧪 Running Tests"
echo "================"

PASS=0
FAIL=0

# Test 1: Check WordPress pods
echo -n "Test 1: WordPress pods running... "
if kubectl get pods -n wordpress -l app=wordpress | grep -q "Running"; then
    echo "✅ PASS"
    ((PASS++))
else
    echo "❌ FAIL"
    ((FAIL++))
fi

# Test 2: Check MySQL pods
echo -n "Test 2: MySQL pod running... "
if kubectl get pods -n wordpress -l app=mysql | grep -q "Running"; then
    echo "✅ PASS"
    ((PASS++))
else
    echo "❌ FAIL"
    ((FAIL++))
fi

# Test 3: Check HPA
echo -n "Test 3: HPA configured... "
if kubectl get hpa -n wordpress | grep -q "wordpress-hpa"; then
    echo "✅ PASS"
    ((PASS++))
else
    echo "❌ FAIL"
    ((FAIL++))
fi

# Test 4: Check Network Policies
echo -n "Test 4: Network policies applied... "
if kubectl get networkpolicies -n wordpress | grep -q "mysql-network-policy"; then
    echo "✅ PASS"
    ((PASS++))
else
    echo "❌ FAIL"
    ((FAIL++))
fi

# Test 5: WordPress accessibility
echo -n "Test 5: WordPress service exists... "
if kubectl get svc wordpress -n wordpress &>/dev/null; then
    echo "✅ PASS"
    ((PASS++))
else
    echo "❌ FAIL"
    ((FAIL++))
fi

echo ""
echo "Results: $PASS passed, $FAIL failed"
