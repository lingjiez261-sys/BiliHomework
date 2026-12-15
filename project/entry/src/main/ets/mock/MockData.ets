// 引入全局模型，确保各数组和对象有明确类型。
import { AnimationBanner, AnimationRank, AttentionItem, AttentionUser, AudioEntry, AudioItem, BannerItem, Category, CommentItem, CreatorStat, // 引入音频入口模型。
  DanmakuItem, DynamicItem, FavoriteFolder, HistoryItem, HotItem, LiveItem, LiveRoom, // 设置本段功能所需的值或样式。
  InspirationItem, ManuscriptItem, MineEntry, RankItem, RelatedVideo, VideoDetail, VideoItem, WeeklyItem, CommentRow } from '../model/Models'; // 引入视频与评论模型。

// 保存 20 个固定标题，编号取决于此固定顺序。
const titles: string[] = [ // 创建有明确类型的局部数据。
  '珠海之光！排队订购规矩超多！', // 第 1 条。
  'Codex手机号验证 10月8日最新教程', // 第 2 条。
  '盘点王者野怪谁最好吃', // 第 3 条。
  '7秒半的视频做1年？', // 第 4 条。
  '蓝色星球 第三季：夜里的珊瑚礁会发光吗', // 第 5 条。
  '地牢酒馆开张啦', // 第 6 条。
  'Minecraft 极速版：出生点只有一棵树', // 第 7 条。
  '宿舍厨神大赛：用电饭锅做一桌菜', // 第 8 条。
  '爱情公寓 AI 续写婚礼：如果大家都回来了', // 第 9 条。
  '去了趟纽约：坐地铁去听一场街头音乐会', // 第 10 条。
  '旧键盘交响曲', // 第 11 条。
  '上海天亮前：跟着第一班轮渡去上学', // 第 12 条。
  '花三天做了一个能翻页的纸模型', // 第 13 条。
  '游戏里的雨为什么听起来这么真实', // 第 14 条。
  '十元双人晚餐', // 第 15 条。
  '从零开始画一张像素风夜市', // 第 16 条。
  '一镜到底拍完校园里的四个季节', // 第 17 条。
  '废旧相机修复：终于看见十年前的照片', // 第 18 条。
  '给 Minecraft 的村民修一座火车站', // 第 19 条。
  '期末周实录：我的第一个鸿蒙 App 跑起来了' // 第 20 条。
]; // 完成当前数据处理或界面配置。

// 保存循环使用的作者名。
const authors: string[] = ['逐帧研究所', '小祁的放映室', '阿栗同学', '像素茶馆', '沿途记录员']; // 创建有明确类型的局部数据。

// 保存一组互相搭配的封面起点颜色。
const starts: string[] = ['#524886', '#245970', '#84485D', '#355849', '#81583B']; // 创建有明确类型的局部数据。

// 保存对应的封面终点颜色。
const ends: string[] = ['#272541', '#162E48', '#412A43', '#172E32', '#402D38']; // 创建有明确类型的局部数据。

// 保存预先排好的时长。
const durations: string[] = ['04:58', '08:45', '16:20', '06:32', '21:10']; // 创建有明确类型的局部数据。

// 构造 20 条有稳定编号的视频数据。
const playCounts: string[] = ['1.6万', '42万', '108.4万', '16.8万', '8.2万', '5.4万', '32万', '7.9万', '21万', '9.6万', // 创建有明确类型的局部数据。
  '13万', '3.5万', '19.6万', '4.8万', '6.2万', '38万', '2.3万', '11万', '15.2万', '4.1万']; // 配置一条本地模拟数据。

function makeVideos(names: string[], offset: number): VideoItem[] { // 开始对应的布局或逻辑块。
  const result: VideoItem[] = []; // 创建有明确元素类型的结果数组。
  for (let i: number = 0; i < names.length; i++) { // 按标题顺序逐项生成。
    const slot: number = (offset + i) % authors.length; // 找到当前作者、配色和时长。
    const item: VideoItem = { // 显式对应 VideoItem 接口。
      id: 'video-' + (offset + i + 1).toString(), // 生成稳定的视频编号。
      title: names[i], // 读取视频标题。
      upName: authors[slot], // 读取作者名。
      playCount: playCounts[(offset + i) % playCounts.length], // 保存本组件使用的数据或配置。
      danmakuCount: (1320 - i * 51).toString(), // 保存本组件使用的数据或配置。
      isVertical: i % 5 === 2, // 保存本组件使用的数据或配置。
      coverIndex: slot, // 保存本组件使用的数据或配置。
      duration: durations[slot], // 设置时长文字。
      coverStart: starts[slot], // 设置渐变起点。
      coverEnd: ends[slot], // 设置渐变终点。
      coverLabel: names[i].split('：')[0], // 使用标题首段作为封面文字。
      isLiked: false, // 初始未点赞。
      dateText: '2026-11-' + (28 - i).toString() // 设置固定发布日期。
    }; // 设置本段功能所需的值或样式。
    result.push(item); // 将视频加入结果数组。
  } // 结束当前结构或调用。
  return result; // 交给页面复用。
} // 结束当前结构或调用。

