#!/bin/bash

if [ "$1" = "py" ]; then
python3 -c '
import random
x,y=random.randint(1,6),random.randint(1,6)
if x==6 and y==5:
	print("Dau cu zaru 6 5 n-am nevoie de servici")
elif x==6 and y==6:
	print("Dau cu zaru 6 6 ca mine nu se mai naste")
else:
	print(f"Dau cu zaru {x} {y}") 
'
fi
if [ "$1" = "c" ]; then
gcc -xc - -o /tmp/zar_c << 'EOF' && /tmp/zar_c && rm -f /tmp/zar_c

#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int main(void)
{int x,y;
srand(time(NULL));
x=rand()%6 +1;
y=rand()%6 +1;

if(x==6 && y==5) printf("Dau cu zaru 6 5 n-am nevoie de servici\n");
else if(x==6 && y==6) printf("Dau cu zaru 6 6 ca mine nu se mai naste\n");
else printf("Dau cu zaru %d %d\n",x,y);
}
EOF
fi
