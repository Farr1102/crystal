import router from '@ohos.router';

interface ProjectItem {
  title: string;
  subtitle: string;
  icon: string;
  category: string;
  difficulty: string;
  time: string;
  description: string;
  features: string[];
  color: string;
  progress: number;
  page: string;
}

@Entry
@Component
struct ProjectPage {
  @State selectedCategory: number = 0;
  @State searchText: string = '';
  @State isLoading: boolean = false;

  private scroller: Scroller = new Scroller();

  private categories: string[] = ['全部', 'Web框架', '命令行工具', '数据处理', '游戏开发', '系统编程'];

  private projects: ProjectItem[] = [
    {
      title: 'Ruby to Crystal 迁移助手',
      subtitle: '自动化代码转换工具',
      icon: '🔄',
      category: 'Web框架',
      difficulty: '中级',
      time: '30-45分钟',
      description: '帮助Ruby开发者快速将现有项目迁移到Crystal',
      features: ['语法转换', '依赖映射', '性能优化建议'],
      color: '#DC2626',
      progress: 0,
      page: 'pages/CodeMigrationPage'
    },
    {
      title: 'Crystal Web框架对比',
      subtitle: 'Kemal vs Lucky vs Amber',
      icon: '🌐',
      category: 'Web框架',
      difficulty: '初级',
      time: '20-30分钟',
      description: '深入了解Crystal主流Web框架的特点和使用场景',
      features: ['框架对比', '性能测试', '最佳实践'],
      color: '#2563EB',
      progress: 0,
      page: 'pages/WebFrameworkPage'
    },
    {
      title: 'CLI工具开发实战',
      subtitle: '构建高性能命令行应用',
      icon: '⚡',
      category: '命令行工具',
      difficulty: '中级',
      time: '25-35分钟',
      description: '学习使用Crystal开发快速、可靠的命令行工具',
      features: ['参数解析', '文件处理', '并发执行'],
      color: '#059669',
      progress: 0,
      page: 'pages/CLIProjectPage'
    },
    {
      title: '数据科学工具包',
      subtitle: 'Crystal在数据处理中的应用',
      icon: '📊',
      category: '数据处理',
      difficulty: '高级',
      time: '40-60分钟',
      description: '探索Crystal在数据分析和科学计算领域的潜力',
      features: ['数据解析', '统计分析', '可视化'],
      color: '#7C3AED',
      progress: 0,
      page: 'pages/DataSciencePage'
    },
    {
      title: '游戏引擎原型',
      subtitle: '2D游戏开发基础',
      icon: '🎮',
      category: '游戏开发',
      difficulty: '高级',
      time: '60-90分钟',
      description: '使用Crystal构建简单的2D游戏引擎',
      features: ['图形渲染', '物理引擎', '事件系统'],
      color: '#EA580C',
      progress: 0,
      page: 'pages/GameEnginePage'
    },
    {
      title: '系统监控工具',
      subtitle: '实时性能监控',
      icon: '📈',
      category: '系统编程',
      difficulty: '中级',
      time: '35-50分钟',
      description: '开发系统资源监控和性能分析工具',
      features: ['资源监控', '性能分析', '告警系统'],
      color: '#0891B2',
      progress: 0,
      page: 'pages/SystemMonitorPage'
    }
  ];

