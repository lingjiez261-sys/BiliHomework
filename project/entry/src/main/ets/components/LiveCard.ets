import { Colors } from '../common/Constants'; // 引入本文件需要的模型或组件。
import { LiveItem, LiveRoomParam } from '../model/Models'; // 引入本文件需要的模型或组件。
import { CoverPlaceholder } from './CoverPlaceholder'; // 引入本文件需要的模型或组件。

@Component // 声明 ArkUI 组件、状态或构建器。
export struct LiveCard { // 开始对应的布局或逻辑块。
  @Prop item: LiveItem; // 声明 ArkUI 组件、状态或构建器。
  @State coverWidth: number = 160; // 声明 ArkUI 组件、状态或构建器。

  build() { // 构建本组件的界面。
    Column({ space: 4 }) { // 构建对应的 ArkUI 布局容器。
      Stack() { // 构建对应的 ArkUI 布局容器。
        CoverPlaceholder({ label: '', startColor: this.item.startColor, endColor: this.item.endColor, // 复用已定义的页面组件。
          coverHeight: this.coverWidth * 3 / 4 }) // 保存本组件使用的数据或配置。
        Text(this.item.tag).fontSize(10).fontColor(Color.White).backgroundColor('#D47629') // 显示文字内容。
          .padding({ left: 5, right: 5, top: 2, bottom: 2 }).borderRadius(4) // 设置组件的间距。
          .align(Alignment.TopStart).margin(5) // 设置当前组件的显示或交互属性。
        Text('▷ ' + this.item.viewerCount).fontSize(11).fontColor(Color.White) // 显示文字内容。
          .backgroundColor('#88000000').padding({ left: 4, right: 4 }).borderRadius(4) // 设置组件背景颜色。
          .align(Alignment.BottomStart).margin(5) // 设置当前组件的显示或交互属性。
      }.width('100%').aspectRatio(4 / 3).clip(true) // 设置本段功能所需的值或样式。
      .onAreaChange((_old: Area, area: Area) => { this.coverWidth = Number(area.width); }) // 设置当前组件的显示或交互属性。
      Text(this.item.title).width('100%').fontSize(14).fontColor(Color.White) // 显示文字内容。
        .maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis }) // 设置当前组件的显示或交互属性。
      Row({ space: 4 }) { // 构建对应的 ArkUI 布局容器。
        Row().width(7).height(7).borderRadius(4).backgroundColor(this.item.startColor) // 构建对应的 ArkUI 布局容器。
        Text(this.item.upName).fontSize(11).fontColor(Colors.MUTED).maxLines(1) // 显示文字内容。
        Text('✓').fontSize(11).fontColor(Colors.BRAND).accessibilityText('已关注') // 显示文字内容。
      }.width('100%') // 设置本段功能所需的值或样式。
    }.width('100%').borderRadius(6).clip(true) // 设置本段功能所需的值或样式。
    .onClick(() => { // 绑定用户点击后的操作。
      const params: LiveRoomParam = { roomId: this.item.id }; // 创建有明确类型的局部数据。
      this.getUIContext().getRouter().pushUrl({ url: 'pages/LiveRoomPage', params: params }); // 更新状态或调用相应操作。
    }) // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
