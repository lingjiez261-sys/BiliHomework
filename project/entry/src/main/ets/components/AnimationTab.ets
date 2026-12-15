import { Colors } from '../common/Constants'; // 复用主题配色。
import { AnimationBanner, AnimationRank } from '../model/Models'; // 复用统一模型。
import { MockData } from '../mock/MockData'; // 读取本地动画数据。

@Component // 首页动画分类。
export struct AnimationTab { // 定义 ArkUI 组件。
  @State bannerIndex: number = 0; // 轮播当前页。
  @State chipIndex: number = 0; // 当前榜单类型。
  private chips: string[] = ['国创榜', '番剧榜', '资讯榜']; // 三个榜单选项。
  private dots: number[] = [0, 1, 2, 3, 4, 5]; // 按截图保留六个指示点。
  private starts: string[] = ['#1B4B4B', '#2E4F60', '#31504A']; // 国风封面起色。
  private ends: string[] = ['#0E2E2E', '#172D40', '#19332E']; // 国风封面终色。

  private toast(message: string): void { // 定义 toast 方法。
    this.getUIContext().getPromptAction().showToast({ message: message }); // 显示占位操作提示。
  } // 结束当前结构或调用。

  @Builder // 绘制一张榜单卡片。
  rankCard(item: AnimationRank) { // 完成当前数据处理或界面配置。
    Column({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
      Stack() { // 排名和更新状态叠在竖版封面。
        Column() {}.width('100%').height(200) // 构建对应的 ArkUI 界面组件。
          .linearGradient({ angle: 135, colors: [[this.starts[(item.rank - 1) % 3], 0], // 设置当前组件的显示或交互属性。
            [this.ends[(item.rank - 1) % 3], 1]] }) // 绘制无图片的渐变封面。
        Text(item.rank.toString()).fontSize(28).fontWeight(FontWeight.Bold) // 显示对应的文字内容。
          .fontColor(Color.White).align(Alignment.TopStart).margin(10) // 左上角名次。
        Text(item.updateText).fontSize(11).fontColor(Color.White) // 显示对应的文字内容。
          .backgroundColor('#99000000').padding({ left: 5, right: 5 }) // 设置组件背景颜色。
          .borderRadius(4).align(Alignment.BottomEnd).margin(6) // 右下角更新进度。
      }.width('100%').height(200).borderRadius(6).clip(true) // 结束当前结构或调用。
      Text(item.title).fontSize(14).fontColor(Color.White).maxLines(2).width('100%') // 作品名称。
      Text(item.subTitle).fontSize(12).fontColor(Colors.MUTED).maxLines(1) // 显示对应的文字内容。
        .textOverflow({ overflow: TextOverflow.Ellipsis }).width('100%') // 作品副标题。
    }.width('100%').onClick(() => { this.toast('番剧详情开发中'); }) // 榜单卡点击提示。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Scroll() { // 构建对应的 ArkUI 界面组件。
      Column({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
        Stack({ alignContent: Alignment.BottomEnd }) { // 轮播和六点指示器叠放。
          Swiper() { // 构建对应的 ArkUI 界面组件。
            ForEach(MockData.animationBanners, (item: AnimationBanner) => { // 按数据逐项构建界面。
              Stack() { // 构建对应的 ArkUI 界面组件。
                Column() {}.width('100%').height('100%') // 构建对应的 ArkUI 界面组件。
                  .linearGradient({ angle: 135, colors: [[this.starts[item.gradientIndex], 0], // 设置当前组件的显示或交互属性。
                    [this.ends[item.gradientIndex], 1]] }) // 使用国风渐变。
                Column({ space: 7 }) { // 构建对应的 ArkUI 界面组件。
                  Row({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
                    Text(item.title).fontSize(item.id === 'animation-banner-1' ? 34 : 27) // 显示对应的文字内容。
                      .fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示作品名。
                    if (item.id === 'animation-banner-1') { // 根据当前条件选择处理分支。
                      Column({ space: 0 }) { // 构建对应的 ArkUI 界面组件。
                        Text('修').fontSize(12).fontColor(Color.White) // 显示对应的文字内容。
                        Text('仙').fontSize(12).fontColor(Color.White) // 显示对应的文字内容。
                        Text('传').fontSize(12).fontColor(Color.White) // 显示对应的文字内容。
                      }.padding(4).backgroundColor('#C83B3B').borderRadius(3) // 红色竖排印章。
                    } // 结束当前结构或调用。
                  } // 结束当前结构或调用。
                  Text(item.subTitle).fontSize(18).fontColor(Color.White) // 主题文案。
                  Text(item.episode).fontSize(12).fontColor('#DDFFFFFF') // 集数信息。
                }.alignItems(HorizontalAlign.Start).align(Alignment.Start).margin(20) // 结束当前结构或调用。
                Text('B 出品').width(54).height(54).borderRadius(27).fontSize(11) // 显示对应的文字内容。
                  .textAlign(TextAlign.Center).fontColor(Color.White) // 设置当前组件的显示或交互属性。
                  .backgroundColor('#5B7F94').align(Alignment.BottomEnd).margin(16) // 出品徽章。
              }.width('100%').height(210) // 结束当前结构或调用。
              .onClick(() => { this.toast('番剧详情开发中'); }) // 绑定用户点击后的操作。
            }, (item: AnimationBanner): string => item.id) // 结束当前结构或调用。
          }.autoPlay(true).interval(3000).loop(true).indicator(false) // 结束当前结构或调用。
          .onChange((index: number) => { this.bannerIndex = index; }) // 绑定输入或选中状态的变化。
          Row({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
            ForEach(this.dots, (dot: number) => { // 按数据逐项构建界面。
              Row().width(dot === this.bannerIndex + 2 ? 8 : 5).height(5).borderRadius(3) // 构建对应的 ArkUI 界面组件。
                .backgroundColor(dot === this.bannerIndex + 2 ? Color.White : '#66FFFFFF') // 设置组件背景颜色。
            }, (dot: number): string => dot.toString()) // 结束当前结构或调用。
          }.margin(10).hitTestBehavior(HitTestMode.None) // 结束当前结构或调用。
        }.width('100%').height(210).borderRadius(10).clip(true) // 结束当前结构或调用。

        Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
          ForEach(['找番看', '时间表', '番剧'], (name: string) => { // 按数据逐项构建界面。
            Button(name).layoutWeight(1).height(42).borderRadius(8).fontSize(13) // 绘制并绑定按钮操作。
              .fontColor(Color.White).backgroundColor(Colors.CARD) // 设置文字颜色。
              .onClick(() => { this.toast('功能开发中'); }) // 绑定用户点击后的操作。
          }, (name: string): string => name) // 结束当前结构或调用。
        }.width('100%').height(64) // 三个均分的快捷按钮。

        Row() { // 构建对应的 ArkUI 界面组件。
          Text('热门排行榜').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
          Blank() // 完成当前数据处理或界面配置。
          Text('更多榜单 ›').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
            .onClick(() => { this.getUIContext().getRouter().pushUrl({ url: 'pages/RankPage' }); }) // 绑定用户点击后的操作。
        }.width('100%').height(40) // 结束当前结构或调用。

        Scroll() { // 构建对应的 ArkUI 界面组件。
          Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
            ForEach(this.chips, (name: string, index: number) => { // 按数据逐项构建界面。
              Button(name).height(30).fontSize(13) // 绘制并绑定按钮操作。
                .fontColor(this.chipIndex === index ? Color.White : Colors.MUTED) // 设置文字颜色。
                .backgroundColor(this.chipIndex === index ? Colors.BRAND : Colors.LINE) // 设置组件背景颜色。
                .onClick(() => { this.chipIndex = index; }) // 三种榜单共用三张卡，仅切换选中态。
            }, (name: string): string => name) // 结束当前结构或调用。
          } // 结束当前结构或调用。
        }.width('100%').scrollable(ScrollDirection.Horizontal).scrollBar(BarState.Off) // 结束当前结构或调用。

        Grid() { // 构建对应的 ArkUI 界面组件。
          ForEach(MockData.animationRanks, (item: AnimationRank) => { // 按数据逐项构建界面。
            GridItem() { this.rankCard(item) } // 完成当前数据处理或界面配置。
          }, (item: AnimationRank): string => item.id) // 结束当前结构或调用。
        }.width('100%').height(520).columnsTemplate('1fr 1fr').columnsGap(10).rowsGap(12) // 结束当前结构或调用。
      }.width('100%').padding({ left: 16, right: 16, bottom: 16 }) // 结束当前结构或调用。
    }.width('100%').height('100%').scrollBar(BarState.Off).backgroundColor(Colors.PAGE) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
