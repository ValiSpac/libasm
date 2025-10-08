#pragma once
#include <stddef.h>
#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <fcntl.h>
size_t  ft_strlen(const char *str);
char    *ft_strcpy(char *restrict dst, const char *restrict src);
int     ft_strcmp ( const char * str1, const char * str2 );
ssize_t ft_write(int fildes, const void *buf, size_t nbyte);
ssize_t ft_read(int fildes, const void *buf, size_t nbyte);
