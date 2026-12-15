// 引入统一配色和尺寸。
import { Colors, Sizes } from '../common/Constants'; // 引入本文件使用的类型或组件。

// 可重复使用的本地渐变封面。
@Component // 声明自定义组件。
export struct CoverPlaceholder { // 定义 ArkUI 组件。
  @Prop label: string = ''; // 封面中央文字。
  @Prop startColor: string = '#524886'; // 渐变起点。
  @Prop endColor: string = '#272541'; // 渐变终点。
  @Prop duration: string = ''; // 可选时长，空串时隐藏角标。
  @Prop coverHeight: number = 100; // 允许使用方设置封面高度。

  build() { // 定义 build 方法。
    Stack({ alignContent: Alignment.Center }) { // [T9] 标题和时长叠放在同一封面上。
      Text(this.label) // 显示封面文字。
        .fontSize(Sizes.TITLE) // 使用标题字号。
        .fontWeight(FontWeight.Bold) // 标题加粗。
        .fontColor(Colors.TEXT) // 使用白色文字。
        .textAlign(TextAlign.Center) // 文字居中。
        .maxLines(2) // 最多显示两行。
        .textOverflow({ overflow: TextOverflow.Ellipsis }) // 长标题结尾显示省略号。
        .margin({ left: 8, right: 8 }) // 给左右留白。
      if (this.duration.length > 0) { // 有时长时才显示角标。
        Text(this.duration) // 显示格式化时长。
          .fontSize(Sizes.SMALL) // 使用辅助字号。
          .fontColor(Colors.TEXT) // 使用白字。
          .backgroundColor('#99000000') // 增加半透明深色底。
          .padding({ left: 4, right: 4, top: 1, bottom: 1 }) // 给角标文字留白。
          .borderRadius(4) // 设置角标圆角。
          .align(Alignment.BottomEnd) // 放到右下角。
          .margin(4) // 与封面边缘留出距离。
      } // 结束当前结构或调用。
    } // 结束当前结构或调用。
    .width('100%') // 占满父组件可用宽度。
    .height(this.coverHeight) // 使用传入高度。
    .linearGradient({ angle: 135, colors: [[this.startColor, 0], [this.endColor, 1]] }) // 绘制双色渐变。
    .borderRadius(Sizes.RADIUS) // 使用统一圆角。
    .clip(true) // 将所有内容裁剪在圆角内。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
