import { Colors } from '../common/Constants'; // 引入本文件需要的模型或组件。
import { CoverPlaceholder } from '../components/CoverPlaceholder'; // 引入本文件需要的模型或组件。
import { LiveChatMessage, LiveItem, LiveRoomParam } from '../model/Models'; // 引入本文件需要的模型或组件。
import { MockData } from '../mock/MockData'; // 引入本文件需要的模型或组件。
import { DatabaseHelper } from '../common/DatabaseHelper'; // 直播收藏与视频共用收藏表。
import { FavoriteRow } from '../model/Models'; // 统一收藏记录字段。

@Entry // 声明 ArkUI 组件、状态或构建器。
@Component // 声明 ArkUI 组件、状态或构建器。
struct LiveRoomPage { // 开始对应的布局或逻辑块。
  @State host: string = '小小怪only'; // 声明 ArkUI 组件、状态或构建器。
  @State audience: string = '1.2万'; // 声明 ArkUI 组件、状态或构建器。
  @State followed: boolean = false; // 声明 ArkUI 组件、状态或构建器。
  @State favorite: boolean = false; // 回显直播间的持久化收藏状态。
  private roomId: string = 'live-main'; // 当前直播间的稳定收藏编号。
  @State likes: number = 12000; // 声明 ArkUI 组件、状态或构建器。
  @State draft: string = ''; // 声明 ArkUI 组件、状态或构建器。
  @State messages: LiveChatMessage[] = [ // 声明 ArkUI 组件、状态或构建器。
    { id: '0', userName: '小桃', text: '来啦！', color: '#FFB7CE' }, // 配置一条本地模拟数据。
    { id: '1', userName: '晚风', text: '晚上好', color: '#95DCE1' }, // 配置一条本地模拟数据。
    { id: '2', userName: '栗子', text: '今天也来报到', color: '#FFCF85' } // 配置一条本地模拟数据。
  ]; // 完成当前数据处理或界面配置。
  private pool: string[] = ['主播好可爱', '这波操作可以', '666', '关注了关注了', // 保存本组件使用的数据或配置。
    '来啦来啦', '今天状态真好', '这个角度好看', '刚好赶上直播']; // 配置一条本地模拟数据。
  private names: string[] = ['小桃', '晚风', '栗子']; // 保存本组件使用的数据或配置。
  private colors: string[] = ['#FFB7CE', '#95DCE1', '#FFCF85']; // 保存本组件使用的数据或配置。
  private nextId: number = 3; // 保存本组件使用的数据或配置。
  private intervalId: number = -1; // 保存本组件使用的数据或配置。
  private scrollTimer: number = -1; // 保存本组件使用的数据或配置。
  private chatScroll: Scroller = new Scroller(); // 保存本组件使用的数据或配置。
  private input: TextInputController = new TextInputController(); // 保存本组件使用的数据或配置。

  aboutToAppear(): void { // 开始对应的布局或逻辑块。
    const params = this.getUIContext().getRouter().getParams() as LiveRoomParam | undefined; // 创建有明确类型的局部数据。
    if (params) { // 根据当前状态选择对应逻辑或界面。
      this.roomId = params.roomId; // 使用路由中的直播编号区分房间。
      const room = MockData.liveList.find((item: LiveItem): boolean => item.id === params.roomId); // 创建有明确类型的局部数据。
      if (room) { // 根据当前状态选择对应逻辑或界面。
        this.host = room.upName; // 更新状态或调用相应操作。
        this.audience = room.viewerCount.toString(); // 更新状态或调用相应操作。
      } // 结束当前结构或调用。
    } // 结束当前结构或调用。
    this.loadFavorite(); // 进入时从 t_favorite 恢复按钮状态。
    this.intervalId = setInterval(() => { // 更新状态或调用相应操作。
      const sender: number = Math.floor(Math.random() * this.names.length); // 创建有明确类型的局部数据。
      const text: string = this.pool[Math.floor(Math.random() * this.pool.length)]; // 创建有明确类型的局部数据。
      this.append(this.names[sender], text, this.colors[sender]); // 更新状态或调用相应操作。
    }, 1500); // 结束当前结构或调用。
  } // 结束当前结构或调用。

  aboutToDisappear(): void { // 开始对应的布局或逻辑块。
    clearInterval(this.intervalId); // 清理页面定时器。
    clearTimeout(this.scrollTimer); // 清理页面定时器。
  } // 结束当前结构或调用。

