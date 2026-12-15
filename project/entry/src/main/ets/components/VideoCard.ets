import { Colors } from '../common/Constants'; // 引入本文件需要的模型或组件。
import { VideoItem, NavPathParam } from '../model/Models'; // 引入本文件需要的模型或组件。
import { CoverPlaceholder } from './CoverPlaceholder'; // 引入本文件需要的模型或组件。

@Component // 声明 ArkUI 组件、状态或构建器。
export struct VideoCard { // 开始对应的布局或逻辑块。
  @Prop item: VideoItem; // 声明 ArkUI 组件、状态或构建器。
  @Prop cardWidth: number; // 声明 ArkUI 组件、状态或构建器。

  @Builder // 声明 ArkUI 组件、状态或构建器。
  badge(label: string, corner: Alignment) { // 开始对应的布局或逻辑块。
    Text(label).fontSize(10).fontColor(Color.White).backgroundColor('#A6000000') // 显示文字内容。
      .padding({ left: 4, right: 4, top: 1, bottom: 1 }).borderRadius(3) // 设置组件的间距。
      .align(corner).margin(4) // 设置当前组件的显示或交互属性。
  } // 结束当前结构或调用。

  build() { // 构建本组件的界面。
    Column({ space: 4 }) { // 构建对应的 ArkUI 布局容器。
      Stack() { // 构建对应的 ArkUI 布局容器。
        CoverPlaceholder({ label: '', startColor: this.item.coverStart, endColor: this.item.coverEnd, // 复用已定义的页面组件。
          coverHeight: this.cardWidth * 9 / 16 }) // 保存本组件使用的数据或配置。
        Text(this.item.title).fontSize(15).fontWeight(FontWeight.Bold).fontColor('#CCFFFFFF') // 显示文字内容。
          .textAlign(TextAlign.Center).maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis }) // 设置当前组件的显示或交互属性。
          .padding({ left: 8, right: 8 }) // 设置组件的间距。
        this.badge(this.item.duration, Alignment.BottomEnd) // 更新状态或调用相应操作。
        this.badge('▷ ' + this.item.playCount, Alignment.BottomStart) // 更新状态或调用相应操作。
        if (this.item.isVertical) { // 根据当前状态选择对应逻辑或界面。
          this.badge('竖屏', Alignment.TopStart) // 更新状态或调用相应操作。
        } // 结束当前结构或调用。
      }.width('100%').aspectRatio(16 / 9) // 设置本段功能所需的值或样式。
      Text(this.item.title).fontSize(14).fontColor(Colors.TEXT).lineHeight(20) // 显示文字内容。
        .maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis }) // 设置当前组件的显示或交互属性。
        .height(this.item.title.length <= 8 ? 20 : 40).width('100%').align(Alignment.TopStart) // 设置组件占用的尺寸。
      Text(this.item.upName + ' · ' + this.item.playCount + '播放').fontSize(11) // 显示文字内容。
        .fontColor(Colors.MUTED).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis }) // 设置文字颜色。
        .height(16).width('100%') // 设置组件占用的尺寸。
    }.width('100%').borderRadius(6).clip(true) // 设置本段功能所需的值或样式。
    .onClick(() => { // 绑定用户点击后的操作。
      const params: NavPathParam = { videoId: this.item.id, title: this.item.title }; // 创建有明确类型的局部数据。
      this.getUIContext().getRouter().pushUrl({ url: 'pages/VideoDetailPage', params: params }); // 更新状态或调用相应操作。
    }) // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
