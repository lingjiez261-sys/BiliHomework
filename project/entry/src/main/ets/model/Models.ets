// 分类栏的一项。
export interface Category { // 声明跨页面复用的数据结构。
  name: string; // 分类名称。
  enabled: boolean; // 是否启用。
} // 结束当前结构或调用。

// 首页轮播图的一项。
export interface BannerItem { // 声明跨页面复用的数据结构。
  title: string; // 轮播标题。
  subtitle: string; // 轮播副标题。
  startColor: string; // 渐变起点颜色。
  endColor: string; // 渐变终点颜色。
} // 结束当前结构或调用。

// 视频列表、热门榜及详情页共用的视频模型。
export interface VideoItem { // 声明跨页面复用的数据结构。
  id: string; // 跨页面和数据库使用的稳定视频编号。
  title: string; // 视频标题。
  upName: string; // UP 主昵称。
  playCount: string; // 已格式化的播放次数。
  danmakuCount: string; // 已格式化的弹幕数量。
  isVertical: boolean; // 保存本组件使用的数据或配置。
  coverIndex: number; // 保存本组件使用的数据或配置。
  duration: string; // 已格式化的时长。
  coverStart: string; // 封面渐变起点。
  coverEnd: string; // 封面渐变终点。
  coverLabel: string; // 封面中央文字。
  isLiked: boolean; // 当前用户是否点赞。
  dateText: string; // 发布日期文字。
} // 结束当前结构或调用。

// 热门视频继承全部视频字段。
export interface HotItem extends VideoItem { // 声明跨页面复用的数据结构。
  rank: number; // 热门排名，从 1 开始。
} // 结束当前结构或调用。

// 直播间卡片。
export interface LiveRoom { // 声明跨页面复用的数据结构。
  id: string; // 直播间编号。
  title: string; // 房间标题。
  anchorName: string; // 主播昵称。
  viewerCount: number; // 观看人数。
  startColor: string; // 封面渐变起点。
  endColor: string; // 封面渐变终点。
  avatarText: string; // 主播头像的辅助文字。
  isLive: boolean; // 当前是否开播。
} // 结束当前结构或调用。

// 一条本地弹幕。
export interface DanmakuItem { // 声明跨页面复用的数据结构。
  id: string; // 弹幕编号。
  text: string; // 弹幕内容。
  color: string; // 弹幕颜色。
} // 结束当前结构或调用。

// 轻量评论展示模型。
export interface CommentItem { // 声明跨页面复用的数据结构。
  id: string; // 展示编号。
  userName: string; // 用户昵称。
  content: string; // 评论正文。
} // 结束当前结构或调用。

// 历史记录页面显示的一行。
export interface HistoryItem { // 声明跨页面复用的数据结构。
  timeText: string; // 观看时间的展示文字。
  isFinished: boolean; // 是否已看完。
  coverIndex: number; // 封面渐变编号。
  id: number; // 对应数据库记录编号。
  videoId: string; // 视频编号。
  title: string; // 视频标题。
  upName: string; // UP 主昵称。
  progressText: string; // 已格式化的观看进度。
  watchedAt: string; // 已格式化的观看时间。
  coverStart: string; // 封面起点颜色。
  coverEnd: string; // 封面终点颜色。
  coverLabel: string; // 封面文字。
} // 结束当前结构或调用。

// 收藏夹拼图中的一块封面。
export interface FavoriteCover { // 声明跨页面复用的数据结构。
  title: string; // 收藏封面对应的视频标题。
  gradientIndex: number; // 封面配色编号。
  label: string; // 封面显示文字。
  startColor: string; // 起点颜色。
  endColor: string; // 终点颜色。
} // 结束当前结构或调用。

// 收藏夹展示模型。
export interface FavoriteFolder { // 声明跨页面复用的数据结构。
  countText: string; // 截图展示用的内容数量。
  id: string; // 收藏夹编号。
  name: string; // 收藏夹名称。
  count: number; // 收藏数量。
  covers: FavoriteCover[]; // 用于拼图的封面集合。
} // 结束当前结构或调用。

// 创作中心的一篇稿件。
export interface ManuscriptItem { // 声明跨页面复用的数据结构。
  likeCount: number; // 点赞量。
  coverIndex: number; // 渐变封面编号。
  id: string; // 稿件编号。
  title: string; // 稿件标题。
  playCount: number; // 播放量。
  danmakuCount: number; // 弹幕数。
  startColor: string; // 封面起点颜色。
  endColor: string; // 封面终点颜色。
} // 结束当前结构或调用。

