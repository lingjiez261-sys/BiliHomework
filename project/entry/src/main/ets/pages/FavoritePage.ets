import { Colors } from '../common/Constants'; // 引入本文件使用的类型或组件。
import { DatabaseHelper } from '../common/DatabaseHelper'; // 引入本文件使用的类型或组件。
import { EmptyView } from '../components/EmptyView'; // 引入本文件使用的类型或组件。
import { CoverPlaceholder } from '../components/CoverPlaceholder'; // 引入本文件使用的类型或组件。
import { FavoriteCover, FavoriteFolder, FavoriteRow } from '../model/Models'; // 引入本文件使用的类型或组件。
import { MockData } from '../mock/MockData'; // 引入本文件使用的类型或组件。

@Component // 声明自定义组件。
struct FavoriteContent { // 定义 ArkUI 组件。
  @State topTab: string = '收藏'; // 声明可触发界面刷新的状态。
  @State subTab: string = '收藏夹'; // 声明可触发界面刷新的状态。
  @State folderName: string = '默认收藏夹'; // 声明可触发界面刷新的状态。
  @State favoriteList: FavoriteRow[] = []; // 声明可触发界面刷新的状态。
  @State multi: boolean = false; // 声明可触发界面刷新的状态。
  @State selectedIds: string[] = []; // 声明可触发界面刷新的状态。
  private topTabs: string[] = ['收藏', '追更', '想要']; // 声明组件使用的字段或方法。
  private subTabs: string[] = ['收藏夹', '全部', '视频']; // 声明组件使用的字段或方法。
  private folders: string[] = ['默认收藏夹', '数学', '音乐']; // 声明组件使用的字段或方法。
  onReturn: () => void = (): void => {}; // 设置 onReturn 字段的值。

