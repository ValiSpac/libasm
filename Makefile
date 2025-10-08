AS=nasm
NAME=libasm.a
ASFLAGS=-f elf64
CC=gcc
CFLAGS=-Wall -Werror -Wextra #-fno-builtin-strcmp - real results no optimization
SRCS=src/ft_strlen.s src/ft_strcpy.s src/ft_strcmp.s src/ft_write.s src/ft_read.s
OBJ=$(SRCS:.s=.o)

%.o : %.s
	$(AS) $(ASFLAGS) $< -o $@

all: $(NAME)

$(NAME) : $(OBJ)
	ar rcs $(NAME) $(OBJ)

test : $(NAME) main.c
	$(CC) $(CFLAGS) main.c $(NAME)
	touch test && chmod +x test

clean :
	rm -f $(OBJ)

fclean : clean
	rm -f $(NAME)
	rm -f ./a.out
	rm -f test

re : fclean all
