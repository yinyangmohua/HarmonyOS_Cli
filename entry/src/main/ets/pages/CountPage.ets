import { router } from '@kit.ArkUI';

@Entry
@Component
struct CountPage {
  @State count: number = 0;

  build() {
    Stack() {
      /* 1. 背景与卡片（原内容不动） */
      Column() {
        Column({ space: 40 }) {
          Text(`${this.count}`)
            .fontSize(80)
            .fontWeight(FontWeight.Bold)
            .linearGradient({
              angle: 90,
              colors: [['#FF4385F5', 0], ['#FF42A5F8', 1]]
            });

          Text('点击右下角按钮增加')
            .fontSize(14)
            .fontColor('#999');
        }
        .width(280)
        .height(280)
        .backgroundColor('#FFF')
        .borderRadius(24)
        .shadow({ radius: 20, color: '#10000000' })
        .justifyContent(FlexAlign.Center);
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center)
      .backgroundColor('#F8F8F8');

      /* 2. 顶部返回箭头 */
      Text('‹')
        .fontSize(28)
        .fontColor('#666')
        .position({ x: 24, y: 48 })  // 状态栏下方 12 dp
        .onClick(() => router.back());

      /* 3. 悬浮按钮（原样保留） */
      Button()
        .type(ButtonType.Circle)
        .width(64)
        .height(64)
        .backgroundColor('#FF4385F5')
        .shadow({ radius: 8, color: '#30000000' })
        .onClick(() => this.count++)
        .position({ x: '100%', y: '100%' })
        .translate({ x: -92, y: -92 });

      Text('+')
        .fontSize(32)
        .fontColor('#FFF')
        .position({ x: '100%', y: '100%' })
        .translate({ x: -69, y: -77 })
        .hitTestBehavior(HitTestMode.None);
    }
    .width('100%')
    .height('100%');
  }
}