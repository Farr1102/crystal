import router from '@ohos.router';

interface AnalysisStep {
  variable: string;
  value: string;
  type: string;
  step: string;
}

interface CodeExample {
  title: string;
  code: string;
}

@Entry
@Component
struct TypeInferencePage {
  @State inputCode: string = 'x = 42\ny = "hello"\nz = [1, 2, 3]';
  @State isAnalyzing: boolean = false;
  @State analysisStep: number = 0;
  @State showResult: boolean = false;

  private analysisSteps: AnalysisStep[] = [
    { variable: 'x', value: '42', type: 'Int32', step: '字面量推理' },
    { variable: 'y', value: '"hello"', type: 'String', step: '字符串推理' },
    { variable: 'z', value: '[1, 2, 3]', type: 'Array(Int32)', step: '数组元素推理' }
  ];

  private codeExamples: CodeExample[] = [
    {
      title: '基础类型推理',
      code: 'x = 42\ny = "hello"\nz = [1, 2, 3]'
    },
    {
      title: '函数返回类型',
      code: 'def add(a, b)\n  a + b\nend\n\nresult = add(1, 2)'
    },
    {
      title: '复杂数据结构',
      code: 'hash = {"name" => "Crystal", "version" => 1.0}\nuser = {name: "Alice", age: 30}'
    },
    {
      title: '泛型推理',
      code: 'class Box(T)\n  def initialize(@value : T)\n  end\nend\n\nbox = Box.new(42)'
    }
  ];

  private infoPoints: string[] = [
    '• 基于Hindley-Milner类型系统',
    '• 支持泛型和多态',
    '• 编译时完成所有类型检查',
    '• 零运行时类型开销'
  ];

  private startAnalysis() {
    this.isAnalyzing = true;
    this.analysisStep = 0;
    this.showResult = false;

    const timer = setInterval(() => {
      this.analysisStep++;
      if (this.analysisStep >= this.analysisSteps.length) {
        clearInterval(timer);
        this.showResult = true;
        this.isAnalyzing = false;
      }
    }, 1000);
  }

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

