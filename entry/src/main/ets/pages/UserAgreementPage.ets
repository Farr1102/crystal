import router from '@ohos.router';

@Entry
@Component
struct UserAgreementPage {
  @State currentTab: number = 0;
  @State isAccepted: boolean = false;
  @State scrollProgress: number = 0;

  private tabs: string[] = ['用户协议', '隐私政策'];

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

        Text('用户协议')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.crystal_text_primary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Button() {
          Text('📋')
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

      // 标签页切换
      Row() {
        ForEach(this.tabs, (tab: string, index: number) => {
          Text(tab)
            .fontSize(16)
            .fontColor(this.currentTab === index ? 
              $r('app.color.crystal_primary') : 
              $r('app.color.crystal_text_secondary'))
            .fontWeight(this.currentTab === index ? 
              FontWeight.Bold : 
              FontWeight.Normal)
      .padding({ left: '24vp', right: '24vp', top: '12vp', bottom: '12vp' })
            .border({
              width: { bottom: 2 },
              color: this.currentTab === index ? 
                $r('app.color.crystal_primary') : 
                Color.Transparent
            })
            .onClick(() => {
              this.currentTab = index;
            })
            .animation({
              duration: 200,
              curve: Curve.EaseInOut
            })
        })
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceAround)
      .backgroundColor($r('app.color.crystal_surface'))

      // 阅读进度指示器
      Progress({ value: this.scrollProgress, total: 100, type: ProgressType.Linear })
        .width('100%')
        .height(2)
        .color($r('app.color.crystal_primary'))
        .backgroundColor($r('app.color.crystal_border'))

      // 协议内容
      Scroll() {
        Column() {
          if (this.currentTab === 0) {
            this.buildUserAgreement()
          } else {
            this.buildPrivacyPolicy()
          }
        }
        .width('100%')
        .padding(16)
      }
      .layoutWeight(1)
      .scrollBar(BarState.Auto)
      .onScroll((xOffset: number, yOffset: number) => {
        // 计算滚动进度
        // 这里简化处理，实际应该根据内容高度计算
        this.scrollProgress = Math.min(100, Math.abs(yOffset) / 10);
      })

      // 底部操作区域
      Column() {
        Row() {
          Checkbox({ name: 'agreement', group: 'checkboxGroup' })
            .select(this.isAccepted)
            .selectedColor($r('app.color.crystal_primary'))
            .onChange((value: boolean) => {
              this.isAccepted = value;
            })

          Text('我已阅读并同意以上协议')
            .fontSize(14)
            .fontColor($r('app.color.crystal_text_primary'))
            .margin({ left: 8 })
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
        .margin({ bottom: 16 })

        Button('确认并继续')
          .width('80%')
          .backgroundColor(this.isAccepted ? 
            $r('app.color.crystal_primary') : 
            $r('app.color.crystal_text_secondary'))
          .fontColor(Color.White)
          .borderRadius(12)
          .enabled(this.isAccepted)
          .onClick(() => {
            if (this.isAccepted) {
              router.back();
            }
          })
      }
      .width('100%')
      .padding(16)
      .backgroundColor($r('app.color.crystal_surface'))
      .border({
        width: { top: 1 },
        color: $r('app.color.crystal_border')
      })
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.crystal_background'))
  }

  @Builder
  buildUserAgreement() {
    Column() {
      Text('Crystal晶算智典用户服务协议')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.crystal_text_primary'))
        .margin({ bottom: 16 })

      Text('欢迎使用Crystal晶算智典！')
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.crystal_text_primary'))
        .margin({ bottom: 12 })

      Text('本协议是您与Crystal晶算智典之间关于您使用本应用服务所订立的协议。请您仔细阅读本协议，特别是免除或者限制责任的条款。')
        .fontSize(14)
        .fontColor($r('app.color.crystal_text_secondary'))
        .lineHeight(20)
        .margin({ bottom: 16 })

      this.buildSection('1. 服务内容', 
        'Crystal晶算智典是一个专注于Crystal编程语言学习的交互式平台，提供语法指南、实验室功能、并发模型演示和实战项目等服务。')

      this.buildSection('2. 用户权利与义务', 
        '用户有权免费使用本应用提供的学习功能。用户应当遵守相关法律法规，不得利用本应用从事违法活动。')

      this.buildSection('3. 知识产权', 
        '本应用中的所有内容，包括但不限于文字、图片、代码示例等，均受知识产权法保护。未经授权，不得复制、传播或商业使用。')

      this.buildSection('4. 免责声明', 
        '本应用提供的代码示例和教程仅供学习参考，开发者不对因使用这些内容而产生的任何损失承担责任。')

      this.buildSection('5. 协议修改', 
        '我们保留随时修改本协议的权利。修改后的协议将在应用内公布，继续使用本应用即视为同意修改后的协议。')

      Text('最后更新时间：2024年1月')
        .fontSize(12)
        .fontColor($r('app.color.crystal_text_secondary'))
        .margin({ top: 24 })
    }
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  buildPrivacyPolicy() {
    Column() {
      Text('Crystal晶算智典隐私政策')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.crystal_text_primary'))
        .margin({ bottom: 16 })

      Text('我们非常重视您的隐私保护。')
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.crystal_text_primary'))
        .margin({ bottom: 12 })

      Text('本隐私政策说明了我们如何收集、使用、存储和保护您的个人信息。')
        .fontSize(14)
        .fontColor($r('app.color.crystal_text_secondary'))
        .lineHeight(20)
        .margin({ bottom: 16 })

      this.buildSection('1. 信息收集', 
        '我们可能收集您的设备信息、使用习惯等非个人敏感信息，用于改善应用体验。我们不会收集您的个人身份信息。')

      this.buildSection('2. 信息使用', 
        '收集的信息仅用于：\n• 提供和改善应用服务\n• 分析用户使用模式\n• 修复技术问题\n• 推送相关学习内容')

      this.buildSection('3. 信息保护', 
        '我们采用行业标准的安全措施保护您的信息，包括数据加密、访问控制等技术手段。')

      this.buildSection('4. 第三方服务', 
        '本应用可能使用第三方分析服务来改善用户体验。这些服务提供商有自己的隐私政策。')

      this.buildSection('5. 儿童隐私', 
        '我们不会故意收集13岁以下儿童的个人信息。如发现此类情况，我们将立即删除相关信息。')

      this.buildSection('6. 联系我们', 
        '如果您对本隐私政策有任何疑问，请通过应用内反馈功能联系我们。')

      Text('最后更新时间：2024年1月')
        .fontSize(12)
        .fontColor($r('app.color.crystal_text_secondary'))
        .margin({ top: 24 })
    }
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  buildSection(title: string, content: string) {
    Column() {
      Text(title)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.crystal_text_primary'))
        .margin({ bottom: 8 })
        .alignSelf(ItemAlign.Start)

      Text(content)
        .fontSize(14)
        .fontColor($r('app.color.crystal_text_secondary'))
        .lineHeight(20)
        .margin({ bottom: 16 })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
  }
}