// 复用工程的主题色、字号和主页路径。
import { Colors, Paths, Sizes } from '../common/Constants'; // 引入本文件使用的类型或组件。

@Entry // 注册开屏路由入口。
@Component // 使用 ArkUI 声明式布局。
struct Index { // 定义 ArkUI 组件。
  private timerId: number = -1; // [T10] 保存两秒后跳转的任务编号。
  private tickId: number = -1; // [T10] 保存一秒后刷新按钮的任务编号。
  private leaving: boolean = false; // 防止点击和超时同时发起跳转。
  @State seconds: number = 2; // 按钮初始显示剩余两秒。
  @State errorText: string = ''; // 显示启动或跳转失败的原因。
  @State storageReady: boolean = true; // 沿用第 0 段的存储初始化检查。

  aboutToAppear(): void { // 定义 aboutToAppear 方法。
    this.errorText = AppStorage.get<string>('biliStartupError') ?? ''; // 读取启动错误。
    this.storageReady = this.errorText.length === 0; // 确认数据库和首选项已就绪。
    if (!this.storageReady) { // 存储初始化失败时保留错误画面。
      return; // 避免打开依赖数据库的主页。
    } // 结束当前结构或调用。
    this.leaving = false; // 允许本次进入主页。
    this.seconds = 2; // 重置倒计时。
    this.tickId = setTimeout((): void => { // [T10] 一秒后刷新按钮文字。
      this.seconds = 1; // 显示剩余一秒。
    }, 1000); // 延迟单位为毫秒。
    this.timerId = setTimeout((): void => this.openHome(), 2000); // [T10] 两秒后自动跳转。
  } // 结束当前结构或调用。

  private clearTimers(): void { // 定义 clearTimers 方法。
    clearTimeout(this.tickId); // [T10] 取消倒计时文字刷新。
    clearTimeout(this.timerId); // [T10] 取消自动跳转。
    this.tickId = -1; // 清除刷新任务编号。
    this.timerId = -1; // 清除跳转任务编号。
  } // 结束当前结构或调用。

  aboutToDisappear(): void { // 定义 aboutToDisappear 方法。
    this.clearTimers(); // [T10] 离开开屏页时清理任务。
  } // 结束当前结构或调用。

  private openHome(): void { // 定义 openHome 方法。
    if (this.leaving || !this.storageReady) { // 拦住重复请求及存储异常时的跳转。
      return; // 保持当前状态。
    } // 结束当前结构或调用。
    this.leaving = true; // 在请求路由前锁住入口。
    this.clearTimers(); // 手动跳过时立即取消剩余任务。
    this.getUIContext().getRouter().replaceUrl({ url: Paths.HOME }).catch((error: Error): void => { // [T1] 用主页替换开屏页。
      this.leaving = false; // 路由失败时允许手动重试。
      this.errorText = '打开首页失败：' + error.message; // 显示失败原因。
    }); // 结束当前结构或调用。
  } // 结束当前结构或调用。

  @Builder // 声明可复用的界面构建方法。
  Character(symbol: string, light: string, dark: string) { // 完成当前数据处理或界面配置。
    Text(symbol) // 使用音符代表角色。
      .width(80).height(80) // 设置圆形的直径。
      .borderRadius(40) // 将方块裁成圆形。
      .clip(true) // 裁剪渐变边缘。
      .linearGradient({ angle: 145, colors: [[light, 0], [dark, 1]] }) // 绘制角色的蓝色渐变。
      .textAlign(TextAlign.Center) // 将音符居中。
      .fontSize(28).fontColor(Color.White) // 设置音符大小和颜色。
  } // 结束当前结构或调用。

  @Builder // 声明可复用的界面构建方法。
  FaceMark() { // 完成当前数据处理或界面配置。
    Row() // 绘制电视表情的一笔。
      .width(14).height(3) // 使用短横线形状。
      .borderRadius(2).backgroundColor(Colors.BRAND) // 使用粉色圆头线条。
  } // 结束当前结构或调用。

