import { router } from '@kit.ArkUI';

@Entry
@Component
struct LoginPage {
  @State username: string = '';
  @State password: string = '';

  handleLogin() {
    console.log('登录逻辑', this.username, this.password);
  }

  build() {
    Column() {
      // 顶部导航栏
      Row() {
        // 返回箭头
        Image($r('app.media.arrow1'))   // 放一张 24×24 的返回矢量图
          .width(24)
          .height(24)
          .fillColor('#666')
          .onClick(() => router.back());

        // 标题
        Text('用户登录')
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .layoutWeight(1)
          .textAlign(TextAlign.Center);

        // 占位，让标题居中
        Blank().width(24);
      }
      .width('100%')
      .height(56)
      .padding({ left: 16, right: 16 })
      .alignItems(VerticalAlign.Center);

      // 表单区域
      Column({ space: 20 }) {
        TextInput({ placeholder: '请输入用户名' })
          .onChange(v => this.username = v);

        TextInput({ placeholder: '请输入密码' })
          .type(InputType.Password)
          .onChange(v => this.password = v);

        Button('登录')
          .width('100%')
          .onClick(() => this.handleLogin());
      }
      .width('100%')
      .layoutWeight(1)
      .padding(20)
      .justifyContent(FlexAlign.Center);
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFF');
  }
}