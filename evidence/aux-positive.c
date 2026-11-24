;
int compute(int value) {
    int result = 0;
    for (int i = 0; i < value; ++i) { result += i; }
    if (result > 4) { result--; } else { result++; }
    return result;
}
int main(void) { return compute(8); }
