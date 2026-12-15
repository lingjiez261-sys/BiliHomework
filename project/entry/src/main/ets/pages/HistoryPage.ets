import { Colors, Paths } from '../common/Constants'; // 统一主题与导航名称。
import { DatabaseHelper } from '../common/DatabaseHelper'; // 查询和删除历史。
import { EmptyView } from '../components/EmptyView'; // 空列表提示。
import { CoverPlaceholder } from '../components/CoverPlaceholder'; // 渐变封面。
import { HistoryRow, NavPathParam } from '../model/Models'; // 数据库行与导航参数。
import { VideoDestination } from './VideoDetailPage'; // 独立路由页注册视频目的地。

@Component // 声明自定义组件。
struct HistoryContent { // 定义 ArkUI 组件。
  @State historyList: HistoryRow[] = []; // 数据库查询结果。
  @State selectedTab: string = '全部'; // 切换分类样式。
  @StorageLink('historyRevision') @Watch('reload') revision: number = 0; // 详情保存后刷新仍在栈中的列表。
  private tabs: string[] = ['全部', '视频', '直播']; // 三个分类。
  onReturn: () => void = (): void => {}; // 由外层决定返回方式。
  onOpen: (param: NavPathParam) => void = (_param: NavPathParam): void => {}; // 组件导航入口。

  aboutToAppear(): void { this.reload(); } // 每次进入重新读取数据库。

  private async reload(): Promise<void> { // 定义 reload 方法。
    this.historyList = await DatabaseHelper.queryHistory(); // 获取持久化数据。
  } // 结束当前结构或调用。

