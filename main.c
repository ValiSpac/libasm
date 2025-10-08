#include "libasm.h"

int main()
{
    char str[20]="Hi how are you !";
    printf("---ft_strlen tests---\n");
    printf("ft=%li\n", ft_strlen(str));
    printf("%li\n", strlen(str));

    printf("ft=%li\n", ft_strlen(""));
    printf("%li\n", strlen(""));

    //---strcpy

    printf("%s\n","---ft_strcpy tests---");
    printf("ft=%s\n",ft_strcpy(str, "looks good"));
    printf("%s\n",strcpy(str, "looks good"));

    printf("ft=%s\n",ft_strcpy(str, ""));
    printf("%s\n",strcpy(str, ""));

    //---strcmp

    printf("%s\n","---ft_strcmp tests---");
    printf("ft=%d\n",ft_strcmp("abc","abd"));
    printf("%d\n",strcmp("abc", "abd"));

    printf("ft=%d\n",ft_strcmp(str,"apple"));
    printf("%d\n",strcmp(str, "apple"));

    printf("ft=%d\n",ft_strcmp("abc","abcwwww"));
    printf("%d\n",strcmp("abc", "abcwwww"));

    printf("ft=%d\n",ft_strcmp("abcc","abc"));
    printf("%d\n",strcmp("abcc", "abc"));

    //---write
    char buf[100];
    int fd = open("test",O_RDWR);

    printf("%s\n","---ft_write tests---");
    printf("ft=%ld\n",ft_write(fd, "Hello\n", 6));
    printf("%ld\n",write(fd, "Hello\n", 6));

    printf("ft=%ld\n",ft_write(3, "Hello\n", 6));
    printf("%ld\n",write(3, "Hello\n", 6));

    //---read

    printf("%s\n","---ft_read tests---");
    lseek(fd, 0, SEEK_SET);
    printf("ft=%ld\n",ft_read(fd, buf, sizeof(buf) - 1));
    lseek(fd, 0, SEEK_SET);
    printf("%ld\n",read(fd, buf, sizeof(buf) - 1));

    lseek(fd, 0, SEEK_SET);
    printf("ft=%ld\n",ft_read(3, buf, sizeof(buf) - 1));
    lseek(fd, 0, SEEK_SET);
    printf("%ld\n",read(3, buf, sizeof(buf) - 1));
    return 0;
}
