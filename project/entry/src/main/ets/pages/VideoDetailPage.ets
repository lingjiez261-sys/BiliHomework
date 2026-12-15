import { Colors, Paths } from '../common/Constants'; // 引入本文件使用的类型或组件。
import { DatabaseHelper } from '../common/DatabaseHelper'; // 引入本文件使用的类型或组件。
import { CommentReplyParam, CommentRow, FavoriteRow, HistoryRow, NavPathParam, RelatedVideo } from '../model/Models'; // 引入本文件使用的类型或组件。
import { MockData, VIDEOS } from '../mock/MockData'; // 引入本文件使用的类型或组件。
import { CommentDestination } from './CommentDetailPage'; // 引入本文件使用的类型或组件。

@Component // 声明自定义组件。
struct VideoContent { // 定义 ArkUI 组件。
  @Consume('biliPathStack') pathStack: NavPathStack; // 读取上层共享的状态。
  @Prop videoId: string; // 声明由父组件传入的属性。
  @Prop titleText: string; // 声明由父组件传入的属性。
  @State tab: string = '简介'; // 声明可触发界面刷新的状态。
  @State followed: boolean = false; // 声明可触发界面刷新的状态。
  @State danmakuOn: boolean = true; // 声明可触发界面刷新的状态。
  @State playing: boolean = false; // 演示播放器的播放状态。
  @State showDanmakuInput: boolean = false; // 弹幕输入区显隐。
  @State danmakuDraft: string = ''; // 待发送的本地弹幕。
  @State danmakuList: string[] = ['欢迎观看演示']; // 弹幕不写库，仅在当前详情页展示。
  @State liked: boolean = false; // 声明可触发界面刷新的状态。
  @State coined: boolean = false; // 声明可触发界面刷新的状态。
  @State favorite: boolean = false; // 声明可触发界面刷新的状态。
  @State likeCount: number = 356; // 声明可触发界面刷新的状态。
  @State coinCount: number = 58; // 声明可触发界面刷新的状态。
  @State favoriteCount: number = 1284; // 声明可触发界面刷新的状态。
  @State sortBy: string = '按热度'; // 声明可触发界面刷新的状态。
  @State comments: CommentRow[] = []; // 声明可触发界面刷新的状态。
  @State commentCount: number = 0; // 声明可触发界面刷新的状态。
  @State primaryCount: number = 0; // 一级评论总数决定分页终点。
  @State loaded: number = 0; // 声明可触发界面刷新的状态。
  @State draft: string = ''; // 声明可触发界面刷新的状态。
  @State replyTargetId: string = ''; // 声明可触发界面刷新的状态。
  @State replyTargetName: string = ''; // 声明可触发界面刷新的状态。
  @State expandedId: string = ''; // 声明可触发界面刷新的状态。
  @State replies: CommentRow[] = []; // 声明可触发界面刷新的状态。
  @State featuredReplyCount: number = 0; // 展示置顶评论的实时回复数量。
  @State progressSec: number = 30; // 播放进度驱动界面刷新。
  @StorageLink('historyRevision') revision: number = 0; // 通知历史列表重新查询。
  private historyTask: Promise<void> = Promise.resolve(); // 定义 resolve 方法。
  private progressChanged: boolean = false; // 声明组件使用的字段或方法。
  private playbackTimer: number = -1; // 页面离开时必须销毁的计时器。
  onReturn: () => void = (): void => {}; // 设置 onReturn 字段的值。

