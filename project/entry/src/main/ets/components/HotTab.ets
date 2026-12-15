import { Colors } from '../common/Constants'; // 读取统一配色。
import { VideoItem, NavPathParam } from '../model/Models'; // 复用视频和路由参数模型。
import { MockData } from '../mock/MockData'; // 读取热门榜单。
import { CoverPlaceholder } from './CoverPlaceholder'; // 复用渐变封面。

@Component // 榜单中的一行视频。
struct RankVideoRow { // 定义 ArkUI 组件。
  @Prop item: VideoItem; // 当前视频数据。
  @Prop rank: number; // 当前榜单名次。
  @State coverWidth: number = 150; // 实际封面宽度。

  build() { // 定义 build 方法。
    Row({ space: 10 }) { // 封面与说明左右排列。
      Stack() { // 将排名和时长叠在封面上。
        CoverPlaceholder({ label: '', startColor: this.item.coverStart, // 完成当前数据处理或界面配置。
          endColor: this.item.coverEnd, coverHeight: this.coverWidth * 9 / 16 }) // 绘制渐变封面。
        if (this.rank <= 3) { // 前三名添加奖牌。
          Text(this.rank.toString()).width(24).height(24).borderRadius(12) // 显示对应的文字内容。
            .textAlign(TextAlign.Center).fontSize(12).fontColor(Color.White) // 设置当前组件的显示或交互属性。
            .backgroundColor(this.rank === 1 ? '#FFD700' : this.rank === 2 ? '#C0C0C0' : '#CD7F32') // 设置组件背景颜色。
            .align(Alignment.TopStart).margin(4) // 放在封面左上角。
        } // 结束当前结构或调用。
        Text(this.item.duration).fontSize(10).fontColor(Color.White) // 显示对应的文字内容。
          .backgroundColor('#99000000').borderRadius(3).padding({ left: 4, right: 4 }) // 设置组件背景颜色。
          .align(Alignment.BottomEnd).margin(4) // 放在封面右下角。
      }.width('40%').aspectRatio(16 / 9).borderRadius(6).clip(true) // 结束当前结构或调用。
      .onAreaChange((_old: Area, area: Area) => { this.coverWidth = Number(area.width); }) // 同步封面高度。
      Column({ space: 4 }) { // 显示标题、作者和播放信息。
        Text(this.item.title).fontSize(14).fontColor(Color.White).maxLines(2) // 显示对应的文字内容。
          .textOverflow({ overflow: TextOverflow.Ellipsis }).width('100%') // 限制标题两行。
        Text(this.item.upName).fontSize(12).fontColor(Colors.MUTED).width('100%') // 显示 UP 主。
        Text(this.item.playCount + '播放 · 昨天 04:32').fontSize(11) // 显示对应的文字内容。
          .fontColor(Colors.MUTED).width('100%') // 显示播放量和时间。
        if (this.rank <= 2) { // 为前两条添加彩色标签。
          Text(this.rank === 1 ? '人气飙升' : '百万播放').fontSize(10) // 显示对应的文字内容。
            .fontColor(this.rank === 1 ? Colors.BRAND : '#FF9500') // 设置文字颜色。
            .backgroundColor(this.rank === 1 ? '#44FB7299' : '#44FF9500') // 设置组件背景颜色。
            .padding({ left: 5, right: 5, top: 2, bottom: 2 }).borderRadius(4) // 设置组件的间距。
        } // 结束当前结构或调用。
      }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
    }.width('100%').height(112).padding({ left: 16, right: 16 }) // 固定榜单行高度。
    .onClick(() => { // 点击时传递当前视频编号。
      const params: NavPathParam = { videoId: this.item.id, title: this.item.title }; // 保存本次计算或查询的结果。
      this.getUIContext().getRouter().pushUrl({ url: 'pages/VideoDetailPage', params: params }); // 调用当前组件的方法完成操作。
    }) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。

@Component // 首页热门分类内容。
export struct HotTab { // 定义 ArkUI 组件。
  @State rankTab: string = '全站'; // 当前选择的榜单。
  @State hotList: VideoItem[] = MockData.hotList.slice(); // 当前显示的热门视频。
  @State page: number = 1; // 已加载页数。
  @State loading: boolean = false; // 防止重复触底请求。
  private chips: string[] = ['全站', '番剧', '国创']; // 三种榜单选项。
  private timerId: number = -1; // 延迟加载的计时器。

  private loadMore(): void { // 定义 loadMore 方法。
    if (this.loading || this.page >= 3) { // 加载中或三页完成时停止。
      return; // 完成当前数据处理或界面配置。
    } // 结束当前结构或调用。
    this.loading = true; // 显示加载提示。
    this.timerId = setTimeout(() => { // 更新当前组件的状态或数据。
      const offset: number = (this.page - 1) * 6; // 每次追加六条。
      this.hotList = this.hotList.concat(MockData.moreVideos.slice(offset, offset + 6)); // 生成新数组以刷新界面。
      this.page++; // 更新页数。
      this.loading = false; // 结束加载状态。
    }, 300); // 结束当前结构或调用。
  } // 结束当前结构或调用。

  aboutToDisappear(): void { // 定义 aboutToDisappear 方法。
    clearTimeout(this.timerId); // 离开页面时清理待执行任务。
  } // 结束当前结构或调用。

  @Builder // 绘制顶部的快捷入口。
  shortcut(label: string, icon: string, first: string, second: string, page: string) { // 完成当前数据处理或界面配置。
    Column({ space: 6 }) { // 构建对应的 ArkUI 界面组件。
      Stack({ alignContent: Alignment.TopEnd }) { // 叠放圆形入口和更新标记。
        Text(icon).width(56).height(56).borderRadius(28).fontSize(26) // 显示对应的文字内容。
          .textAlign(TextAlign.Center).fontColor(Color.White) // 设置当前组件的显示或交互属性。
          .linearGradient({ angle: 135, colors: [[first, 0], [second, 1]] }) // 设置当前组件的显示或交互属性。
        if (label === '每周必看') { // 每周必看显示更新提醒。
          Text('更新啦').fontSize(9).fontColor(Color.White).backgroundColor('#E8455B') // 显示对应的文字内容。
            .padding({ left: 3, right: 3 }).borderRadius(5).align(Alignment.TopEnd) // 设置组件的间距。
        } // 结束当前结构或调用。
      } // 结束当前结构或调用。
      Text(label).fontSize(12).fontColor('#CCCCCC') // 显示入口名称。
    }.width(88).onClick(() => { // 结束当前结构或调用。
      if (page.length > 0) { // 已有页面直接打开。
        this.getUIContext().getRouter().pushUrl({ url: page }); // 调用当前组件的方法完成操作。
      } else { // 预留入站必刷入口。
        this.getUIContext().getPromptAction().showToast({ message: '功能开发中' }); // 调用当前组件的方法完成操作。
      } // 结束当前结构或调用。
    }) // 结束当前结构或调用。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Scroll() { // 整个热门页由外层容器滚动。
      Column() { // 构建对应的 ArkUI 界面组件。
        Row() { // 顶部三个圆形入口。
          this.shortcut('排行榜', '▥', '#FB7299', '#FF9DBF', 'pages/RankPage') // 调用当前组件的方法完成操作。
          this.shortcut('每周必看', '▦', '#FFB800', '#FF9500', 'pages/WeeklyPage') // 调用当前组件的方法完成操作。
          this.shortcut('入站必刷', '★', '#FF6B6B', '#FFA26B', '') // 调用当前组件的方法完成操作。
        }.width('100%').justifyContent(FlexAlign.SpaceAround) // 结束当前结构或调用。
        .padding({ left: 16, right: 16, top: 14, bottom: 14 }) // 设置组件的间距。

        Row() { // 榜单标题和更多入口。
          Text('热门排行榜').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
          Blank() // 完成当前数据处理或界面配置。
          Text('更多榜单 ›').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
        }.width('100%').height(40).padding({ left: 16, right: 16 }) // 结束当前结构或调用。
        .onClick(() => { this.getUIContext().getRouter().pushUrl({ url: 'pages/RankPage' }); }) // 绑定用户点击后的操作。

        Scroll() { // 仅三个选项，仍支持横向滚动。
          Row({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
            ForEach(this.chips, (label: string) => { // 按数据逐项构建界面。
              Button(label).height(30).fontSize(13) // 绘制并绑定按钮操作。
                .fontColor(this.rankTab === label ? Color.White : Colors.MUTED) // 设置文字颜色。
                .backgroundColor(this.rankTab === label ? Colors.BRAND : Color.Transparent) // 设置组件背景颜色。
                .onClick(() => { // 绑定用户点击后的操作。
                  this.rankTab = label; // 切换榜单选中状态。
                  this.getUIContext().getPromptAction().showToast({ message: '已切换到' + label }); // 调用当前组件的方法完成操作。
                }) // 结束当前结构或调用。
            }, (label: string): string => label) // 结束当前结构或调用。
          } // 结束当前结构或调用。
        }.width('100%').scrollable(ScrollDirection.Horizontal).scrollBar(BarState.Off) // 结束当前结构或调用。
        .padding({ left: 16, right: 16, bottom: 8 }) // 设置组件的间距。

        List() { // 使用 List 展示榜单视频。
          ForEach(this.hotList, (item: VideoItem, index: number) => { // 按数据逐项构建界面。
            ListItem() { // 创建列表中的一项。
              RankVideoRow({ item: item, rank: index + 1 }) // 完成当前数据处理或界面配置。
            } // 结束当前结构或调用。
          }, (item: VideoItem): string => item.id) // 结束当前结构或调用。
        }.width('100%').height(Math.max(900, this.hotList.length * 112)) // 结束当前结构或调用。
        .enableScrollInteraction(false).scrollBar(BarState.Off) // 设置当前组件的显示或交互属性。
        .onReachEnd(() => { this.loadMore(); }) // 触底追加下一批数据。

        Text(this.page >= 3 ? '没有更多了' : this.loading ? '加载中…' : '上滑加载更多') // 显示对应的文字内容。
          .fontSize(12).fontColor(Colors.MUTED).height(32) // 告知加载状态。
      }.width('100%') // 结束当前结构或调用。
    }.width('100%').height('100%').scrollBar(BarState.Off) // 结束当前结构或调用。
    .onReachEnd(() => { this.loadMore(); }) // 外层滚动到底也触发加载。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