  private async remove(videoId: string): Promise<void> { // 定义 remove 方法。
    await DatabaseHelper.deleteHistory(videoId); // 删除同一视频的观看记录。
    await this.reload(); // 用数据库结果刷新界面。
    this.getUIContext().getPromptAction().showToast({ message: '已删除' }); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。

  private confirmClear(): void { // 定义 confirmClear 方法。
    AlertDialog.show({ // 完成当前数据处理或界面配置。
      title: '清空历史记录', message: '确定清空全部观看记录吗？', // 设置 title 字段的值。
      primaryButton: { value: '取消', action: (): void => {} }, // 设置 primaryButton 字段的值。
      secondaryButton: { value: '清空', action: (): void => { this.clearAll(); } } // 设置 secondaryButton 字段的值。
    }); // 先确认再执行清空。
  } // 结束当前结构或调用。

  private async clearAll(): Promise<void> { // 定义 clearAll 方法。
    await DatabaseHelper.clearHistory(); // 删除历史表全部记录。
    this.historyList = []; // 立即显示空态。
    this.getUIContext().getPromptAction().showToast({ message: '已清空' }); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。

  private two(n: number): string { // 定义 two 方法。
    return (n < 10 ? '0' : '') + n.toString(); // 返回当前方法的处理结果。
  } // 结束当前结构或调用。

  private progressText(item: HistoryRow): string { // 定义 progressText 方法。
    const seconds = Math.max(0, Math.floor(item.progressSec)); // 保存本次计算或查询的结果。
    if (seconds >= 180) { return '已看完'; } // 根据当前条件选择处理分支。
    return this.two(Math.floor(seconds / 60)) + ':' + this.two(seconds % 60) + '/03:00'; // 返回当前方法的处理结果。
  } // 结束当前结构或调用。

  private watchedAt(time: number): string { // 定义 watchedAt 方法。
    const date = new Date(time); // 保存本次计算或查询的结果。
    return date.getFullYear() + '-' + this.two(date.getMonth() + 1) + '-' + // 返回当前方法的处理结果。
      this.two(date.getDate()) + ' ' + this.two(date.getHours()) + ':' + this.two(date.getMinutes()); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。

  @Builder // 声明可复用的界面构建方法。
  historyRow(item: HistoryRow) { // 完成当前数据处理或界面配置。
    Row({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
      Stack({ alignContent: Alignment.BottomEnd }) { // 构建对应的 ArkUI 界面组件。
        CoverPlaceholder({ label: '', coverHeight: 80 }) // 完成当前数据处理或界面配置。
        Text(item.title).width('100%').height(80).padding({ left: 8, right: 8, bottom: 18 }) // 显示对应的文字内容。
          .textAlign(TextAlign.Center).fontSize(13).fontColor(Color.White).maxLines(2) // 设置当前组件的显示或交互属性。
          .textOverflow({ overflow: TextOverflow.Ellipsis }) // 设置当前组件的显示或交互属性。
        Text(this.progressText(item)).fontSize(11).fontColor(Color.White) // 显示对应的文字内容。
          .backgroundColor('#CC000000').padding({ left: 4, right: 4, top: 1, bottom: 1 }) // 设置组件背景颜色。
          .borderRadius(4).margin(4) // 设置组件的圆角。
      }.width(140).height(80).borderRadius(6).clip(true) // 结束当前结构或调用。
      .onClick(() => { // 绑定用户点击后的操作。
        const param: NavPathParam = { videoId: item.videoId, title: item.title }; // 保存本次计算或查询的结果。
        this.onOpen(param); // 封面区域负责打开详情，避免删除按钮冒泡跳转。
      }) // 结束当前结构或调用。
      Column({ space: 7 }) { // 构建对应的 ArkUI 界面组件。
        Text(item.title).fontSize(14).fontColor(Color.White).maxLines(2) // 显示对应的文字内容。
          .textOverflow({ overflow: TextOverflow.Ellipsis }) // 设置当前组件的显示或交互属性。
        Text('UP ' + DatabaseHelper.historyAuthor(item.videoId, item.upName)).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis }).fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
        Text(this.watchedAt(item.watchTime)).fontSize(11).fontColor(Colors.MUTED) // 显示对应的文字内容。
      }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
      .onClick(() => { // 绑定用户点击后的操作。
        const param: NavPathParam = { videoId: item.videoId, title: item.title }; // 保存本次计算或查询的结果。
        this.onOpen(param); // 标题区域负责打开详情。
      }) // 结束当前结构或调用。
      Text('删除').fontSize(12).fontColor(Colors.BRAND) // 显示对应的文字内容。
        .onClick(() => { this.remove(item.videoId); }) // 绑定用户点击后的操作。
    }.width('100%').height(98).padding({ left: 16, right: 16 }) // 结束当前结构或调用。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Column() { // 构建对应的 ArkUI 界面组件。
      Row() { // 构建对应的 ArkUI 界面组件。
        Text('‹').fontSize(24).fontColor(Color.White).width(38).onClick(() => { this.onReturn(); }) // 显示对应的文字内容。
        Blank() // 完成当前数据处理或界面配置。
        Text('历史记录').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
        Blank() // 完成当前数据处理或界面配置。
        Text('⌕').fontSize(22).fontColor(Color.White).width(32) // 显示对应的文字内容。
          .onClick(() => { this.getUIContext().getPromptAction().showToast({ message: '搜索历史记录' }); }) // 绑定用户点击后的操作。
        Text('⋮').fontSize(22).fontColor(Color.White).width(32).onClick(() => { this.confirmClear(); }) // 显示对应的文字内容。
      }.width('100%').height(56).padding({ left: 16, right: 16 }) // 结束当前结构或调用。
      Row({ space: 28 }) { // 构建对应的 ArkUI 界面组件。
        ForEach(this.tabs, (name: string) => { // 按数据逐项构建界面。
          Column({ space: 4 }) { // 构建对应的 ArkUI 界面组件。
            Text(name).fontSize(this.selectedTab === name ? 16 : 15) // 显示对应的文字内容。
              .fontWeight(this.selectedTab === name ? FontWeight.Bold : FontWeight.Normal) // 设置当前组件的显示或交互属性。
              .fontColor(this.selectedTab === name ? Colors.BRAND : Colors.MUTED) // 设置文字颜色。
            Row().width(20).height(3).borderRadius(2) // 构建对应的 ArkUI 界面组件。
              .backgroundColor(this.selectedTab === name ? Colors.BRAND : Color.Transparent) // 设置组件背景颜色。
          }.onClick(() => { this.selectedTab = name; }) // 三类按需求共用记录。
        }, (name: string): string => name) // 结束当前结构或调用。
      }.width('100%').height(44).padding({ left: 16 }) // 结束当前结构或调用。
      Text('最近观看').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
        .width('100%').padding({ left: 16, top: 12, bottom: 8 }) // 设置组件占用的尺寸。
      if (this.historyList.length > 0) { // 根据当前条件选择处理分支。
        List() { // 构建对应的 ArkUI 界面组件。
          ForEach(this.historyList, (item: HistoryRow) => { // 按数据逐项构建界面。
            ListItem() { this.historyRow(item) } // 创建列表中的一项。
          }, (item: HistoryRow): string => item.id.toString() + ':' + item.progressSec + ':' + item.watchTime) // 结束当前结构或调用。
        }.width('100%').layoutWeight(1).scrollBar(BarState.Off) // 结束当前结构或调用。
      } else { // 结束当前结构或调用。
        Column({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
          EmptyView({ message: '还没有观看记录' }) // 完成当前数据处理或界面配置。
          Button('去首页看看').onClick(() => { this.onReturn(); }) // 绘制并绑定按钮操作。
        }.layoutWeight(1).width('100%') // 结束当前结构或调用。
      } // 结束当前结构或调用。
    }.width('100%').height('100%').backgroundColor(Colors.PAGE) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。

@Component // 声明自定义组件。
export struct HistoryDestination { // 定义 ArkUI 组件。
  @Consume('biliPathStack') pathStack: NavPathStack; // 读取上层共享的状态。
  build() { // 定义 build 方法。
    NavDestination() { // 构建对应的 ArkUI 界面组件。
      HistoryContent({ onReturn: (): void => { this.pathStack.pop(); }, // 完成当前数据处理或界面配置。
        onOpen: (param: NavPathParam): void => { this.pathStack.pushPathByName(Paths.VIDEO, param); } }) // 设置 onOpen 字段的值。
    }.hideTitleBar(true) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。

@Entry // 声明页面入口。
@Component // 声明自定义组件。
struct HistoryPage { // 定义 ArkUI 组件。
  @Provide('biliPathStack') pathStack: NavPathStack = new NavPathStack(); // 向子组件提供共享状态。
  @Builder // 声明可复用的界面构建方法。
  pageMap(name: string, _param: Object) { // 完成当前数据处理或界面配置。
    if (name === Paths.VIDEO) { VideoDestination() } // 根据当前条件选择处理分支。
  } // 结束当前结构或调用。
  build() { // 定义 build 方法。
    Navigation(this.pathStack) { // 构建对应的 ArkUI 界面组件。
      HistoryContent({ onReturn: (): void => { this.getUIContext().getRouter().back(); }, // 完成当前数据处理或界面配置。
        onOpen: (param: NavPathParam): void => { this.pathStack.pushPathByName(Paths.VIDEO, param); } }) // 设置 onOpen 字段的值。
    }.mode(NavigationMode.Stack).hideTitleBar(true).navDestination(this.pageMap) // 结束当前结构或调用。
    .width('100%').height('100%') // 设置组件占用的尺寸。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