  @Builder // 声明可复用的界面构建方法。
  Television() { // 完成当前数据处理或界面配置。
    Stack() { // [T9] 叠放手臂、角色和小电视。
      Row() // 用细长矩形绘制举起的手臂。
        .width(4).height(70) // 设置手臂尺寸。
        .borderRadius(2).backgroundColor(Color.White) // 使用白色圆头线条。
        .rotate({ angle: 30 }) // 将手臂倾斜三十度。
        .translate({ x: 38, y: -68 }) // 从电视上沿向上伸出。
      Row() { // 将两个角色分别放到画面左右。
        this.Character('♪', '#789AFF', '#3C6FE0') // 左侧深蓝角色。
        this.Character('♫', '#B6E6FF', '#7FC4FF') // 右侧浅蓝角色。
      } // 结束当前结构或调用。
      .width('100%').constraintSize({ maxWidth: 294 }) // 窄屏跟随可用宽度。
      .justifyContent(FlexAlign.SpaceBetween) // 将两个圆推到两侧。
      .translate({ y: 20 }) // 让角色略低于电视中心。
      Column({ space: 3 }) { // 在电视内部排列标志和表情。
        Text('B') // 显示电视标志。
          .fontSize(40).fontWeight(FontWeight.Bold).fontColor(Colors.BRAND) // 设置粉色粗体。
        Row({ space: 10 }) { // 并排放置两条表情线。
          this.FaceMark() // 绘制左侧短线。
          this.FaceMark() // 绘制右侧短线。
        } // 结束当前结构或调用。
      } // 结束当前结构或调用。
      .width(140).height(110) // 设置电视机身大小。
      .justifyContent(FlexAlign.Center) // 将标志和表情垂直居中。
      .borderRadius(24).backgroundColor(Color.White) // 绘制白色圆角机身。
    } // 结束当前结构或调用。
    .width('100%').height(210) // 给上方手臂和两侧角色留出空间。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Column() { // 使用固定视口，无需滚动容器。
      Row() { // 将跳过按钮放在顶部。
        if (this.storageReady) { // 本地存储正常时提供跳转入口。
          Button(this.errorText.length > 0 ? '重试' : '跳过 ' + this.seconds + 's', { type: ButtonType.Capsule }) // 显示当前倒计时或重试。
            .height(34).fontSize(14) // 设置按钮高度和字号。
            .fontColor(Color.White).backgroundColor('#80000000') // 使用白字和半透明黑底。
            .onClick((): void => this.openHome()) // [T1] 点击立即跳转。
        } // 结束当前结构或调用。
      } // 结束当前结构或调用。
      .width('100%').height(40).justifyContent(FlexAlign.End) // 将按钮贴近右上角。
      Blank().layoutWeight(2) // 在插画上方保留弹性空间。
      this.Television() // 显示两个角色举起电视的构图。
      Blank().layoutWeight(3) // 下方留白稍多，使插画处于中上部。
      Text('bilibili') // 绘制底部署名。
        .fontSize(28).fontWeight(FontWeight.Bold).fontStyle(FontStyle.Italic) // 使用粗斜体表现艺术字。
        .fontColor(Colors.BRAND) // 使用主题粉色。
      Text('哔哩哔哩 · 鸿蒙大作业') // 显示课程副标题。
        .fontSize(Sizes.SMALL).fontColor(Colors.MUTED).margin({ top: 4 }) // 使用灰色小字。
      if (this.errorText.length > 0) { // 仅在启动或路由失败时显示原因。
        Text(this.errorText).fontSize(12).fontColor(Color.White).textAlign(TextAlign.Center) // 将错误信息居中显示。
      } // 结束当前结构或调用。
    } // 结束当前结构或调用。
    .width('100%').height('100%') // 填满应用窗口。
    .alignItems(HorizontalAlign.Center) // 插画和底部文字水平居中。
    .padding({ top: 40, left: Sizes.SIDE, right: Sizes.SIDE, bottom: 36 }) // 顶部保留 40vp 安全区。
    .linearGradient({ angle: 160, colors: [['#1A1A2E', 0], ['#121212', 1]] }) // 绘制全页深色渐变。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
