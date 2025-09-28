@Component
@Preview
export struct StackDemo {
  @Prop avatarUrl: string = 'https://ts1.tc.mm.bing.net/th/id/R-C.6f18e58bf3bacbcee226cb76dfc089a3?rik=61%2bMLnhOzFiZOg&riu=http%3a%2f%2fimages.shejidaren.com%2fwp-content%2fuploads%2f2014%2f07%2f085628m6c.jpg&ehk=v1vDvzVgPRc3irw6n%2bs5gF%2b5SEc1uCstErDhRaxqlgE%3d&risl=&pid=ImgRaw&r=0';
  @Prop username: string = '张三';
  @State hasNewMsg: boolean = true; // 是否有消息

  build() {
      Stack({ alignContent: Alignment.TopEnd }) {
        // 底层：头像
        Image(this.avatarUrl || $r('app.media.startIcon'))
          .width(60)
          .height(60)
          .borderRadius(30)
          .border({
            width: 2,
            color: Color.Red
          })


        // 消息徽章
        if (this.hasNewMsg) {
          Circle({ width: 18, height: 18}).fill(Color.Red).position({ x: 50, y: 0 })
          Text('8').fontSize(10).fontColor(Color.White).position({ x: 56, y: 3})
        }

        // 姓名
        Text(this.username)
          .fontSize(14)
          .fontColor(Color.Black)
          .position({ x: 8, y: 65 })
          .width(60)
          .textAlign(TextAlign.Center)
      }
      .width(70)
      .height(80)
    }
  }