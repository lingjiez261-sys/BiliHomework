import { Colors, Paths } from '../common/Constants'; // 使用主题和导航名称。
import { PreferencesHelper } from '../common/PreferencesHelper'; // 本地设置持久化。
import { MineEntry, NavPathParam } from '../model/Models'; // 使用入口与导航参数模型。
import { MockData, VIDEOS } from '../mock/MockData'; // 本地入口和视频数据。

@Component // 底部“我的”页面。
export struct MinePage { // 定义 ArkUI 组件。
  @Consume('biliPathStack') pathStack: NavPathStack; // 复用主页 Navigation 导航栈。
  @State autoPlay: boolean = true; // 自动播放开关。
  @State danmakuOn: boolean = true; // 显示弹幕开关。
  @State density: string = '标准'; // 列表密度单选状态。
  private densities: string[] = ['舒适', '标准', '紧凑']; // Radio 的三个选项。

  aboutToAppear(): void { // 定义 aboutToAppear 方法。
    this.loadSettings(); // 进入页面时回显持久化设置。
  } // 结束当前结构或调用。

  private async loadSettings(): Promise<void> { // 定义 loadSettings 方法。
    this.autoPlay = await PreferencesHelper.getAutoPlay(); // 读取自动播放。
    this.danmakuOn = await PreferencesHelper.getDanmakuOn(); // 读取弹幕显示。
    this.density = await PreferencesHelper.getDensity(); // 读取列表密度。
  } // 结束当前结构或调用。

  private toast(message: string): void { // 定义 toast 方法。
    this.getUIContext().getPromptAction().showToast({ message: message }); // 显示操作结果。
  } // 结束当前结构或调用。