// 导出基础视频集合。
export const VIDEOS: VideoItem[] = makeVideos(titles, 0); // 设置本段功能所需的值或样式。

function liveCard(id: string, title: string, name: string, viewers: number, gradient: number): LiveItem { // 开始对应的布局或逻辑块。
  const item: LiveItem = { // 创建有明确类型的局部数据。
    id: id, title: title, upName: name, anchorName: name, viewerCount: viewers, // 保存本组件使用的数据或配置。
    gradientIndex: gradient, startColor: starts[gradient], endColor: ends[gradient], // 保存本组件使用的数据或配置。
    avatarText: name.substring(0, 1), isLive: true, tag: 'SS主播' // 保存本组件使用的数据或配置。
  }; // 设置本段功能所需的值或样式。
  return item; // 返回计算结果。
} // 结束当前结构或调用。


// 第 4 段的热门榜标题，复用 VideoItem 模型以保持详情跳转兼容。
const hotTitles: string[] = [ // 保存本次计算或查询的结果。
  '主宇宙灭霸在mj宇宙开启了新生活', '地牢酒馆-36《夯克的新房间与酒桌游戏》', // 完成当前数据处理或界面配置。
  '卫戍协议第三期上半改动前总结be like：', '蓝色星球 第三季：第5集 幽暗深海', // 完成当前数据处理或界面配置。
  '厨神大赛：宿舍里的终极对决', '凡人修仙传：慕兰之战名场面', // 完成当前数据处理或界面配置。
  '从零开始做一款像素风游戏', '七秒半的视频做一年？制作幕后', // 完成当前数据处理或界面配置。
  '珠海之光排队订购全过程', '罗小黑战记新篇逐帧解析', // 完成当前数据处理或界面配置。
  '盘点王者野怪谁最好吃', 'Minecraft 极速版生存挑战', // 完成当前数据处理或界面配置。
  '去纽约坐地铁听街头音乐', '旧键盘做成电子乐器', // 完成当前数据处理或界面配置。
  '这个转场我练了三百遍', '一张纸折出完整小镇', // 完成当前数据处理或界面配置。
  '深海里的微弱光芒', '期末周如何完成鸿蒙 App', // 完成当前数据处理或界面配置。
  '绝区零新版本配队分享', '夏日轮渡的一天' // 完成当前数据处理或界面配置。
]; // 保存二十条稳定的热门标题。

const hotPlays: string[] = ['42万', '108.4万', '25万', '29.3万', '17万', '83万', '12.6万', // 保存本次计算或查询的结果。
  '44万', '36万', '15.8万', '21万', '59.2万', '8.7万', '31万', '6.3万', '11万', // 完成当前数据处理或界面配置。
  '74万', '5.6万', '46万', '19万']; // 保存对应播放量。

const hotDurations: string[] = ['7:36', '4:28', '2:28', '57:42']; // 循环使用截图风格时长。

function makeHotVideos(): VideoItem[] { // 为热门榜构建独立的二十条视频。
  const result: VideoItem[] = []; // 使用明确的视频模型数组。
  for (let i: number = 0; i < hotTitles.length; i++) { // 逐个创建热门条目。
    const source: VideoItem = VIDEOS[i]; // 复用已有的封面配色和作者。
    const item: VideoItem = { // 保存本次计算或查询的结果。
      id: 'hot-' + (i + 1).toString(), // 为详情路由生成稳定编号。
      title: hotTitles[i], // 填入热门榜标题。
      upName: source.upName, // 沿用已有的 UP 主。
      playCount: hotPlays[i], // 使用本榜单的播放量。
      danmakuCount: source.danmakuCount, // 沿用弹幕数。
      duration: hotDurations[i % hotDurations.length], // 设置榜单时长。
      isVertical: false, // 榜单封面使用横屏比例。
      coverIndex: source.coverIndex, // 保留封面编号。
      coverStart: source.coverStart, // 保留渐变起色。
      coverEnd: source.coverEnd, // 保留渐变终色。
      coverLabel: hotTitles[i], // 封面中央显示标题。
      isLiked: false, // 初始未点赞。
      dateText: '昨天 04:32' // 与榜单辅助文案对应。
    }; // 结束当前结构或调用。
    result.push(item); // 将该条加入热门榜。
  } // 结束当前结构或调用。
  return result; // 返回二十条独立数据。
} // 结束当前结构或调用。

