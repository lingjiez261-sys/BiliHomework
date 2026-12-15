import { Colors } from '../common/Constants'; // 引入本文件使用的类型或组件。
import { EmptyView } from '../components/EmptyView'; // 引入本文件使用的类型或组件。
import { AudioEntry } from '../model/Models'; // 引入本文件使用的类型或组件。
import { MockData } from '../mock/MockData'; // 引入本文件使用的类型或组件。

@Entry // 声明页面入口。
@Component // 声明自定义组件。
struct AudioPage { // 定义 ArkUI 组件。
  @State selectedTab: string = '听视频'; // 声明可触发界面刷新的状态。
  @State isPlaying: boolean = true; // 声明可触发界面刷新的状态。
  @State currentTitle: string = MockData.audioTitle; // 声明可触发界面刷新的状态。
  private tabs: string[] = ['最近', '看视频', '听视频']; // 声明组件使用的字段或方法。
  private starts: string[] = ['#D9A72D', '#2F6BFF', '#F1C978']; // 声明组件使用的字段或方法。
  private ends: string[] = ['#816734', '#5B8CFF', '#B88672']; // 声明组件使用的字段或方法。
  private toast(text: string): void { this.getUIContext().getPromptAction().showToast({ message: text }); } // 定义 toast 方法。

