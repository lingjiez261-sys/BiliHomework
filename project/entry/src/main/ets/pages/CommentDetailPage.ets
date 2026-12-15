import { Colors, Paths } from '../common/Constants'; // 引入本文件使用的类型或组件。
import { DatabaseHelper } from '../common/DatabaseHelper'; // 引入本文件使用的类型或组件。
import { CommentReplyParam, CommentRow } from '../model/Models'; // 引入本文件使用的类型或组件。

@Component // 声明自定义组件。
struct CommentContent { // 定义 ArkUI 组件。
  @Prop videoId: string; // 声明由父组件传入的属性。
  @Prop commentId: string; // 声明由父组件传入的属性。
  @State parent: CommentRow | undefined = undefined; // 声明可触发界面刷新的状态。
  @State replies: CommentRow[] = []; // 声明可触发界面刷新的状态。
  @State loaded: number = 0; // 声明可触发界面刷新的状态。
  @State loading: boolean = false; // 声明可触发界面刷新的状态。
  @State hasMore: boolean = true; // 声明可触发界面刷新的状态。
  @State replyCount: number = 0; // 显示数据库里的实时回复数。
  @State draft: string = ''; // 声明可触发界面刷新的状态。
  @State sortBy: string = '按时间'; // 声明可触发界面刷新的状态。
  onReturn: () => void = (): void => {}; // 设置 onReturn 字段的值。