export class MockData { // 集中提供本地模拟数据。
  static readonly videoDetail: VideoDetail = { // 声明组件使用的字段或方法。
    title: 'Codex手机号验证 codex手机验证 10月8日最新…', // 设置 title 字段的值。
    upName: 'chatgptplus如何购买', fansText: '1624粉丝 9视频', // 设置 upName 字段的值。
    playText: '6万播放', danmakuCount: '0弹幕', // 设置 playText 字段的值。
    publishTime: '2026年10月8日 18:28', onlineText: '2人正在看', // 设置 publishTime 字段的值。
    desc: '本期视频讲清楚 Codex 手机号验证的两种方式，附带常见报错解决思路…', // 设置 desc 字段的值。
    likeCount: 356, coinCount: 58, favoriteCount: 1284, // 设置 likeCount 字段的值。
    tags: ['#Codex', '#AI工具', '#保姆级教程'] // 设置 tags 字段的值。
  }; // 结束当前结构或调用。
  static readonly relatedList: RelatedVideo[] = [ // 声明组件使用的字段或方法。
    { id: 'related-1', title: '最新版Codex手机号验证 + 预防二次验证教程', upName: '羽毛羽AI', playText: '1.8万' }, // 完成当前数据处理或界面配置。
    { id: 'related-2', title: '绝对是B站讲的最细的Codex保姆级教程', upName: '看来还得练', playText: '16万' }, // 完成当前数据处理或界面配置。
    { id: 'related-3', title: '把研究全流程装进云服务器的 Agent｜ClawsGO Science 发布', upName: 'Nitres', playText: '2.1万' } // 完成当前数据处理或界面配置。
  ]; // 完成当前数据处理或界面配置。
  static readonly commentList: CommentRow[] = [ // 声明组件使用的字段或方法。
    { id: 0, videoId: 'video-1', userName: '热心网友', content: '这教程真的帮我解决了验证问题！', createTime: 1764300000000, likeCount: 1606, isLiked: 0, parentId: '', replyCount: 19 }, // 完成当前数据处理或界面配置。
    { id: 0, videoId: 'video-1', userName: 'chatgptplus如何购买', content: '置顶：常见问题都整理在简介里。', createTime: 1764290000000, likeCount: 732, isLiked: 0, parentId: '', replyCount: 3 }, // 完成当前数据处理或界面配置。
    { id: 0, videoId: 'video-1', userName: '小桃', content: '按照步骤一次就成功了。', createTime: 1764280000000, likeCount: 289, isLiked: 0, parentId: '' }, // 完成当前数据处理或界面配置。
    { id: 0, videoId: 'video-1', userName: '晚风', content: '补充一张报错截图，大家可以对照。', createTime: 1764270000000, likeCount: 146, isLiked: 0, parentId: '' }, // 完成当前数据处理或界面配置。
    { id: 0, videoId: 'video-1', userName: '栗子', content: '收藏备用，感谢分享。', createTime: 1764260000000, likeCount: 92, isLiked: 0, parentId: '' }, // 完成当前数据处理或界面配置。
    { id: 0, videoId: 'video-1', userName: '码农同学', content: '第二种方法也有效。', createTime: 1764250000000, likeCount: 55, isLiked: 0, parentId: '' }, // 完成当前数据处理或界面配置。
    { id: 0, videoId: 'video-1', userName: '阿橙', content: '讲解很清楚。', createTime: 1764240000000, likeCount: 21, isLiked: 0, parentId: '' }, // 完成当前数据处理或界面配置。
    { id: 0, videoId: 'video-1', userName: '小鱼', content: '成功了来还愿！', createTime: 1764230000000, likeCount: 18, isLiked: 0, parentId: '' } // 完成当前数据处理或界面配置。
  ]; // 完成当前数据处理或界面配置。
  static readonly commentReplyList: CommentRow[] = [ // 声明组件使用的字段或方法。
    { id: 0, videoId: 'video-1', userName: '回复者甲', content: '同样的问题也解决了。', createTime: 1764300000100, likeCount: 21, isLiked: 0, parentId: '0' }, // 完成当前数据处理或界面配置。
    { id: 0, videoId: 'video-1', userName: '回复者乙', content: '谢谢分享！', createTime: 1764300000200, likeCount: 12, isLiked: 0, parentId: '0' }, // 完成当前数据处理或界面配置。
    { id: 0, videoId: 'video-1', userName: '回复者丙', content: '已收藏。', createTime: 1764300000300, likeCount: 5, isLiked: 0, parentId: '0' } // 完成当前数据处理或界面配置。
  ]; // 完成当前数据处理或界面配置。
  static readonly audioTitle: string = '【vito解压馆】听了会上瘾的水声助眠，高爽耳膜刺激，专治免疫人士！'; // 声明组件使用的字段或方法。
  static readonly audioAuthor: string = '账号已注销'; // 声明组件使用的字段或方法。
  static readonly audioEntries: AudioEntry[] = [ // 声明组件使用的字段或方法。
    { id: 'audio-1', name: '青花瓷', subTitle: '⟲ 最近听过', badgeText: '4K', gradientIndex: 0 }, // 完成当前数据处理或界面配置。
    { id: 'audio-2', name: '离散数学', subTitle: '数学 我的收藏', badgeText: '', gradientIndex: 1 }, // 完成当前数据处理或界面配置。
    { id: 'audio-3', name: '素性自挂东南枝', subTitle: '最近常听', badgeText: '', gradientIndex: 2 } // 完成当前数据处理或界面配置。
  ]; // 完成当前数据处理或界面配置。
  static readonly creatorStats: CreatorStat[] = [ // 声明组件使用的字段或方法。
    { name: '粉丝量', value: '14', fans: 14, plays: 567, works: 3 }, // 完成当前数据处理或界面配置。
    { name: '播放量', value: '567', fans: 14, plays: 567, works: 3 }, // 完成当前数据处理或界面配置。
    { name: '稿件数', value: '3', fans: 14, plays: 567, works: 3 } // 完成当前数据处理或界面配置。
  ]; // 完成当前数据处理或界面配置。
  static readonly manuscripts: ManuscriptItem[] = [ // 声明组件使用的字段或方法。
    { id: 'manuscript-1', title: '广大同志们帮帮忙吧', playCount: 4, danmakuCount: 0, // 完成当前数据处理或界面配置。
      likeCount: 0, coverIndex: 0, startColor: '#524886', endColor: '#272541' }, // 设置 likeCount 字段的值。
    { id: 'manuscript-2', title: '我的第一个鸿蒙 App', playCount: 1, danmakuCount: 0, // 完成当前数据处理或界面配置。
      likeCount: 0, coverIndex: 1, startColor: '#245970', endColor: '#162E48' }, // 设置 likeCount 字段的值。
    { id: 'manuscript-3', title: '校园生活片段', playCount: 0, danmakuCount: 0, // 完成当前数据处理或界面配置。
      likeCount: 0, coverIndex: 2, startColor: '#84485D', endColor: '#412A43' } // 设置 likeCount 字段的值。
  ]; // 完成当前数据处理或界面配置。
  static readonly inspirations: InspirationItem[] = [ // 声明组件使用的字段或方法。
    { id: 'inspiration-1', title: '整点电子榨菜', gradientIndex: 0 }, // 完成当前数据处理或界面配置。
    { id: 'inspiration-2', title: 'B站 UP 主图鉴', gradientIndex: 1 }, // 完成当前数据处理或界面配置。
    { id: 'inspiration-3', title: '校园生活碎片', gradientIndex: 2 } // 完成当前数据处理或界面配置。
  ]; // 完成当前数据处理或界面配置。
  static readonly favoriteFolders: FavoriteFolder[] = [ // 声明组件使用的字段或方法。
    { id: 'folder-default', name: '默认收藏夹', count: 1515, countText: '1515个内容', // 完成当前数据处理或界面配置。
      covers: [ // 设置 covers 字段的值。
        { label: '地牢酒馆-08集', title: '地牢酒馆-08集《史莱姆与角…》', gradientIndex: 0, startColor: '#524886', endColor: '#272541' }, // 完成当前数据处理或界面配置。
        { label: '地牢酒馆-06集', title: '地牢酒馆-06集《精灵森林与…》', gradientIndex: 1, startColor: '#245970', endColor: '#162E48' }, // 完成当前数据处理或界面配置。
        { label: '假面骑士', title: '可以在B站上玩 假面骑士终骑…', gradientIndex: 2, startColor: '#84485D', endColor: '#412A43' } // 完成当前数据处理或界面配置。
      ] }, // 完成当前数据处理或界面配置。
    { id: 'folder-math', name: '数学', count: 2, countText: '2个内容', // 完成当前数据处理或界面配置。
      covers: [ // 设置 covers 字段的值。
        { label: '数字电子技术', title: '《数字电子技术/数字逻辑电路…》', gradientIndex: 1, startColor: '#245970', endColor: '#162E48' }, // 完成当前数据处理或界面配置。
        { label: '离散数学', title: '离散数学', gradientIndex: 2, startColor: '#84485D', endColor: '#412A43' }, // 完成当前数据处理或界面配置。
        { label: '', title: '', gradientIndex: 0, startColor: '#2A2A2A', endColor: '#2A2A2A' } // 完成当前数据处理或界面配置。
      ] }, // 完成当前数据处理或界面配置。
    { id: 'folder-music', name: '音乐', count: 1, countText: '1个内容', // 完成当前数据处理或界面配置。
      covers: [ // 设置 covers 字段的值。
        { label: '平行世界', title: '一不小心就写出 平行世界9.9分…', gradientIndex: 2, startColor: '#84485D', endColor: '#412A43' }, // 完成当前数据处理或界面配置。
        { label: '', title: '', gradientIndex: 0, startColor: '#2A2A2A', endColor: '#2A2A2A' }, // 完成当前数据处理或界面配置。
        { label: '', title: '', gradientIndex: 0, startColor: '#2A2A2A', endColor: '#2A2A2A' } // 完成当前数据处理或界面配置。
      ] } // 完成当前数据处理或界面配置。
  ]; // 收藏夹卡片与首次数据库种子共用数据。
  static readonly historyList: HistoryItem[] = [ // 声明组件使用的字段或方法。
    { id: 0, videoId: 'history-1', title: 'Codex保姆级安装教程，以及各种常见问题解决方案！', // 完成当前数据处理或界面配置。
      upName: '柚子站长', progressText: '00:30/08:41', timeText: '2026年12月1日 12:03', // 设置 upName 字段的值。
      watchedAt: '2026年12月1日 12:03', isFinished: false, coverIndex: 0, // 设置 watchedAt 字段的值。
      coverStart: '#524886', coverEnd: '#272541', coverLabel: 'Codex安装教程' }, // 设置 coverStart 字段的值。
    { id: 0, videoId: 'history-2', title: '当老板向我展示他的营销思维', // 完成当前数据处理或界面配置。
      upName: '周小瑜SAMA', progressText: '已看完', timeText: '2026年12月1日 12:03', // 设置 upName 字段的值。
      watchedAt: '2026年12月1日 12:03', isFinished: true, coverIndex: 1, // 设置 watchedAt 字段的值。
      coverStart: '#245970', coverEnd: '#162E48', coverLabel: '营销思维' }, // 设置 coverStart 字段的值。
    { id: 0, videoId: 'history-3', title: '我chovy超威恋爱条件', // 完成当前数据处理或界面配置。
      upName: '啊饿呀', progressText: '00:05/00:13', timeText: '2026年12月1日 12:02', // 设置 upName 字段的值。
      watchedAt: '2026年12月1日 12:02', isFinished: false, coverIndex: 2, // 设置 watchedAt 字段的值。
      coverStart: '#84485D', coverEnd: '#412A43', coverLabel: '超威恋爱条件' } // 设置 coverStart 字段的值。
  ]; // 首次启动写入数据库的三条历史种子。
  static readonly mineQuickEntries: MineEntry[] = [ // 声明组件使用的字段或方法。
    { icon: '⬇', title: '离线缓存', color: '#FFB800' }, // 完成当前数据处理或界面配置。
    { icon: '◷', title: '历史记录', color: '#FB7299' }, // 完成当前数据处理或界面配置。
    { icon: '★', title: '我的收藏', color: '#FFB800' }, // 完成当前数据处理或界面配置。
    { icon: '▶', title: '稍后再看', color: '#26C6DA' } // 完成当前数据处理或界面配置。
  ]; // 完成当前数据处理或界面配置。
  static readonly mineCreatorEntries: MineEntry[] = [ // 声明组件使用的字段或方法。
    { icon: '✦', title: '创作中心', color: '#FB7299' }, // 完成当前数据处理或界面配置。
    { icon: '▤', title: '稿件管理', color: '#FFB800' }, // 完成当前数据处理或界面配置。
    { icon: '▥', title: '数据中心', color: '#26C6DA' } // 完成当前数据处理或界面配置。
  ]; // 完成当前数据处理或界面配置。
  static readonly mineServiceEntries: MineEntry[] = [ // 声明组件使用的字段或方法。
    { icon: '▣', title: '在用小程序', color: '#FB7299' }, // 完成当前数据处理或界面配置。
    { icon: '▤', title: '我的课程', color: '#FFB800' }, // 完成当前数据处理或界面配置。
    { icon: '◉', title: '免流量服务', color: '#26C6DA' } // 完成当前数据处理或界面配置。
  ]; // 完成当前数据处理或界面配置。
  static readonly attentionUsers: AttentionUser[] = [ // 声明组件使用的字段或方法。
    { id: 'attention-1', name: '素性自挂东南枝', isLiving: false, colorIndex: 0 }, // 完成当前数据处理或界面配置。
    { id: 'attention-2', name: 'MZ夏希', isLiving: false, colorIndex: 1 }, // 完成当前数据处理或界面配置。
    { id: 'attention-3', name: '盗月社研究所', isLiving: true, colorIndex: 2 } // 完成当前数据处理或界面配置。
  ]; // 常访问的三位用户。
  static readonly dynamicList: DynamicItem[] = [ // 声明组件使用的字段或方法。
    { id: 'dynamic-1', userName: '东方日出哇', upName: '东方日出哇', // 完成当前数据处理或界面配置。
      timeText: '2分钟前', actionText: '投稿了视频', title: '盘点王者野怪谁最好吃', // 设置 timeText 字段的值。
      duration: '04:26', playText: '581播放', commentCount: 16, likeCount: 76, // 设置 duration 字段的值。
      coverIndex: 0, coverStart: '#9C5B73', coverEnd: '#423352', // 设置 coverIndex 字段的值。
      coverLabel: '王者荣耀里的野怪谁最好吃' }, // 设置 coverLabel 字段的值。
    { id: 'dynamic-2', userName: 'MZ夏希', upName: 'MZ夏希', // 完成当前数据处理或界面配置。
      timeText: '5分钟前', actionText: '投稿了视频', title: '我的世界生存第12期', // 设置 timeText 字段的值。
      duration: '12:08', playText: '1.2万播放', commentCount: 31, likeCount: 205, // 设置 duration 字段的值。
      coverIndex: 1, coverStart: '#3A7884', coverEnd: '#224252', // 设置 coverIndex 字段的值。
      coverLabel: '我的世界生存' }, // 设置 coverLabel 字段的值。
    { id: 'dynamic-3', userName: '盗月社研究所', upName: '盗月社研究所', // 完成当前数据处理或界面配置。
      timeText: '1小时前', actionText: '发布了动态', title: '深夜食堂探店', // 设置 timeText 字段的值。
      duration: '08:15', playText: '3.4万播放', commentCount: 48, likeCount: 567, // 设置 duration 字段的值。
      coverIndex: 2, coverStart: '#9D6948', coverEnd: '#4D383F', // 设置 coverIndex 字段的值。
      coverLabel: '深夜食堂探店' } // 设置 coverLabel 字段的值。
  ]; // 关注页的三条动态。
  static readonly animationBanners: AnimationBanner[] = [ // 声明组件使用的字段或方法。
    { id: 'animation-banner-1', title: '凡人修仙传', subTitle: '慕兰之战', episode: '第202集 慕兰之战26', gradientIndex: 0 }, // 完成当前数据处理或界面配置。
    { id: 'animation-banner-2', title: '牧神记', subTitle: '第111话', episode: '放牛少年，放牧天地', gradientIndex: 1 }, // 完成当前数据处理或界面配置。
    { id: 'animation-banner-3', title: '罗小黑战记', subTitle: '有生之年', episode: '全新篇章', gradientIndex: 2 } // 完成当前数据处理或界面配置。
  ]; // 三张国风轮播卡。
  static readonly animationRanks: AnimationRank[] = [ // 声明组件使用的字段或方法。
    { id: 'animation-rank-1', title: '凡人修仙传', subTitle: '韩立奔赴慕兰之战', updateText: '更新至202话', rank: 1 }, // 完成当前数据处理或界面配置。
    { id: 'animation-rank-2', title: '牧神记', subTitle: '放牛少年，放牧…', updateText: '更新至111话', rank: 2 }, // 完成当前数据处理或界面配置。
    { id: 'animation-rank-3', title: '罗小黑战记', subTitle: '有生之年', updateText: '更新至45话', rank: 3 } // 完成当前数据处理或界面配置。
  ]; // 三张动画榜单卡。
  static readonly weeklyHeader: string = '第401期 花瓣飘来的方向'; // 每周必看期数与主题。
  static readonly weeklyList: WeeklyItem[] = [ // 第 401 期的三条视频。
    { // 完成当前数据处理或界面配置。
      id: 'weekly-1', // 第一条视频的路由编号。
      title: '当我用AI续写爱情公寓4关谷悠悠婚礼【AI全民制作…】', // 截图中的标题。
      upName: 'Nero_闪灵', // 视频 UP 主。
      viewCount: 13715000, // 1371.5 万观看。
      dateText: '11月20日', // 入选日期。
      duration: '13:21', // 封面时长。
      quote: '拒绝意难平，CP通通HE', // 编辑引语。
      coverIndex: 0, // 第一组渐变色。
      coverStart: '#C65D8C', coverEnd: '#673866', // 封面起止颜色。
      coverLabel: '爱情公寓 AI 续写' // 封面精简标题。
    }, // 结束当前结构或调用。
    { // 完成当前数据处理或界面配置。
      id: 'weekly-2', // 第二条视频的路由编号。
      title: '去了一趟纽约。', // 截图中的标题。
      upName: '影视飓风', // 视频 UP 主。
      viewCount: 5085000, // 508.5 万观看。
      dateText: '11月25日', // 入选日期。
      duration: '08:41', // 封面时长。
      quote: '守得云开见明月', // 编辑引语。
      coverIndex: 1, // 第二组渐变色。
      coverStart: '#447B9B', coverEnd: '#283F6B', // 封面起止颜色。
      coverLabel: '纽约' // 封面精简标题。
    }, // 结束当前结构或调用。
    { // 完成当前数据处理或界面配置。
      id: 'weekly-3', // 第三条视频的路由编号。
      title: '"别人过得好 你就要扣自己的分吗" 30岁人生家长会', // 截图中的标题。
      upName: '毕检索', // 视频 UP 主。
      viewCount: 6023000, // 602.3 万观看。
      dateText: '11月23日', // 入选日期。
      duration: '20:35', // 封面时长。
      quote: '坦坦荡荡见自己', // 编辑引语。
      coverIndex: 2, // 第三组渐变色。
      coverStart: '#C88C5E', coverEnd: '#74547F', // 封面起止颜色。
      coverLabel: '人生家长会' // 封面精简标题。
    } // 结束当前结构或调用。
  ]; // 完成当前数据处理或界面配置。
  static readonly rankList: RankItem[] = [ // 全区榜单的前三条。
    { // 完成当前数据处理或界面配置。
      id: 'rank-1', title: '《绝区零》挽昼EP | Triple Threat', upName: '绝区零', // 设置 id 字段的值。
      playCount: '216.8万', danmakuCount: '5170', duration: '13:21', coverIndex: 0, rank: 1 // 设置 playCount 字段的值。
    }, // 第一名及其统计。
    { // 完成当前数据处理或界面配置。
      id: 'rank-2', title: '有些缘分命中注定', upName: '我爱吃派大星', // 设置 id 字段的值。
      playCount: '490.2万', danmakuCount: '601', duration: '03:32', coverIndex: 1, rank: 2 // 设置 playCount 字段的值。
    }, // 第二名及其统计。
    { // 完成当前数据处理或界面配置。
      id: 'rank-3', title: '7秒半的视频做1年？陶阿狗君的幕后有多离谱？', upName: '影视飓风', // 设置 id 字段的值。
      playCount: '459.6万', danmakuCount: '7261', duration: '20:35', coverIndex: 2, rank: 3 // 设置 playCount 字段的值。
    } // 第三名及其统计。
  ]; // 完成当前数据处理或界面配置。
  static readonly upExtraList: RankItem[] = [ // 第一名 UP 主的三条补充视频。
    { // 完成当前数据处理或界面配置。
      id: 'rank-extra-1', title: '《绝区零》新角色演示', upName: '绝区零', // 设置 id 字段的值。
      playCount: '46万', danmakuCount: '732', duration: '02:18', coverIndex: 0, rank: 0 // 设置 playCount 字段的值。
    }, // 结束当前结构或调用。
    { // 完成当前数据处理或界面配置。
      id: 'rank-extra-2', title: '绝区零 2.0 前瞻', upName: '绝区零', // 设置 id 字段的值。
      playCount: '88万', danmakuCount: '1180', duration: '12:30', coverIndex: 1, rank: 0 // 设置 playCount 字段的值。
    }, // 结束当前结构或调用。
    { // 完成当前数据处理或界面配置。
      id: 'rank-extra-3', title: '绝区零 音乐幕后', upName: '绝区零', // 设置 id 字段的值。
      playCount: '22万', danmakuCount: '315', duration: '05:42', coverIndex: 2, rank: 0 // 设置 playCount 字段的值。
    } // 结束当前结构或调用。
  ]; // 完成当前数据处理或界面配置。
  static readonly hotList: VideoItem[] = makeHotVideos(); // 第 4 段热门榜单的二十条视频。
  static readonly liveList: LiveItem[] = [ // 保存本组件使用的数据或配置。
    liveCard('live-yordle', '约德尔金全员三星七费', '仙客Cc', 2727, 4), // 设置本段功能所需的值或样式。
    liveCard('live-dance', '舞蹈体力回，风里见', '绮夜星雨official', 322, 0), // 设置本段功能所需的值或样式。
    liveCard('live-study', '今天一起写出第一个鸿蒙应用', '尚硅谷', 1806, 1) // 设置本段功能所需的值或样式。
  ]; // 完成当前数据处理或界面配置。
  static readonly videoList: VideoItem[] = VIDEOS; // 保存本组件使用的数据或配置。
  static readonly moreVideos: VideoItem[] = makeVideos([ // 保存本组件使用的数据或配置。
    '珠海早茶点什么', '把夜里的校园画成一张地图', '一块豆腐的五种吃法', // 配置一条本地模拟数据。
    '从分镜到成片：七秒动画的幕后', '村民车站通车了', '在宿舍拍一部定格短片', // 配置一条本地模拟数据。
    '路边的声音能拼成一首歌吗？', '纸上小剧场', '今天的日落有几种颜色', // 配置一条本地模拟数据。
    '街角面包店的第一炉', '逐帧拆解这一段追逐戏', '旧相机里的夏天', // 配置一条本地模拟数据。
    '离散数学入门：集合、命题与逻辑推理', '大学离散数学全程精讲：图论与关系', // 提供搜索“离散数学”时可打开的视频。
    '离散数学期末复习：20 分钟梳理重点' // 保留稳定的本地视频编号。
  ], VIDEOS.length); // 结束当前结构或调用。
} // 结束当前结构或调用。

