import { Colors } from '../common/Constants'; // 引入本文件使用的类型或组件。
import { CoverPlaceholder } from '../components/CoverPlaceholder'; // 引入本文件使用的类型或组件。
import { CreatorStat, InspirationItem, ManuscriptItem } from '../model/Models'; // 引入本文件使用的类型或组件。
import { MockData } from '../mock/MockData'; // 引入本文件使用的类型或组件。

@Entry // 声明页面入口。
@Component // 声明自定义组件。
struct CreatorCenterPage { // 定义 ArkUI 组件。
  @State chipIndex: number = 0; // 声明可触发界面刷新的状态。
  private chips: string[] = ['全站', '热点', '日常']; // 声明组件使用的字段或方法。
  private starts: string[] = ['#524886', '#245970', '#84485D']; // 声明组件使用的字段或方法。
  private ends: string[] = ['#272541', '#162E48', '#412A43']; // 声明组件使用的字段或方法。
  private toast(text: string): void { this.getUIContext().getPromptAction().showToast({ message: text }); } // 定义 toast 方法。

  build() { // 定义 build 方法。
    Column() { // 构建对应的 ArkUI 界面组件。
      Row() { // 构建对应的 ArkUI 界面组件。
        Text('‹').fontSize(24).fontColor(Color.White).width(34) // 显示对应的文字内容。
          .onClick(() => { this.getUIContext().getRouter().back(); }) // 绑定用户点击后的操作。
        Blank() // 完成当前数据处理或界面配置。
        Text('创作中心').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
        Blank() // 完成当前数据处理或界面配置。
        Text('问问小B').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
          .onClick(() => { this.toast('小B功能开发中'); }) // 绑定用户点击后的操作。
        Text(' ▤').fontSize(20).fontColor(Color.White) // 显示对应的文字内容。
          .onClick(() => { this.toast('功能开发中'); }) // 绑定用户点击后的操作。
      }.width('100%').height(56).padding({ left: 16, right: 16 }) // 结束当前结构或调用。

      Scroll() { // 构建对应的 ArkUI 界面组件。
        Column({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
          Column({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
            Row({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
              Text('hh').width(56).height(56).borderRadius(28).fontColor(Color.White) // 显示对应的文字内容。
                .textAlign(TextAlign.Center).fontSize(18) // 设置当前组件的显示或交互属性。
                .linearGradient({ angle: 135, colors: [['#FB7299', 0], ['#75558A', 1]] }) // 设置当前组件的显示或交互属性。
              Text('hhhbbbsa').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
              Blank() // 完成当前数据处理或界面配置。
              Text('2/18项权益 ›').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
                .onClick(() => { this.toast('权益中心开发中'); }) // 绑定用户点击后的操作。
            }.width('100%') // 结束当前结构或调用。
            Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
              ForEach(['权益中心', '评论精选', '关闭互动'], (name: string) => { // 按数据逐项构建界面。
                Button(name).height(28).fontSize(11).backgroundColor(name === '权益中心' ? Colors.BRAND : Colors.LINE) // 绘制并绑定按钮操作。
                  .onClick(() => { this.toast(name + '开发中'); }) // 绑定用户点击后的操作。
              }, (name: string): string => name) // 结束当前结构或调用。
            } // 结束当前结构或调用。
            Row() { // 构建对应的 ArkUI 界面组件。
              ForEach(MockData.creatorStats, (stat: CreatorStat) => { // 按数据逐项构建界面。
                Column({ space: 4 }) { // 构建对应的 ArkUI 界面组件。
                  Text(stat.value ?? '').fontSize(20).fontColor(Color.White) // 显示对应的文字内容。
                  Text(stat.name ?? '').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
                }.layoutWeight(1) // 结束当前结构或调用。
              }, (stat: CreatorStat): string => stat.name ?? '') // 结束当前结构或调用。
            }.width('100%') // 结束当前结构或调用。
          }.width('100%').padding(14).borderRadius(12).backgroundColor(Colors.CARD) // 结束当前结构或调用。

          Row({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
            Text('▣').fontSize(28).fontColor('#6D8DFF') // 显示对应的文字内容。
            Column({ space: 4 }) { // 构建对应的 ArkUI 界面组件。
              Text('Hi，我是小B').fontSize(15).fontColor(Color.White) // 显示对应的文字内容。
              Text('你的创作搭子，随叫随到').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
            }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
            Button('问一问').fontSize(12).fontColor('#6D8DFF').backgroundColor(Color.Transparent) // 绘制并绑定按钮操作。
              .border({ width: 1, color: '#3A6BFF', radius: 14 }) // 设置当前组件的显示或交互属性。
              .onClick(() => { this.toast('小B功能开发中'); }) // 绑定用户点击后的操作。
          }.width('100%').padding(14).borderRadius(12).backgroundColor(Colors.CARD) // 结束当前结构或调用。

          Column({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
            Row() { // 构建对应的 ArkUI 界面组件。
              Text('近30日数据').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
              Blank() // 完成当前数据处理或界面配置。
              Text('更新至11月30日').fontSize(11).fontColor(Colors.MUTED) // 显示对应的文字内容。
            }.width('100%') // 结束当前结构或调用。
            Row() { // 构建对应的 ArkUI 界面组件。
              ForEach(['涨粉', '视频播放', '评论'], (name: string) => { // 按数据逐项构建界面。
                Column({ space: 4 }) { // 构建对应的 ArkUI 界面组件。
                  Text(name === '视频播放' ? '1' : '-').fontSize(18).fontColor(Color.White) // 显示对应的文字内容。
                  Text(name + ' · 昨日 -').fontSize(11).fontColor(Colors.MUTED) // 显示对应的文字内容。
                }.layoutWeight(1) // 结束当前结构或调用。
              }, (name: string): string => name) // 结束当前结构或调用。
            } // 结束当前结构或调用。
            Text('♬  近30天播放超过 78.79% 同类UP主  ›') // 显示对应的文字内容。
              .fontSize(12).fontColor(Color.White).width('100%').height(36) // 设置文字大小。
              .backgroundColor(Colors.PAGE).borderRadius(8).padding(8) // 设置组件背景颜色。
            Text('展开更多 ⌄').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
              .onClick(() => { this.toast('更多数据开发中'); }) // 绑定用户点击后的操作。
          }.width('100%').padding(14).borderRadius(12).backgroundColor(Colors.CARD) // 结束当前结构或调用。

          Text('我的稿件').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White).width('100%') // 显示对应的文字内容。
          ForEach(MockData.manuscripts, (item: ManuscriptItem) => { // 按数据逐项构建界面。
            Row({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
              CoverPlaceholder({ label: item.title, startColor: item.startColor, // 完成当前数据处理或界面配置。
                endColor: item.endColor, coverHeight: 79 }).width(140) // 设置 endColor 字段的值。
              Column({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
                Text(item.title).fontSize(14).fontColor(Color.White).maxLines(2) // 显示对应的文字内容。
                Text('▶ ' + item.playCount + '  💬 -  👍 -').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
              }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
            }.width('100%').onClick(() => { this.toast('稿件详情开发中'); }) // 结束当前结构或调用。
          }, (item: ManuscriptItem): string => item.id) // 结束当前结构或调用。

          Text('创作灵感').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White).width('100%') // 显示对应的文字内容。
          Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
            ForEach(this.chips, (name: string, index: number) => { // 按数据逐项构建界面。
              Button(name).fontSize(12).backgroundColor(this.chipIndex === index ? Colors.BRAND : Colors.LINE) // 绘制并绑定按钮操作。
                .onClick(() => { this.chipIndex = index; }) // 绑定用户点击后的操作。
            }, (name: string): string => name) // 结束当前结构或调用。
          } // 结束当前结构或调用。
          ForEach(MockData.inspirations, (item: InspirationItem) => { // 按数据逐项构建界面。
            Text(item.title).width('100%').height(80).borderRadius(8).fontSize(16).fontColor(Color.White) // 显示对应的文字内容。
              .padding(12).linearGradient({ angle: 135, colors: [[this.starts[item.gradientIndex], 0], // 设置组件的间距。
                [this.ends[item.gradientIndex], 1]] }) // 完成当前数据处理或界面配置。
              .onClick(() => { this.toast('灵感详情开发中'); }) // 绑定用户点击后的操作。
          }, (item: InspirationItem): string => item.id) // 结束当前结构或调用。
        }.width('100%').padding({ left: 16, right: 16, bottom: 20 }) // 结束当前结构或调用。
      }.width('100%').layoutWeight(1).scrollBar(BarState.Off) // 结束当前结构或调用。
    }.width('100%').height('100%').backgroundColor(Colors.PAGE) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
