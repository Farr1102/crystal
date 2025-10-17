import router from '@ohos.router';

interface DemoItem {
  title: string;
  subtitle: string;
  icon: string;
  color: string;
  description: string;
}

@Entry
@Component
struct ConcurrentPage {
  @State selectedDemo: number = 0;
  @State isRunning: boolean = false;
  @State fiberCount: number = 0;
  @State messageCount: number = 0;
  @State animationProgress: number = 0;

  private demos: DemoItem[] = [
    {
      title: '纤程基础',
      subtitle: '轻量级并发单元',
      icon: '🧵',
      color: '#8B5CF6',
      description: '了解Crystal纤程的创建和调度机制'
    },
    {
      title: 'Channel通信',
      subtitle: '纤程间消息传递',
      icon: '📡',
      color: '#3B82F6',
      description: '探索纤程之间的安全通信方式'
    },
    {
      title: '并发模式',
      subtitle: '常见并发设计模式',
      icon: '🔄',
      color: '#10B981',
      description: '学习生产者-消费者等经典模式'
    },
    {
      title: '性能对比',
      subtitle: '与其他语言对比',
      icon: '⚡',
      color: '#F59E0B',
      description: '直观感受Crystal并发的性能优势'
    }
  ];

  private startAnimation() {
    this.isRunning = true;
    this.fiberCount = 0;
    this.messageCount = 0;
    this.animationProgress = 0;

    const timer = setInterval(() => {
      this.animationProgress += 10;
      this.fiberCount = Math.floor(this.animationProgress / 10);
      this.messageCount = Math.floor(this.animationProgress / 5);

      if (this.animationProgress >= 100) {
        clearInterval(timer);
        this.isRunning = false;
      }
    }, 100);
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

        Text('并发模型工坊')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.crystal_text_primary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Button() {
          Text('⚙️')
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

      // 演示选择器
      Row() {
        ForEach(this.demos, (demo: DemoItem, index: number) => {
          Column() {
            Text(demo.icon)
              .fontSize(24)
              .margin({ bottom: 4 })

            Text(demo.title)
              .fontSize(12)
              .fontColor(this.selectedDemo === index ? 
                demo.color : 
                $r('app.color.crystal_text_secondary'))
              .fontWeight(this.selectedDemo === index ? 
                FontWeight.Bold : 
                FontWeight.Normal)
          }
          .padding(12)
          .backgroundColor(this.selectedDemo === index ? 
            demo.color + '20' : 
            Color.Transparent)
          .borderRadius(12)
          .border({
            width: 2,
            color: this.selectedDemo === index ? 
              demo.color : 
              Color.Transparent
          })
          .onClick(() => {
            this.selectedDemo = index;
          })
          .animation({
            duration: 200,
            curve: Curve.EaseInOut
          })
        })
      }
      .width('100%')
      .padding(16)
      .justifyContent(FlexAlign.SpaceAround)

      // 可视化演示区域
      Column() {
        Text(this.demos[this.selectedDemo].title)
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.crystal_text_primary'))
          .margin({ bottom: 8 })

        Text(this.demos[this.selectedDemo].description)
          .fontSize(14)
          .fontColor($r('app.color.crystal_text_secondary'))
          .textAlign(TextAlign.Center)
          .margin({ bottom: 24 })

        // 动画演示区域
        Stack() {
          // 背景网格
          Column() {
            ForEach([1, 2, 3, 4, 5], (row: number) => {
              Row() {
                ForEach([1, 2, 3, 4, 5], (col: number) => {
                  Circle({ width: 8, height: 8 })
                    .fill($r('app.color.crystal_border'))
                    .opacity(0.3)
                })
              }
              .justifyContent(FlexAlign.SpaceAround)
              .width('100%')
            })
          }
          .justifyContent(FlexAlign.SpaceAround)
          .height('100%')

          // 纤程可视化
          if (this.selectedDemo === 0) {
            Column() {
              ForEach(this.range(this.fiberCount), (index: number) => {
                Row() {
                  Circle({ width: 20, height: 20 })
                    .fill(this.demos[0].color)
                    .animation({
                      duration: 500,
                      curve: Curve.EaseInOut,
                      delay: index * 100
                    })
                    .scale({ x: this.isRunning ? 1.2 : 1, y: this.isRunning ? 1.2 : 1 })

                  Text(`Fiber ${index + 1}`)
                    .fontSize(12)
                    .fontColor($r('app.color.crystal_text_primary'))
                    .margin({ left: 8 })
                }
                .margin({ top: '4vp', bottom: '4vp' })
              })
            }
            .alignItems(HorizontalAlign.Start)
          }

          // Channel通信可视化
          if (this.selectedDemo === 1) {
            Row() {
              // 发送方
              Column() {
                Circle({ width: 30, height: 30 })
                  .fill('#3B82F6')
                Text('发送方')
                  .fontSize(12)
                  .fontColor($r('app.color.crystal_text_primary'))
                  .margin({ top: 4 })
              }

              // 消息流
              Row() {
                ForEach(this.range(this.messageCount % 5), (index: number) => {
                  Circle({ width: 12, height: 12 })
                    .fill('#F59E0B')
                    .animation({
                      duration: 1000,
                      curve: Curve.Linear,
                      iterations: -1
                    })
                    .translate({ x: (index * 20) % 100 })
                })
              }
              .layoutWeight(1)
              .justifyContent(FlexAlign.Center)

              // 接收方
              Column() {
                Circle({ width: 30, height: 30 })
                  .fill('#10B981')
              Text('接收方')
                .fontSize(12)
                .fontColor($r('app.color.crystal_text_primary'))
                .margin({ top: 4 })
              }
            }
            .width('100%')
            .justifyContent(FlexAlign.SpaceBetween)
            .alignItems(VerticalAlign.Center)
          }
        }
        .width('100%')
        .height(200)
        .backgroundColor($r('app.color.crystal_surface'))
        .borderRadius(16)
        .padding(16)

        // 统计信息
        Row() {
          Column() {
            Text(this.fiberCount.toString())
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor(this.demos[this.selectedDemo].color)
            Text('活跃纤程')
              .fontSize(12)
              .fontColor($r('app.color.crystal_text_secondary'))
          }
          .layoutWeight(1)

          Column() {
            Text(this.messageCount.toString())
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor(this.demos[this.selectedDemo].color)
            Text('消息数量')
              .fontSize(12)
              .fontColor($r('app.color.crystal_text_secondary'))
          }
          .layoutWeight(1)

          Column() {
            Text(`${this.animationProgress}%`)
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor(this.demos[this.selectedDemo].color)
            Text('完成进度')
              .fontSize(12)
              .fontColor($r('app.color.crystal_text_secondary'))
          }
          .layoutWeight(1)
        }
        .width('100%')
        .padding(16)
        .margin({ top: 16 })

        // 控制按钮
        Button(this.isRunning ? '运行中...' : '开始演示')
          .width('80%')
          .backgroundColor(this.isRunning ? 
            $r('app.color.crystal_text_secondary') : 
            this.demos[this.selectedDemo].color)
          .fontColor(Color.White)
          .borderRadius(12)
          .enabled(!this.isRunning)
          .onClick(() => {
            this.startAnimation();
          })
          .margin({ top: 24 })
      }
      .layoutWeight(1)
      .padding(24)

      // 代码示例区域
      Column() {
        Text('代码示例')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.crystal_text_primary'))
          .margin({ bottom: 12 })

        Text(this.getCodeExample())
          .fontSize(12)
          .fontColor($r('app.color.crystal_text_secondary'))
          .backgroundColor($r('app.color.crystal_surface'))
          .padding(12)
          .borderRadius(8)
          .fontFamily('monospace')
      }
      .width('100%')
      .padding(16)
      .backgroundColor($r('app.color.crystal_background'))
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.crystal_background'))
  }

  private getCodeExample(): string {
    switch (this.selectedDemo) {
      case 0:
        return `# 创建纤程
spawn do
  puts "Hello from fiber!"
end

# 等待所有纤程完成
Fiber.yield`;
      case 1:
        return `# Channel通信
channel = Channel(String).new

spawn do
  channel.send("Hello")
end

message = channel.receive
puts message`;
      case 2:
        return `# 生产者-消费者模式
channel = Channel(Int32).new(10)

# 生产者
spawn do
  10.times { |i| channel.send(i) }
end

# 消费者
spawn do
  while value = channel.receive?
    puts "Received: #{value}"
  end
end`;
      case 3:
        return `# 性能测试
start_time = Time.monotonic

1000.times do
  spawn { heavy_computation() }
end

Fiber.yield
elapsed = Time.monotonic - start_time
puts "Completed in #{elapsed}ms"`;
      default:
        return '';
    }
  }

  private range(n: number): number[] {
    const arr: number[] = [];
    for (let i = 0; i < n; i++) {
      arr.push(i);
    }
    return arr;
  }
}