// 将视频映射为热门项，热门项与视频共享业务编号。
export const HOT_ITEMS: HotItem[] = VIDEOS.map((v: VideoItem, i: number): HotItem => { // 开始对应的布局或逻辑块。
  const hot: HotItem = { // 显式赋值，避免使用展开运算符。
    rank: i + 1, // 排名从 1 开始。
    id: v.id, // 保留视频编号。
    title: v.title, // 保留标题。
    upName: v.upName, // 保留作者。
    playCount: v.playCount, // 保留播放量。
    danmakuCount: v.danmakuCount, // 保留弹幕数。
    isVertical: v.isVertical, // 保存本组件使用的数据或配置。
    coverIndex: v.coverIndex, // 保存本组件使用的数据或配置。
    duration: v.duration, // 保留时长。
    coverStart: v.coverStart, // 保留起点颜色。
    coverEnd: v.coverEnd, // 保留终点颜色。
    coverLabel: v.coverLabel, // 保留封面文字。
    isLiked: v.isLiked, // 保留初始点赞状态。
    dateText: v.dateText // 保留日期。
  }; // 设置本段功能所需的值或样式。
  return hot; // 返回对应热门项。
}); // 设置本段功能所需的值或样式。

// 保存十二个本地直播间标题。
const roomTitles: string[] = [ // 创建有明确类型的局部数据。
  '深夜速写室', '空洞探索日记', '周末开麦唱歌', '方块建筑工地', // 房间 1～4。
  '手作模型上色', '一起听老唱片', '厨房试菜现场', '动画分镜练习', // 房间 5～8。
  '城市夜景散步', '像素画自习室', '纸上旅行手账', '修相机的一天' // 房间 9～12。
]; // 完成当前数据处理或界面配置。

