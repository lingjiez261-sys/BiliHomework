// 引入 Stage 模型的启动类和生命周期参数。
import { AbilityConstant, UIAbility, Want } from '@kit.AbilityKit'; // 引入本文件使用的类型或组件。
// 引入窗口舞台类型。
import { window } from '@kit.ArkUI'; // 引入本文件使用的类型或组件。
// 引入全局上下文键。
import { CONTEXT_KEY } from '../common/Constants'; // 引入本文件使用的类型或组件。
// 引入关系型数据库入口。
import { DatabaseHelper } from '../common/DatabaseHelper'; // 引入本文件使用的类型或组件。
// 引入首选项入口。
import { PreferencesHelper } from '../common/PreferencesHelper'; // 引入本文件使用的类型或组件。

// 声明 module.json5 中注册的主 Ability。
export default class EntryAbility extends UIAbility { // 完成当前数据处理或界面配置。
  private ready: Promise<void> = Promise.resolve(); // 保存本次启动的初始化任务。
  private startupError: string = ''; // 保留初始化错误以便日志定位。

  onCreate(_want: Want, _launchParam: AbilityConstant.LaunchParam): void { // 完成当前数据处理或界面配置。
    AppStorage.setOrCreate(CONTEXT_KEY, this.context); // 将上下文提供给页面使用。
    this.ready = this.initialize(); // 启动串行初始化，把 Promise 留给窗口生命周期等待。
  } // 结束当前结构或调用。

  private async initialize(): Promise<void> { // 定义 initialize 方法。
    try { // 执行可能失败的操作。
      await DatabaseHelper.init(this.context); // [T3] 等待 bili.db 和四张表就绪。
      await PreferencesHelper.init(this.context); // [T4] 在数据库完成后打开 bili_settings。
    } catch (error) { // 结束当前结构或调用。
      this.startupError = (error as Error).message; // 提取系统报告的错误文本。
      console.error('本地存储初始化失败：' + this.startupError); // 记录错误，避免静默误认为存储正常。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  async onWindowStageCreate(windowStage: window.WindowStage): Promise<void> { // 定义 onWindowStageCreate 方法。
    await this.ready; // 等待 onCreate 发起的初始化，避免页面比数据库先启动。
    if (this.startupError.length > 0) { // 初始化失败时给开屏页一个可见错误。
      AppStorage.setOrCreate('biliStartupError', this.startupError); // 将错误原因提供给界面。
    } // 结束当前结构或调用。
    await windowStage.loadContent('pages/Index'); // [T1] 加载已注册的开屏页。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
