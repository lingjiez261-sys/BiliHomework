import { Colors } from '../common/Constants'; // 引入本文件需要的模型或组件。
import { EmptyView } from '../components/EmptyView'; // 引入本文件需要的模型或组件。
import { HomePage } from '../components/HomePage'; // 引入本文件需要的模型或组件。
import { AttentionPage } from '../components/AttentionPage'; // 接入底部关注页。
import { MinePage } from '../components/MinePage'; // 接入底部我的页。
import { Paths, Sizes } from '../common/Constants'; // 引入本文件需要的模型或组件。
import { NavPathParam } from '../model/Models'; // 引入本文件需要的模型或组件。
import { VIDEOS } from '../mock/MockData'; // 引入本文件需要的模型或组件。
import { VideoDestination } from './VideoDetailPage'; // 引入本文件需要的模型或组件。
import { CommentDestination } from './CommentDetailPage'; // 引入本文件需要的模型或组件。
import { HistoryDestination } from './HistoryPage'; // 引入本文件需要的模型或组件。
import { FavoriteDestination } from './FavoritePage'; // 引入本文件需要的模型或组件。
import { promptAction } from '@kit.ArkUI'; // 引入本文件需要的模型或组件。

@Entry // 声明 ArkUI 组件、状态或构建器。
@Component // 声明 ArkUI 组件、状态或构建器。
struct Home { // 开始对应的布局或逻辑块。
  @State currentIndex: number = 0; // 声明 ArkUI 组件、状态或构建器。
  @Provide('biliPathStack') pathStack: NavPathStack = new NavPathStack(); // 全主页共享导航栈。
  @Builder // 声明 ArkUI 组件、状态或构建器。
  PageMap(name: string, _param: Object) { // 开始对应的布局或逻辑块。
    if (name === Paths.VIDEO) {  // 根据当前状态选择对应逻辑或界面。
      VideoDestination()  // 设置本段功能所需的值或样式。
    } else if (name === Paths.COMMENT) {  // 根据当前状态选择对应逻辑或界面。
      CommentDestination()  // 设置本段功能所需的值或样式。
    } else if (name === Paths.HISTORY) {  // 根据当前状态选择对应逻辑或界面。
      HistoryDestination()  // 设置本段功能所需的值或样式。
    } else if (name === Paths.FAVORITE) {  // 根据当前状态选择对应逻辑或界面。
      FavoriteDestination()  // 设置本段功能所需的值或样式。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。
  private openVideo(index: number): void { // 保存本组件使用的数据或配置。
    const param: NavPathParam = { videoId: VIDEOS[index].id, title: VIDEOS[index].title };  // 创建有明确类型的局部数据。
    this.pathStack.pushPathByName(Paths.VIDEO, param);  // 更新状态或调用相应操作。
  } // 结束当前结构或调用。
  private openCreator(): void { // 保存本组件使用的数据或配置。
    this.getUIContext().getRouter().pushUrl({ url: Paths.CREATOR }).catch((error: Error): void => { // 更新状态或调用相应操作。
      promptAction.showToast({ message: '打开创作中心失败：' + error.message });  // 设置本段功能所需的值或样式。
    }); // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。
  @Builder // 声明 ArkUI 组件、状态或构建器。
  EntryButton(label: string, action: () => void) { // 开始对应的布局或逻辑块。
    Button(label)  // 显示可点击按钮。
      .width('100%')  // 设置组件占用的尺寸。
      .height(40)  // 设置组件占用的尺寸。
      .backgroundColor(Colors.CARD)  // 设置组件背景颜色。
      .fontColor(Colors.TEXT)  // 设置文字颜色。
      .fontSize(Sizes.BODY)  // 设置文字大小。
      .borderRadius(Sizes.RADIUS)  // 设置组件的圆角。
      .onClick((): void => action())  // 绑定用户点击后的操作。
  } // 结束当前结构或调用。
  @Builder // 声明 ArkUI 组件、状态或构建器。
  Mine() { // 开始对应的布局或逻辑块。
    Scroll() {  // 构建对应的 ArkUI 布局容器。
      Column({ space: Sizes.GAP }) {  // 构建对应的 ArkUI 布局容器。
        Image($r('app.media.app_icon'))  // 设置本段功能所需的值或样式。
          .width(52)  // 设置组件占用的尺寸。
          .height(52)  // 设置组件占用的尺寸。
          .borderRadius(26)  // 设置组件的圆角。
          .objectFit(ImageFit.Cover)  // 设置当前组件的显示或交互属性。
        this.EntryButton('视频详情 · ' + VIDEOS[0].coverLabel, (): void => this.openVideo(0))  // 更新状态或调用相应操作。
        this.EntryButton('视频详情 · ' + VIDEOS[1].coverLabel, (): void => this.openVideo(1))  // 更新状态或调用相应操作。
        this.EntryButton('历史记录', (): void => this.pathStack.pushPathByName(Paths.HISTORY, null))  // 更新状态或调用相应操作。
        this.EntryButton('我的收藏', (): void => this.pathStack.pushPathByName(Paths.FAVORITE, null))  // 更新状态或调用相应操作。
        this.EntryButton('创作中心', (): void => this.openCreator())  // 更新状态或调用相应操作。
      } // 结束当前结构或调用。
      .width('100%')  // 设置组件占用的尺寸。
      .padding(Sizes.SIDE)  // 设置组件的间距。
    } // 结束当前结构或调用。
    .width('100%')  // 设置组件占用的尺寸。
    .height('100%')  // 设置组件占用的尺寸。
    .align(Alignment.Top)  // 设置当前组件的显示或交互属性。
  } // 结束当前结构或调用。

  private labels: string[] = ['首页', '关注', '＋', '会员购', '我的']; // 保存本组件使用的数据或配置。
  private icons: string[] = ['⌂', '◎', '＋', '🛍', '☺']; // 保存本组件使用的数据或配置。

  @Builder // 声明 ArkUI 组件、状态或构建器。
  tabLabel(label: string, index: number) { // 开始对应的布局或逻辑块。
    Column() { // 构建对应的 ArkUI 布局容器。
      Text(this.icons[index]).fontSize(22) // 显示文字内容。
        .fontColor(this.currentIndex === index ? Colors.BRAND : Colors.MUTED) // 设置文字颜色。
      Text(label).fontSize(10) // 显示文字内容。
        .fontColor(this.currentIndex === index ? Colors.BRAND : Colors.MUTED) // 设置文字颜色。
    }.justifyContent(FlexAlign.Center).height(56).width('100%') // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。

  build() { // 构建本组件的界面。
    Navigation(this.pathStack) { // 构建对应的 ArkUI 布局容器。
    Tabs({ barPosition: BarPosition.End, index: this.currentIndex }) { // 构建对应的 ArkUI 布局容器。
      ForEach(this.labels, (label: string, index: number) => { // 逐项处理本地数据。
        TabContent() { // 创建列表或标签内容项。
          if (index === 0) { // 根据当前状态选择对应逻辑或界面。
            HomePage() // 复用已定义的页面组件。
          } else if (index === 1) { // 关注标签加载第 8 段内容。
            AttentionPage() // 展示常访问用户与动态。
          } else { // 根据当前状态选择对应逻辑或界面。
            if (index === 4) { // 根据当前状态选择对应逻辑或界面。
              MinePage() // 展示个人信息、入口与持久化设置。
            } else { // 根据当前状态选择对应逻辑或界面。
              EmptyView({ message: '功能开发中' }) // 后续标签继续显示空态。
            } // 结束当前结构或调用。
          } // 结束当前结构或调用。
        }.tabBar(this.tabLabel(label, index)) // 设置本段功能所需的值或样式。
      }, (label: string): string => label) // 结束当前结构或调用。
    } // 结束当前结构或调用。
    .barHeight(56).barBackgroundColor(Colors.PAGE).backgroundColor(Colors.PAGE) // 设置当前组件的显示或交互属性。
    .divider({ strokeWidth: 0.5, color: Colors.LINE }) // 设置当前组件的显示或交互属性。
    .scrollable(false) // 设置当前组件的显示或交互属性。
    .onTabBarClick((index: number) => { // 设置当前组件的显示或交互属性。
      if (index === 2 || index === 3) { // 根据当前状态选择对应逻辑或界面。
        this.getUIContext().getPromptAction().showToast({ message: '功能开发中' }); // 更新状态或调用相应操作。
      } // 结束当前结构或调用。
    }) // 设置本段功能所需的值或样式。
    .onContentWillChange((_from: number, to: number): boolean => to !== 2 && to !== 3) // 设置当前组件的显示或交互属性。
    .onChange((index: number) => { this.currentIndex = index; }) // 绑定输入或选中状态的变化。
    .width('100%').height('100%') // 设置组件占用的尺寸。
    } // 结束当前结构或调用。
    .mode(NavigationMode.Stack).hideTitleBar(true).navDestination(this.PageMap) // 设置当前组件的显示或交互属性。
    .width('100%').height('100%').backgroundColor(Colors.PAGE) // 设置组件占用的尺寸。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
