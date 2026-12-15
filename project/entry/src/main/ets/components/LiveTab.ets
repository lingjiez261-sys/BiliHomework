import { Colors } from '../common/Constants'; // 引入本文件需要的模型或组件。
import { LiveItem } from '../model/Models'; // 引入本文件需要的模型或组件。
import { MockData } from '../mock/MockData'; // 引入本文件需要的模型或组件。
import { CoverPlaceholder } from './CoverPlaceholder'; // 引入本文件需要的模型或组件。
import { LiveCard } from './LiveCard'; // 引入本文件需要的模型或组件。

@Component // 声明 ArkUI 组件、状态或构建器。
export struct LiveTab { // 开始对应的布局或逻辑块。
  @State selected: string = '推荐'; // 声明 ArkUI 组件、状态或构建器。
  private categories: string[] = ['推荐', '聊天室', '颜值']; // 保存本组件使用的数据或配置。
  private followed: LiveItem[] = [MockData.liveList[1], MockData.liveList[0], MockData.liveList[2]]; // 保存本组件使用的数据或配置。

  @Builder // 声明 ArkUI 组件、状态或构建器。
  featured() { // 开始对应的布局或逻辑块。
    Stack() { // 构建对应的 ArkUI 布局容器。
      CoverPlaceholder({ label: '', startColor: '#FB7299', endColor: '#6A4C93', coverHeight: 200 }) // 复用已定义的页面组件。
      Column() { // 构建对应的 ArkUI 布局容器。
        Row() { // 构建对应的 ArkUI 布局容器。
          Text('直播中').fontSize(10).fontColor(Color.White).backgroundColor('#DF3756') // 显示文字内容。
            .padding({ left: 7, right: 7, top: 3, bottom: 3 }).borderRadius(5) // 设置组件的间距。
          Blank() // 设置本段功能所需的值或样式。
          Text('今日心情 晴').fontSize(12).fontColor(Color.White) // 显示文字内容。
        }.width('100%').padding(12) // 设置本段功能所需的值或样式。
        Blank() // 设置本段功能所需的值或样式。
        Row({ space: 8 }) { // 构建对应的 ArkUI 布局容器。
          Row().width(24).height(24).borderRadius(12).backgroundColor(Color.White) // 构建对应的 ArkUI 布局容器。
          Text('小小怪only').fontSize(14).fontColor(Color.White) // 显示文字内容。
        }.width('100%').padding({ left: 12, bottom: 10 }) // 设置本段功能所需的值或样式。
        Row() { // 构建对应的 ArkUI 布局容器。
          Text('今天想小猫了吗').fontSize(14).fontColor(Color.White) // 显示文字内容。
          Blank() // 设置本段功能所需的值或样式。
        }.width('100%').height(40).padding({ left: 12, right: 12 }).backgroundColor('#99000000') // 设置本段功能所需的值或样式。
      }.width('100%').height('100%') // 设置本段功能所需的值或样式。
      .onClick(() => { this.getUIContext().getRouter().pushUrl({ url: 'pages/LiveRoomPage' }); }) // 绑定用户点击后的操作。
      Button('更多直播 ›').height(28).fontSize(12).fontColor(Colors.BRAND) // 显示可点击按钮。
        .backgroundColor(Color.Transparent).border({ width: 1, color: Colors.BRAND, radius: 14 }) // 设置组件背景颜色。
        .align(Alignment.BottomEnd).margin({ right: 12, bottom: 6 }) // 设置当前组件的显示或交互属性。
        .onClick(() => { // 绑定用户点击后的操作。
          this.getUIContext().getPromptAction().showToast({ message: '直播列表开发中' }); // 更新状态或调用相应操作。
        }) // 设置本段功能所需的值或样式。
    }.width('100%').height(200).borderRadius(10).clip(true) // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。

  @Builder // 声明 ArkUI 组件、状态或构建器。
  following() { // 开始对应的布局或逻辑块。
    Column({ space: 10 }) { // 构建对应的 ArkUI 布局容器。
      Row({ space: 4 }) { // 构建对应的 ArkUI 布局容器。
        Text('我的关注与常看').fontSize(16).fontColor(Color.White) // 显示文字内容。
        Text('13人正在直播').fontSize(11).fontColor(Colors.BRAND) // 显示文字内容。
        Blank() // 设置本段功能所需的值或样式。
        Text('全部 ›').fontSize(12).fontColor(Colors.MUTED) // 显示文字内容。
      }.width('100%') // 设置本段功能所需的值或样式。
      Scroll() { // 构建对应的 ArkUI 布局容器。
        Row({ space: 12 }) { // 构建对应的 ArkUI 布局容器。
          ForEach(this.followed, (item: LiveItem) => { // 逐项处理本地数据。
            Column({ space: 4 }) { // 构建对应的 ArkUI 布局容器。
              Stack({ alignContent: Alignment.Bottom }) { // 构建对应的 ArkUI 布局容器。
                Row().width(56).height(56).borderRadius(28) // 构建对应的 ArkUI 布局容器。
                  .linearGradient({ angle: 135, colors: [[item.startColor, 0], [item.endColor, 1]] }) // 设置当前组件的显示或交互属性。
                Text('已关注').fontSize(10).fontColor(Color.White).backgroundColor(Colors.BRAND) // 显示文字内容。
                  .padding({ left: 5, right: 5 }).borderRadius(6) // 设置组件的间距。
              } // 结束当前结构或调用。
              Text(item.upName).fontSize(11).fontColor(Colors.MUTED).textAlign(TextAlign.Center) // 显示文字内容。
            }.width(80) // 设置本段功能所需的值或样式。
          }, (item: LiveItem): string => item.id) // 结束当前结构或调用。
        } // 结束当前结构或调用。
      }.scrollable(ScrollDirection.Horizontal).scrollBar(BarState.Off).width('100%').align(Alignment.Start) // 设置本段功能所需的值或样式。
    }.width('100%').padding(12).backgroundColor(Colors.CARD).borderRadius(10) // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。

  build() { // 构建本组件的界面。
    Scroll() { // 构建对应的 ArkUI 布局容器。
      Column({ space: 12 }) { // 构建对应的 ArkUI 布局容器。
        this.featured() // 更新状态或调用相应操作。
        this.following() // 更新状态或调用相应操作。
        Row({ space: 8 }) { // 构建对应的 ArkUI 布局容器。
          ForEach(this.categories, (label: string) => { // 逐项处理本地数据。
            Button(label).height(30).fontSize(13) // 显示可点击按钮。
              .fontColor(this.selected === label ? Color.White : Colors.MUTED) // 设置文字颜色。
              .backgroundColor(this.selected === label ? Colors.BRAND : Colors.LINE) // 设置组件背景颜色。
              .onClick(() => { this.selected = label; }) // 绑定用户点击后的操作。
          }, (label: string): string => label) // 结束当前结构或调用。
        }.width('100%') // 设置本段功能所需的值或样式。
        Grid() { // 构建对应的 ArkUI 布局容器。
          ForEach(MockData.liveList, (item: LiveItem) => { // 逐项处理本地数据。
            GridItem() { LiveCard({ item: item }) } // 创建列表或标签内容项。
          }, (item: LiveItem): string => item.id) // 结束当前结构或调用。
        }.width('100%').height(420).columnsTemplate('1fr 1fr').columnsGap(10).rowsGap(12) // 设置本段功能所需的值或样式。
      }.width('100%').padding({ left: 16, right: 16, bottom: 16 }) // 设置本段功能所需的值或样式。
    }.width('100%').height('100%').scrollBar(BarState.Off) // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
