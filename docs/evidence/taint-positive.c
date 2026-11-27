int main(int argc, char **argv) {
    char buffer[8];
    gets(buffer);
    strcpy(buffer, argv[1]);
    fopen(argv[1], "r");
    return argc;
}
