import router from '@ohos.router';

interface TabItem {
  name: string;
  icon: string;
  activeIcon: string;
  page: string;
}

@Entry
@Component
struct Index {
  @State currentTabIndex: number = 0;
  @State isAnimating: boolean = false;

  private tabItems: TabItem[] = [
    {
      name: '指南',
      icon: '📚',
      activeIcon: '📖',
      page: 'pages/GuidePage'
    },
    {
      name: '实验室',
      icon: '🧪',
      activeIcon: '⚗️',
      page: 'pages/LabPage'
    },
    {
      name: '并发',
      icon: '⚡',
      activeIcon: '🔥',
      page: 'pages/ConcurrentPage'
    },
    {
      name: '项目',
      icon: '🚀',
      activeIcon: '🎯',
      page: 'pages/ProjectPage'
    }
  ];

  private navigateToPage(index: number): void {
    if (this.currentTabIndex === index || this.isAnimating) return;
    
    this.isAnimating = true;
    this.currentTabIndex = index;
    
    // 添加微动效延迟
    setTimeout(() => {
      router.pushUrl({
        url: this.tabItems[index].page
      }).catch((err: Error) => {
        console.error('Navigation failed:', err);
      });
      this.isAnimating = false;
    }, 150);
  }

  build() {
    Column() {
      // 主内容区域
      Column() {
        // 欢迎区域
        Column() {
          Text('Crystal晶算智典')
            .fontSize(32)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.crystal_primary'))
            .margin({ bottom: 8 })
            .animation({
              duration: 800,
              curve: Curve.EaseInOut,
              iterations: 1
            })

          Text('像Ruby一样书写，像C一样运行')
            .fontSize(16)
            .fontColor($r('app.color.crystal_text_secondary'))
            .opacity(0.8)
            .margin({ bottom: 24 })

          // 水晶图标动画
          Text('💎')
            .fontSize(64)
            .animation({
              duration: 2000,
              curve: Curve.EaseInOut,
              iterations: -1,
              playMode: PlayMode.Alternate
            })
            .rotate({ angle: this.isAnimating ? 360 : 0 })
            .scale({ x: this.isAnimating ? 1.1 : 1, y: this.isAnimating ? 1.1 : 1 })
        }
        .padding({ top: '60vp', left: '24vp', right: '24vp' })
        .width('100%')

        // 功能卡片网格
        Grid() {
          GridItem() {
            this.FeatureCard('Ruby vs Crystal', '语法对比', '🔄', () => {
              router.pushUrl({ url: 'pages/RubyVsCrystalPage' });
            })
          }
          .columnStart(0).columnEnd(1)

          GridItem() {
            this.FeatureCard('类型推理', '可视化引擎', '🧠', () => {
              router.pushUrl({ url: 'pages/TypeInferencePage' });
            })
          }
          .columnStart(2).columnEnd(3)

          GridItem() {
            this.FeatureCard('宏展开', '元编程探索', '🔍', () => {
              router.pushUrl({ url: 'pages/MacroExpansionPage' });
            })
          }
          .columnStart(0).columnEnd(1)

          GridItem() {
            this.FeatureCard('性能测试', '基准对比', '📊', () => {
              router.pushUrl({ url: 'pages/PerformanceTestPage' });
            })
          }
          .columnStart(2).columnEnd(3)
        }
        .columnsTemplate('1fr 1fr 1fr 1fr')
        .rowsTemplate('1fr 1fr')
        .columnsGap(12)
        .rowsGap(12)
        .padding({ left: '24vp', right: '24vp', top: '32vp' })
        .height(200)

        // 用户协议链接
        Row() {
          Text('用户协议')
            .fontSize(14)
            .fontColor($r('app.color.crystal_secondary'))
          .decoration({ type: TextDecorationType.Underline })
            .onClick(() => {
              router.pushUrl({ url: 'pages/UserAgreementPage' });
            })
        }
        .justifyContent(FlexAlign.Center)
        .margin({ top: 32 })
      }
      .layoutWeight(1)

      // 底部导航栏
      Row() {
        ForEach(this.tabItems, (item: TabItem, index: number) => {
          Column() {
            Text(this.currentTabIndex === index ? item.activeIcon : item.icon)
              .fontSize(24)
              .animation({
                duration: 200,
                curve: Curve.EaseInOut
              })
              .scale({ 
                x: this.currentTabIndex === index ? 1.2 : 1, 
                y: this.currentTabIndex === index ? 1.2 : 1 
              })

            Text(item.name)
              .fontSize(12)
              .fontColor(this.currentTabIndex === index ? 
                $r('app.color.crystal_primary') : 
                $r('app.color.crystal_text_secondary'))
              .margin({ top: 4 })
              .animation({
                duration: 200,
                curve: Curve.EaseInOut
              })
          }
          .layoutWeight(1)
          .padding({ top: '8vp', bottom: '8vp' })
          .onClick(() => this.navigateToPage(index))
          .backgroundColor(this.currentTabIndex === index ? 
            $r('app.color.crystal_background') : 
            Color.Transparent)
          .borderRadius(8)
          .animation({
            duration: 200,
            curve: Curve.EaseInOut
          })
        })
      }
      .width('100%')
      .height('80vp')
      .backgroundColor($r('app.color.crystal_surface'))
      .border({
        width: { top: 1 },
        color: $r('app.color.crystal_border')
      })
      .padding({ left: '8vp', right: '8vp', top: '8vp' })
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.crystal_background'))
  }

  @Builder FeatureCard(title: string, subtitle: string, icon: string, onClick: () => void) {
    Column() {
      Text(icon)
        .fontSize(32)
        .margin({ bottom: 8 })

      Text(title)
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.crystal_text_primary'))
        .margin({ bottom: 4 })

      Text(subtitle)
        .fontSize(12)
        .fontColor($r('app.color.crystal_text_secondary'))
        .opacity(0.8)
    }
    .width('100%')
    .height(80)
    .backgroundColor($r('app.color.crystal_surface'))
    .borderRadius(12)
    .padding(12)
    .justifyContent(FlexAlign.Center)
    .shadow({
      radius: 4,
      color: '#00000010',
      offsetX: 0,
      offsetY: 2
    })
    .onClick(onClick)
    .animation({
      duration: 150,
      curve: Curve.EaseInOut
    })
    .scale({ x: 1, y: 1 })
    .onTouch((event: TouchEvent) => {
      if (event.type === TouchType.Down) {
        this.isAnimating = true;
      } else if (event.type === TouchType.Up) {
        this.isAnimating = false;
      }
    })
  }
}