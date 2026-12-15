import { BANNERS } from '../mock/MockData'; // 引入本文件需要的模型或组件。
import { BannerItem } from '../model/Models'; // 引入本文件需要的模型或组件。

@Component // 声明 ArkUI 组件、状态或构建器。
export struct BannerSwiper { // 开始对应的布局或逻辑块。
  @State index: number = 0; // 声明 ArkUI 组件、状态或构建器。
  private dots: number[] = [0, 1, 2, 3]; // 保存本组件使用的数据或配置。

  build() { // 构建本组件的界面。
    Stack({ alignContent: Alignment.BottomEnd }) { // 构建对应的 ArkUI 布局容器。
      Swiper() { // 构建对应的 ArkUI 布局容器。
        ForEach(BANNERS, (item: BannerItem) => { // 逐项处理本地数据。
          Column() { // 构建对应的 ArkUI 布局容器。
            Text(item.title).fontSize(22).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示文字内容。
          }.width('100%').height('100%').alignItems(HorizontalAlign.Start).padding(16) // 设置本段功能所需的值或样式。
          .linearGradient({ angle: 130, colors: [[item.startColor, 0], [item.endColor, 1]] }) // 设置当前组件的显示或交互属性。
          .onClick(() => { this.getUIContext().getPromptAction().showToast({ message: '活动页开发中' }); }) // 绑定用户点击后的操作。
        }, (item: BannerItem): string => item.title) // 结束当前结构或调用。
      }.autoPlay(true).interval(3000).loop(true).indicator(false) // 设置本段功能所需的值或样式。
      .onChange((index: number) => { this.index = index; }) // 绑定输入或选中状态的变化。
      Row({ space: 4 }) { // 构建对应的 ArkUI 布局容器。
        ForEach(this.dots, (dot: number) => { // 逐项处理本地数据。
          Row().width(5).height(5).borderRadius(3).backgroundColor(dot === this.index ? Color.White : '#66FFFFFF') // 构建对应的 ArkUI 布局容器。
        }, (dot: number): string => dot.toString()) // 结束当前结构或调用。
      }.margin(10).hitTestBehavior(HitTestMode.None) // 设置本段功能所需的值或样式。
    }.height(168).borderRadius(10).clip(true) // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
