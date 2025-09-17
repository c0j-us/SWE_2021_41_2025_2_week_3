FROM ubuntu:latest

RUN apt-get update
RUN apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
    check = set()\n\
    while (1) : \n\
        m = 0\n\
        while (n != 0) : \n\
            tmp = n % 10\n\
            n //= 10\n\
            m += tmp * tmp\n\
        if (m == 1) : \n\
            return True\n\
        elif(m in check) : \n\
            return False\n\
        check.add(m)\n\
        n = m\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]