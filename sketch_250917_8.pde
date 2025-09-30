Ball ball;

void setup(){
  size(400,300);
  //Ball クラスのインスタンス作成
  ball = new Ball(100,140,3);
}

void draw(){
  background(255);
  ball.move();
  ball.display();
}

//Ballクラスを定義しよう
class Ball{
  float x,y;
  float speed;
  
  //コンストラクタ（初期値の設定）
  Ball(float x_,float y_,float speed_){
    x = x_;
    y = y_;
    speed = speed_;
  }
  
  //動きを制御するメソッド
  void move(){
    x = x + speed;
    if( x > width || x < 0 ){
      speed = -speed;
    }
  }
  
  //表示するメソッド
  void display(){
    //円を描画
    ellipse( x,y,30,30);
  }
}
