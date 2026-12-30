#!/bin/bash

USERID=$(id -u)

if [ $USERID -ne 0 ]; then
    echo "You must run this script as root access"
    exit 1
fi

dnf list installed | grep mysql

if [ $? -eq 0 ]; then
    echo "MySQL is already installed"
else
    echo "Installing MySQL"
    dnf install mysql-server -y
    
    if [ $? -ne 0 ]; then
         echo "MySQL installed successfully"
        exit 1
    else
        echo "MySQL installation successful"
    fi
fi