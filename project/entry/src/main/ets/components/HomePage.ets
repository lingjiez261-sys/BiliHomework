import { Colors } from '../common/Constants'; // 引入本文件需要的模型或组件。
import { EmptyView } from './EmptyView'; // 引入本文件需要的模型或组件。
import { LiveTab } from './LiveTab'; // 引入本文件需要的模型或组件。
import { RecommendTab } from './RecommendTab'; // 引入本文件需要的模型或组件。
import { HotTab } from './HotTab'; // 接入第 4 段热门分类。
import { AnimationTab } from './AnimationTab'; // 接入动画频道。

@Component // 声明 ArkUI 组件、状态或构建器。
export struct HomePage { // 开始对应的布局或逻辑块。
  @State categoryIndex: number = 1; // 声明 ArkUI 组件、状态或构建器。
  @State barWidth: number = 360; // 声明 ArkUI 组件、状态或构建器。
  private labels: string[] = ['直播', '推荐', '热门', '动画', '影视', '新征程']; // 保存本组件使用的数据或配置。

  build() { // 构建本组件的界面。
    Column() { // 构建对应的 ArkUI 布局容器。
      Row({ space: 12 }) { // 构建对应的 ArkUI 布局容器。
        Row().width(36).height(36).borderRadius(18) // 构建对应的 ArkUI 布局容器。
          .linearGradient({ angle: 135, colors: [['#F5AEC8', 0], ['#786EB3', 1]] }) // 设置当前组件的显示或交互属性。
          .accessibilityText('听视频') // 设置当前组件的显示或交互属性。
          .onClick(() => { this.getUIContext().getRouter().pushUrl({ url: 'pages/AudioPage' }); }) // 绑定用户点击后的操作。
        Row({ space: 8 }) { // 构建对应的 ArkUI 布局容器。
          Text('⚲').rotate({ angle: -45 }).fontColor(Colors.MUTED) // 显示文字内容。
          Text('大学离散数学').fontSize(14).fontColor(Colors.MUTED) // 显示文字内容。
        }.layoutWeight(1).height(36).borderRadius(18).backgroundColor(Colors.LINE) // 设置本段功能所需的值或样式。
        .padding({ left: 12 }) // 设置组件的间距。
        .onClick(() => { this.getUIContext().getRouter().pushUrl({ url: 'pages/SearchPage' }); }) // 打开数据库搜索历史页。
        Stack({ alignContent: Alignment.TopEnd }) { // 构建对应的 ArkUI 布局容器。
          Text('✉').fontSize(20).fontColor(Colors.TEXT) // 显示文字内容。
          Row().width(7).height(7).borderRadius(4).backgroundColor('#FF505F') // 构建对应的 ArkUI 布局容器。
        } // 结束当前结构或调用。
      }.width('100%').height(52).padding({ left: 16, right: 16 }) // 设置本段功能所需的值或样式。

      List({ space: 22 }) { // 构建对应的 ArkUI 布局容器。
        ForEach(this.labels, (label: string, index: number) => { // 逐项处理本地数据。
          ListItem() { // 创建列表或标签内容项。
            Column({ space: 3 }) { // 构建对应的 ArkUI 布局容器。
              Text(label).fontSize(this.categoryIndex === index ? 17 : 16) // 显示文字内容。
                .fontWeight(this.categoryIndex === index ? FontWeight.Bold : FontWeight.Normal) // 设置当前组件的显示或交互属性。
                .fontColor(this.categoryIndex === index ? Colors.BRAND : Colors.MUTED) // 设置文字颜色。
              Row().width(16).height(3).borderRadius(2) // 构建对应的 ArkUI 布局容器。
                .backgroundColor(this.categoryIndex === index ? Colors.BRAND : Color.Transparent) // 设置组件背景颜色。
            }.height(44).justifyContent(FlexAlign.Center) // 设置本段功能所需的值或样式。
            .constraintSize({ minWidth: Math.max(38, (this.barWidth - 120) / 5) }) // 设置当前组件的显示或交互属性。
            .onClick(() => { this.categoryIndex = index; }) // 绑定用户点击后的操作。
          } // 结束当前结构或调用。
        }, (label: string): string => label) // 结束当前结构或调用。
      }.listDirection(Axis.Horizontal).scrollBar(BarState.Off) // 设置本段功能所需的值或样式。
      .height(44).width('100%').padding({ left: 16, right: 16 }) // 设置组件占用的尺寸。
      .onAreaChange((_old: Area, area: Area) => { this.barWidth = Number(area.width); }) // 设置当前组件的显示或交互属性。

      Column() { // 构建对应的 ArkUI 布局容器。
        if (this.categoryIndex === 0) { // 根据当前状态选择对应逻辑或界面。
          LiveTab() // 复用已定义的页面组件。
        } else if (this.categoryIndex === 1) { // 根据当前状态选择对应逻辑或界面。
          RecommendTab() // 复用已定义的页面组件。
        } else if (this.categoryIndex === 2) { // 热门分类加载榜单。
          HotTab() // 展示第 4 段的热门内容。
        } else if (this.categoryIndex === 3) { // 动画分类加载频道。
          AnimationTab() // 展示动画轮播与榜单。
        } else { // 根据当前状态选择对应逻辑或界面。
          EmptyView({ message: '该频道敬请期待' }) // 影视和新征程保持空态。
        } // 结束当前结构或调用。
      }.layoutWeight(1).width('100%') // 设置本段功能所需的值或样式。
    }.width('100%').height('100%').backgroundColor(Colors.PAGE) // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
