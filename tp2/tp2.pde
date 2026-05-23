PImage foto1;
PImage foto2;
PImage foto3;
PImage foto4;
int contador=0;
PFont fuente;
PFont fuente2;
PFont fuente3;
float y = 50.0;
float y2=480;
float x = 640.0;
float velocidad=2.0;

void setup () {
  size (640,480);
  foto1=loadImage ("Nakamura.png");
  foto2=loadImage ("Hirose.png");
  foto3=loadImage ("foto3.jpg");
  foto4=loadImage ("foto4.jpeg");
  fuente=createFont ("consolas",20);
  fuente2=createFont ("Times new Roman", 25);
  fuente3=createFont ("Arial Black", 20);
}


void draw (){

contador = contador + 1;

//pantalla 1
if (contador<500) {
  image (foto1, 0,0,640, 480);
  textFont (fuente2);
  text ("Ganbare! Nakamura-kun!! es un manga de comedia romántica y slice of life creado por Syundei", 0, y);
  y=y+velocidad;
  if (y>400){
   y=410; }
}

//pantalla 2
if ((contador>500) && (contador<1000)) {
  y=50.0;
  image (foto2, 0, 0, 640, 480);
  textFont (fuente3);
  fill (0);
  text ("Fue instalada en 2016, en el Museo Nacional de Singapur", x, 240);
  x=x-velocidad;
  if (x<20){
    x=10;}
}


//pantalla 3
if ((contador>1000) && (contador<1500)) {
  image (foto3,0,0, 640, 480);
  textFont (fuente2);
  fill (255);
  text ("Conduce a los visitantes a través de un recorrido por el bosque", 0, y2);
  y2=y2-velocidad;
  if (y2<100) {
    y2=90;}
}


//pantalla 4
if ((contador>1500) && (contador< 2000)) {
  image (foto4, 0, 0, 640, 480);
  textFont (fuente2);
  text ("Se pueden observar las especies nativas de Singapur", 0, y);
  y=y+velocidad;
  if (y>400){
   y=410; }
  }

if (contador>2000) {
  y=50.0;
  x=640.0;
  y2=480;
  background (255);
  fill (0, 0, 255);
  rect (250, 240, 200, 40);
  fill (255);
  textFont (fuente);
  text ("reiniciar", 290, 270);
  if ((mouseX > 250) && (mouseX<450)){
    if ((mouseY >240) && (mouseY <280)){
     if (mousePressed==true) {
       contador=0;}
    }  
  }
}
}