  aboutToAppear(): void { this.load(); } // 定义 aboutToAppear 方法。
  onPageShow(): void { this.loadComments(); } // 定义 onPageShow 方法。
  aboutToDisappear(): void { // 定义 aboutToDisappear 方法。
    this.stopPlayback(); // 离开页面后停止演示进度，避免后台定时器继续运行。
    this.saveProgress(); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。

  private saveProgress(): void { // 定义 saveProgress 方法。
    const id = this.videoId; // 保存本次计算或查询的结果。
    const seconds = this.progressSec; // 保存本次计算或查询的结果。
    const changed = this.progressChanged; // 保存本次计算或查询的结果。
    // 等待首次读取完成，连续拖动时按提交顺序写入。
    this.historyTask = this.historyTask.then(async (): Promise<void> => { // 更新当前组件的状态或数据。
      await DatabaseHelper.updateHistoryProgress(id, changed ? seconds : this.progressSec); // 等待异步操作完成。
      this.revision++; // 调用当前组件的方法完成操作。
    }).catch((error: Error): void => { console.error('进度保存失败：' + error.message); }); // 结束当前结构或调用。
  } // 结束当前结构或调用。

  private stopPlayback(): void { // 定义 stopPlayback 方法。
    if (this.playbackTimer !== -1) { // 根据当前条件选择处理分支。
      clearInterval(this.playbackTimer); // 完成当前数据处理或界面配置。
      this.playbackTimer = -1; // 更新当前组件的状态或数据。
    } // 结束当前结构或调用。
    this.playing = false; // 更新当前组件的状态或数据。
  } // 结束当前结构或调用。

  private togglePlayback(): void { // 定义 togglePlayback 方法。
    if (this.playing) { // 根据当前条件选择处理分支。
      this.stopPlayback(); // 暂停时保留当前进度。
      return; // 完成当前数据处理或界面配置。
    } // 结束当前结构或调用。
    this.progressChanged = true; // 更新当前组件的状态或数据。
    if (this.progressSec >= 180) { this.progressSec = 0; } // 播放结束后允许重播。
    this.playing = true; // 更新当前组件的状态或数据。
    this.playbackTimer = setInterval(() => { // 更新当前组件的状态或数据。
      if (this.progressSec < 180) { // 根据当前条件选择处理分支。
        this.progressSec++; // 每秒前进一步，演示进度条随之移动。
      } else { // 结束当前结构或调用。
        this.stopPlayback(); // 到达三分钟的演示时长后自动停止。
      } // 结束当前结构或调用。
    }, 1000); // 结束当前结构或调用。
  } // 结束当前结构或调用。

  private sendDanmaku(): void { // 定义 sendDanmaku 方法。
    const text: string = this.danmakuDraft.trim(); // 保存本次计算或查询的结果。
    if (text.length === 0) { return; } // 根据当前条件选择处理分支。
    this.danmakuList = this.danmakuList.concat([text]); // 将新弹幕追加到本页内存列表。
    this.danmakuOn = true; // 发送后让弹幕可见。
    this.danmakuDraft = ''; // 更新当前组件的状态或数据。
    this.showDanmakuInput = false; // 更新当前组件的状态或数据。
    this.toast('弹幕已发送'); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。

  private async restoreHistory(): Promise<void> { // 定义 restoreHistory 方法。
    const history: HistoryRow = { id: 0, videoId: this.videoId, title: this.titleText, // 保存本次计算或查询的结果。
      upName: DatabaseHelper.historyAuthor(this.videoId, MockData.videoDetail.upName), progressSec: this.progressSec, watchTime: Date.now() }; // 设置 upName 字段的值。
    const saved = await DatabaseHelper.visitHistory(history); // 保存本次计算或查询的结果。
    if (!this.progressChanged) { this.progressSec = Math.min(180, Math.max(0, saved)); } // 根据当前条件选择处理分支。
    this.revision++; // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。

  private async load(): Promise<void> { // 定义 load 方法。
    this.historyTask = this.restoreHistory().catch((error: Error): void => { // 更新当前组件的状态或数据。
      console.error('读取观看历史失败：' + error.message); // 完成当前数据处理或界面配置。
    }); // 结束当前结构或调用。
    await this.historyTask; // 等待异步操作完成。
    this.favorite = await DatabaseHelper.isFavorite(this.videoId); // 更新当前组件的状态或数据。
    await this.loadComments(); // 等待异步操作完成。
  } // 结束当前结构或调用。

  private async loadComments(): Promise<void> { // 定义 loadComments 方法。
    this.commentCount = await DatabaseHelper.countComments(this.videoId); // 更新当前组件的状态或数据。
    if (this.commentCount === 0) { // 根据当前条件选择处理分支。
      let firstId: number = 0; // 保存本次计算或查询的结果。
      for (let i: number = 0; i < MockData.commentList.length; i++) { // 逐项处理数据。
        const source: CommentRow = MockData.commentList[i]; // 保存本次计算或查询的结果。
        const row: CommentRow = { id: 0, videoId: this.videoId, userName: source.userName, // 保存本次计算或查询的结果。
          content: source.content, createTime: source.createTime, likeCount: source.likeCount, // 设置 content 字段的值。
          isLiked: 0, parentId: '' }; // 设置 isLiked 字段的值。
        const id: number = await DatabaseHelper.insertComment(row); // 保存本次计算或查询的结果。
        if (i === 0) { firstId = id; } // 根据当前条件选择处理分支。
      } // 结束当前结构或调用。
      for (let i: number = 0; i < 19; i++) { // 逐项处理数据。
        const source: CommentRow = MockData.commentReplyList[i % MockData.commentReplyList.length]; // 保存本次计算或查询的结果。
        const reply: CommentRow = { id: 0, videoId: this.videoId, userName: source.userName, // 保存本次计算或查询的结果。
          content: source.content, createTime: source.createTime + i, likeCount: source.likeCount, // 设置 content 字段的值。
          isLiked: 0, parentId: firstId.toString() }; // 设置 isLiked 字段的值。
        await DatabaseHelper.insertComment(reply); // 等待异步操作完成。
      } // 结束当前结构或调用。
    } // 结束当前结构或调用。
    this.commentCount = await DatabaseHelper.countComments(this.videoId); // 更新当前组件的状态或数据。
    this.primaryCount = (await DatabaseHelper.queryComments(this.videoId, 0, 1000)).length; // 更新当前组件的状态或数据。
    this.comments = await DatabaseHelper.queryComments(this.videoId, 0, Math.max(5, this.loaded)); // 更新当前组件的状态或数据。
    if (this.loaded === 0) { // 根据当前条件选择处理分支。
      this.comments = this.comments.slice(0, 5); // 更新当前组件的状态或数据。
      this.loaded = this.comments.length; // 更新当前组件的状态或数据。
    } // 结束当前结构或调用。
    const featured: CommentRow | undefined = this.comments.find((row: CommentRow): boolean => row.userName === '热心网友'); // 找到显示回复入口的评论。
    this.featuredReplyCount = featured === undefined ? 0 : await DatabaseHelper.countReplies(featured.id.toString()); // 读取真实回复总数。
    if (this.expandedId.length > 0) { // 从评论详情返回时刷新已展开的回复。
      const expanded: CommentRow | undefined = this.comments.find((row: CommentRow): boolean => row.id.toString() === this.expandedId); // 确认父评论仍存在。
      this.replies = expanded === undefined ? [] : await DatabaseHelper.queryReplies(this.expandedId, 0, 3); // 更新展开区。
      if (expanded === undefined) { this.expandedId = ''; } // 父评论被删除时关闭展开区。
    } // 结束当前结构或调用。
    this.applySort(); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。

  private applySort(): void { // 定义 applySort 方法。
    const rows: CommentRow[] = this.comments.slice(); // 保存本次计算或查询的结果。
    if (this.sortBy === '按热度') { // 根据当前条件选择处理分支。
      rows.sort((a: CommentRow, b: CommentRow): number => b.likeCount - a.likeCount); // 完成当前数据处理或界面配置。
    } else { // 结束当前结构或调用。
      rows.sort((a: CommentRow, b: CommentRow): number => b.createTime - a.createTime); // 完成当前数据处理或界面配置。
    } // 结束当前结构或调用。
    this.comments = rows; // 更新当前组件的状态或数据。
  } // 结束当前结构或调用。

  private async moreComments(): Promise<void> { // 定义 moreComments 方法。
    const next: CommentRow[] = await DatabaseHelper.queryComments(this.videoId, this.loaded, 5); // 保存本次计算或查询的结果。
    this.comments = this.comments.concat(next); // 更新当前组件的状态或数据。
    this.loaded += next.length; // 调用当前组件的方法完成操作。
    const featured: CommentRow | undefined = next.find((row: CommentRow): boolean => row.userName === '热心网友'); // 分页加载到置顶评论时同步回复数。
    if (featured !== undefined) { this.featuredReplyCount = await DatabaseHelper.countReplies(featured.id.toString()); } // 读取数据库数量。
    this.applySort(); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。

  private async toggleFavorite(): Promise<void> { // 定义 toggleFavorite 方法。
    if (this.favorite) { // 根据当前条件选择处理分支。
      await DatabaseHelper.deleteFavorite(this.videoId); // 等待异步操作完成。
      this.favoriteCount--; // 调用当前组件的方法完成操作。
    } else { // 结束当前结构或调用。
      const item: FavoriteRow = { id: 0, videoId: this.videoId, title: this.titleText, // 保存本次计算或查询的结果。
        upName: MockData.videoDetail.upName, addTime: Date.now(), folderName: '默认收藏夹' }; // 设置 upName 字段的值。
      await DatabaseHelper.insertFavorite(item); // 等待异步操作完成。
      this.favoriteCount++; // 调用当前组件的方法完成操作。
    } // 结束当前结构或调用。
    this.favorite = !this.favorite; // 更新当前组件的状态或数据。
  } // 结束当前结构或调用。

  private async toggleLike(row: CommentRow): Promise<void> { // 定义 toggleLike 方法。
    const nextLiked: boolean = row.isLiked === 0; // 保存本次计算或查询的结果。
    const nextCount: number = row.likeCount + (nextLiked ? 1 : -1); // 保存本次计算或查询的结果。
    await DatabaseHelper.updateCommentLike(row.id, nextLiked, nextCount); // 等待异步操作完成。
    row.isLiked = nextLiked ? 1 : 0; // 完成当前数据处理或界面配置。
    row.likeCount = nextCount; // 完成当前数据处理或界面配置。
    this.comments = this.comments.slice(); // 更新当前组件的状态或数据。
  } // 结束当前结构或调用。

  private async expand(row: CommentRow): Promise<void> { // 定义 expand 方法。
    const id: string = row.id.toString(); // 保存本次计算或查询的结果。
    if (this.expandedId === id) { // 根据当前条件选择处理分支。
      this.expandedId = ''; // 更新当前组件的状态或数据。
      return; // 完成当前数据处理或界面配置。
    } // 结束当前结构或调用。
    this.replies = await DatabaseHelper.queryReplies(id, 0, 3); // 更新当前组件的状态或数据。
    this.featuredReplyCount = await DatabaseHelper.countReplies(id); // 展开时再次确认总数。
    this.expandedId = id; // 更新当前组件的状态或数据。
  } // 结束当前结构或调用。

  private async send(): Promise<void> { // 定义 send 方法。
    const content: string = this.draft.trim(); // 保存本次计算或查询的结果。
    if (content.length === 0) { return; } // 根据当前条件选择处理分支。
    const row: CommentRow = { id: 0, videoId: this.videoId, userName: '我', content: content, // 保存本次计算或查询的结果。
      createTime: Date.now(), likeCount: 0, isLiked: 0, parentId: this.replyTargetId }; // 设置 createTime 字段的值。
    const id: number = await DatabaseHelper.insertComment(row); // 保存本次计算或查询的结果。
    row.id = id; // 完成当前数据处理或界面配置。
    if (this.replyTargetId.length === 0) { // 根据当前条件选择处理分支。
      this.comments = [row].concat(this.comments); // 更新当前组件的状态或数据。
      this.loaded++; // 调用当前组件的方法完成操作。
      this.primaryCount++; // 新的一级评论也参与分页总数。
    } else { // 结束当前结构或调用。
      this.replies = [row].concat(this.replies); // 更新当前组件的状态或数据。
      this.expandedId = this.replyTargetId; // 更新当前组件的状态或数据。
      this.featuredReplyCount = await DatabaseHelper.countReplies(this.replyTargetId); // 回复后刷新入口数字。
    } // 结束当前结构或调用。
    this.commentCount++; // 调用当前组件的方法完成操作。
    this.draft = ''; // 更新当前组件的状态或数据。
    this.replyTargetId = ''; // 更新当前组件的状态或数据。
    this.replyTargetName = ''; // 更新当前组件的状态或数据。
    this.getUIContext().getPromptAction().showToast({ message: row.parentId.length > 0 ? '回复成功' : '评论成功' }); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。

  private toast(text: string): void { this.getUIContext().getPromptAction().showToast({ message: text }); } // 定义 toast 方法。

  private confirmDelete(row: CommentRow): void { // 定义 confirmDelete 方法。
    if (row.userName !== '我') { return; } // 仅允许当前用户打开删除确认。
    AlertDialog.show({ // 删除前二次确认。
      title: '删除评论', // 对话框标题。
      message: row.parentId === '' ? '确定删除这条评论吗？其下的回复也会一并删除。' : '确定删除这条回复吗？', // 说明连带删除范围。
      primaryButton: { value: '取消', action: (): void => {} }, // 取消时不修改数据。
      secondaryButton: { value: '删除', fontColor: '#E34C4C', action: (): void => { this.removeComment(row); } } // 确认后删除。
    }); // 结束当前结构或调用。
  } // 结束当前结构或调用。

  private async removeComment(row: CommentRow): Promise<void> { // 定义 removeComment 方法。
    if (row.userName !== '我') { return; } // 再次检查归属，防止误删其他用户的评论。
    const isPrimary: boolean = row.parentId === ''; // 区分一级评论和回复。
    const deleted: number = isPrimary ? await DatabaseHelper.deleteCommentWithReplies(row.id) : // 保存本次计算或查询的结果。
      await DatabaseHelper.deleteComment(row.id); // 一级评论连同回复删除，回复仅删除自身。
    if (deleted === 0) { await this.loadComments(); return; } // 已不存在时以数据库为准刷新。
    this.comments = this.comments.filter((item: CommentRow): boolean => item.id !== row.id); // 用新数组刷新一级评论。
    this.replies = this.replies.filter((item: CommentRow): boolean => item.id !== row.id && // 更新当前组件的状态或数据。
      item.parentId !== row.id.toString()); // 用新数组刷新展开的回复。
    if (isPrimary) { // 一级评论删除会影响一级列表的分页偏移。
      this.loaded = Math.max(0, this.loaded - 1); // 避免后续加载跳过一条。
      this.primaryCount = Math.max(0, this.primaryCount - 1); // 更新一级评论总数。
    } // 结束当前结构或调用。
    this.commentCount = await DatabaseHelper.countComments(this.videoId); // 从数据库刷新评论与回复总数。
    if (this.expandedId === row.id.toString()) { // 父评论被删除时关闭展开区。
      this.expandedId = ''; // 清除展开的父评论编号。
      this.replies = []; // 清除已失效的回复列表。
    } // 结束当前结构或调用。
    if (this.expandedId.length > 0) { // 删除回复后刷新其父评论的数量。
      this.featuredReplyCount = await DatabaseHelper.countReplies(this.expandedId); // 读取实时回复数。
    } // 结束当前结构或调用。
    this.toast('已删除'); // 提示操作成功。
  } // 结束当前结构或调用。

  @Builder // 声明可复用的界面构建方法。
  comment(row: CommentRow) { // 完成当前数据处理或界面配置。
    Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
      Text(row.userName.substring(0, 1)).width(36).height(36).borderRadius(18) // 显示对应的文字内容。
        .textAlign(TextAlign.Center).fontColor(Color.White).backgroundColor('#785888') // 设置当前组件的显示或交互属性。
      Column({ space: 7 }) { // 构建对应的 ArkUI 界面组件。
        Row({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
          Text(row.userName).fontSize(13).fontColor(Color.White) // 显示对应的文字内容。
          Text('LV6').fontSize(10).fontColor(Colors.MUTED).backgroundColor(Colors.LINE) // 显示对应的文字内容。
          if (row.content.startsWith('置顶')) { Text('置顶').fontSize(10).fontColor('#E34C4C') } // 根据当前条件选择处理分支。
          if (row.userName === MockData.videoDetail.upName) { Text('UP').fontSize(10).fontColor(Colors.BRAND) } // 根据当前条件选择处理分支。
        } // 结束当前结构或调用。
        Text(row.content).fontSize(13).fontColor(Color.White).maxLines(4).width('100%') // 显示对应的文字内容。
        if (row.content.includes('截图')) { // 根据当前条件选择处理分支。
          Text('图').width(80).height(80).borderRadius(6).textAlign(TextAlign.Center) // 显示对应的文字内容。
            .fontColor(Color.White).linearGradient({ angle: 135, colors: [['#795D9A', 0], ['#42335D', 1]] }) // 设置文字颜色。
        } // 结束当前结构或调用。
        Row({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
          Text('11月28日 · 广东').fontSize(11).fontColor(Colors.MUTED) // 显示对应的文字内容。
          Text('回复').fontSize(11).fontColor(Colors.MUTED) // 显示对应的文字内容。
            .onClick(() => { this.replyTargetId = row.id.toString(); this.replyTargetName = row.userName; }) // 绑定用户点击后的操作。
          Blank() // 完成当前数据处理或界面配置。
          Text('👍 ' + row.likeCount).fontSize(11).fontColor(row.isLiked === 1 ? Colors.BRAND : Colors.MUTED) // 显示对应的文字内容。
            .onClick(() => { this.toggleLike(row); }) // 绑定用户点击后的操作。
          Text('👎').fontSize(11).fontColor(Colors.MUTED).onClick(() => { this.toast('已踩'); }) // 显示对应的文字内容。
          if (row.userName === '我') { // 当前用户的评论可删除。
            Text('🗑').fontSize(11).fontColor(Colors.MUTED).onClick(() => { this.confirmDelete(row); }) // 打开确认框。
          } // 结束当前结构或调用。
          Text('⋮').fontSize(11).fontColor(Colors.MUTED).onClick(() => { this.toast('更多操作'); }) // 显示对应的文字内容。
        }.width('100%') // 结束当前结构或调用。
        if (row.userName === '热心网友') { // 根据当前条件选择处理分支。
          Text('共 ' + this.featuredReplyCount + ' 条回复 ›').fontSize(13).fontColor(Colors.MUTED) // 显示对应的文字内容。
            .backgroundColor(Colors.CARD).width('100%').padding(8).borderRadius(6) // 设置组件背景颜色。
            .onClick(() => { this.expand(row); }) // 绑定用户点击后的操作。
          if (this.expandedId === row.id.toString()) { // 根据当前条件选择处理分支。
            ForEach(this.replies, (reply: CommentRow) => { // 按数据逐项构建界面。
              Row({ space: 8 }) { // 展示回复正文和当前用户的删除入口。
                Text(reply.userName + '：' + reply.content).fontSize(12).fontColor(Colors.MUTED).layoutWeight(1) // 回复正文。
                if (reply.userName === '我') { // 只显示自己的回复删除图标。
                  Text('🗑').fontSize(11).fontColor(Colors.MUTED).onClick(() => { this.confirmDelete(reply); }) // 复用删除流程。
                } // 结束当前结构或调用。
              }.width('100%').padding({ left: 44 }) // 保留回复缩进。
            }, (reply: CommentRow): string => reply.id.toString()) // 结束当前结构或调用。
            Text('查看更多回复 >').fontSize(12).fontColor(Colors.BRAND) // 显示对应的文字内容。
              .onClick(() => { // 绑定用户点击后的操作。
                const param: CommentReplyParam = { videoId: this.videoId, commentId: row.id.toString() }; // 保存本次计算或查询的结果。
                this.pathStack.pushPathByName(Paths.COMMENT, param); // 调用当前组件的方法完成操作。
              }) // 结束当前结构或调用。
          } // 结束当前结构或调用。
        } // 结束当前结构或调用。
      }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
    }.width('100%').padding(12).border({ width: { bottom: 1 }, color: Colors.LINE }) // 结束当前结构或调用。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Column() { // 构建对应的 ArkUI 界面组件。
      Scroll() { // 构建对应的 ArkUI 界面组件。
        Column({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
          Stack() { // 构建对应的 ArkUI 界面组件。
            Column() {}.width('100%').height(220) // 构建对应的 ArkUI 界面组件。
              .linearGradient({ angle: 135, colors: [['#524886', 0], ['#272541', 1]] }) // 设置当前组件的显示或交互属性。
            Text(this.playing ? '⏸' : '▶').width(52).height(52).borderRadius(26).textAlign(TextAlign.Center) // 显示对应的文字内容。
              .fontColor('#111111').backgroundColor('#CCFFFFFF') // 设置文字颜色。
              .onClick(() => { this.togglePlayback(); }) // 绑定用户点击后的操作。
            if (this.danmakuOn) { // 根据当前条件选择处理分支。
              Column({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
                ForEach(this.danmakuList.slice(-3), (message: string, index: number) => { // 按数据逐项构建界面。
                  Text(message).fontSize(12).fontColor(Color.White) // 显示对应的文字内容。
                    .backgroundColor('#77000000').padding({ left: 6, right: 6 }) // 设置组件背景颜色。
                }, (message: string, index: number): string => index.toString() + message) // 结束当前结构或调用。
              }.alignItems(HorizontalAlign.Start).align(Alignment.TopStart) // 结束当前结构或调用。
                .margin({ top: 55, left: 14 }) // 设置组件的间距。
            } // 结束当前结构或调用。
            Text('‹').fontSize(24).fontColor(Color.White).align(Alignment.TopStart).margin(12) // 显示对应的文字内容。
              .onClick(() => { this.onReturn(); }) // 绑定用户点击后的操作。
            Text(this.danmakuOn ? '弹' : '弹×').fontSize(13).fontColor(Color.White) // 显示对应的文字内容。
              .align(Alignment.TopEnd).margin(12) // 设置当前组件的显示或交互属性。
              .onClick(() => { this.danmakuOn = !this.danmakuOn; }) // 绑定用户点击后的操作。
            Column({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
              Text('演示播放  ' + this.progressSec + ' / 180 秒').fontSize(10).fontColor(Color.White) // 显示对应的文字内容。
              Slider({ value: this.progressSec, min: 0, max: 180, style: SliderStyle.InSet }) // 可拖动的演示播放进度。
                .width('100%').height(20) // 给滑块留出触控高度。
                .trackColor('#889A9A9A').selectedColor(Color.White).blockColor(Colors.BRAND) // 设置轨道和滑块颜色。
                .blockSize({ width: 12, height: 12 }) // 使用紧凑的圆形滑块。
                .onChange((value: number, mode: SliderChangeMode): void => { // 实时同步拖动值。
                  if (mode === SliderChangeMode.Begin) { this.stopPlayback(); } // 拖动开始时暂停定时器。
                  this.progressChanged = true; // 更新当前组件的状态或数据。
                  this.progressSec = Math.round(value); // 文案和滑块一起更新。
                  if (mode === SliderChangeMode.End || mode === SliderChangeMode.Click) { // 松手或点击轨道时写库。
                    this.saveProgress(); // 立即更新历史表进度。
                  } // 结束当前结构或调用。
                }) // 结束当前结构或调用。
              Row() { // 显示演示视频的起止时间。
                Text('0:00').fontSize(10).fontColor(Colors.MUTED) // 起点时间。
                Blank() // 将终点时间推到右侧。
                Text('3:00').fontSize(10).fontColor(Colors.MUTED) // 终点时间。
              }.width('100%') // 结束当前结构或调用。
            }.width('100%').padding({ left: 12, right: 12, bottom: 8 }).align(Alignment.Bottom) // 结束当前结构或调用。
          }.width('100%').height(220) // 结束当前结构或调用。
          Row({ space: 24 }) { // 构建对应的 ArkUI 界面组件。
            Text('简介').fontSize(15).fontColor(this.tab === '简介' ? Colors.BRAND : Colors.MUTED) // 显示对应的文字内容。
              .onClick(() => { this.tab = '简介'; }) // 绑定用户点击后的操作。
            Text('评论 ' + this.commentCount).fontSize(15) // 显示对应的文字内容。
              .fontColor(this.tab === '评论' ? Colors.BRAND : Colors.MUTED) // 设置文字颜色。
              .onClick(() => { this.tab = '评论'; }) // 绑定用户点击后的操作。
            Blank() // 完成当前数据处理或界面配置。
            Button('点我发弹幕').fontSize(11).backgroundColor(Colors.CARD) // 绘制并绑定按钮操作。
              .onClick(() => { this.showDanmakuInput = !this.showDanmakuInput; }) // 绑定用户点击后的操作。
          }.width('100%').height(44).padding({ left: 16, right: 16 }) // 结束当前结构或调用。
          if (this.showDanmakuInput) { // 根据当前条件选择处理分支。
            Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
              TextInput({ text: this.danmakuDraft, placeholder: '输入弹幕…' }) // 构建对应的 ArkUI 界面组件。
                .layoutWeight(1).height(36).borderRadius(18).backgroundColor(Colors.LINE) // 设置当前组件的显示或交互属性。
                .fontColor(Color.White).onChange((value: string) => { this.danmakuDraft = value; }) // 设置文字颜色。
                .onSubmit(() => { this.sendDanmaku(); }) // 设置当前组件的显示或交互属性。
              Button('发送弹幕').fontSize(12).backgroundColor(Colors.BRAND) // 绘制并绑定按钮操作。
                .onClick(() => { this.sendDanmaku(); }) // 绑定用户点击后的操作。
            }.width('100%').height(44).padding({ left: 16, right: 16 }) // 结束当前结构或调用。
          } // 结束当前结构或调用。
          Row({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
            Image($r('app.media.app_icon')).width(40).height(40).borderRadius(20) // 显示应用内图片资源。
            Column() { // 构建对应的 ArkUI 界面组件。
              Text(DatabaseHelper.historyAuthor(this.videoId, MockData.videoDetail.upName)).fontSize(14).fontColor(Color.White) // 显示对应的文字内容。
              Text(MockData.videoDetail.fansText).fontSize(11).fontColor(Colors.MUTED) // 显示对应的文字内容。
            }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
            Button(this.followed ? '已关注' : '＋ 关注').fontSize(12) // 绘制并绑定按钮操作。
              .backgroundColor(this.followed ? Colors.LINE : Colors.BRAND) // 设置组件背景颜色。
              .onClick(() => { this.followed = !this.followed; }) // 绑定用户点击后的操作。
          }.width('100%').height(56).padding({ left: 16, right: 16 }) // 结束当前结构或调用。
          Text(this.titleText).fontSize(15).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
            .maxLines(2).width('100%').padding({ left: 16, right: 16 }) // 设置当前组件的显示或交互属性。
          Text(MockData.videoDetail.playText + ' · 0弹幕 · ' + MockData.videoDetail.publishTime + // 显示对应的文字内容。
            ' · 2人正在看').fontSize(11).fontColor(Colors.MUTED).width('100%').padding({ left: 16, right: 16 }) // 完成当前数据处理或界面配置。
          Text('ⓘ 内容含营销信息').fontSize(11).fontColor(Colors.MUTED).backgroundColor(Colors.CARD) // 显示对应的文字内容。
            .width('100%').padding(8) // 设置组件占用的尺寸。
          Row() { // 构建对应的 ArkUI 界面组件。
            Text('👍 ' + this.likeCount).fontColor(this.liked ? Colors.BRAND : Colors.MUTED) // 显示对应的文字内容。
              .onClick(() => { this.liked = !this.liked; this.likeCount += this.liked ? 1 : -1; }) // 绑定用户点击后的操作。
            Text('🪙 ' + this.coinCount).fontColor(this.coined ? Colors.BRAND : Colors.MUTED) // 显示对应的文字内容。
              .onClick(() => { this.coined = !this.coined; this.coinCount += this.coined ? 1 : -1; }) // 绑定用户点击后的操作。
            Text('★ ' + this.favoriteCount).fontColor(this.favorite ? Colors.BRAND : Colors.MUTED) // 显示对应的文字内容。
              .onClick(() => { this.toggleFavorite(); }) // 绑定用户点击后的操作。
          }.width('100%').height(52).justifyContent(FlexAlign.SpaceAround) // 结束当前结构或调用。
          if (this.tab === '简介') { // 根据当前条件选择处理分支。
            Text(MockData.videoDetail.desc).fontSize(12).fontColor(Color.White) // 显示对应的文字内容。
              .backgroundColor(Colors.CARD).padding(12).width('100%') // 设置组件背景颜色。
            Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
              ForEach(MockData.videoDetail.tags, (tag: string) => { // 按数据逐项构建界面。
                Text(tag).fontSize(11).fontColor(Colors.MUTED).backgroundColor(Colors.LINE).padding(6) // 显示对应的文字内容。
              }, (tag: string): string => tag) // 结束当前结构或调用。
            } // 结束当前结构或调用。
            ForEach(MockData.relatedList, (item: RelatedVideo) => { // 按数据逐项构建界面。
              Text(item.title + ' · ' + item.upName + ' · ' + item.playText).fontSize(12) // 显示对应的文字内容。
                .fontColor(Colors.MUTED).width('100%').padding(8) // 设置文字颜色。
                .onClick(() => { // 绑定用户点击后的操作。
                  const param: NavPathParam = { videoId: item.id, title: item.title }; // 保存本次计算或查询的结果。
                  this.pathStack.replacePathByName(Paths.VIDEO, param); // 调用当前组件的方法完成操作。
                }) // 结束当前结构或调用。
            }, (item: RelatedVideo): string => item.id) // 结束当前结构或调用。
          } else { // 结束当前结构或调用。
            Row() { // 构建对应的 ArkUI 界面组件。
              Text('热门评论').fontSize(13).fontColor(Colors.MUTED) // 显示对应的文字内容。
              Blank() // 完成当前数据处理或界面配置。
              Text('三 ' + this.sortBy).fontSize(13).fontColor(Colors.MUTED) // 显示对应的文字内容。
                .onClick(() => { this.sortBy = this.sortBy === '按热度' ? '按时间' : '按热度'; this.applySort(); }) // 绑定用户点击后的操作。
            }.width('100%') // 结束当前结构或调用。
            ForEach(this.comments, (row: CommentRow) => { this.comment(row) }, // 按数据逐项构建界面。
              (row: CommentRow): string => row.id.toString()) // 完成当前数据处理或界面配置。
            Text(this.loaded >= this.primaryCount ? '没有更多评论了' : '查看更多评论') // 显示对应的文字内容。
              .fontSize(13).fontColor(this.loaded >= this.primaryCount ? Colors.MUTED : Colors.BRAND) // 设置文字大小。
              .onClick(() => { if (this.loaded < this.primaryCount) { this.moreComments(); } }) // 绑定用户点击后的操作。
          } // 结束当前结构或调用。
        }.width('100%').padding({ left: 12, right: 12, bottom: 16 }) // 结束当前结构或调用。
      }.width('100%').layoutWeight(1).scrollBar(BarState.Off) // 结束当前结构或调用。
      Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
        TextInput({ text: this.draft, placeholder: this.replyTargetId.length > 0 ? // 构建对应的 ArkUI 界面组件。
          '回复 @' + this.replyTargetName + '：' : '尊重是评论打动人心の入场券' }) // 完成当前数据处理或界面配置。
          .layoutWeight(1).height(36).borderRadius(18).backgroundColor(Colors.LINE) // 设置当前组件的显示或交互属性。
          .fontColor(Color.White).onChange((text: string) => { this.draft = text; }) // 设置文字颜色。
        Text('😊').fontSize(24).onClick(() => { this.toast('表情功能开发中'); }) // 显示对应的文字内容。
        Button('发送').fontSize(12).backgroundColor(Colors.BRAND).onClick(() => { this.send(); }) // 绘制并绑定按钮操作。
      }.width('100%').height(52).padding({ left: 12, right: 12 }).backgroundColor(Colors.CARD) // 结束当前结构或调用。
    }.width('100%').height('100%').backgroundColor(Colors.PAGE) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。

@Component // 声明自定义组件。
export struct VideoDestination { // 定义 ArkUI 组件。
  @Consume('biliPathStack') pathStack: NavPathStack; // 读取上层共享的状态。
  @State videoId: string = VIDEOS[0].id; // 声明可触发界面刷新的状态。
  @State titleText: string = VIDEOS[0].title; // 声明可触发界面刷新的状态。
  aboutToAppear(): void { // 定义 aboutToAppear 方法。
    const params: NavPathParam[] = this.pathStack.getParamByName(Paths.VIDEO) as NavPathParam[]; // 保存本次计算或查询的结果。
    if (params.length > 0) { // 根据当前条件选择处理分支。
      const item: NavPathParam = params[params.length - 1]; // 保存本次计算或查询的结果。
      this.videoId = item.videoId; // 更新当前组件的状态或数据。
      this.titleText = item.title; // 更新当前组件的状态或数据。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。
  build() { // 定义 build 方法。
    NavDestination() { // 构建对应的 ArkUI 界面组件。
      VideoContent({ videoId: this.videoId, titleText: this.titleText, // 完成当前数据处理或界面配置。
        onReturn: (): void => { this.pathStack.pop(); } }) // 设置 onReturn 字段的值。
    }.hideTitleBar(true) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。

@Entry // 声明页面入口。
@Component // 声明自定义组件。
struct VideoDetailPage { // 定义 ArkUI 组件。
  @Provide('biliPathStack') pathStack: NavPathStack = new NavPathStack(); // 向子组件提供共享状态。
  @State videoId: string = VIDEOS[0].id; // 声明可触发界面刷新的状态。
  @State titleText: string = VIDEOS[0].title; // 声明可触发界面刷新的状态。
  aboutToAppear(): void { // 定义 aboutToAppear 方法。
    const param = this.getUIContext().getRouter().getParams() as NavPathParam | undefined; // 保存本次计算或查询的结果。
    if (param && param.videoId) { this.videoId = param.videoId; this.titleText = param.title; } // 根据当前条件选择处理分支。
  } // 结束当前结构或调用。
  @Builder // 声明可复用的界面构建方法。
  pageMap(name: string, _param: Object) { // 完成当前数据处理或界面配置。
    if (name === Paths.COMMENT) { CommentDestination() } // 根据当前条件选择处理分支。
    else if (name === Paths.VIDEO) { VideoDestination() } // 根据当前条件选择处理分支。
  } // 结束当前结构或调用。
  build() { // 定义 build 方法。
    Navigation(this.pathStack) { // 构建对应的 ArkUI 界面组件。
      VideoContent({ videoId: this.videoId, titleText: this.titleText, // 完成当前数据处理或界面配置。
        onReturn: (): void => { this.getUIContext().getRouter().back(); } }) // 设置 onReturn 字段的值。
    }.mode(NavigationMode.Stack).hideTitleBar(true).navDestination(this.pageMap) // 结束当前结构或调用。
    .width('100%').height('100%') // 设置组件占用的尺寸。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