// 音频列表项。
export interface AudioItem { // 声明跨页面复用的数据结构。
  id: string; // 音频编号。
  title: string; // 音频标题。
  author: string; // 作者名称。
  duration: string; // 格式化时长。
  startColor: string; // 封面起点颜色。
  endColor: string; // 封面终点颜色。
} // 结束当前结构或调用。

// 创作中心统计数据。
export interface CreatorStat { // 声明跨页面复用的数据结构。
  name?: string; // 统计指标名称。
  value?: string; // 已格式化的统计值。
  fans: number; // 粉丝数。
  plays: number; // 总播放数。
  works: number; // 作品数。
} // 结束当前结构或调用。

// 每周必看视频。
export interface WeeklyItem { // 声明跨页面复用的数据结构。
  id: string; // 视频编号。
  title: string; // 视频标题。
  upName: string; // UP 主昵称。
  viewCount: number; // 观看次数。
  dateText: string; // 入选日期。
  quote: string; // 编辑推荐语。
  coverStart: string; // 封面起点颜色。
  coverEnd: string; // 封面终点颜色。
  coverLabel: string; // 封面中央文字。
  duration: string; // 封面右下角显示的视频时长。
  coverIndex: number; // 对应本地渐变配色编号。
} // 结束当前结构或调用。

// 关注页顶部的 UP 主。
export interface AttentionItem { // 声明跨页面复用的数据结构。
  name: string; // UP 主昵称。
  avatarText: string; // 头像辅助文字。
  color: string; // 头像背景色。
} // 结束当前结构或调用。

// 关注页动态。
export interface DynamicItem { // 声明跨页面复用的数据结构。
  id: string; // 动态的稳定编号。
  userName: string; // 发布者昵称。
  actionText: string; // 投稿等行为文案。
  duration: string; // 视频时长。
  playText: string; // 播放量文案。
  coverIndex: number; // 渐变封面编号。
  upName: string; // 发布人。
  timeText: string; // 发布时间。
  title: string; // 动态标题。
  likeCount: number; // 点赞数。
  commentCount: number; // 评论数。
  coverStart: string; // 封面起点颜色。
  coverEnd: string; // 封面终点颜色。
  coverLabel: string; // 封面中央文字。
} // 结束当前结构或调用。

// [T3] 收藏表中的一行。
export interface FavoriteRow { // 声明跨页面复用的数据结构。
  folderName?: string; // 所属收藏夹，旧数据默认归入默认收藏夹。
  id: number; // 新建时可传 0，实际编号由数据库生成。
  videoId: string; // 收藏的视频编号。
  title: string; // 收藏时的视频标题。
  upName: string; // 视频作者。
  addTime: number; // 收藏时间，使用毫秒时间戳。
} // 结束当前结构或调用。

// [T3] 历史表中的一行。
export interface HistoryRow { // 声明跨页面复用的数据结构。
  id: number; // 数据库自增主键。
  videoId: string; // 观看的视频编号。
  title: string; // 视频标题。
  upName: string; // 视频作者。
  progressSec: number; // 观看进度，单位秒。
  watchTime: number; // 观看时间，单位毫秒。
} // 结束当前结构或调用。

// [T3] 评论表中的一行，适用于一级评论和回复。
export interface CommentRow { // 声明跨页面复用的数据结构。
  startColor?: string; // 可选头像渐变起色。
  endColor?: string; // 可选头像渐变终色。
  id: number; // 数据库自增主键。
  videoId: string; // 关联的视频编号。
  userName: string; // 评论者昵称。
  content: string; // 评论内容。
  createTime: number; // 发布时间戳。
  likeCount: number; // 点赞数量。
  isLiked: number; // 数据库存储值，0 为未点赞、1 为已点赞。
  parentId: string; // 一级评论为空串，回复填父评论主键的字符串。
  levelText?: string; // 页面可附加的等级文字。
  locationText?: string; // 页面可附加的地区文字。
  timeText?: string; // 页面可附加的格式化时间。
  replyCount?: number; // 页面可附加的回复数。
} // 结束当前结构或调用。

// [T3] 搜索历史的内部行模型，也供内存预览使用。
export interface SearchRow { // 声明跨页面复用的数据结构。
  id: number; // 搜索记录主键。
  keyword: string; // 搜索词。
  searchTime: number; // 搜索时间戳。
} // 结束当前结构或调用。

// [T2] 从视频详情进入评论详情时传递的参数。
export interface CommentReplyParam { // 声明跨页面复用的数据结构。
  videoId: string; // 视频编号。
  commentId: string; // 父评论编号。
} // 结束当前结构或调用。