  aboutToAppear(): void { this.load(); } // 定义 aboutToAppear 方法。
  private async load(): Promise<void> { // 定义 load 方法。
    this.parent = await DatabaseHelper.queryCommentById(Number(this.commentId)); // 按主键取得父评论，不受分页限制。
    this.replies = await DatabaseHelper.queryReplies(this.commentId, 0, 10); // 更新当前组件的状态或数据。
    this.replyCount = await DatabaseHelper.countReplies(this.commentId); // 使用数据库聚合得到准确总数。
    this.loaded = this.replies.length; // 更新当前组件的状态或数据。
    this.hasMore = this.replies.length === 10; // 更新当前组件的状态或数据。
  } // 结束当前结构或调用。
  private async more(): Promise<void> { // 定义 more 方法。
    if (this.loading || !this.hasMore) { return; } // 根据当前条件选择处理分支。
    this.loading = true; // 更新当前组件的状态或数据。
    const next: CommentRow[] = await DatabaseHelper.queryReplies(this.commentId, this.loaded, 10); // 保存本次计算或查询的结果。
    this.replies = this.replies.concat(next); // 更新当前组件的状态或数据。
    this.loaded += next.length; // 调用当前组件的方法完成操作。
    this.hasMore = next.length === 10; // 更新当前组件的状态或数据。
    this.loading = false; // 更新当前组件的状态或数据。
  } // 结束当前结构或调用。
  private async send(): Promise<void> { // 定义 send 方法。
    const content: string = this.draft.trim(); // 保存本次计算或查询的结果。
    if (content.length === 0) { return; } // 根据当前条件选择处理分支。
    const row: CommentRow = { id: 0, videoId: this.videoId, userName: '我', content: content, // 保存本次计算或查询的结果。
      createTime: Date.now(), likeCount: 0, isLiked: 0, parentId: this.commentId }; // 设置 createTime 字段的值。
    row.id = await DatabaseHelper.insertComment(row); // 完成当前数据处理或界面配置。
    this.replies = [row].concat(this.replies); // 更新当前组件的状态或数据。
    this.loaded++; // 调用当前组件的方法完成操作。
    this.replyCount++; // 调用当前组件的方法完成操作。
    this.draft = ''; // 更新当前组件的状态或数据。
    this.getUIContext().getPromptAction().showToast({ message: '回复成功' }); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。

  private confirmDelete(row: CommentRow): void { // 定义 confirmDelete 方法。
    if (row.userName !== '我') { return; } // 只允许当前用户打开删除确认。
    AlertDialog.show({ // 删除前二次确认。
      title: '删除评论', // 对话框标题。
      message: row.parentId === '' ? '确定删除这条评论吗？其下的回复也会一并删除。' : '确定删除这条回复吗？', // 告知删除范围。
      primaryButton: { value: '取消', action: (): void => {} }, // 取消时不改数据。
      secondaryButton: { value: '删除', fontColor: '#E34C4C', action: (): void => { this.removeComment(row); } } // 确认后执行删除。
    }); // 结束当前结构或调用。
  } // 结束当前结构或调用。

  private async removeComment(row: CommentRow): Promise<void> { // 定义 removeComment 方法。
    if (row.userName !== '我') { return; } // 再次检查评论归属。
    if (row.parentId === '') { // 删除自己的一级评论时同步删除全部回复。
      const deleted: number = await DatabaseHelper.deleteCommentWithReplies(row.id); // 删除父评论及回复。
      if (deleted > 0) { // 删除成功后返回视频详情。
        this.getUIContext().getPromptAction().showToast({ message: '已删除' }); // 显示操作结果。
        this.onReturn(); // 视频详情页重新查询评论列表。
      } // 结束当前结构或调用。
      return; // 父评论删除后不再更新本页回复列表。
    } // 结束当前结构或调用。
    const deleted: number = await DatabaseHelper.deleteComment(row.id); // 仅删除选中的回复。
    if (deleted === 0) { return; } // 已删除的回复无需重复更新。
    this.replies = this.replies.filter((item: CommentRow): boolean => item.id !== row.id); // 用新数组刷新列表。
    this.replyCount = await DatabaseHelper.countReplies(this.commentId); // 重新统计剩余回复。
    this.loaded = Math.max(0, this.loaded - 1); // 修正下一页的数据库偏移。
    this.getUIContext().getPromptAction().showToast({ message: '已删除' }); // 提示操作成功。
  } // 结束当前结构或调用。
  build() { // 定义 build 方法。
    Column() { // 构建对应的 ArkUI 界面组件。
      Row() { // 构建对应的 ArkUI 界面组件。
        Text('评论详情').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
        Blank() // 完成当前数据处理或界面配置。
        Text('✕').fontSize(20).fontColor(Colors.MUTED) // 显示对应的文字内容。
          .onClick(() => { this.onReturn(); }) // 绑定用户点击后的操作。
      }.width('100%').height(56).backgroundColor(Colors.CARD).padding({ left: 16, right: 16 }) // 结束当前结构或调用。
      if (this.parent) { // 根据当前条件选择处理分支。
        Column({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
          Text(this.parent.userName + '  LV6').fontSize(13).fontColor(Color.White) // 显示对应的文字内容。
          Text(this.parent.content).fontSize(13).fontColor(Color.White) // 显示对应的文字内容。
          Text('11月28日 · 广东     👍 ' + this.parent.likeCount).fontSize(11).fontColor(Colors.MUTED) // 显示对应的文字内容。
          if (this.parent.userName === '我') { // 父评论属于当前用户时提供删除入口。
            Text('删除').fontSize(11).fontColor('#E34C4C').onClick(() => { this.confirmDelete(this.parent as CommentRow); }) // 删除前确认。
          } // 结束当前结构或调用。
        }.width('100%').padding(16).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
      } // 结束当前结构或调用。
      Row() { // 构建对应的 ArkUI 界面组件。
        Text('相关回复共 ' + this.replyCount + ' 条').fontSize(13).fontColor(Colors.MUTED) // 显示对应的文字内容。
        Blank() // 完成当前数据处理或界面配置。
        Text('三 ' + this.sortBy).fontSize(13).fontColor(Colors.MUTED) // 显示对应的文字内容。
          .onClick(() => { // 绑定用户点击后的操作。
            this.sortBy = this.sortBy === '按时间' ? '按热度' : '按时间'; // 更新当前组件的状态或数据。
            this.getUIContext().getPromptAction().showToast({ message: this.sortBy }); // 调用当前组件的方法完成操作。
          }) // 结束当前结构或调用。
      }.width('100%').height(40).padding({ left: 16, right: 16 }) // 结束当前结构或调用。
      List() { // 构建对应的 ArkUI 界面组件。
        ForEach(this.replies, (row: CommentRow) => { // 按数据逐项构建界面。
          ListItem() { // 创建列表中的一项。
            Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
              Text(row.userName.substring(0, 1)).width(28).height(28).borderRadius(14) // 显示对应的文字内容。
                .textAlign(TextAlign.Center).fontColor(Color.White).backgroundColor('#785888') // 设置当前组件的显示或交互属性。
              Column({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
                Text(row.userName + '  回复').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
                Text(row.content).fontSize(13).fontColor(Color.White) // 显示对应的文字内容。
                Text('11月28日 · 广东    👍 ' + row.likeCount).fontSize(10).fontColor(Colors.MUTED) // 显示对应的文字内容。
              }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
              if (row.userName === '我') { // 只允许删除自己发送的回复。
                Text('🗑').fontSize(13).fontColor(Colors.MUTED).onClick(() => { this.confirmDelete(row); }) // 打开确认框。
              } // 结束当前结构或调用。
            }.width('100%').padding(12) // 结束当前结构或调用。
          } // 结束当前结构或调用。
        }, (row: CommentRow): string => row.id.toString()) // 结束当前结构或调用。
        ListItem() { // 创建列表中的一项。
          Text(this.loading ? '加载中…' : this.hasMore ? '上滑加载更多' : '没有更多回复了').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
            .width('100%').textAlign(TextAlign.Center).padding(12) // 设置组件占用的尺寸。
        } // 结束当前结构或调用。
      }.width('100%').layoutWeight(1).scrollBar(BarState.Off) // 结束当前结构或调用。
      .onReachEnd(() => { this.more(); }) // 绑定列表触底后的加载操作。
      Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
        TextInput({ text: this.draft, placeholder: '回复评论…' }).layoutWeight(1).height(36) // 构建对应的 ArkUI 界面组件。
          .borderRadius(18).backgroundColor(Colors.LINE).fontColor(Color.White) // 设置组件的圆角。
          .onChange((text: string) => { this.draft = text; }) // 绑定输入或选中状态的变化。
        Button('发送').backgroundColor(Colors.BRAND).onClick(() => { this.send(); }) // 绘制并绑定按钮操作。
      }.width('100%').height(52).padding({ left: 12, right: 12 }).backgroundColor(Colors.CARD) // 结束当前结构或调用。
    }.width('100%').height('100%').backgroundColor(Colors.PAGE) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。

@Component // 声明自定义组件。
export struct CommentDestination { // 定义 ArkUI 组件。
  @Consume('biliPathStack') pathStack: NavPathStack; // 读取上层共享的状态。
  @State videoId: string = 'video-1'; // 声明可触发界面刷新的状态。
  @State commentId: string = '0'; // 声明可触发界面刷新的状态。
  aboutToAppear(): void { // 定义 aboutToAppear 方法。
    const params: CommentReplyParam[] = this.pathStack.getParamByName(Paths.COMMENT) as CommentReplyParam[]; // 保存本次计算或查询的结果。
    if (params.length > 0) { // 根据当前条件选择处理分支。
      const item: CommentReplyParam = params[params.length - 1]; // 保存本次计算或查询的结果。
      this.videoId = item.videoId; // 更新当前组件的状态或数据。
      this.commentId = item.commentId; // 更新当前组件的状态或数据。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。
  build() { // 定义 build 方法。
    NavDestination() { // 构建对应的 ArkUI 界面组件。
      CommentContent({ videoId: this.videoId, commentId: this.commentId, // 完成当前数据处理或界面配置。
        onReturn: (): void => { this.pathStack.pop(); } }) // 设置 onReturn 字段的值。
    }.hideTitleBar(true) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。

@Entry // 声明页面入口。
@Component // 声明自定义组件。
struct CommentDetailPage { // 定义 ArkUI 组件。
  @State videoId: string = 'video-1'; // 声明可触发界面刷新的状态。
  @State commentId: string = '0'; // 声明可触发界面刷新的状态。
  aboutToAppear(): void { // 定义 aboutToAppear 方法。
    const param = this.getUIContext().getRouter().getParams() as CommentReplyParam | undefined; // 保存本次计算或查询的结果。
    if (param) { this.videoId = param.videoId; this.commentId = param.commentId; } // 根据当前条件选择处理分支。
  } // 结束当前结构或调用。
  build() { // 定义 build 方法。
    Column() { // 构建对应的 ArkUI 界面组件。
      CommentContent({ videoId: this.videoId, commentId: this.commentId, // 完成当前数据处理或界面配置。
        onReturn: (): void => { this.getUIContext().getRouter().back(); } }) // 设置 onReturn 字段的值。
    }.width('100%').height('100%') // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
