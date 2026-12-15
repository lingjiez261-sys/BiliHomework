import { Colors } from '../common/Constants'; // 统一深色主题。
import { NavPathParam, RankItem } from '../model/Models'; // 复用排行榜及路由参数模型。
import { CoverPlaceholder } from './CoverPlaceholder'; // 复用渐变封面。

@Component // 榜单中的单条视频。
export struct RankRow { // 定义 ArkUI 组件。
  @Prop item: RankItem; // 父页面传入的条目。
  @State coverWidth: number = 128; // 用实际宽度计算封面高度。
  private starts: string[] = ['#524886', '#245970', '#84485D']; // 三组封面起色。
  private ends: string[] = ['#272541', '#162E48', '#412A43']; // 三组封面终色。

  build() { // 定义 build 方法。
    Row({ space: 8 }) { // 名次、封面和文字从左到右排列。
      Text(this.item.rank.toString()).width(28).fontSize(14).fontWeight(FontWeight.Bold) // 显示对应的文字内容。
        .fontColor(this.item.rank === 1 ? '#FFD700' : this.item.rank === 2 ? '#C0C0C0' : '#CD7F32') // 设置文字颜色。
        .textAlign(TextAlign.Center) // 用颜色区分前三名。
      Stack() { // 把时长角标叠在渐变封面上。
        CoverPlaceholder({ label: '', startColor: this.starts[this.item.coverIndex], // 完成当前数据处理或界面配置。
          endColor: this.ends[this.item.coverIndex], coverHeight: this.coverWidth * 9 / 16 }) // 设置 endColor 字段的值。
        Text(this.item.duration).fontSize(10).fontColor(Color.White) // 显示对应的文字内容。
          .backgroundColor('#99000000').padding({ left: 4, right: 4 }) // 设置组件背景颜色。
          .borderRadius(3).align(Alignment.BottomEnd).margin(4) // 时长位于右下角。
      }.width('36%').aspectRatio(16 / 9).borderRadius(6).clip(true) // 结束当前结构或调用。
      .onAreaChange((_old: Area, area: Area) => { this.coverWidth = Number(area.width); }) // 设置当前组件的显示或交互属性。
      Column({ space: 6 }) { // 显示视频信息。
        Text(this.item.title).fontSize(14).fontColor(Color.White).maxLines(2) // 显示对应的文字内容。
          .textOverflow({ overflow: TextOverflow.Ellipsis }).width('100%') // 设置当前组件的显示或交互属性。
        Row({ space: 4 }) { // 小圆色块和 UP 主。
          Row().width(12).height(12).borderRadius(6) // 构建对应的 ArkUI 界面组件。
            .backgroundColor(this.starts[this.item.coverIndex]) // 设置组件背景颜色。
          Text(this.item.upName).fontSize(12).fontColor(Colors.MUTED).maxLines(1) // 显示对应的文字内容。
        } // 结束当前结构或调用。
        Text(this.item.playCount + '播放 · ' + this.item.danmakuCount + '弹幕') // 显示对应的文字内容。
          .fontSize(12).fontColor(Colors.MUTED).maxLines(1).width('100%') // 设置文字大小。
      }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
    }.width('100%').height(110).padding({ left: 12, right: 16 }) // 结束当前结构或调用。
    .onClick(() => { // 将当前视频编号与标题传给详情页。
      const params: NavPathParam = { videoId: this.item.id, title: this.item.title }; // 保存本次计算或查询的结果。
      this.getUIContext().getRouter().pushUrl({ url: 'pages/VideoDetailPage', params: params }); // 调用当前组件的方法完成操作。
    }) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