// 从固定标题生成十二个结构完整的直播间。
export const LIVE_ROOMS: LiveRoom[] = roomTitles.map((title: string, i: number): LiveRoom => { // 开始对应的布局或逻辑块。
  const slot: number = i % authors.length; // 选择作者和配色。
  const room: LiveRoom = { // 显式对应直播间接口。
    id: 'room-' + (i + 1).toString(), // 生成房间编号。
    title: title, // 设置房间标题。
    anchorName: authors[slot], // 设置主播名。
    viewerCount: 680 + i * 315, // 设置观看人数。
    startColor: starts[slot], // 设置渐变起点。
    endColor: ends[slot], // 设置渐变终点。
    avatarText: authors[slot].substring(0, 1), // 取昵称首字作辅助文字。
    isLive: i !== 11 // 最后一个房间用于演示休息状态。
  }; // 设置本段功能所需的值或样式。
  return room; // 返回直播间数据。
}); // 设置本段功能所需的值或样式。

// 定义四条本地轮播图数据。
export const BANNERS: BannerItem[] = [ // 设置本段功能所需的值或样式。
  { title: 'BLS 年度盛典', subtitle: '本周动画片单', startColor: starts[0], endColor: ends[0] }, // 动画。
  { title: '凡人修仙传 · 慕兰之战', subtitle: '一起发现新玩法', startColor: starts[1], endColor: ends[1] }, // 游戏。
  { title: '新番速递', subtitle: '跟着镜头去旅行', startColor: starts[2], endColor: ends[2] }, // 生活。
  { title: '新春拜年纪', subtitle: '潜入珊瑚的夜晚', startColor: starts[3], endColor: ends[3] } // 自然。
]; // 完成当前数据处理或界面配置。

