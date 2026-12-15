// 集中定义界面颜色，后续页面直接引用。
export class Colors { // 定义功能类。
  static readonly BRAND: string = '#FB7299'; // 主题粉色。
  static readonly PAGE: string = '#121212'; // 页面背景色。
  static readonly CARD: string = '#1E1E1E'; // 卡片背景色。
  static readonly TEXT: string = '#FFFFFF'; // 主文字颜色。
  static readonly MUTED: string = '#9A9A9A'; // 辅助文字颜色。
  static readonly LINE: string = '#2A2A2A'; // 分割线颜色。
} // 结束当前结构或调用。

// 集中定义页面间距和文字尺寸。
export class Sizes { // 定义功能类。
  static readonly SIDE: number = 12; // 页面的左右边距，单位 vp。
  static readonly GAP: number = 8; // 相邻卡片间距，单位 vp。
  static readonly RADIUS: number = 8; // 普通卡片圆角，单位 vp。
  static readonly LARGE_RADIUS: number = 12; // 大卡片圆角，单位 vp。
  static readonly TITLE: number = 16; // 标题字号，默认单位 fp。
  static readonly BODY: number = 14; // 正文字号，默认单位 fp。
  static readonly SMALL: number = 12; // 辅助文字字号，默认单位 fp。
} // 结束当前结构或调用。

// 把注册名与路由路径分开保存，避免拼写不一致。
export class Paths { // 定义功能类。
  static readonly HOME: string = 'pages/Home'; // [T1] 开屏替换到的主页。
  static readonly CREATOR: string = 'pages/CreatorCenterPage'; // [T1] 创作中心路由。
  static readonly VIDEO: string = 'VideoDetail'; // [T2] 视频组件目的地。
  static readonly COMMENT: string = 'CommentDetail'; // [T2] 评论组件目的地。
  static readonly HISTORY: string = 'History'; // [T2] 历史组件目的地。
  static readonly FAVORITE: string = 'Favorite'; // [T2] 收藏组件目的地。
} // 结束当前结构或调用。

// 将启动阶段和页面之间共用的键集中保存。
export const CONTEXT_KEY: string = 'biliAbilityContext'; // Ability 上下文的 AppStorage 键。
