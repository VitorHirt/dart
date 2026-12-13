void printElement(int e) => print(e);
void printElement2x(int e) => print(e * 2);

void main() {
  var list = [1,2,3];

  list.forEach(printElement);
  print("");
  list.forEach(printElement2x);
}