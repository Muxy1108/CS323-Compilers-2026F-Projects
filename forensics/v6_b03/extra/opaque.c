int opaque(int *ptr) {
    int old = *ptr;
    *ptr = 72;
    return old;
}