  @Builder // 声明可复用的界面构建方法。
  entryCard(item: AudioEntry) { // 完成当前数据处理或界面配置。
    Stack({ alignContent: Alignment.Bottom }) { // 构建对应的 ArkUI 界面组件。
      Column({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
        Text(item.name).fontSize(14).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
          .maxLines(2).textAlign(TextAlign.Center) // 设置当前组件的显示或交互属性。
        if (item.badgeText.length > 0) { // 根据当前条件选择处理分支。
          Text(item.badgeText).fontSize(10).fontColor(Color.White).backgroundColor('#77000000') // 显示对应的文字内容。
        } // 结束当前结构或调用。
      }.width('100%').height('100%').justifyContent(FlexAlign.Center) // 结束当前结构或调用。
      .linearGradient({ angle: 135, colors: [[this.starts[item.gradientIndex], 0], // 设置当前组件的显示或交互属性。
        [this.ends[item.gradientIndex], 1]] }) // 完成当前数据处理或界面配置。
      Text(item.subTitle).fontSize(12).fontColor(Color.White).backgroundColor('#99000000') // 显示对应的文字内容。
        .width('100%').height(30).textAlign(TextAlign.Center) // 设置组件占用的尺寸。
    }.layoutWeight(1).height(120).borderRadius(10).clip(true) // 结束当前结构或调用。
    .onClick(() => { this.currentTitle = item.name; this.toast('已切换内容'); }) // 绑定用户点击后的操作。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Column({ space: 16 }) { // 构建对应的 ArkUI 界面组件。
      Row({ space: 20 }) { // 构建对应的 ArkUI 界面组件。
        Text('‹').fontSize(24).fontColor(Color.White) // 显示对应的文字内容。
          .onClick(() => { this.getUIContext().getRouter().back(); }) // 绑定用户点击后的操作。
        Blank() // 完成当前数据处理或界面配置。
        ForEach(this.tabs, (name: string) => { // 按数据逐项构建界面。
          Column({ space: 4 }) { // 构建对应的 ArkUI 界面组件。
            Text(name).fontSize(this.selectedTab === name ? 16 : 15) // 显示对应的文字内容。
              .fontColor(this.selectedTab === name ? Color.White : Colors.MUTED) // 设置文字颜色。
            Row().width(20).height(3).borderRadius(2) // 构建对应的 ArkUI 界面组件。
              .backgroundColor(this.selectedTab === name ? Color.White : Color.Transparent) // 设置组件背景颜色。
          }.onClick(() => { this.selectedTab = name; }) // 结束当前结构或调用。
        }, (name: string): string => name) // 结束当前结构或调用。
        Blank() // 完成当前数据处理或界面配置。
        Text('⚙').fontSize(20).fontColor(Color.White) // 显示对应的文字内容。
          .onClick(() => { this.toast('设置开发中'); }) // 绑定用户点击后的操作。
      }.width('100%').height(52).padding({ left: 16, right: 16 }) // 结束当前结构或调用。
      if (this.selectedTab === '听视频') { // 根据当前条件选择处理分支。
        Row({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
          ForEach(MockData.audioEntries, (item: AudioEntry) => { this.entryCard(item) }, // 按数据逐项构建界面。
            (item: AudioEntry): string => item.id) // 完成当前数据处理或界面配置。
        }.width('100%').padding({ left: 16, right: 16 }) // 结束当前结构或调用。
        Column({ space: 14 }) { // 构建对应的 ArkUI 界面组件。
          Stack() { // 构建对应的 ArkUI 界面组件。
            Column() {}.width('100%').height(260) // 构建对应的 ArkUI 界面组件。
              .linearGradient({ angle: 135, colors: [['#3AB0D6', 0], ['#7FE0F0', 1]] }) // 设置当前组件的显示或交互属性。
            if (this.isPlaying) { // 根据当前条件选择处理分支。
              Row({ space: 6 }) { // 构建对应的 ArkUI 界面组件。
                ForEach([0, 1, 2], (index: number) => { // 按数据逐项构建界面。
                  Row().width(4).height(40).borderRadius(2).backgroundColor(Color.White) // 构建对应的 ArkUI 界面组件。
                }, (index: number): string => index.toString()) // 结束当前结构或调用。
              } // 结束当前结构或调用。
            } else { // 结束当前结构或调用。
              Text('▶').fontSize(44).fontColor(Color.White) // 显示对应的文字内容。
            } // 结束当前结构或调用。
          }.width('100%').height(260).borderRadius(12).clip(true) // 结束当前结构或调用。
          .onClick(() => { this.isPlaying = !this.isPlaying; }) // 绑定用户点击后的操作。
          Text(this.currentTitle).fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
            .maxLines(2).width('100%') // 设置当前组件的显示或交互属性。
          Row({ space: 6 }) { // 构建对应的 ArkUI 界面组件。
            Row().width(22).height(22).borderRadius(11).backgroundColor(Colors.MUTED) // 构建对应的 ArkUI 界面组件。
            Text(MockData.audioAuthor).fontSize(13).fontColor(Colors.MUTED) // 显示对应的文字内容。
          }.width('100%') // 结束当前结构或调用。
          Row().width('100%').height(1).backgroundColor(Colors.MUTED) // 构建对应的 ArkUI 界面组件。
          Row() { // 构建对应的 ArkUI 界面组件。
            Text('00:00').fontSize(10).fontColor(Colors.MUTED) // 显示对应的文字内容。
            Blank() // 完成当前数据处理或界面配置。
            Text('--:--').fontSize(10).fontColor(Colors.MUTED) // 显示对应的文字内容。
          }.width('100%') // 结束当前结构或调用。
          Row({ space: 36 }) { // 构建对应的 ArkUI 界面组件。
            Text('⏮').fontSize(24).fontColor(Color.White) // 显示对应的文字内容。
              .onClick(() => { this.toast('上一首开发中'); }) // 绑定用户点击后的操作。
            Text(this.isPlaying ? '⏸' : '▶').fontSize(30).fontColor(Color.White) // 显示对应的文字内容。
              .onClick(() => { this.isPlaying = !this.isPlaying; }) // 绑定用户点击后的操作。
            Text('⏭').fontSize(24).fontColor(Color.White) // 显示对应的文字内容。
              .onClick(() => { this.toast('下一首开发中'); }) // 绑定用户点击后的操作。
          }.width('100%').justifyContent(FlexAlign.Center) // 结束当前结构或调用。
          Text('⌃ 上滑发现更多内容').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
            .onClick(() => { this.toast('上滑发现更多内容'); }) // 绑定用户点击后的操作。
        }.width('100%').layoutWeight(1).padding(16).borderRadius(16).backgroundColor('#161616') // 结束当前结构或调用。
        .margin({ left: 16, right: 16, bottom: 16 }) // 设置组件的间距。
      } else { // 结束当前结构或调用。
        EmptyView({ message: '暂无内容' }) // 最近和看视频按需求裁剪为空态。
      } // 结束当前结构或调用。
    }.width('100%').height('100%').backgroundColor('#0E0E0E') // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