// 保存十条初始弹幕正文。
const messages: string[] = ['来了来了', '这个转场好丝滑', '前方高能', '细节拉满', '好喜欢这个镜头', // 创建有明确类型的局部数据。
  '耳机党集合', '这一帧可以当壁纸', '学到了', '再看一遍', '片尾见']; // 固定离线内容。

// 为十条弹幕分配稳定编号和颜色。
export const DANMAKU: DanmakuItem[] = messages.map((message: string, i: number): DanmakuItem => { // 开始对应的布局或逻辑块。
  const item: DanmakuItem = { // 创建明确类型的弹幕对象。
    id: 'dm-' + (i + 1).toString(), // 生成唯一编号。
    text: message, // 设置弹幕正文。
    color: i % 2 === 0 ? '#FFFFFF' : '#FFB7CE' // 交替使用白色和浅粉色。
  }; // 设置本段功能所需的值或样式。
  return item; // 返回弹幕。
}); // 设置本段功能所需的值或样式。

// 留出后续各页需要的数据入口。
export const CATEGORIES: Category[] = []; // 分类栏。
export const COMMENTS: CommentItem[] = []; // 展示评论。
export const HISTORY_ITEMS: HistoryItem[] = []; // 历史页展示项。
export const FAVORITE_FOLDERS: FavoriteFolder[] = []; // 收藏夹。
export const MANUSCRIPTS: ManuscriptItem[] = []; // 稿件。
export const AUDIOS: AudioItem[] = []; // 音频。
export const CREATOR_STATS: CreatorStat[] = []; // 创作统计。
export const WEEKLY_ITEMS: WeeklyItem[] = MockData.weeklyList; // 兼容第 0 段的每周必看数据入口。
export const ATTENTION_ITEMS: AttentionItem[] = []; // 关注用户。
export const DYNAMICS: DynamicItem[] = []; // 关注动态。
