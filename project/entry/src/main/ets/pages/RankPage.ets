import { Colors } from '../common/Constants'; // 使用统一主题配色。
import { MockData } from '../mock/MockData'; // 读取三条榜单及分组数据。
import { NavPathParam, RankItem } from '../model/Models'; // 使用榜单和路由参数模型。
import { RankRow } from '../components/RankRow'; // 复用榜单视频行。

@Entry // 注册排行榜页面路由。
@Component // 页面采用 ArkUI 声明式布局。
struct RankPage { // 定义 ArkUI 组件。
  @State selectedTab: string = '全站'; // 保存当前榜单分类。
  @State expanded: boolean = false; // 控制第一名的补充视频。
  private tabs: string[] = ['全站', '番剧', '国创']; // 三个可切换分类。

  private toast(message: string): void { // 定义 toast 方法。
    this.getUIContext().getPromptAction().showToast({ message: message }); // 显示轻提示。
  } // 结束当前结构或调用。

  private openExtra(item: RankItem): void { // 定义 openExtra 方法。
    const params: NavPathParam = { videoId: item.id, title: item.title }; // 组织详情参数。
    this.getUIContext().getRouter().pushUrl({ url: 'pages/VideoDetailPage', params: params }); // 页面路由跳转。
  } // 结束当前结构或调用。

  @Builder // 绘制第一名 UP 主的补充视频。
  extraRow(item: RankItem) { // 完成当前数据处理或界面配置。
    Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
      Stack() { // 小封面用渐变色块绘制。
        Row().width(40).height(22).borderRadius(3) // 构建对应的 ArkUI 界面组件。
          .linearGradient({ angle: 135, colors: [['#524886', 0], ['#272541', 1]] }) // 设置当前组件的显示或交互属性。
      } // 结束当前结构或调用。
      Text(item.title).fontSize(12).fontColor(Colors.MUTED).maxLines(1) // 显示对应的文字内容。
        .textOverflow({ overflow: TextOverflow.Ellipsis }).layoutWeight(1) // 设置当前组件的显示或交互属性。
      Text('›').fontSize(18).fontColor(Colors.MUTED) // 展示进入标记。
    }.height(36).width('100%').padding({ left: 52, right: 16 }) // 结束当前结构或调用。
    .onClick(() => { this.openExtra(item); }) // 打开选中的补充视频。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Column() { // 页面从上到下排布。
      Row() { // 顶部标题栏。
        Text('‹').width(38).fontSize(24).fontColor(Color.White) // 显示对应的文字内容。
          .onClick(() => { this.getUIContext().getRouter().back(); }) // 返回来源页。
        Blank() // 将标题推到中间。
        Text('全区排行榜').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
        Blank() // 与左侧返回区域保持平衡。
        Text('⬇').fontSize(20).fontColor(Color.White).width(32) // 显示对应的文字内容。
          .onClick(() => { this.toast('下载功能开发中'); }) // 下载入口占位。
        Text('⌕').fontSize(24).fontColor(Color.White).width(32) // 显示对应的文字内容。
          .onClick(() => { this.getUIContext().getRouter().pushUrl({ url: 'pages/SearchPage' }); }) // 榜单也可进入搜索页。
      }.width('100%').height(56).padding({ left: 16, right: 16 }) // 结束当前结构或调用。

      Scroll() { // 三个分类可以横向滑动。
        Row({ space: 26 }) { // 构建对应的 ArkUI 界面组件。
          ForEach(this.tabs, (tab: string) => { // 按数据逐项构建界面。
            Column({ space: 4 }) { // 构建对应的 ArkUI 界面组件。
              Text(tab).fontSize(this.selectedTab === tab ? 16 : 15) // 显示对应的文字内容。
                .fontWeight(this.selectedTab === tab ? FontWeight.Bold : FontWeight.Normal) // 设置当前组件的显示或交互属性。
                .fontColor(this.selectedTab === tab ? Colors.BRAND : Colors.MUTED) // 设置文字颜色。
              Row().width(18).height(3).borderRadius(2) // 构建对应的 ArkUI 界面组件。
                .backgroundColor(this.selectedTab === tab ? Colors.BRAND : Color.Transparent) // 设置组件背景颜色。
            }.height(44).justifyContent(FlexAlign.Center) // 结束当前结构或调用。
            .onClick(() => { this.selectedTab = tab; }) // 更新选中状态。
          }, (tab: string): string => tab) // 结束当前结构或调用。
        }.padding({ left: 16, right: 16 }) // 结束当前结构或调用。
      }.width('100%').height(44).scrollable(ScrollDirection.Horizontal).scrollBar(BarState.Off) // 结束当前结构或调用。
      Row().width('100%').height(0.5).backgroundColor(Colors.LINE) // 分类分割线。

      Scroll() { // 外层负责排行榜的纵向滚动。
        Column() { // 构建对应的 ArkUI 界面组件。
          List() { // 三个榜单条目。
            ForEach(MockData.rankList, (item: RankItem, index: number) => { // 按数据逐项构建界面。
              ListItem() { // 创建列表中的一项。
                Column() { // 构建对应的 ArkUI 界面组件。
                  RankRow({ item: item }) // 绘制当前排名的视频行。
                  if (index === 0) { // 仅第一条带展开区域。
                    Text(this.expanded ? '收起此UP主上榜视频 ⌃' : '显示此UP主全部上榜视频 ⌄') // 显示对应的文字内容。
                      .width('100%').height(36).fontSize(12).fontColor(Colors.MUTED) // 设置组件占用的尺寸。
                      .textAlign(TextAlign.Center) // 设置当前组件的显示或交互属性。
                      .onClick(() => { this.expanded = !this.expanded; }) // 展开或收起。
                    if (this.expanded) { // 展示三条额外视频。
                      ForEach(MockData.upExtraList, (extra: RankItem) => { // 按数据逐项构建界面。
                        this.extraRow(extra) // 调用当前组件的方法完成操作。
                      }, (extra: RankItem): string => extra.id) // 结束当前结构或调用。
                    } // 结束当前结构或调用。
                  } // 结束当前结构或调用。
                } // 结束当前结构或调用。
              } // 结束当前结构或调用。
            }, (item: RankItem): string => item.id) // 结束当前结构或调用。
          }.width('100%').height(this.expanded ? 480 : 370) // 结束当前结构或调用。
          .enableScrollInteraction(false).scrollBar(BarState.Off) // 设置当前组件的显示或交互属性。
        }.width('100%') // 结束当前结构或调用。
      }.width('100%').layoutWeight(1).scrollBar(BarState.Off) // 结束当前结构或调用。
    }.width('100%').height('100%').backgroundColor(Colors.PAGE) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
