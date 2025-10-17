import router from '@ohos.router';

@Entry
@Component
struct FiberChannelPage {
  build() {
    Column() {
      Row() {
        Button() { Text('←').fontSize(20).fontColor($r('app.color.crystal_primary')) }
        .backgroundColor(Color.Transparent)
        .onClick(() => router.back())

        Text('纤程与Channel通信')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.crystal_text_primary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Text('📡').fontSize(18)
      }
      .width('100%')
      .height(56)
      .padding({ left: '16vp', right: '16vp' })
      .backgroundColor($r('app.color.crystal_surface'))
      .border({ width: { bottom: 1 }, color: $r('app.color.crystal_border') })

      Column() {
        Text('演示 Crystal 的轻量并发模型与消息传递机制。')
          .fontSize(14)
          .fontColor($r('app.color.crystal_text_secondary'))
          .textAlign(TextAlign.Center)
          .lineHeight(20)
      }
      .width('100%')
      .padding(24)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.crystal_background'))
  }
}