        Text('类型推理引擎')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.crystal_text_primary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Button() {
          Text('🧠')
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

      Scroll() {
        Column() {
          // 介绍区域
          Column() {
            Text('🔍')
              .fontSize(48)
              .margin({ bottom: 12 })

            Text('Crystal类型推理可视化')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.crystal_text_primary'))
              .margin({ bottom: 8 })

            Text('观察Crystal编译器如何智能推导变量类型')
              .fontSize(14)
              .fontColor($r('app.color.crystal_text_secondary'))
              .textAlign(TextAlign.Center)
              .lineHeight('20vp')
          }
          .width('100%')
          .padding('24vp')
          .backgroundColor($r('app.color.crystal_primary') + '08')
          .borderRadius(16)
          .margin({ left: '16vp', right: '16vp', bottom: '16vp' })

          // 代码示例选择器
          Text('选择示例代码')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.crystal_text_primary'))
            .margin({ left: '16vp', right: '16vp', bottom: '12vp' })

          Grid() {
            ForEach(this.codeExamples, (example: CodeExample, index: number) => {
              GridItem() {
                Column() {
                  Text(example.title)
                    .fontSize(14)
                    .fontWeight(FontWeight.Medium)
                    .fontColor($r('app.color.crystal_text_primary'))
                    .margin({ bottom: 8 })

                  Text(example.code.split('\n')[0] + '...')
                    .fontSize(12)
                    .fontColor($r('app.color.crystal_text_secondary'))
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                }
                .width('100%')
                .padding('12vp')
                .backgroundColor($r('app.color.crystal_surface'))
                .borderRadius(12)
                .border({
                  width: 1,
                  color: $r('app.color.crystal_border')
                })
                .onClick(() => {
                  this.inputCode = example.code;
                  this.showResult = false;
                  this.analysisStep = 0;
                })
              }
            })
          }
          .columnsTemplate('1fr 1fr')
          .rowsGap('8vp')
          .columnsGap('8vp')
          .margin({ left: '16vp', right: '16vp', bottom: '16vp' })

          // 代码输入区域
          Column() {
            Text('输入Crystal代码')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.crystal_text_primary'))
              .margin({ bottom: 12 })
              .alignSelf(ItemAlign.Start)

            TextArea({ text: this.inputCode })
              .width('100%')
              .height('120vp')
              .backgroundColor($r('app.color.crystal_surface'))
              .borderRadius(12)
              .padding('12vp')
              .fontFamily('monospace')
              .fontSize(14)
              .onChange((value: string) => {
                this.inputCode = value;
                this.showResult = false;
                this.analysisStep = 0;
              })

            Button(this.isAnalyzing ? '分析中...' : '开始类型推理')
              .width('100%')
              .backgroundColor(this.isAnalyzing ? 
                $r('app.color.crystal_text_secondary') : 
                $r('app.color.crystal_primary'))
              .fontColor(Color.White)
              .borderRadius(12)
              .margin({ top: 12 })
              .enabled(!this.isAnalyzing)
              .onClick(() => {
                this.startAnalysis();
              })
          }
          .width('100%')
          .padding('16vp')
          .backgroundColor($r('app.color.crystal_surface'))
          .borderRadius(16)
          .margin({ left: '16vp', right: '16vp', bottom: '16vp' })

          // 分析过程可视化
          if (this.isAnalyzing || this.showResult) {
            Column() {
              Text('类型推理过程')
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.crystal_text_primary'))
                .margin({ bottom: 16 })
                .alignSelf(ItemAlign.Start)

              ForEach(this.analysisSteps, (step: AnalysisStep, index: number) => {
                Row() {
                  // 步骤指示器
                  Circle({ width: 24, height: 24 })
                    .fill(index < this.analysisStep ? 
                      $r('app.color.crystal_success') : 
                      index === this.analysisStep ? 
                        $r('app.color.crystal_primary') : 
                        $r('app.color.crystal_border'))
                    .animation({
                      duration: 300,
                      curve: Curve.EaseInOut
                    })

                  // 连接线
                  if (index < this.analysisSteps.length - 1) {
                    Line()
                      .width(2)
                      .height(40)
                      .stroke(index < this.analysisStep ? 
                        $r('app.color.crystal_success') : 
                        $r('app.color.crystal_border'))
                      .margin({ left: 11 })
                      .animation({
                        duration: 300,
                        curve: Curve.EaseInOut
                      })
                  }

                  // 步骤内容
                  Column() {
                    Row() {
                      Text(`${step.variable} = ${step.value}`)
                        .fontSize(14)
                        .fontFamily('monospace')
                        .fontColor($r('app.color.crystal_text_primary'))
                        .backgroundColor($r('app.color.crystal_surface'))
                        .padding({ left: '8vp', right: '8vp', top: '4vp', bottom: '4vp' })
                        .borderRadius(6)

                      Text('→')
                        .fontSize(16)
                        .fontColor($r('app.color.crystal_text_secondary'))
                        .margin({ left: '8vp', right: '8vp' })

                      Text(step.type)
                        .fontSize(14)
                        .fontWeight(FontWeight.Bold)
                        .fontColor($r('app.color.crystal_primary'))
                        .backgroundColor($r('app.color.crystal_primary') + '20')
                        .padding({ left: '8vp', right: '8vp', top: '4vp', bottom: '4vp' })
                        .borderRadius(6)
                    }
                    .margin({ bottom: 4 })

                    Text(step.step)
                      .fontSize(12)
                      .fontColor($r('app.color.crystal_text_secondary'))
                      .alignSelf(ItemAlign.Start)
                  }
                  .layoutWeight(1)
                  .margin({ left: 16 })
                  .alignItems(HorizontalAlign.Start)
                }
                .width('100%')
                .alignItems(VerticalAlign.Top)
                .margin({ bottom: index < this.analysisSteps.length - 1 ? 0 : 16 })
                .opacity(index <= this.analysisStep ? 1 : 0.3)
                .animation({
                  duration: 300,
                  curve: Curve.EaseInOut
                })
              })

              // 分析结果
              if (this.showResult) {
                Column() {
                  Text('✅ 类型推理完成')
                    .fontSize(16)
                    .fontWeight(FontWeight.Bold)
                    .fontColor($r('app.color.crystal_success'))
                    .margin({ bottom: 12 })

                  Text('Crystal编译器成功推导出所有变量的类型，无需显式声明类型注解。')
                    .fontSize(14)
                    .fontColor($r('app.color.crystal_text_secondary'))
                    .lineHeight(20)
                    .textAlign(TextAlign.Center)
                }
                .width('100%')
                .padding(16)
                .backgroundColor($r('app.color.crystal_success') + '10')
                .borderRadius(12)
                .border({
                  width: 1,
                  color: $r('app.color.crystal_success') + '30'
                })
                .animation({
                  duration: 500,
                  curve: Curve.EaseInOut
                })
              }
            }
            .width('100%')
            .padding('16vp')
            .backgroundColor($r('app.color.crystal_surface'))
            .borderRadius(16)
            .margin({ left: '16vp', right: '16vp', bottom: '16vp' })
          }

          // 知识点说明
          Column() {
            Text('💡 类型推理原理')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.crystal_text_primary'))
              .margin({ bottom: 12 })

            Text('Crystal使用先进的类型推理算法：')
              .fontSize(14)
              .fontColor($r('app.color.crystal_text_secondary'))
              .margin({ bottom: 8 })

            Column() {
              Text('• 基于Hindley-Milner类型系统')
              Text('• 支持泛型和多态')
              Text('• 编译时完成所有类型检查')
              Text('• 零运行时类型开销')
            }
            .alignItems(HorizontalAlign.Start)
            .width('100%')

            ForEach(this.infoPoints, (point: string, index: number) => {
              Text(point)
                .fontSize(14)
                .fontColor($r('app.color.crystal_text_secondary'))
                .margin({ bottom: 4 })
                .alignSelf(ItemAlign.Start)
            })
          }
          .width('100%')
          .padding('16vp')
          .backgroundColor($r('app.color.crystal_warning') + '10')
          .borderRadius(16)
          .border({
            width: 1,
            color: $r('app.color.crystal_warning') + '30'
          })
          .margin({ left: '16vp', right: '16vp', bottom: '16vp' })
        }
      }
      .layoutWeight(1)
      .scrollBar(BarState.Auto)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.crystal_background'))
  }
}