import { Colors } from '../common/Constants'; // 引入本文件需要的模型或组件。
import { MockData } from '../mock/MockData'; // 引入本文件需要的模型或组件。
import { VideoItem } from '../model/Models'; // 引入本文件需要的模型或组件。
import { BannerSwiper } from './BannerSwiper'; // 引入本文件需要的模型或组件。
import { VideoCard } from './VideoCard'; // 引入本文件需要的模型或组件。

@Component // 声明 ArkUI 组件、状态或构建器。
export struct RecommendTab { // 开始对应的布局或逻辑块。
  @State videoList: VideoItem[] = MockData.videoList.slice(); // 声明 ArkUI 组件、状态或构建器。
  @State isRefreshing: boolean = false; // 声明 ArkUI 组件、状态或构建器。
  @State page: number = 1; // 声明 ArkUI 组件、状态或构建器。
  @State loading: boolean = false; // 声明 ArkUI 组件、状态或构建器。
  @State widthVp: number = 360; // 声明 ArkUI 组件、状态或构建器。
  private scroll: Scroller = new Scroller(); // 保存本组件使用的数据或配置。
  private loadTimer: number = -1; // 保存本组件使用的数据或配置。
  private refreshTimer: number = -1; // 保存本组件使用的数据或配置。

  private cardWidth(): number { // 保存本组件使用的数据或配置。
    return Math.max(1, (this.widthVp - 42) / 2); // 返回计算结果。
  } // 结束当前结构或调用。

  private flowHeight(): number { // 保存本组件使用的数据或配置。
    const columns: number[] = [0, 0]; // 创建有明确类型的局部数据。
    for (const item of this.videoList) { // 逐项处理本地数据。
      const col: number = columns[0] <= columns[1] ? 0 : 1; // 创建有明确类型的局部数据。
      columns[col] += (columns[col] > 0 ? 12 : 0) + this.cardWidth() * 9 / 16 + // 设置本段功能所需的值或样式。
        (item.title.length <= 8 ? 20 : 40) + 24; // 设置本段功能所需的值或样式。
    } // 结束当前结构或调用。
    return Math.max(900, Math.ceil(Math.max(columns[0], columns[1])) + 33); // 返回计算结果。
  } // 结束当前结构或调用。

  private loadMore(): void { // 保存本组件使用的数据或配置。
    if (this.isRefreshing || this.loading || this.page >= 3) { // 根据当前状态选择对应逻辑或界面。
      return; // 设置本段功能所需的值或样式。
    } // 结束当前结构或调用。
    this.loading = true; // 更新状态或调用相应操作。
    this.loadTimer = setTimeout(() => { // 更新状态或调用相应操作。
      const offset: number = (this.page - 1) * 6; // 创建有明确类型的局部数据。
      this.videoList = this.videoList.concat(MockData.moreVideos.slice(offset, offset + 6)); // 更新状态或调用相应操作。
      this.page++; // 更新状态或调用相应操作。
      this.loading = false; // 更新状态或调用相应操作。
    }, 300); // 结束当前结构或调用。
  } // 结束当前结构或调用。

  private refresh(): void { // 保存本组件使用的数据或配置。
    clearTimeout(this.loadTimer); // 清理页面定时器。
    clearTimeout(this.refreshTimer); // 清理页面定时器。
    this.loading = false; // 更新状态或调用相应操作。
    this.refreshTimer = setTimeout(() => { // 更新状态或调用相应操作。
      this.videoList = MockData.videoList.slice(); // 更新状态或调用相应操作。
      this.page = 1; // 更新状态或调用相应操作。
      this.isRefreshing = false; // 更新状态或调用相应操作。
    }, 800); // 结束当前结构或调用。
  } // 结束当前结构或调用。

  aboutToDisappear(): void { // 开始对应的布局或逻辑块。
    clearTimeout(this.loadTimer); // 清理页面定时器。
    clearTimeout(this.refreshTimer); // 清理页面定时器。
  } // 结束当前结构或调用。

  build() { // 构建本组件的界面。
    Refresh({ refreshing: $$this.isRefreshing }) { // 构建对应的 ArkUI 布局容器。
      Scroll(this.scroll) { // 构建对应的 ArkUI 布局容器。
        Column() { // 构建对应的 ArkUI 布局容器。
          Column() { // 构建对应的 ArkUI 布局容器。
            BannerSwiper() // 设置本段功能所需的值或样式。
          }.width('100%').padding({ left: 16, right: 16 }) // 设置本段功能所需的值或样式。
          Row() { // 构建对应的 ArkUI 布局容器。
            Text('bilibili 每周必看 · 第401期').fontSize(13).fontColor(Color.White) // 显示文字内容。
            Blank() // 设置本段功能所需的值或样式。
            Text('›').fontSize(20).fontColor(Color.White) // 显示文字内容。
          }.width('100%').height(40).padding({ left: 16, right: 16 }) // 设置本段功能所需的值或样式。
          .onClick(() => { this.getUIContext().getRouter().pushUrl({ url: 'pages/WeeklyPage' }); }) // 绑定用户点击后的操作。
          WaterFlow() { // 构建对应的 ArkUI 布局容器。
            ForEach(this.videoList, (item: VideoItem) => { // 逐项处理本地数据。
              FlowItem() { // 创建列表或标签内容项。
                VideoCard({ item: item, cardWidth: this.cardWidth() }) // 复用已定义的页面组件。
              } // 结束当前结构或调用。
            }, (item: VideoItem): string => item.id) // 结束当前结构或调用。
          }.columnsTemplate('1fr 1fr').columnsGap(10).rowsGap(12).padding(16) // 设置本段功能所需的值或样式。
          .height(this.flowHeight()).width('100%').enableScrollInteraction(false) // 设置组件占用的尺寸。
          .onReachEnd(() => { if (this.scroll.isAtEnd()) { this.loadMore(); } }) // 绑定列表触底后的加载操作。
          Text(this.page >= 3 ? '没有更多了' : this.loading ? '加载中…' : '上滑加载更多') // 显示文字内容。
            .fontColor(Colors.MUTED).fontSize(12).height(32) // 设置文字颜色。
        }.width('100%') // 设置本段功能所需的值或样式。
      }.width('100%').height('100%').scrollBar(BarState.Off) // 设置本段功能所需的值或样式。
      .onReachEnd(() => { this.loadMore(); }) // 绑定列表触底后的加载操作。
    }.width('100%').height('100%').onRefreshing(() => { this.refresh(); }) // 设置本段功能所需的值或样式。
    .onAreaChange((_old: Area, area: Area) => { this.widthVp = Number(area.width); }) // 设置当前组件的显示或交互属性。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
