import { Colors } from '../common/Constants'; // 复用统一配色。
import { AttentionUser, DynamicItem } from '../model/Models'; // 使用统一的数据模型。
import { MockData } from '../mock/MockData'; // 读取本地关注数据。
import { CoverPlaceholder } from './CoverPlaceholder'; // 绘制动态封面。

@Component // 底部关注标签的内容。
export struct AttentionPage { // 定义 ArkUI 组件。
  @State selectedTab: string = '全部'; // 全部和视频共享三条动态。
  private tabs: string[] = ['全部', '视频']; // 两个分类标签。
  private starts: string[] = ['#A967A1', '#4C82A2', '#B97559']; // 用户头像起色。
  private ends: string[] = ['#4C406F', '#254055', '#6A394B']; // 用户头像终色。

  private toast(message: string): void { // 定义 toast 方法。
    this.getUIContext().getPromptAction().showToast({ message: message }); // 显示占位反馈。
  } // 结束当前结构或调用。

  @Builder // 横向常访问头像。
  avatar(user: AttentionUser) { // 完成当前数据处理或界面配置。
    Column({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
      Stack({ alignContent: Alignment.Bottom }) { // 构建对应的 ArkUI 界面组件。
        Text(user.name.substring(0, 1)).width(60).height(60).borderRadius(30) // 显示对应的文字内容。
          .fontSize(22).fontColor(Color.White).textAlign(TextAlign.Center) // 设置文字大小。
          .linearGradient({ angle: 135, colors: [[this.starts[user.colorIndex], 0], // 设置当前组件的显示或交互属性。
            [this.ends[user.colorIndex], 1]] }) // 完成当前数据处理或界面配置。
          .border({ width: user.isLiving ? 2 : 0, color: Colors.BRAND }) // 直播用户显示粉色圈。
        if (user.isLiving) { // 根据当前条件选择处理分支。
          Text('直播中').fontSize(9).fontColor(Color.White).backgroundColor(Colors.BRAND) // 显示对应的文字内容。
            .padding({ left: 4, right: 4 }).borderRadius(5) // 头像底部直播标记。
        } // 结束当前结构或调用。
      } // 结束当前结构或调用。
      Text(user.name).fontSize(12).fontColor('#CCCCCC').maxLines(1) // 显示对应的文字内容。
        .textOverflow({ overflow: TextOverflow.Ellipsis }).width('100%') // 设置当前组件的显示或交互属性。
    }.width(88).onClick(() => { this.toast('空间开发中'); }) // 结束当前结构或调用。
  } // 结束当前结构或调用。

  @Builder // 绘制一条关注动态。
  dynamic(item: DynamicItem) { // 完成当前数据处理或界面配置。
    Column({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
      Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
        Text(item.userName.substring(0, 1)).width(32).height(32).borderRadius(16) // 显示对应的文字内容。
          .textAlign(TextAlign.Center).fontColor(Color.White) // 设置当前组件的显示或交互属性。
          .backgroundColor(item.coverStart) // 使用色块作为头像。
        Column({ space: 2 }) { // 构建对应的 ArkUI 界面组件。
          Text(item.userName).fontSize(13).fontColor(Color.White) // 显示对应的文字内容。
          Text(item.timeText + ' · ' + item.actionText).fontSize(11).fontColor(Colors.MUTED) // 显示对应的文字内容。
        }.alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
      }.width('100%') // 结束当前结构或调用。
      Text(item.title).fontSize(15).fontColor(Color.White).maxLines(2) // 显示对应的文字内容。
        .textOverflow({ overflow: TextOverflow.Ellipsis }).width('100%') // 设置当前组件的显示或交互属性。
      Stack({ alignContent: Alignment.Bottom }) { // 构建对应的 ArkUI 界面组件。
        CoverPlaceholder({ label: item.coverLabel, startColor: item.coverStart, // 完成当前数据处理或界面配置。
          endColor: item.coverEnd, coverHeight: 150 }) // 设置 endColor 字段的值。
        Text(item.duration + ' · ' + item.playText + ' · 3弹幕').fontSize(11) // 显示对应的文字内容。
          .fontColor(Color.White).backgroundColor('#99000000') // 设置文字颜色。
          .width('100%').padding(5) // 封面底部的播放信息。
      }.width('65%').height(150).borderRadius(8).clip(true).align(Alignment.Start) // 结束当前结构或调用。
      Row() { // 构建对应的 ArkUI 界面组件。
        Button('转发').layoutWeight(1).onClick(() => { this.toast('互动开发中'); }) // 绘制并绑定按钮操作。
        Button('评论 ' + item.commentCount).layoutWeight(1).onClick(() => { this.toast('互动开发中'); }) // 绘制并绑定按钮操作。
        Button('点赞 ' + item.likeCount).layoutWeight(1).onClick(() => { this.toast('互动开发中'); }) // 绘制并绑定按钮操作。
      }.width('100%').height(32) // 结束当前结构或调用。
      Row().width('100%').height(0.5).backgroundColor(Colors.LINE) // 动态分隔线。
    }.width('100%').padding({ top: 12, bottom: 12 }) // 结束当前结构或调用。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Scroll() { // 构建对应的 ArkUI 界面组件。
      Column() { // 构建对应的 ArkUI 界面组件。
        Row() { // 构建对应的 ArkUI 界面组件。
          Blank().width(24) // 完成当前数据处理或界面配置。
          Blank() // 完成当前数据处理或界面配置。
          Text('关注').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
          Blank() // 完成当前数据处理或界面配置。
          Text('✎').fontSize(20).fontColor(Color.White) // 显示对应的文字内容。
            .onClick(() => { this.toast('编辑关注开发中'); }) // 绑定用户点击后的操作。
        }.width('100%').height(56).padding({ left: 16, right: 16 }) // 结束当前结构或调用。

        Row({ space: 40 }) { // 构建对应的 ArkUI 界面组件。
          ForEach(this.tabs, (name: string) => { // 按数据逐项构建界面。
            Column({ space: 4 }) { // 构建对应的 ArkUI 界面组件。
              Text(name).fontSize(this.selectedTab === name ? 16 : 15) // 显示对应的文字内容。
                .fontWeight(this.selectedTab === name ? FontWeight.Bold : FontWeight.Normal) // 设置当前组件的显示或交互属性。
                .fontColor(this.selectedTab === name ? Colors.BRAND : Colors.MUTED) // 设置文字颜色。
              Row().width(20).height(3).borderRadius(2) // 构建对应的 ArkUI 界面组件。
                .backgroundColor(this.selectedTab === name ? Colors.BRAND : Color.Transparent) // 设置组件背景颜色。
            }.height(44).justifyContent(FlexAlign.Center) // 结束当前结构或调用。
            .onClick(() => { this.selectedTab = name; }) // 两个分类按需求共用三条动态。
          }, (name: string): string => name) // 结束当前结构或调用。
        }.width('100%').padding({ left: 16 }) // 结束当前结构或调用。

        Row() { // 构建对应的 ArkUI 界面组件。
          Text('最常访问').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
          Blank() // 完成当前数据处理或界面配置。
          Text('14人直播中 · 更多 ›').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
            .onClick(() => { this.toast('更多关注开发中'); }) // 绑定用户点击后的操作。
        }.width('100%').height(48).padding({ left: 16, right: 16 }) // 结束当前结构或调用。

        Scroll() { // 构建对应的 ArkUI 界面组件。
          Row({ space: 18 }) { // 构建对应的 ArkUI 界面组件。
            ForEach(MockData.attentionUsers, (user: AttentionUser) => { // 按数据逐项构建界面。
              this.avatar(user) // 调用当前组件的方法完成操作。
            }, (user: AttentionUser): string => user.id) // 结束当前结构或调用。
          }.padding({ left: 16, right: 16 }) // 结束当前结构或调用。
        }.width('100%').scrollable(ScrollDirection.Horizontal).scrollBar(BarState.Off) // 结束当前结构或调用。

        Column() { // 构建对应的 ArkUI 界面组件。
          ForEach(MockData.dynamicList, (item: DynamicItem) => { // 按数据逐项构建界面。
            this.dynamic(item) // 调用当前组件的方法完成操作。
          }, (item: DynamicItem): string => item.id) // 结束当前结构或调用。
        }.width('100%').padding({ left: 16, right: 16 }) // 结束当前结构或调用。
      }.width('100%') // 结束当前结构或调用。
    }.width('100%').height('100%').scrollBar(BarState.Off).backgroundColor(Colors.PAGE) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
