import { MockData } from '../mock/MockData'; // 读取本地第 401 期数据。
import { NavPathParam, WeeklyItem } from '../model/Models'; // 复用页面参数和视频模型。
import { CoverPlaceholder } from '../components/CoverPlaceholder'; // 绘制渐变封面。

@Entry // 注册每周必看路由页。
@Component // 使用 ArkUI 声明式界面。
struct WeeklyPage { // 定义 ArkUI 组件。
  @State subscribed: boolean = false; // 保存本次页面的订阅状态。

  private openVideo(item: WeeklyItem): void { // 定义 openVideo 方法。
    const params: NavPathParam = { videoId: item.id, title: item.title }; // 构造详情页需要的参数。
    this.getUIContext().getRouter().pushUrl({ url: 'pages/VideoDetailPage', params: params }); // 打开视频详情。
  } // 结束当前结构或调用。

  @Builder // 绘制一张白色周刊卡片。
  weeklyCard(item: WeeklyItem) { // 完成当前数据处理或界面配置。
    Column({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
      Row({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
        CoverPlaceholder({ label: item.coverLabel, startColor: item.coverStart, // 完成当前数据处理或界面配置。
          endColor: item.coverEnd, duration: item.duration, coverHeight: 68 }) // 设置 endColor 字段的值。
          .width(120).height(68).borderRadius(8).clip(true) // 封面固定为 120×68vp。
        Column({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
          Text(item.title).fontSize(15).fontWeight(FontWeight.Bold).fontColor('#121212') // 显示对应的文字内容。
            .maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis }).width('100%') // 视频标题最多两行。
          Text(item.upName).fontSize(13).fontColor('#666666').width('100%') // 显示 UP 主。
          Text((item.viewCount / 10000).toFixed(1) + '万观看 · ' + item.dateText) // 显示对应的文字内容。
            .fontSize(12).fontColor('#999999').width('100%') // 显示精确到一位小数的观看量。
        }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 右侧内容填满余宽。
      }.width('100%') // 结束当前结构或调用。
      Row().width('100%').height(0.5).backgroundColor('#E8E8E8') // 分隔引语。
      Text('「' + item.quote + '」').fontSize(12).fontColor('#999999') // 显示对应的文字内容。
        .width('100%').maxLines(2) // 展示本期编辑推荐语。
    }.width('100%').padding(12).borderRadius(12).backgroundColor(Color.White) // 结束当前结构或调用。
    .onClick(() => { this.openVideo(item); }) // 整张卡进入对应视频详情。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Column() { // 构建对应的 ArkUI 界面组件。
      Row() { // 顶部返回、标题和订阅按钮。
        Text('‹').width(42).fontSize(24).fontColor(Color.White) // 显示对应的文字内容。
          .onClick(() => { this.getUIContext().getRouter().back(); }) // 返回来源页。
        Blank() // 推动标题靠近中间。
        Text('每周必看').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
        Blank() // 为右侧按钮留出空间。
        Button(this.subscribed ? '已订阅' : '＋ 订阅').height(30).fontSize(12) // 绘制并绑定按钮操作。
          .fontColor(this.subscribed ? '#FF9500' : Color.White) // 设置文字颜色。
          .backgroundColor(this.subscribed ? Color.White : Color.Transparent) // 设置组件背景颜色。
          .border({ width: 1, color: Color.White, radius: 15 }) // 设置当前组件的显示或交互属性。
          .onClick(() => { this.subscribed = !this.subscribed; }) // 切换订阅状态。
      }.width('100%').height(56).padding({ left: 16, right: 16 }) // 结束当前结构或调用。

      Scroll() { // 标题区和三张卡片一起上下滚动。
        Column({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
          Column({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
            Text('bilibili 每周必看').fontSize(32).fontWeight(FontWeight.Bold) // 显示对应的文字内容。
              .fontColor(Color.White).textAlign(TextAlign.Center) // 显示周刊主标题。
            Text('每周五 18:00 更新').fontSize(14).fontColor(Color.White) // 显示更新时间。
            Text(MockData.weeklyHeader + ' ⌄').fontSize(15).fontColor(Color.White) // 显示对应的文字内容。
              .onClick(() => { this.getUIContext().getPromptAction().showToast({ // 绑定用户点击后的操作。
                message: '当前为' + MockData.weeklyHeader // 设置 message 字段的值。
              }); }) // 点击期数时展示当前主题。
          }.width('100%').padding({ top: 24, bottom: 24 }) // 结束当前结构或调用。
          ForEach(MockData.weeklyList, (item: WeeklyItem) => { // 按数据逐项构建界面。
            this.weeklyCard(item) // 逐项生成三张白色卡片。
          }, (item: WeeklyItem): string => item.id) // 结束当前结构或调用。
        }.width('100%').padding({ left: 16, right: 16, bottom: 24 }) // 结束当前结构或调用。
      }.width('100%').layoutWeight(1).scrollBar(BarState.Off) // 结束当前结构或调用。
    }.width('100%').height('100%') // 结束当前结构或调用。
    .linearGradient({ angle: 180, colors: [['#FFB800', 0], ['#FF9500', 1]] }) // 黄色渐变铺满整页。
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM]) // 延伸到系统安全区。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
