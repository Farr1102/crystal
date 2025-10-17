import router from '@ohos.router';

interface ExperimentItem {
  title: string;
  subtitle: string;
  icon: string;
  color: string;
  description: string;
  page: string;
  difficulty: string;
  time: string;
}

@Entry
@Component
struct LabPage {
  @State activeExperiment: number = -1;
  @State isAnimating: boolean = false;

  private experiments: ExperimentItem[] = [
    {
      title: '类型推理引擎',
      subtitle: '可视化类型推导过程',
      icon: '🧠',
      color: '#6B46C1',
      description: '输入Crystal代码，观察编译器如何推导变量类型',
      page: 'pages/TypeInferencePage',
      difficulty: '中级',
      time: '10-15分钟'
    },
    {
      title: '宏展开实验室',
      subtitle: '探索元编程的奥秘',
      icon: '🔍',
      color: '#3B82F6',
      description: '深入了解Crystal宏系统的工作原理',
      page: 'pages/MacroExpansionPage',
      difficulty: '高级',
      time: '15-20分钟'
    },
    {
      title: 'C绑定模拟器',
      subtitle: 'FFI无缝调用演示',
      icon: '🔗',
      color: '#8B5CF6',
      description: '体验Crystal与C语言的零成本互操作',
      page: 'pages/PerformanceTestPage',
      difficulty: '中级',
      time: '8-12分钟'
    },
    {
      title: '性能基准测试',
      subtitle: '对比不同语言性能',
      icon: '📊',
      color: '#10B981',
      description: '直观感受Crystal的性能优势',
      page: 'pages/PerformanceTestPage',
      difficulty: '初级',
      time: '5-8分钟'
    }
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

        Text('Crystal实验室')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.crystal_text_primary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Button() {
          Text('⚗️')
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

      // 欢迎区域
      Column() {
        Text('🧪')
          .fontSize(48)
          .margin({ bottom: 12 })
          .animation({
            duration: 2000,
            curve: Curve.EaseInOut,
            iterations: -1,
            playMode: PlayMode.Alternate
          })
          .rotate({ angle: this.isAnimating ? 15 : -15 })

        Text('探索Crystal的核心特性')
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .fontColor($r('app.color.crystal_text_primary'))
          .margin({ bottom: 8 })

        Text('通过交互式实验深入理解Crystal的强大功能')
          .fontSize(14)
          .fontColor($r('app.color.crystal_text_secondary'))
          .textAlign(TextAlign.Center)
          .opacity(0.8)
      }
      .width('100%')
      .padding({ left: '24vp', right: '24vp', top: '32vp', bottom: '32vp' })
      .backgroundColor($r('app.color.crystal_primary') + '08')

      // 实验列表
      List() {
        ForEach(this.experiments, (experiment: ExperimentItem, index: number) => {
          ListItem() {
            Column() {
              // 实验卡片头部
              Row() {
                Text(experiment.icon)
                  .fontSize(32)
                  .margin({ right: 16 })

                Column() {
                  Text(experiment.title)
                    .fontSize(18)
                    .fontWeight(FontWeight.Bold)
                    .fontColor($r('app.color.crystal_text_primary'))
                    .margin({ bottom: 4 })

                  Text(experiment.subtitle)
                    .fontSize(14)
                    .fontColor($r('app.color.crystal_text_secondary'))
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)

                Text('▶')
                  .fontSize(20)
                  .fontColor(experiment.color)
                  .animation({
                    duration: 300,
                    curve: Curve.EaseInOut
                  })
                  .rotate({ angle: this.activeExperiment === index ? 90 : 0 })
              }
              .width('100%')
              .padding(16)
              .onClick(() => {
                if (this.activeExperiment === index) {
                  this.activeExperiment = -1;
                } else {
                  this.activeExperiment = index;
                }
              })

              // 展开的详细信息
              if (this.activeExperiment === index) {
                Column() {
                  Divider()
                    .color($r('app.color.crystal_border'))
      .margin({ top: '12vp', bottom: '12vp' })

                  Text(experiment.description)
                    .fontSize(14)
                    .fontColor($r('app.color.crystal_text_secondary'))
                    .margin({ bottom: 16 })
                    .lineHeight(20)

                  Row() {
                    Row() {
                      Text('🎯')
                        .fontSize(14)
                        .margin({ right: 4 })
                      Text(experiment.difficulty)
                        .fontSize(12)
                        .fontColor($r('app.color.crystal_text_secondary'))
                    }
                    .layoutWeight(1)

                    Row() {
                      Text('⏱️')
                        .fontSize(14)
                        .margin({ right: 4 })
                      Text(experiment.time)
                        .fontSize(12)
                        .fontColor($r('app.color.crystal_text_secondary'))
                    }
                    .layoutWeight(1)
                  }
                  .margin({ bottom: 16 })

                  Button('开始实验')
                    .width('100%')
                    .backgroundColor(experiment.color)
                    .fontColor(Color.White)
                    .borderRadius(8)
                    .onClick(() => {
                      this.isAnimating = true;
                      setTimeout(() => {
                        router.pushUrl({ url: experiment.page });
                        this.isAnimating = false;
                      }, 200);
                    })
                }
                .width('100%')
                .padding({ left: '16vp', right: '16vp', bottom: '16vp' })
                .animation({
                  duration: 300,
                  curve: Curve.EaseInOut
                })
              }
            }
            .width('100%')
            .backgroundColor($r('app.color.crystal_surface'))
            .borderRadius(16)
            .shadow({
              radius: 4,
              color: '#00000010',
              offsetX: 0,
              offsetY: 2
            })
            .border({
              width: 2,
              color: this.activeExperiment === index ? 
                experiment.color + '40' : 
                Color.Transparent
            })
            .animation({
              duration: 200,
              curve: Curve.EaseInOut
            })
          }
                .margin({ left: '16vp', right: '16vp', top: '8vp', bottom: '8vp' })
        })

        // 更多实验即将推出
        ListItem() {
          Column() {
            Text('🚧')
              .fontSize(32)
              .margin({ bottom: 8 })

            Text('更多实验即将推出')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.crystal_text_primary'))
              .margin({ bottom: 4 })

            Text('我们正在开发更多有趣的实验项目')
              .fontSize(14)
              .fontColor($r('app.color.crystal_text_secondary'))
              .textAlign(TextAlign.Center)
          }
          .width('100%')
          .padding(24)
          .backgroundColor($r('app.color.crystal_warning') + '10')
          .borderRadius(16)
          .border({
            width: 1,
            color: $r('app.color.crystal_warning') + '30',
            style: BorderStyle.Dashed
          })
        }
            .margin({ left: '16vp', right: '16vp', top: '12vp', bottom: '12vp' })
      }
      .layoutWeight(1)
      .scrollBar(BarState.Auto)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.crystal_background'))
  }
}