  private append(name: string, text: string, color: string): void { // 保存本组件使用的数据或配置。
    const message: LiveChatMessage = { id: (this.nextId++).toString(), userName: name, text: text, color: color }; // 创建有明确类型的局部数据。
    this.messages = this.messages.concat([message]); // 更新状态或调用相应操作。
    clearTimeout(this.scrollTimer); // 清理页面定时器。
    this.scrollTimer = setTimeout(() => { this.chatScroll.scrollEdge(Edge.Bottom); }, 32); // 更新状态或调用相应操作。
  } // 结束当前结构或调用。

  private send(): void { // 保存本组件使用的数据或配置。
    const text: string = this.draft.trim(); // 创建有明确类型的局部数据。
    if (text.length > 0) { // 根据当前状态选择对应逻辑或界面。
      this.append('我', text, Colors.BRAND); // 更新状态或调用相应操作。
      this.draft = ''; // 更新状态或调用相应操作。
      this.input.stopEditing(); // 更新状态或调用相应操作。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  private toast(text: string): void { // 保存本组件使用的数据或配置。
    this.getUIContext().getPromptAction().showToast({ message: text }); // 更新状态或调用相应操作。
  } // 结束当前结构或调用。

  private async loadFavorite(): Promise<void> { // 定义 loadFavorite 方法。
    this.favorite = await DatabaseHelper.isFavorite(this.roomId); // 查询是否已经收藏。
  } // 结束当前结构或调用。

  private async toggleFavorite(): Promise<void> { // 定义 toggleFavorite 方法。
    if (this.favorite) { // 根据当前条件选择处理分支。
      await DatabaseHelper.deleteFavorite(this.roomId); // 再点一次取消收藏。
      this.favorite = false; // 更新当前组件的状态或数据。
      this.toast('已取消收藏'); // 调用当前组件的方法完成操作。
    } else { // 结束当前结构或调用。
      const item: FavoriteRow = { id: 0, videoId: this.roomId, title: this.host + '的直播间', // 保存本次计算或查询的结果。
        upName: this.host, addTime: Date.now(), folderName: '默认收藏夹' }; // 设置 upName 字段的值。
      await DatabaseHelper.insertFavorite(item); // 直播也保存到统一收藏表。
      this.favorite = true; // 更新当前组件的状态或数据。
      this.toast('收藏成功'); // 调用当前组件的方法完成操作。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  @Builder // 声明 ArkUI 组件、状态或构建器。
  video() { // 开始对应的布局或逻辑块。
    Stack() { // 构建对应的 ArkUI 布局容器。
      CoverPlaceholder({ label: '', startColor: '#37244F', endColor: '#BC608C', coverHeight: 300 }) // 复用已定义的页面组件。
      Button('▶ 播放').fontSize(18).fontColor('#DDFFFFFF').backgroundColor('#33000000') // 显示可点击按钮。
        .onClick(() => { this.toast('直播流已暂停'); }) // 绑定用户点击后的操作。
      Row({ space: 6 }) { // 构建对应的 ArkUI 布局容器。
        Button('←').width(36).height(36).padding(0).backgroundColor(Color.White) // 显示可点击按钮。
          .fontColor('#171717').fontSize(21).accessibilityText('返回') // 设置文字颜色。
          .onClick(() => { this.getUIContext().getRouter().back(); }) // 绑定用户点击后的操作。
        Blank() // 设置本段功能所需的值或样式。
        Text('LIVE').fontSize(11).fontColor(Color.White).backgroundColor('#DF3756') // 显示文字内容。
          .padding({ left: 6, right: 6, top: 2, bottom: 2 }).borderRadius(4) // 设置组件的间距。
        Text(this.audience + '人在看').fontSize(13).fontColor(Color.White) // 显示文字内容。
      }.width('100%').padding(12).align(Alignment.Top) // 设置本段功能所需的值或样式。
      Row({ space: 8 }) { // 构建对应的 ArkUI 布局容器。
        Row().width(36).height(36).borderRadius(18) // 构建对应的 ArkUI 布局容器。
          .linearGradient({ angle: 135, colors: [['#FFBDD5', 0], ['#8663A5', 1]] }) // 设置当前组件的显示或交互属性。
        Text(this.host).fontSize(15).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示文字内容。
        Button(this.followed ? '已关注' : '关注').height(28).fontSize(12).fontColor(Color.White) // 显示可点击按钮。
          .backgroundColor(this.followed ? Colors.LINE : Colors.BRAND) // 设置组件背景颜色。
          .onClick(() => { this.followed = !this.followed; }) // 绑定用户点击后的操作。
      }.width('100%').padding(12).align(Alignment.BottomStart) // 设置本段功能所需的值或样式。
    }.width('100%').height(300) // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。

  build() { // 构建本组件的界面。
    Column() { // 构建对应的 ArkUI 布局容器。
      this.video() // 更新状态或调用相应操作。
      List({ scroller: this.chatScroll, space: 4 }) { // 构建对应的 ArkUI 布局容器。
        ForEach(this.messages, (message: LiveChatMessage) => { // 逐项处理本地数据。
          ListItem() { // 创建列表或标签内容项。
            Row({ space: 6 }) { // 构建对应的 ArkUI 布局容器。
              Row().width(16).height(16).borderRadius(8).backgroundColor(message.color) // 构建对应的 ArkUI 布局容器。
              Text() { // 显示文字内容。
                Span(message.userName === '我' ? '我：' : '[' + message.userName + '] ') // 显示文字内容。
                  .fontColor(message.color) // 设置文字颜色。
                Span(message.text).fontColor(Color.White) // 显示文字内容。
              }.fontSize(14).lineHeight(26).layoutWeight(1) // 设置本段功能所需的值或样式。
            }.width('100%') // 设置本段功能所需的值或样式。
            .gesture(LongPressGesture().onAction(() => { this.toast('举报/屏蔽开发中'); })) // 设置当前组件的显示或交互属性。
          } // 结束当前结构或调用。
        }, (message: LiveChatMessage): string => message.id) // 结束当前结构或调用。
      }.layoutWeight(1).width('100%').padding(12).scrollBar(BarState.Off) // 设置本段功能所需的值或样式。

      Row({ space: 12 }) { // 构建对应的 ArkUI 布局容器。
        Button('👍 ' + (this.likes === 12000 ? '1.2万' : this.likes.toString())).height(32) // 显示可点击按钮。
          .backgroundColor(Colors.CARD).fontColor(Color.White) // 设置组件背景颜色。
          .onClick(() => { this.likes++; this.toast('已点赞'); }) // 绑定用户点击后的操作。
        Button(this.favorite ? '已收藏' : '收藏').height(32) // 绘制并绑定按钮操作。
          .backgroundColor(this.favorite ? Colors.BRAND : Colors.CARD).fontColor(Color.White) // 设置组件背景颜色。
          .onClick(() => { this.toggleFavorite(); }) // 收藏状态重进页面后仍保留。
        Button('分享').height(32).backgroundColor(Colors.CARD).fontColor(Color.White) // 显示可点击按钮。
          .onClick(() => { this.toast('分享功能开发中'); }) // 绑定用户点击后的操作。
      }.width('100%').height(44).padding({ left: 12, right: 12 }) // 设置本段功能所需的值或样式。

      Row({ space: 8 }) { // 构建对应的 ArkUI 布局容器。
        TextInput({ text: this.draft, placeholder: '说点什么…', controller: this.input }) // 设置本段功能所需的值或样式。
          .layoutWeight(1).height(36).borderRadius(18).backgroundColor(Colors.LINE) // 设置当前组件的显示或交互属性。
          .fontColor(Color.White).placeholderColor(Colors.MUTED).enterKeyType(EnterKeyType.Send) // 设置文字颜色。
          .onChange((value: string) => { this.draft = value; }) // 绑定输入或选中状态的变化。
          .onSubmit(() => { this.send(); }) // 设置当前组件的显示或交互属性。
        Button('发送').height(36).fontSize(14).fontColor(Color.White).backgroundColor(Colors.BRAND) // 显示可点击按钮。
          .onClick(() => { this.send(); }) // 绑定用户点击后的操作。
        Button('🎁').width(36).height(36).padding(0).fontSize(20) // 显示可点击按钮。
          .backgroundColor(Color.Transparent).accessibilityText('礼物') // 设置组件背景颜色。
          .onClick(() => { this.toast('礼物功能开发中'); }) // 绑定用户点击后的操作。
      }.width('100%').height(56).padding({ left: 12, right: 12 }).backgroundColor(Colors.CARD) // 设置本段功能所需的值或样式。
    }.width('100%').height('100%').backgroundColor('#0A0A0A') // 设置本段功能所需的值或样式。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
