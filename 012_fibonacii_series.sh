
#!/bin/bash

echo "Fibonacci Series"

read -p "Enter the number of terms: " n

a=0
b=1

for ((i=1; i<=n; i++))
do
    echo -n "$a "
    next=$((a + b))
    a=$b
    b=$next
done

echo
