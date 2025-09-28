import { router } from '@kit.ArkUI';

interface ListItem {
  icon: Resource;
  summary: string;
  targetPage: string;
}

@Entry
@Component
struct Index {
  @Prop title: string = '基础组件学习';
  @State listData: ListItem[] = [
    { icon: $r('app.media.icon_component'), summary: '登录界面示例', targetPage: 'LoginPage' },
    { icon: $r('app.media.icon_list'),      summary: '计数器示例', targetPage: 'CountPage' },
    { icon: $r('app.media.icon_form'),      summary: '用户卡片示例',   targetPage: 'ListPage' },
  ];

  build() {
    Column({ space: 16 }) {
      Text(this.title)
        .fontSize(26)
        .fontWeight(FontWeight.Medium)
        .fontColor('#222')
        .padding({ top: 24, bottom: 8 });

      Row()
        .width(40)
        .height(4)
        .borderRadius(2)
        .backgroundColor('#FF4385F5');

      Stack() {
        List({ space: 12 }) {
          ForEach(this.listData, (item: ListItem) => {
            ListItem() {
              Row() {
                // 左侧图标
                Stack() {
                  Image(item.icon)
                    .width(40).height(40)
                    .borderRadius(8)
                    .objectFit(ImageFit.Cover);
                }
                .width(48).height(48)
                .borderRadius(12)
                .backgroundColor('#F0F0F0')
                .alignContent(Alignment.Center);

                // 中间文字
                Text(item.summary)
                  .fontSize(17)
                  .fontColor('#333')
                  .layoutWeight(1)
                  .padding({ left: 16 });

                // 右侧箭头
                Image($r('app.media.arrow')) // 放一张 > 矢量图
                  .width(20).height(20)
                  .fillColor('#999');
              }
              .width('100%')
              .padding({ left: 20, right: 20, top: 14, bottom: 14 })
              .backgroundColor('#FFF')
              .borderRadius(16)
              .shadow({ radius: 10, color: '#10000000', offsetY: 2 });
            }
            .onClick(() => {
              router.pushUrl({ url: `pages/${item.targetPage}` })
                .catch((err: Error) => console.error(`跳转失败: ${err.message}`));
            });
          });
        }
        .width('100%')
        .layoutWeight(1)
        .padding({ left: 20, right: 20 })
        .backgroundColor('#F8F8F8')
        .borderRadius(24)
        .clip(true)
        .edgeEffect(EdgeEffect.Spring);
      }
      .layoutWeight(1).width('100%');
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFF');
  }
}