  private getFilteredProjects(): ProjectItem[] {
    let filtered: ProjectItem[] = this.projects;
    
    if (this.selectedCategory > 0) {
      const categoryName = this.categories[this.selectedCategory];
      filtered = filtered.filter((project: ProjectItem) => project.category === categoryName);
    }
    
    if (this.searchText.length > 0) {
      filtered = filtered.filter((project: ProjectItem) => 
        project.title.toLowerCase().includes(this.searchText.toLowerCase()) ||
        project.description.toLowerCase().includes(this.searchText.toLowerCase())
      );
    }
    
    return filtered;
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

        Text('实战项目工坊')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.crystal_text_primary'))
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Button() {
          Text('🔧')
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

      // 搜索栏
      Row() {
        TextInput({ placeholder: '搜索项目...' })
          .layoutWeight(1)
          .backgroundColor($r('app.color.crystal_surface'))
          .borderRadius(12)
      .padding({ left: '16vp', right: '16vp', top: '12vp', bottom: '12vp' })
          .onChange((value: string) => {
            this.searchText = value;
          })

        Button() {
          Text('🔍')
            .fontSize(16)
        }
        .backgroundColor($r('app.color.crystal_primary'))
        .borderRadius(12)
        .margin({ left: 8 })
        .width(48)
        .height(48)
      }
      .width('100%')
      .padding(16)

      // 分类选择器
      Scroll(this.scroller) {
        Row() {
          ForEach(this.categories, (category: string, index: number) => {
            Text(category)
              .fontSize(14)
              .fontColor(this.selectedCategory === index ? 
                Color.White : 
                $r('app.color.crystal_text_primary'))
              .backgroundColor(this.selectedCategory === index ? 
                $r('app.color.crystal_primary') : 
                $r('app.color.crystal_surface'))
      .padding({ left: '16vp', right: '16vp', top: '8vp', bottom: '8vp' })
              .borderRadius(20)
              .margin({ right: 8 })
              .onClick(() => {
                this.selectedCategory = index;
              })
              .animation({
                duration: 200,
                curve: Curve.EaseInOut
              })
          })
        }
      }
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)
      .width('100%')
      .padding({ left: '16vp', right: '16vp', bottom: '16vp' })

      // 项目列表
      List() {
        ForEach(this.getFilteredProjects(), (project: ProjectItem, index: number) => {
          ListItem() {
            Column() {
              // 项目头部
              Row() {
                Text(project.icon)
                  .fontSize(32)
                  .margin({ right: 16 })

                Column() {
                  Text(project.title)
                    .fontSize(18)
                    .fontWeight(FontWeight.Bold)
                    .fontColor($r('app.color.crystal_text_primary'))
                    .margin({ bottom: 4 })

                  Text(project.subtitle)
                    .fontSize(14)
                    .fontColor($r('app.color.crystal_text_secondary'))
                    .margin({ bottom: 8 })

                  Row() {
                    Text(`🎯 ${project.difficulty}`)
                      .fontSize(12)
                      .fontColor($r('app.color.crystal_text_secondary'))
                      .margin({ right: 16 })

                    Text(`⏱️ ${project.time}`)
                      .fontSize(12)
                      .fontColor($r('app.color.crystal_text_secondary'))
                  }
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)

                Column() {
                  Text('开始')
                    .fontSize(14)
                    .fontColor(Color.White)
                    .backgroundColor(project.color)
      .padding({ left: '16vp', right: '16vp', top: '8vp', bottom: '8vp' })
                    .borderRadius(20)
                }
              }
              .width('100%')
              .padding(16)

              // 项目描述
              Text(project.description)
                .fontSize(14)
                .fontColor($r('app.color.crystal_text_secondary'))
                .lineHeight(20)
      .padding({ left: '16vp', right: '16vp', bottom: '12vp' })

              // 特性标签
              Row() {
                ForEach(project.features, (feature: string) => {
                  Text(feature)
                    .fontSize(12)
                    .fontColor(project.color)
                    .backgroundColor(project.color + '20')
      .padding({ left: '8vp', right: '8vp', top: '4vp', bottom: '4vp' })
                    .borderRadius(12)
                    .margin({ right: 8 })
                })
              }
              .width('100%')
      .padding({ left: '16vp', right: '16vp', bottom: '16vp' })

              // 进度条（如果有进度）
              if (project.progress > 0) {
                Column() {
                  Row() {
                    Text('学习进度')
                      .fontSize(12)
                      .fontColor($r('app.color.crystal_text_secondary'))
                      .layoutWeight(1)

                    Text(`${project.progress}%`)
                      .fontSize(12)
                      .fontColor(project.color)
                  }
                  .width('100%')
                  .margin({ bottom: 8 })

                  Progress({ value: project.progress, total: 100, type: ProgressType.Linear })
                    .width('100%')
                    .color(project.color)
                    .backgroundColor($r('app.color.crystal_border'))
                }
                .width('100%')
      .padding({ left: '16vp', right: '16vp', bottom: '16vp' })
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
            .onClick(() => {
              this.isLoading = true;
              setTimeout(() => {
                router.pushUrl({ url: project.page });
                this.isLoading = false;
              }, 300);
            })
          }
          .margin({ left: '16vp', right: '16vp', top: '8vp', bottom: '8vp' })
        })

        // 空状态
        if (this.getFilteredProjects().length === 0) {
          ListItem() {
            Column() {
              Text('🔍')
                .fontSize(48)
                .margin({ bottom: 16 })

              Text('没有找到匹配的项目')
                .fontSize(16)
                .fontColor($r('app.color.crystal_text_primary'))
                .margin({ bottom: 8 })

              Text('尝试调整搜索条件或选择其他分类')
                .fontSize(14)
                .fontColor($r('app.color.crystal_text_secondary'))
                .textAlign(TextAlign.Center)
            }
            .width('100%')
            .padding(48)
          }
        }

        // 底部提示
        ListItem() {
          Column() {
            Text('💡')
              .fontSize(24)
              .margin({ bottom: 8 })

            Text('提示')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.crystal_text_primary'))
              .margin({ bottom: 4 })

            Text('每个项目都包含完整的代码示例和详细说明，建议按难度循序渐进学习')
              .fontSize(14)
              .fontColor($r('app.color.crystal_text_secondary'))
              .textAlign(TextAlign.Center)
              .lineHeight(20)
          }
          .width('100%')
          .padding(24)
          .backgroundColor($r('app.color.crystal_primary') + '10')
          .borderRadius(16)
          .border({
            width: 1,
            color: $r('app.color.crystal_primary') + '30'
          })
        }
        .margin({ left: '16vp', right: '16vp', top: '16vp', bottom: '16vp' })
      }
      .layoutWeight(1)
      .scrollBar(BarState.Auto)

      // 加载指示器
      if (this.isLoading) {
        LoadingProgress()
          .width(32)
          .height(32)
          .color($r('app.color.crystal_primary'))
          .position({ x: '50%', y: '50%' })
          .markAnchor({ x: '50%', y: '50%' })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.crystal_background'))
  }
}