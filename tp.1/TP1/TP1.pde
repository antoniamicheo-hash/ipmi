PImage miImagen;

void setup() {
  size(800, 400);
  miImagen = loadImage("mujer.jpg");
}

void draw() {
  background(200);

  // ===== FOTO (izquierda) =====
  image(miImagen, 0, 0, 400, 400);

  // ===== DIBUJO (derecha) =====
  pushMatrix();
  translate(400, 0);

  // Fondo
  noStroke();
  fill(100, 150, 180);
  rect(0, 0, 400, 400);

  // ===== CUERPO =====
  fill(235);
  ellipse(200, 320, 220, 120); // hombros
  rect(180, 230, 40, 80, 20);  // cuello

  // ===== PELO LIMPIO (SIN LÍNEAS) =====
  fill(230);
  ellipse(200, 150, 160, 180);

  // ===== CABEZA =====
  fill(245);
  ellipse(200, 160, 140, 170);

  // ===== SOMBRA SUAVE =====
  fill(230);
  ellipse(215, 180, 50, 90);

  // ===== OJOS =====
  fill(180);
  ellipse(175, 155, 20, 8);
  ellipse(225, 155, 20, 8);

  // ===== NARIZ =====
  stroke(200);
  strokeWeight(1);
  line(200, 160, 198, 185);

  // ===== BOCA =====
  noFill();
  stroke(190);
  arc(200, 205, 30, 15, 0, PI);

  popMatrix();
}
