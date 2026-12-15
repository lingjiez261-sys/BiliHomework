import { Colors } from '../common/Constants'; // 统一页面颜色。
import { DatabaseHelper } from '../common/DatabaseHelper'; // 读写搜索历史。
import { CoverPlaceholder } from '../components/CoverPlaceholder'; // 绘制视频封面。
import { NavPathParam, VideoItem } from '../model/Models'; // 限定视频和路由参数类型。
import { MockData } from '../mock/MockData'; // 读取本地视频数据。

@Entry // 声明页面入口。
@Component // 声明自定义组件。
struct SearchPage { // 管理搜索输入、结果及历史。
  @State keyword: string = ''; // 当前输入文字。
  @State history: string[] = []; // 数据库中的搜索历史。
  @State results: VideoItem[] = []; // 当前匹配的视频。
  @State hasSearched: boolean = false; // 决定显示历史还是结果。

  aboutToAppear(): void { // 页面打开时刷新历史。
    this.loadHistory(); // 查询数据库。
  } // 结束生命周期方法。

  private async loadHistory(): Promise<void> { // 读取搜索历史。
    try { // 预览器没有 Ability 数据库上下文时保持页面可展示。
      this.history = await DatabaseHelper.querySearchHistory(); // 真机和模拟器从 t_search 读取历史。
    } catch (_error) { // 预览器独立打开页面时数据库尚未初始化。
      this.history = []; // 预览模式不读取数据库历史。
      this.keyword = '离散数学'; // 预览时使用可命中的示例关键词。
      this.results = this.findVideos(this.keyword); // 预览器直接呈现搜索结果卡片。
      this.hasSearched = true; // 真机数据库正常时不会进入此分支。
    } // 结束数据库查询保护。
  } // 结束历史读取方法。

  private findVideos(word: string): VideoItem[] { // 按标题和 UP 名筛选视频。
    const query: string = word.toLocaleLowerCase(); // 英文匹配不区分大小写。
    const videos: VideoItem[] = MockData.videoList.concat(MockData.moreVideos).concat(MockData.hotList); // 合并推荐、更多和热门视频。
    return videos.filter((item: VideoItem): boolean => // 返回命中的视频。
      item.title.toLocaleLowerCase().includes(query) || item.upName.toLocaleLowerCase().includes(query)); // 检查标题或 UP 名。
  } // 结束视频筛选方法。

  private async search(word: string): Promise<void> { // 提交搜索。
    const value: string = word.trim(); // 清理首尾空格。
    if (value.length === 0) { // 阻止空搜索。
      this.getUIContext().getPromptAction().showToast({ message: '请输入搜索内容' }); // 提示输入关键词。
      return; // 不写入数据库。
    } // 结束空值检查。
    this.keyword = value; // 保留搜索框内容。
    this.results = this.findVideos(value); // 立即计算匹配结果。
    this.hasSearched = true; // 切换到视频列表。
    try { // 独立预览页没有数据库时仍可演示本地搜索结果。
      await DatabaseHelper.insertSearchKeyword(value); // 设备运行时保存关键词到 t_search。
      await this.loadHistory(); // 同步数据库中的最新历史。
    } catch (_error) { // 预览器无法打开 bili.db 时跳过历史写入。
      this.history = [value]; // 只在本次预览会话保留关键词。
    } // 结束搜索历史写入保护。
  } // 结束搜索方法。

  private async clearHistory(): Promise<void> { // 清空搜索历史。
    try { // 设备运行时清除数据库记录。
      await DatabaseHelper.deleteSearchHistory(); // 删除 t_search 里的关键词。
    } catch (_error) { // 预览器的数据库未初始化。
      // 预览器仅清空当前会话中的历史显示。
    } // 结束数据库删除保护。
    this.history = []; // 更新当前页面。
    this.getUIContext().getPromptAction().showToast({ message: '搜索历史已清空' }); // 显示操作结果。
  } // 结束清空方法。

  private openVideo(item: VideoItem): void { // 打开所点视频的详情。
    const params: NavPathParam = { videoId: item.id, title: item.title }; // 传递视频编号和标题。
    this.getUIContext().getRouter().pushUrl({ url: 'pages/VideoDetailPage', params: params }); // 进入详情页。
  } // 结束跳转方法。

