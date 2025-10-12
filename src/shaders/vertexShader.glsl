void main() {
  vec4 modelPosition = modelMatrix * vec4(position, 1.0);
  // z軸：手前に移動させる。
  // modelPosition.xは正面表示時のモデルの幅？
  // これに10をかけてsinにかけることで、周波数をあげることができる（一定時間内に波を増やせられる）
  // この値に0.1をかけることで、振幅を小さくする。（波の幅を小さくして波っぽくする）
  modelPosition.z += sin(modelPosition.x * 10.0) * 0.1;

  vec4 viewPosition = viewMatrix * modelPosition;
  vec4 projectionMatrix = projectionMatrix * viewPosition;
  gl_Position = projectionMatrix;
  // gl_Position = projectionMatrix * viewMatrix * modelMatrix * vec4(position, 1.0);
}