  aboutToAppear(): void { this.reload(); } // 定义 aboutToAppear 方法。
  private async reload(): Promise<void> { // 定义 reload 方法。
    this.favoriteList = await DatabaseHelper.queryFavorites(); // 更新当前组件的状态或数据。
  } // 结束当前结构或调用。
  private visible(): FavoriteRow[] { // 定义 visible 方法。
    if (this.subTab === '全部') { return this.favoriteList; } // 根据当前条件选择处理分支。
    return this.favoriteList.filter((item: FavoriteRow): boolean => // 返回当前方法的处理结果。
      (item.folderName ?? '默认收藏夹') === this.folderName); // 完成当前数据处理或界面配置。
  } // 结束当前结构或调用。
  private toggle(id: string): void { // 定义 toggle 方法。
    if (this.selectedIds.includes(id)) { // 根据当前条件选择处理分支。
      this.selectedIds = this.selectedIds.filter((value: string): boolean => value !== id); // 更新当前组件的状态或数据。
    } else { // 结束当前结构或调用。
      this.selectedIds = this.selectedIds.concat([id]); // 更新当前组件的状态或数据。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。
  private async removeSelected(): Promise<void> { // 定义 removeSelected 方法。
    for (const id of this.selectedIds) { await DatabaseHelper.deleteFavorite(id); } // 逐项处理数据。
    this.selectedIds = []; // 更新当前组件的状态或数据。
    this.multi = false; // 更新当前组件的状态或数据。
    await this.reload(); // 等待异步操作完成。
    this.getUIContext().getPromptAction().showToast({ message: '已取消收藏' }); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。
  private toast(message: string): void { // 定义 toast 方法。
    this.getUIContext().getPromptAction().showToast({ message: message }); // 调用当前组件的方法完成操作。
  } // 结束当前结构或调用。
  @Builder // 声明可复用的界面构建方法。
  folderCard(folder: FavoriteFolder) { // 完成当前数据处理或界面配置。
    Column({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
      Row() { // 构建对应的 ArkUI 界面组件。
        Text(folder.name).fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White) // 显示对应的文字内容。
        Text('  ' + folder.countText).fontSize(12).fontColor(Colors.MUTED) // 显示对应的文字内容。
        Blank() // 完成当前数据处理或界面配置。
        Text('›').fontSize(18).fontColor(Colors.MUTED) // 显示对应的文字内容。
      }.width('100%') // 结束当前结构或调用。
      Row({ space: 6 }) { // 构建对应的 ArkUI 界面组件。
        ForEach(folder.covers, (cover: FavoriteCover) => { // 按数据逐项构建界面。
          Column({ space: 4 }) { // 构建对应的 ArkUI 界面组件。
            CoverPlaceholder({ label: cover.label, startColor: cover.startColor, // 完成当前数据处理或界面配置。
              endColor: cover.endColor, coverHeight: 58 }) // 设置 endColor 字段的值。
              .width('100%').borderRadius(6).clip(true) // 设置组件占用的尺寸。
            Text(cover.title).fontSize(12).fontColor(Colors.MUTED).maxLines(2) // 显示对应的文字内容。
              .textOverflow({ overflow: TextOverflow.Ellipsis }).height(32) // 设置当前组件的显示或交互属性。
          }.layoutWeight(1) // 结束当前结构或调用。
        }, (cover: FavoriteCover, index: number): string => folder.id + index.toString()) // 结束当前结构或调用。
      }.width('100%') // 结束当前结构或调用。
    }.width('100%').padding(12).backgroundColor(Colors.CARD).borderRadius(12) // 结束当前结构或调用。
    .onClick(() => { this.folderName = folder.name; this.subTab = '视频'; }) // 绑定用户点击后的操作。
  } // 结束当前结构或调用。

  build() { // 定义 build 方法。
    Column() { // 构建对应的 ArkUI 界面组件。
      Row({ space: 16 }) { // 构建对应的 ArkUI 界面组件。
        Text('‹').fontSize(24).fontColor(Color.White).onClick(() => { this.onReturn(); }) // 显示对应的文字内容。
        Blank() // 完成当前数据处理或界面配置。
        ForEach(this.topTabs, (name: string) => { // 按数据逐项构建界面。
          Text(name).fontSize(this.topTab === name ? 16 : 15) // 显示对应的文字内容。
            .fontColor(this.topTab === name ? Color.White : Colors.MUTED) // 设置文字颜色。
            .onClick(() => { this.topTab = name; }) // 绑定用户点击后的操作。
        }, (name: string): string => name) // 结束当前结构或调用。
        Blank() // 完成当前数据处理或界面配置。
        Text('＋').fontSize(21).fontColor(Color.White).onClick(() => { this.toast('新建收藏夹开发中'); }) // 显示对应的文字内容。
        Text(this.multi ? '完成' : '多选').fontSize(12).fontColor(Colors.BRAND) // 显示对应的文字内容。
          .onClick(() => { this.multi = !this.multi; this.selectedIds = []; }) // 绑定用户点击后的操作。
      }.width('100%').height(56).padding({ left: 16, right: 16 }) // 结束当前结构或调用。
      if (this.topTab === '收藏') { // 根据当前条件选择处理分支。
        Row({ space: 8 }) { // 构建对应的 ArkUI 界面组件。
          ForEach(this.subTabs, (name: string) => { // 按数据逐项构建界面。
            Button(name).height(28).fontSize(12) // 绘制并绑定按钮操作。
              .backgroundColor(this.subTab === name ? Colors.BRAND : Colors.CARD) // 设置组件背景颜色。
              .fontColor(this.subTab === name ? Color.White : Colors.MUTED) // 设置文字颜色。
              .onClick(() => { this.subTab = name; }) // 绑定用户点击后的操作。
          }, (name: string): string => name) // 结束当前结构或调用。
        }.width('100%').height(44).padding({ left: 16 }) // 结束当前结构或调用。
        Row() { // 构建对应的 ArkUI 界面组件。
          ForEach(this.folders, (name: string) => { // 按数据逐项构建界面。
            Row() { // 构建对应的 ArkUI 界面组件。
              Radio({ value: name, group: 'folder' }).checked(this.folderName === name) // 构建对应的 ArkUI 界面组件。
                .onChange((checked: boolean) => { if (checked) { this.folderName = name; } }) // 绑定输入或选中状态的变化。
              Text(name).fontSize(11).fontColor(this.folderName === name ? Colors.BRAND : Colors.MUTED) // 显示对应的文字内容。
            }.layoutWeight(1) // 结束当前结构或调用。
          }, (name: string): string => name) // 结束当前结构或调用。
        }.width('100%').padding({ left: 16, right: 16 }) // 结束当前结构或调用。
        Text(this.folderName + ' · ' + this.visible().length + '个内容') // 显示对应的文字内容。
          .fontSize(14).fontColor(Color.White).width('100%').padding(16) // 设置文字大小。
        Scroll() { // 构建对应的 ArkUI 界面组件。
          Column({ space: 12 }) { // 构建对应的 ArkUI 界面组件。
            if (this.subTab === '收藏夹') { // 根据当前条件选择处理分支。
              ForEach(MockData.favoriteFolders, (folder: FavoriteFolder) => { // 按数据逐项构建界面。
                this.folderCard(folder) // 调用当前组件的方法完成操作。
              }, (folder: FavoriteFolder): string => folder.id) // 结束当前结构或调用。
            } // 结束当前结构或调用。
            if (this.visible().length === 0) { // 根据当前条件选择处理分支。
              EmptyView({ message: '还没有收藏' }) // 完成当前数据处理或界面配置。
              Button('去逛逛').onClick(() => { this.onReturn(); }) // 绘制并绑定按钮操作。
            } else { // 结束当前结构或调用。
              ForEach(this.visible(), (item: FavoriteRow) => { // 按数据逐项构建界面。
                Row({ space: 10 }) { // 构建对应的 ArkUI 界面组件。
                  if (this.multi) { // 根据当前条件选择处理分支。
                    Checkbox({ name: item.videoId }).select(this.selectedIds.includes(item.videoId)) // 构建对应的 ArkUI 界面组件。
                      .onChange(() => { this.toggle(item.videoId); }) // 绑定输入或选中状态的变化。
                  } // 结束当前结构或调用。
                  Text(item.title).fontSize(14).fontColor(Color.White).layoutWeight(1) // 显示对应的文字内容。
                  Text(item.upName).fontSize(11).fontColor(Colors.MUTED) // 显示对应的文字内容。
                }.width('100%').height(48).padding(8) // 结束当前结构或调用。
                .backgroundColor(this.selectedIds.includes(item.videoId) ? '#332A2A2A' : Colors.CARD) // 设置组件背景颜色。
                .borderRadius(8) // 设置组件的圆角。
              }, (item: FavoriteRow): string => item.id.toString()) // 结束当前结构或调用。
            } // 结束当前结构或调用。
          }.width('100%').padding({ left: 16, right: 16, bottom: 16 }) // 结束当前结构或调用。
        }.width('100%').layoutWeight(1) // 结束当前结构或调用。
        if (this.multi) { // 根据当前条件选择处理分支。
          Button('取消收藏(' + this.selectedIds.length + ')').width('100%') // 绘制并绑定按钮操作。
            .onClick(() => { this.removeSelected(); }) // 绑定用户点击后的操作。
        } // 结束当前结构或调用。
      } else { // 结束当前结构或调用。
        EmptyView({ message: '暂无内容' }) // 完成当前数据处理或界面配置。
      } // 结束当前结构或调用。
    }.width('100%').height('100%').backgroundColor(Colors.PAGE) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。

@Component // 声明自定义组件。
export struct FavoriteDestination { // 定义 ArkUI 组件。
  @Consume('biliPathStack') pathStack: NavPathStack; // 读取上层共享的状态。
  build() { // 定义 build 方法。
    NavDestination() { // 构建对应的 ArkUI 界面组件。
      FavoriteContent({ onReturn: (): void => { this.pathStack.pop(); } }) // 完成当前数据处理或界面配置。
    }.hideTitleBar(true) // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。

@Entry // 声明页面入口。
@Component // 声明自定义组件。
struct FavoritePage { // 定义 ArkUI 组件。
  build() { // 定义 build 方法。
    Column() { // 构建对应的 ArkUI 界面组件。
      FavoriteContent({ onReturn: (): void => { this.getUIContext().getRouter().back(); } }) // 完成当前数据处理或界面配置。
    }.width('100%').height('100%') // 结束当前结构或调用。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