  @Builder // 复用搜索结果布局。
  resultRow(item: VideoItem) { // 展示一条视频结果。
    Row({ space: 12 }) { // 并排放置封面和文字。
      Stack() { // 在封面上叠放固定位置的时长角标。
        CoverPlaceholder({ label: item.title.substring(0, 4), startColor: item.coverStart, // 小封面只放四字主题。
          endColor: item.coverEnd, coverHeight: 82 }) // 绘制渐变背景与中央主题字。
          .width(146) // 固定封面宽度。
        Text(item.duration).fontSize(10).fontColor(Color.White).backgroundColor('#99000000') // 显示视频时长。
          .padding({ left: 3, right: 3, top: 1, bottom: 1 }).borderRadius(3) // 增加角标背景。
          .position({ x: 104, y: 62 }) // 固定在 146×82 封面的右下角。
      }.width(146).height(82) // 保持封面与角标处于同一个点击区域。
      Column({ space: 8 }) { // 纵向展示视频信息。
        Text(item.title).fontSize(14).fontColor(Colors.TEXT).fontWeight(FontWeight.Medium) // 显示视频标题。
          .maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis }).width('100%') // 超长标题省略。
        Text('UP  ' + item.upName).fontSize(11).fontColor(Colors.MUTED) // 显示 UP 名。
          .maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis }).width('100%') // 超长昵称省略。
        Text('▷ ' + item.playCount + '播放  ·  ' + item.danmakuCount + '弹幕') // 显示播放与弹幕数据。
          .fontSize(11).fontColor(Colors.MUTED).maxLines(1).width('100%') // 保持辅助文字紧凑。
      }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 文字占满剩余宽度。
    }.width('100%').height(106).padding({ left: 16, right: 16 }) // 保留行内边距和点击区域。
    .onClick(() => { this.openVideo(item); }) // 点击整行进入对应视频。
  } // 结束结果行构建方法。

  build() { // 构建搜索页。
    Column({ space: 8 }) { // 顶部输入，下面列表。
      Row({ space: 10 }) { // 排列返回键、输入框和搜索按钮。
        Text('‹').fontSize(26).fontColor(Color.White).width(28) // 显示返回键。
          .onClick(() => { this.getUIContext().getRouter().back(); }) // 返回前一页。
        TextInput({ text: this.keyword, placeholder: '搜索视频、UP 主或关键词' }) // 输入搜索词。
          .layoutWeight(1).height(38).borderRadius(19).backgroundColor(Colors.LINE) // 绘制圆角搜索框。
          .fontColor(Color.White).placeholderColor(Colors.MUTED).fontSize(14) // 设置输入文字样式。
          .onChange((value: string) => { this.keyword = value; }) // 同步输入状态。
          .onSubmit(() => { this.search(this.keyword); }) // 键盘搜索键触发搜索。
        Text('搜索').fontSize(14).fontColor(Colors.BRAND) // 显示搜索按钮。
          .onClick(() => { this.search(this.keyword); }) // 点击按钮触发搜索。
      }.width('100%').height(56).padding({ left: 16, right: 16 }) // 固定搜索栏尺寸。

      if (this.hasSearched) { // 已搜索时显示结果页。
        Row() { // 显示结果分类和数量。
          Text('综合').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Colors.BRAND) // 标记当前分类。
          Blank() // 将数量推至右侧。
          Text('找到 ' + this.results.length.toString() + ' 个视频').fontSize(12).fontColor(Colors.MUTED) // 展示命中数量。
        }.height(40).padding({ left: 16, right: 16 }).width('100%') // 设置结果栏尺寸。
        if (this.results.length > 0) { // 有匹配视频时显示列表。
          List() { // 建立可滚动的视频列表。
            ForEach(this.results, (item: VideoItem) => { // 遍历命中视频。
              ListItem() { // 建立单条列表项。
                this.resultRow(item) // 显示封面、标题和数据。
              } // 结束列表项。
            }, (item: VideoItem): string => item.id) // 使用稳定编号作为键。
          }.layoutWeight(1).width('100%').scrollBar(BarState.Off) // 填充剩余空间。
        } else { // 没有命中视频时显示空态。
          Text('没有找到“' + this.keyword + '”相关视频').fontSize(14).fontColor(Colors.MUTED) // 说明没有结果。
            .width('100%').textAlign(TextAlign.Center).margin({ top: 60 }) // 居中显示说明。
          Blank() // 填充剩余空间。
        } // 结束有无结果分支。
      } else { // 首次进入时显示推荐词和历史。
        Row({ space: 8 }) { // 提供一个可直接体验的关键词。
          Text('热门搜索').fontSize(15).fontWeight(FontWeight.Bold).fontColor(Colors.TEXT) // 显示推荐标题。
          Text('离散数学').fontSize(12).fontColor(Colors.BRAND).backgroundColor(Colors.LINE) // 显示示例关键词。
            .padding({ left: 10, right: 10, top: 6, bottom: 6 }).borderRadius(12) // 增加点击范围。
            .onClick(() => { this.search('离散数学'); }) // 点击后展示三条视频。
        }.height(46).padding({ left: 16, right: 16 }).width('100%') // 固定推荐栏尺寸。
        Row() { // 排列历史标题和清空按钮。
          Text('搜索历史').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示历史标题。
          Blank() // 让清空入口靠右。
          Text('清空历史').fontSize(12).fontColor(Colors.MUTED) // 显示清空按钮。
            .onClick(() => { this.clearHistory(); }) // 删除全部历史。
        }.width('100%').height(40).padding({ left: 16, right: 16 }) // 固定历史栏尺寸。
        if (this.history.length > 0) { // 有搜索记录时显示历史。
          List({ space: 2 }) { // 历史词较多时可以滚动。
            ForEach(this.history, (word: string, index: number) => { // 遍历历史关键词。
              ListItem() { // 建立历史行。
                Row({ space: 12 }) { // 排列图标和关键词。
                  Text('◷').fontSize(18).fontColor(Colors.MUTED) // 显示历史图标。
                  Text(word).fontSize(14).fontColor(Color.White).layoutWeight(1) // 显示搜索词。
                    .maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis }) // 防止文字溢出。
                  Text('⌕').fontSize(18).fontColor(Colors.MUTED) // 显示搜索图标。
                }.height(48).padding({ left: 16, right: 16 }) // 扩大点击区域。
                .onClick(() => { this.search(word); }) // 点击历史词重新搜索。
              } // 结束历史行。
            }, (word: string, index: number): string => index.toString() + ':' + word) // 设置历史行键。
          }.layoutWeight(1).width('100%').scrollBar(BarState.Off) // 填充页面剩余空间。
        } else { // 没有历史时显示空态。
          Text('暂无搜索历史').fontSize(13).fontColor(Colors.MUTED) // 告知用户暂无记录。
            .width('100%').textAlign(TextAlign.Center).margin({ top: 40 }) // 设置空态位置。
          Blank() // 填充页面剩余空间。
        } // 结束历史列表分支。
      } // 结束搜索结果和历史分支。
    }.width('100%').height('100%').backgroundColor(Colors.PAGE) // 铺满页面背景。
  } // 结束界面构建方法。
} // 结束搜索页组件。
