// UserList.ets
import { router } from '@kit.ArkUI'
import { UserProfile } from './UserProfile'
import { UserInfo } from '../model/UserInfo'

@Component
export struct UserList {
  @State private userList: UserInfo[] = [
    { id: 1, name: '张三', age: 18, avatar: $r('app.media.startIcon'),
      content: '我是简介我是简介我是简介我是简介我是简介我是简介我是简介我是简介', active: true },
    { id: 2, name: '李四', age: 22, avatar: $r('app.media.startIcon'),
      content: '我是简介', active: true },
    { id: 3, name: '王五', age: 25, avatar: $r('app.media.startIcon'),
      content: '我是我是简介', active: false, email: 'wangwu@x.com' }
  ]

  build() {
    Column() {
      /* ========== 顶部导航栏 ========== */
      Row() {
        // 返回箭头
        Text('‹')
          .fontSize(28)
          .fontColor('#666')
          .onClick(() => router.back())

        // 标题
        Text('用户列表')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        // 占位，让标题居中
        Blank().width(28)
      }
      .width('100%')
      .height(56)
      .padding({ left: 16, right: 16 })
      .alignItems(VerticalAlign.Center)

      /* ========== 用户列表 ========== */
      List({ space: 12 }) {
        ForEach(this.userList, (item: UserInfo) => {
          ListItem() {
            UserProfile({ userInfo: item })
          }
        }, (item: UserInfo) => item.id.toString())
      }
      .width('100%')
      .layoutWeight(1)
      .padding({ left: 16, right: 16 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}