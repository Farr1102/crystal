import router from '@ohos.router';

interface CategoryItem {
  name: string;
  icon: string;
  color: string;
}

interface GuideItem {
  title: string;
  subtitle: string;
  page: string;
}

@Entry
@Component
struct GuidePage {
  @State selectedCategory: number = 0;
  @State isLoading: boolean = false;

  private scroller: Scroller = new Scroller();

  private categories: CategoryItem[] = [
    { name: '基础语法', icon: '📝', color: '#6B46C1' },
    { name: '类型系统', icon: '🔢', color: '#3B82F6' },
    { name: '面向对象', icon: '🏗️', color: '#8B5CF6' },
    { name: '并发编程', icon: '⚡', color: '#10B981' },
    { name: '标准库', icon: '📚', color: '#F59E0B' }
  ];

  private guideItems: GuideItem[] = [
    { title: 'Crystal简介', subtitle: '了解Crystal语言的特点', page: 'pages/RubyVsCrystalPage' },
    { title: '变量与常量', subtitle: '声明和使用变量', page: 'pages/TypeInferencePage' },
    { title: '函数与方法', subtitle: '定义和调用函数', page: 'pages/MacroExpansionPage' },
    { title: '类与模块', subtitle: '面向对象编程', page: 'pages/PerformanceTestPage' },
    { title: '纤程与通道', subtitle: '并发编程模型', page: 'pages/FiberChannelPage' },
    { title: '宏系统', subtitle: '元编程能力', page: 'pages/MacroExpansionPage' }
  ];

  build() {
    Column() {
      // 顶部导航栏
      Row() {
        Button() {
          Text('←')
            .fontSize(20)
            .fontColor($r('app.color.crystal_primary'))
        }
        .backgroundColor(Color.Transparent)
        .onClick(() => {
          router.back();
        })

        Text('Crystal指南')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.crystal_text_primary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Button() {
          Text('🔍')
            .fontSize(18)
        }
        .backgroundColor(Color.Transparent)
      }
      .width('100%')
      .height(56)
      .padding({ left: '16vp', right: '16vp' })
      .backgroundColor($r('app.color.crystal_surface'))
      .border({
        width: { bottom: 1 },
        color: $r('app.color.crystal_border')
      })

      // 分类选择器
      Scroll(this.scroller) {
        Row() {
          ForEach(this.categories, (category: CategoryItem, index: number) => {
            Column() {
              Text(category.icon)
                .fontSize(24)
                .margin({ bottom: 4 })

              Text(category.name)
                .fontSize(12)
                .fontColor(this.selectedCategory === index ? 
                  category.color : 
                  $r('app.color.crystal_text_secondary'))
                .fontWeight(this.selectedCategory === index ? 
                  FontWeight.Bold : 
                  FontWeight.Normal)
            }
      .padding({ left: '16vp', right: '16vp', top: '12vp', bottom: '12vp' })
            .backgroundColor(this.selectedCategory === index ? 
              `${category.color}20` : 
              Color.Transparent)
            .borderRadius(12)
            .onClick(() => {
              this.selectedCategory = index;
            })
            .animation({
              duration: 200,
              curve: Curve.EaseInOut
            })
          })
        }
      .padding({ left: '16vp', right: '16vp', top: '12vp', bottom: '12vp' })
      }
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)

      // 内容区域
      List() {
        ForEach(this.guideItems, (item: GuideItem, index: number) => {
          ListItem() {
            Row() {
              Column() {
                Text(item.title)
                  .fontSize(16)
                  .fontWeight(FontWeight.Medium)
                  .fontColor($r('app.color.crystal_text_primary'))
                  .margin({ bottom: 4 })

                Text(item.subtitle)
                  .fontSize(14)
                  .fontColor($r('app.color.crystal_text_secondary'))
                  .opacity(0.8)
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Text('→')
                .fontSize(16)
                .fontColor($r('app.color.crystal_primary'))
            }
            .width('100%')
            .padding(16)
            .backgroundColor($r('app.color.crystal_surface'))
            .borderRadius(12)
            .shadow({
              radius: 2,
              color: '#00000008',
              offsetX: 0,
              offsetY: 1
            })
            .onClick(() => {
              this.isLoading = true;
              setTimeout(() => {
                router.pushUrl({ url: item.page });
                this.isLoading = false;
              }, 100);
            })
          }
      .margin({ left: '16vp', right: '16vp', top: '6vp', bottom: '6vp' })
        })

        // 特色功能卡片
        ListItem() {
          Column() {
            Text('🎯')
              .fontSize(32)
              .margin({ bottom: 8 })

            Text('Ruby开发者专属路径')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.crystal_primary'))
              .margin({ bottom: 4 })

            Text('为Ruby开发者量身定制的学习路径，快速上手Crystal')
              .fontSize(14)
              .fontColor($r('app.color.crystal_text_secondary'))
              .textAlign(TextAlign.Center)
              .margin({ bottom: 16 })

            Button('开始学习')
              .backgroundColor($r('app.color.crystal_primary'))
              .fontColor(Color.White)
              .borderRadius(8)
              .onClick(() => {
                router.pushUrl({ url: 'pages/RubyVsCrystalPage' });
              })
          }
          .width('100%')
          .padding(24)
          .backgroundColor($r('app.color.crystal_accent') + '10')
          .borderRadius(16)
          .border({
            width: 1,
            color: $r('app.color.crystal_accent') + '30'
          })
        }
      .margin({ left: '16vp', right: '16vp', top: '12vp', bottom: '12vp' })
      }
      .layoutWeight(1)
      .scrollBar(BarState.Auto)

      // 加载指示器
      if (this.isLoading) {
        Row() {
          LoadingProgress()
            .width(24)
            .height(24)
            .color($r('app.color.crystal_primary'))
        }
        .width('100%')
        .height(60)
        .justifyContent(FlexAlign.Center)
        .backgroundColor($r('app.color.crystal_surface') + 'CC')
        .position({ x: 0, y: 0 })
        .zIndex(999)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.crystal_background'))
  }
}