void main () {

  var anonima = () => print("Vitor");
  anonima();

  var anonima2 = anonima;
  anonima2();
}