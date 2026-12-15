// 引入共用主题。
import { Colors, Sizes } from '../common/Constants'; // 引入本文件使用的类型或组件。

// 九个二级页面共享的占位外壳。
@Component // 声明自定义组件。
export struct PlaceholderPage { // 定义 ArkUI 组件。
  @Prop heading: string = ''; // 页面标题。
  @Prop detail: string = ''; // 可选的参数展示文字。
  @Prop showAvatar: boolean = false; // 视频页可打开 UP 主头像。
  @Prop actionText: string = ''; // 可选的下一步演示按钮。
  onReturn: () => void = (): void => {}; // 由使用方提供对应返回方式。
  onAction: () => void = (): void => {}; // 由使用方提供下一步动作。

  build() { // 定义 build 方法。
    Stack({ alignContent: Alignment.Center }) { // [T9] 将返回键和居中内容分别定位。
      Column({ space: Sizes.GAP }) { // 将标题、参数和可选按钮纵向排列。
        if (this.showAvatar) { // 仅视频页显示 UP 主占位头像。
          Image($r('app.media.app_icon')) // [T8] 引用本地 UP 主头像。
            .width(42) // 设置头像宽度。
            .height(42) // 设置头像高度。
            .borderRadius(21) // 裁成圆形。
            .objectFit(ImageFit.Cover) // 填满头像区域。
        } // 结束当前结构或调用。
        Text(this.heading) // 显示页面名。
          .fontColor(Colors.TEXT) // 使用白色。
          .fontSize(Sizes.TITLE) // 使用标题字号。
          .fontWeight(FontWeight.Bold) // 加粗标题。
        if (this.detail.length > 0) { // 有参数时才展示。
          Text(this.detail) // 显示收到的参数。
            .fontColor(Colors.MUTED) // 使用次要颜色。
            .fontSize(Sizes.SMALL) // 使用小号字。
            .textAlign(TextAlign.Center) // 居中显示。
        } // 结束当前结构或调用。
        if (this.actionText.length > 0) { // 有后续动作时显示按钮。
          Button(this.actionText) // 显示演示入口。
            .backgroundColor(Colors.CARD) // 使用卡片背景。
            .fontColor(Colors.TEXT) // 使用白字。
            .onClick((): void => this.onAction()) // 将点击交给使用方。
        } // 结束当前结构或调用。
      } // 结束当前结构或调用。
      .padding(Sizes.SIDE) // 为居中内容保留边距。
      Button('‹') // 显示统一的返回符号。
        .width(44) // 设置触控宽度。
        .height(44) // 设置触控高度。
        .fontSize(28) // 放大返回符号。
        .fontColor(Colors.TEXT) // 使用白色。
        .backgroundColor(Colors.CARD) // 使用深色底。
        .accessibilityText('返回') // 为读屏提供可读名称。
        .align(Alignment.TopStart) // 放在页面左上方。
        .margin(Sizes.SIDE) // 与页面边缘留出间距。
        .onClick((): void => this.onReturn()) // 执行组件返回或页面返回。
    } // 结束当前结构或调用。
    .width('100%') // 填满宽度。
    .height('100%') // 填满高度。
    .backgroundColor(Colors.PAGE) // 设置深色背景。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
