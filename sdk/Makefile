BINARY_DIR	=	dist-newstyle/build/x86_64-linux/ghc-9.10.3/quenelle-0.1.0.0/x/quenelle/build/quenelle/
NAME	=	quenelle

all:
	cabal build
	cp $(BINARY_DIR)$(NAME) .

clean:
	cabal clean

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: clean fclean re
