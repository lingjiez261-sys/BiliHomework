// 引入统一配色和尺寸。
import { Colors, Sizes } from '../common/Constants'; // 引入本文件使用的类型或组件。

// 可以放在各个暂时没有数据的页面中央。
@Component // 声明自定义组件。
export struct EmptyView { // 定义 ArkUI 组件。
  @Prop message: string = '待实现'; // 允许页面提供空态说明。

  build() { // 定义 build 方法。
    Column({ space: Sizes.GAP }) { // 竖直排列插图和文字。
      Image($r('app.media.app_icon')) // [T8] 使用模板自带的本地图片。
        .width(48) // 设置插图宽度。
        .height(48) // 设置插图高度。
        .objectFit(ImageFit.Contain) // 保留原图比例。
        .opacity(0.30) // 降低透明度表现空态。
      Text(this.message) // 显示当前空态文字。
        .fontSize(Sizes.BODY) // 使用正文字号。
        .fontColor(Colors.MUTED) // 使用次要文字颜色。
    } // 结束当前结构或调用。
    .width('100%') // 占满可用宽度。
    .height('100%') // 占满当前内容区。
    .justifyContent(FlexAlign.Center) // 垂直居中。
    .alignItems(HorizontalAlign.Center) // 水平居中。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