  private openEntry(title: string): void { // 定义 openEntry 方法。
    if (title === '历史记录') { // 根据当前条件选择处理分支。
      this.getUIContext().getRouter().pushUrl({ url: 'pages/HistoryPage' }); // 打开历史页。
    } else if (title === '我的收藏') { // 结束当前结构或调用。
      this.getUIContext().getRouter().pushUrl({ url: 'pages/FavoritePage' }); // 打开收藏页。
    } else if (title === '创作中心') { // 结束当前结构或调用。
      this.getUIContext().getRouter().pushUrl({ url: Paths.CREATOR }); // 打开创作中心。
    } else { // 结束当前结构或调用。
      this.toast(title + '功能开发中'); // 其余入口提供反馈。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  @Builder // 绘制一个图标入口。
  entry(item: MineEntry) { // 完成当前数据处理或界面配置。
    Column({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
      Text(item.icon).width(44).height(44).borderRadius(22) // 显示对应的文字内容。
        .backgroundColor(Colors.CARD).fontColor(item.color).fontSize(20) // 设置组件背景颜色。
        .textAlign(TextAlign.Center) // 绘制字符图标。
      Text(item.title).fontSize(12).fontColor('#CCCCCC').maxLines(1) // 显示名称。
    }.layoutWeight(1).onClick(() => { this.openEntry(item.title); }) // 结束当前结构或调用。
  } // 结束当前结构或调用。

  @Builder // 绘制区块标题。
  sectionTitle(title: string) { // 完成当前数据处理或界面配置。
    Text(title).width('100%').fontSize(16).fontWeight(FontWeight.Bold) // 显示对应的文字内容。
      .fontColor(Color.White).margin({ top: 12, bottom: 8 }) // 设置文字颜色。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Scroll() { // 构建对应的 ArkUI 界面组件。
      Column({ space: this.density === '舒适' ? 16 : this.density === '紧凑' ? 5 : 10 }) { // 构建对应的 ArkUI 界面组件。
        Row() { // 构建对应的 ArkUI 界面组件。
          Blank() // 完成当前数据处理或界面配置。
          Text('我的').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
          Blank() // 完成当前数据处理或界面配置。
          Text('⇄').fontSize(20).fontColor(Color.White) // 显示对应的文字内容。
            .onClick(() => { this.toast('投屏开发中'); }) // 绑定用户点击后的操作。
          Text('☀').fontSize(20).fontColor(Color.White).margin({ left: 12 }) // 显示对应的文字内容。
            .onClick(() => { this.toast('功能开发中'); }) // 绑定用户点击后的操作。
        }.width('100%').height(56) // 结束当前结构或调用。

        Row({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
          Image($r('app.media.app_icon')).width(64).height(64).borderRadius(32) // 显示应用内图片资源。
            .objectFit(ImageFit.Cover) // 本地 App 图标作为用户头像。
          Column({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
            Text('hhhbbbsa ✎').fontSize(20).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
              .onClick(() => { this.toast('编辑资料开发中'); }) // 绑定用户点击后的操作。
            Row({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
              Text('LV6').fontSize(10).fontColor(Color.White).backgroundColor('#FF9500') // 显示对应的文字内容。
                .padding({ left: 5, right: 5 }).borderRadius(4) // 设置组件的间距。
              Text('正式会员').fontSize(10).fontColor(Colors.BRAND).backgroundColor(Colors.LINE) // 显示对应的文字内容。
                .padding({ left: 5, right: 5 }).borderRadius(4) // 设置组件的间距。
            } // 结束当前结构或调用。
            Text('B币：0.0  硬币：479').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
          }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
          Text('空间 ›').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
            .onClick(() => { this.toast('空间开发中'); }) // 绑定用户点击后的操作。
        }.width('100%').height(96) // 结束当前结构或调用。

        Row() { // 构建对应的 ArkUI 界面组件。
          Column() { Text('21').fontSize(20).fontColor(Color.White); Text('动态').fontSize(12).fontColor(Colors.MUTED) }.layoutWeight(1) // 构建对应的 ArkUI 界面组件。
          Column() { Text('1951').fontSize(20).fontColor(Color.White); Text('关注').fontSize(12).fontColor(Colors.MUTED) }.layoutWeight(1) // 构建对应的 ArkUI 界面组件。
          Column() { Text('14').fontSize(20).fontColor(Color.White); Text('粉丝').fontSize(12).fontColor(Colors.MUTED) }.layoutWeight(1) // 构建对应的 ArkUI 界面组件。
        }.width('100%').height(58) // 结束当前结构或调用。

        Row() { // 构建对应的 ArkUI 界面组件。
          Column({ space: 5 }) { // 构建对应的 ArkUI 界面组件。
            Text('您的特惠福利已到账').fontSize(15).fontColor(Color.White) // 显示对应的文字内容。
            Text('大会员×联合会员低至4.0折').fontSize(12).fontColor(Color.White) // 显示对应的文字内容。
          }.layoutWeight(1).alignItems(HorizontalAlign.Start) // 结束当前结构或调用。
          Button('大会员中心').fontSize(12).fontColor(Colors.BRAND).backgroundColor(Color.White) // 绘制并绑定按钮操作。
            .onClick(() => { this.toast('大会员中心开发中'); }) // 绑定用户点击后的操作。
        }.width('100%').height(72).padding(12).borderRadius(10) // 结束当前结构或调用。
        .linearGradient({ angle: 100, colors: [['#FB7299', 0], ['#FF9DBF', 1]] }) // 设置当前组件的显示或交互属性。

        this.sectionTitle('快捷入口') // 调用当前组件的方法完成操作。
        Row() { // 构建对应的 ArkUI 界面组件。
          ForEach(MockData.mineQuickEntries, (item: MineEntry) => { this.entry(item) }, // 按数据逐项构建界面。
            (item: MineEntry): string => item.title) // 完成当前数据处理或界面配置。
        }.width('100%') // 结束当前结构或调用。

        this.sectionTitle('创作中心') // 调用当前组件的方法完成操作。
        Row() { // 构建对应的 ArkUI 界面组件。
          ForEach(MockData.mineCreatorEntries, (item: MineEntry) => { this.entry(item) }, // 按数据逐项构建界面。
            (item: MineEntry): string => item.title) // 完成当前数据处理或界面配置。
        }.width('100%') // 结束当前结构或调用。

        this.sectionTitle('游戏中心') // 调用当前组件的方法完成操作。
        Text('《闪耀吧！噜咪》S2新赛季上线！ ›').fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
          .onClick(() => { this.toast('游戏中心开发中'); }) // 绑定用户点击后的操作。
        Row() { // 构建对应的 ArkUI 界面组件。
          ForEach(['我的游戏', '我的预约', '小游戏中心'], (name: string) => { // 按数据逐项构建界面。
            Button(name).layoutWeight(1).fontSize(12).backgroundColor(Colors.CARD) // 绘制并绑定按钮操作。
              .onClick(() => { this.toast(name + '开发中'); }) // 绑定用户点击后的操作。
          }, (name: string): string => name) // 结束当前结构或调用。
        } // 结束当前结构或调用。

        this.sectionTitle('我的服务') // 调用当前组件的方法完成操作。
        Row() { // 构建对应的 ArkUI 界面组件。
          ForEach(MockData.mineServiceEntries, (item: MineEntry) => { this.entry(item) }, // 按数据逐项构建界面。
            (item: MineEntry): string => item.title) // 完成当前数据处理或界面配置。
        }.width('100%') // 结束当前结构或调用。

        Column({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
          Text('设置').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White).width('100%') // 显示对应的文字内容。
          Row() { // 构建对应的 ArkUI 界面组件。
            Text('自动播放').layoutWeight(1).fontSize(14).fontColor(Color.White) // 显示对应的文字内容。
            Toggle({ type: ToggleType.Switch, isOn: this.autoPlay }) // 构建对应的 ArkUI 界面组件。
              .onChange(async (isOn: boolean) => { // 绑定输入或选中状态的变化。
                this.autoPlay = isOn; // 更新当前组件的状态或数据。
                await PreferencesHelper.setAutoPlay(isOn); // 等待异步操作完成。
                this.toast('已保存'); // 调用当前组件的方法完成操作。
              }) // 结束当前结构或调用。
          }.width('100%') // 结束当前结构或调用。
          Row() { // 构建对应的 ArkUI 界面组件。
            Text('显示弹幕').layoutWeight(1).fontSize(14).fontColor(Color.White) // 显示对应的文字内容。
            Toggle({ type: ToggleType.Switch, isOn: this.danmakuOn }) // 构建对应的 ArkUI 界面组件。
              .onChange(async (isOn: boolean) => { // 绑定输入或选中状态的变化。
                this.danmakuOn = isOn; // 更新当前组件的状态或数据。
                await PreferencesHelper.setDanmakuOn(isOn); // 等待异步操作完成。
                this.toast('已保存'); // 调用当前组件的方法完成操作。
              }) // 结束当前结构或调用。
          }.width('100%') // 结束当前结构或调用。
          Text('列表密度').fontSize(14).fontColor(Color.White).width('100%') // 显示对应的文字内容。
          Row() { // 构建对应的 ArkUI 界面组件。
            ForEach(this.densities, (name: string) => { // 按数据逐项构建界面。
              Row() { // 构建对应的 ArkUI 界面组件。
                Radio({ value: name, group: 'density' }).checked(this.density === name) // 构建对应的 ArkUI 界面组件。
                  .onChange(async (checked: boolean) => { // 绑定输入或选中状态的变化。
                    if (checked) { // 根据当前条件选择处理分支。
                      this.density = name; // 更新当前组件的状态或数据。
                      await PreferencesHelper.setDensity(name); // 等待异步操作完成。
                      this.toast('已保存'); // 调用当前组件的方法完成操作。
                    } // 结束当前结构或调用。
                  }) // 结束当前结构或调用。
                Text(name).fontSize(12).fontColor(this.density === name ? Colors.BRAND : Colors.MUTED) // 显示对应的文字内容。
              }.layoutWeight(1) // 结束当前结构或调用。
            }, (name: string): string => name) // 结束当前结构或调用。
          }.width('100%') // 结束当前结构或调用。
        }.width('100%').padding(12).backgroundColor(Colors.CARD).borderRadius(12) // 结束当前结构或调用。

        Button('组件导航演示：视频与评论').width('100%').backgroundColor(Colors.CARD) // 绘制并绑定按钮操作。
          .onClick(() => { // 绑定用户点击后的操作。
            const params: NavPathParam = { videoId: VIDEOS[0].id, title: VIDEOS[0].title }; // 保存本次计算或查询的结果。
            this.pathStack.pushPathByName(Paths.VIDEO, params); // 保留第 0 段带参组件导航演示。
          }) // 结束当前结构或调用。
      }.width('100%').padding({ left: 16, right: 16, bottom: 24 }) // 结束当前结构或调用。
    }.width('100%').height('100%').scrollBar(BarState.Off).backgroundColor(Colors.PAGE) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