// [T2] 从首页等位置进入视频详情时传递的参数。
export interface NavPathParam { // 声明跨页面复用的数据结构。
  videoId: string; // 视频编号。
  title: string; // 视频标题。
} // 结束当前结构或调用。

// 统一格式化播放量、弹幕数等计数。
export function formatCount(n: number): string { // 开始对应的布局或逻辑块。
  if (n >= 10000) { // 达到一万时切换显示单位。
    return (n / 10000).toFixed(1) + '万'; // 保留一位小数，例如 12500 → 1.3万。
  } // 结束当前结构或调用。
  return n.toString(); // 一万以下直接显示原数值。
} // 结束当前结构或调用。

// 首页直播卡复用直播间的编号、标题、观看人数和配色。
export interface LiveItem extends LiveRoom { // 声明跨页面复用的数据结构。
  upName: string; // 保存本组件使用的数据或配置。
  tag: string; // 保存本组件使用的数据或配置。
  gradientIndex: number; // 保存本组件使用的数据或配置。
} // 结束当前结构或调用。

export interface LiveRoomParam { // 声明跨页面复用的数据结构。
  roomId: string; // 保存本组件使用的数据或配置。
} // 结束当前结构或调用。

export interface LiveChatMessage extends DanmakuItem { // 声明跨页面复用的数据结构。
  userName: string; // 保存本组件使用的数据或配置。
} // 结束当前结构或调用。

// 全区排行榜与展开分组共用的条目。
export interface RankItem { // 定义统一数据模型。
  id: string; // 视频路由使用的稳定编号。
  title: string; // 视频标题。
  upName: string; // UP 主昵称。
  playCount: string; // 已格式化的播放量。
  danmakuCount: string; // 已格式化的弹幕数。
  duration: string; // 封面右下角的时长。
  coverIndex: number; // 对应本地渐变配色。
  rank: number; // 榜单名次，分组内补充视频填 0。
} // 结束当前结构或调用。

// 动画频道的轮播条目。
export interface AnimationBanner { // 定义统一数据模型。
  id: string; // 稳定标识。
  title: string; // 作品名称。
  subTitle: string; // 副标题。
  episode: string; // 集数说明。
  gradientIndex: number; // 渐变配色编号。
} // 结束当前结构或调用。

// 动画频道的榜单卡片。
export interface AnimationRank { // 定义统一数据模型。
  id: string; // 稳定标识。
  title: string; // 作品名称。
  subTitle: string; // 推荐文案。
  updateText: string; // 更新进度。
  rank: number; // 当前名次。
} // 结束当前结构或调用。

// 关注页的常访问用户。
export interface AttentionUser { // 定义统一数据模型。
  id: string; // 用户编号。
  name: string; // 用户昵称。
  isLiving: boolean; // 当前是否直播。
  colorIndex: number; // 头像渐变配色编号。
} // 结束当前结构或调用。

// 我的页的网格入口。
export interface MineEntry { // 定义统一数据模型。
  icon: string; // 图标字符。
  title: string; // 入口名称。
  color: string; // 图标颜色。
} // 结束当前结构或调用。

export interface InspirationItem { // 定义统一数据模型。
  id: string; // 灵感编号。
  title: string; // 灵感标题。
  gradientIndex: number; // 渐变配色。
} // 结束当前结构或调用。

export interface AudioEntry { // 定义统一数据模型。
  id: string; // 入口编号。
  name: string; // 主标题。
  subTitle: string; // 入口说明。
  badgeText: string; // 封面角标。
  gradientIndex: number; // 渐变配色编号。
} // 结束当前结构或调用。

export interface VideoDetail { // 定义统一数据模型。
  title: string; // 详情标题。
  upName: string; // UP 主名称。
  fansText: string; // 粉丝文案。
  playText: string; // 播放量文案。
  danmakuCount: string; // 弹幕量文案。
  publishTime: string; // 发布时间。
  onlineText: string; // 在线人数。
  desc: string; // 简介正文。
  likeCount: number; // 视频点赞数。
  coinCount: number; // 投币数。
  favoriteCount: number; // 收藏数。
  tags: string[]; // 视频标签。
} // 结束当前结构或调用。

export interface RelatedVideo { // 定义统一数据模型。
  id: string; // 视频编号。
  title: string; // 视频标题。
  upName: string; // UP 主。
  playText: string; // 播放量文案。
} // 结束当前结构或调用。
