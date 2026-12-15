// [T4] 引入系统首选项。
import { preferences } from '@kit.ArkData'; // 引入本文件使用的类型或组件。
// 引入 Ability 上下文类型。
import { common } from '@kit.AbilityKit'; // 引入本文件使用的类型或组件。

// [T4] 管理自动播放、弹幕两个独立的开关。
export class PreferencesHelper { // 定义功能类。
  private static store: preferences.Preferences | undefined = undefined; // 保存首选项实例。
  private static readonly AUTO_PLAY: string = 'autoPlay'; // 自动播放的持久化键。
  private static readonly DANMAKU: string = 'danmakuOn'; // 弹幕开关的持久化键。

  static async init(context: common.UIAbilityContext): Promise<void> { // 定义 init 方法。
    const options: preferences.Options = { name: 'bili_settings' }; // 指定首选项文件名。
    PreferencesHelper.store = await preferences.getPreferences(context, options); // 获取首选项实例。
  } // 结束当前结构或调用。

  private static settings(): preferences.Preferences { // 定义 settings 方法。
    const store: preferences.Preferences | undefined = PreferencesHelper.store; // 读取实例。
    if (store === undefined) { // 检查启动顺序。
      throw new Error('bili_settings 尚未初始化'); // 报告初始化问题。
    } // 结束当前结构或调用。
    return store; // 提供已就绪的实例。
  } // 结束当前结构或调用。

  private static async read(key: string): Promise<boolean> { // 定义 read 方法。
    const value: preferences.ValueType = await PreferencesHelper.settings().get(key, true); // 首次使用默认开启。
    return typeof value === 'boolean' ? value : true; // 只接受布尔类型的已保存值。
  } // 结束当前结构或调用。

  private static async write(key: string, value: boolean): Promise<void> { // 定义 write 方法。
    const store: preferences.Preferences = PreferencesHelper.settings(); // 获取实例。
    await store.put(key, value); // 设置新的布尔值。
    await store.flush(); // 将修改持久化。
  } // 结束当前结构或调用。

  static async getAutoPlay(): Promise<boolean> { // 定义 getAutoPlay 方法。
    return await PreferencesHelper.read(PreferencesHelper.AUTO_PLAY); // 读取自动播放。
  } // 结束当前结构或调用。

  static async setAutoPlay(v: boolean): Promise<void> { // 定义 setAutoPlay 方法。
    await PreferencesHelper.write(PreferencesHelper.AUTO_PLAY, v); // 保存自动播放。
  } // 结束当前结构或调用。

  static async getDanmakuOn(): Promise<boolean> { // 定义 getDanmakuOn 方法。
    return await PreferencesHelper.read(PreferencesHelper.DANMAKU); // 读取弹幕开关。
  } // 结束当前结构或调用。

  static async setDanmakuOn(v: boolean): Promise<void> { // 定义 setDanmakuOn 方法。
    await PreferencesHelper.write(PreferencesHelper.DANMAKU, v); // 保存弹幕开关。
  } // 结束当前结构或调用。

  static async getDensity(): Promise<string> { // 定义 getDensity 方法。
    const value: preferences.ValueType = await PreferencesHelper.settings().get('density', '标准'); // 读取列表密度。
    return typeof value === 'string' ? value : '标准'; // 首次启动默认标准。
  } // 结束当前结构或调用。

  static async setDensity(value: string): Promise<void> { // 定义 setDensity 方法。
    const store: preferences.Preferences = PreferencesHelper.settings(); // 读取首选项文件。
    await store.put('density', value); // 写入单选结果。
    await store.flush(); // 持久化到本地。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
