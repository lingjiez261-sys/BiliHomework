// [T3] 引入 HarmonyOS 关系型数据库。
import { preferences, relationalStore } from '@kit.ArkData'; // 引入本文件使用的类型或组件。
// 引入 Stage 模型的上下文类型。
import { common } from '@kit.AbilityKit'; // 引入本文件使用的类型或组件。
// 引入四类记录的统一模型。
import { CommentRow, FavoriteRow, HistoryRow, SearchRow } from '../model/Models'; // 引入本文件使用的类型或组件。
import { MockData } from '../mock/MockData'; // 首次安装的历史记录种子。

// [T3] 对页面公开统一的异步数据库入口。
export class DatabaseHelper { // 定义功能类。
  static readonly DB_ENABLED: boolean = true; // 真机和模拟器使用 true，纯内存预览改为 false。
  private static store: relationalStore.RdbStore | undefined = undefined; // 保存已建好表的数据库。
  private static opening: Promise<void> | undefined = undefined; // 合并并发初始化请求。
  private static favorites: FavoriteRow[] = []; // 内存模式的收藏表。
  private static history: HistoryRow[] = []; // 内存模式的历史表。
  private static comments: CommentRow[] = []; // 内存模式的评论表。
  private static searches: SearchRow[] = []; // 内存模式的搜索表。
  private static sequence: number = 0; // 内存模式的单调递增记录编号。

  private static nextId(): number { // 定义 nextId 方法。
    DatabaseHelper.sequence += 1; // 即使删除了记录也不复用旧编号。
    return DatabaseHelper.sequence; // 返回本次编号。
  } // 结束当前结构或调用。

  static async init(context: common.UIAbilityContext): Promise<void> { // 定义 init 方法。
    if (!DatabaseHelper.DB_ENABLED || DatabaseHelper.store !== undefined) { // 检查内存模式和已就绪状态。
      return; // 这两种情况都无需打开数据库。
    } // 结束当前结构或调用。
    if (DatabaseHelper.opening === undefined) { // 首个调用负责启动建库。
      DatabaseHelper.opening = DatabaseHelper.open(context); // 保存正在执行的初始化任务。
    } // 结束当前结构或调用。
    try { // 执行可能失败的操作。
      await DatabaseHelper.opening; // 等待四张表全部就绪。
    } finally { // 结束当前结构或调用。
      DatabaseHelper.opening = undefined; // 释放任务引用，失败后也允许重新初始化。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  private static async open(context: common.UIAbilityContext): Promise<void> { // 定义 open 方法。
    const config: relationalStore.StoreConfig = { // 显式声明系统接口类型。
      name: 'bili.db', // 指定沙箱内的数据库文件名。
      securityLevel: relationalStore.SecurityLevel.S1 // 指定所要求的安全级别。
    }; // 结束当前结构或调用。
    const db: relationalStore.RdbStore = await relationalStore.getRdbStore(context, config); // 打开数据库。
    await db.executeSql('CREATE TABLE IF NOT EXISTS t_favorite (id INTEGER PRIMARY KEY AUTOINCREMENT, videoId TEXT, title TEXT, upName TEXT, addTime INTEGER)'); // 创建收藏表。
    try { // 执行可能失败的操作。
      await db.executeSql("ALTER TABLE t_favorite ADD COLUMN folderName TEXT DEFAULT '默认收藏夹'"); // 兼容第 0 段旧表。
    } catch (_error) { // 结束当前结构或调用。
      // 已升级的数据库已有此列，保留原值。
    } // 结束当前结构或调用。
    await db.executeSql('CREATE TABLE IF NOT EXISTS t_history (id INTEGER PRIMARY KEY AUTOINCREMENT, videoId TEXT, title TEXT, upName TEXT, progressSec INTEGER, watchTime INTEGER)'); // 创建历史表。
    await db.executeSql("CREATE TABLE IF NOT EXISTS t_comment (id INTEGER PRIMARY KEY AUTOINCREMENT, videoId TEXT, userName TEXT, content TEXT, createTime INTEGER, likeCount INTEGER, isLiked INTEGER, parentId TEXT DEFAULT '')"); // 创建评论和回复共用的表。
    await db.executeSql('CREATE TABLE IF NOT EXISTS t_search (id INTEGER PRIMARY KEY AUTOINCREMENT, keyword TEXT, searchTime INTEGER)'); // 创建搜索表。
    await db.executeSql('CREATE UNIQUE INDEX IF NOT EXISTS idx_favorite_video ON t_favorite(videoId)'); // 同一视频最多收藏一次。
    await db.executeSql('CREATE INDEX IF NOT EXISTS idx_comment_video ON t_comment(videoId, parentId, createTime, id)'); // 支持按视频分页。
    await db.executeSql('CREATE INDEX IF NOT EXISTS idx_comment_parent ON t_comment(parentId, createTime, id)'); // 支持按父评论分页。
    DatabaseHelper.store = db; // 全部成功后再对外提供连接。
    const seedStore: preferences.Preferences = await preferences.getPreferences(context, { name: 'bili_seed' }); // 记录种子是否写过。
    const seeded: preferences.ValueType = await seedStore.get('history', false); // 清空后也避免重新灌入。
    if (seeded !== true) { // 根据当前条件选择处理分支。
      const existing: HistoryRow[] = await DatabaseHelper.queryHistory(); // 检查已有历史。
      if (existing.length === 0) { // 根据当前条件选择处理分支。
        for (let i: number = 0; i < MockData.historyList.length; i++) { // 逐项处理数据。
          const item = MockData.historyList[i]; // 读取一条截图数据。
          const row: HistoryRow = { id: 0, videoId: item.videoId, title: item.title, // 保存本次计算或查询的结果。
            upName: item.upName, progressSec: i === 1 ? 999 : i === 0 ? 30 : 5, // 设置 upName 字段的值。
            watchTime: new Date(2026, 11, 1, 12, i === 2 ? 2 : 3).getTime() - i }; // 保持截图排序。
          await DatabaseHelper.insertHistory(row); // 写入关系型数据库。
        } // 结束当前结构或调用。
      } // 结束当前结构或调用。
      await seedStore.put('history', true); // 持久记录已灌入。
      await seedStore.flush(); // 保存种子标记。
    } // 结束当前结构或调用。
    const favoriteSeeded: preferences.ValueType = await seedStore.get('favorite', false); // 收藏夹种子标记。
    if (favoriteSeeded !== true) { // 根据当前条件选择处理分支。
      const current: FavoriteRow[] = await DatabaseHelper.queryFavorites(); // 检查已有收藏。
      if (current.length === 0) { // 根据当前条件选择处理分支。
        for (let i: number = 0; i < MockData.favoriteFolders.length; i++) { // 逐项处理数据。
          const folder = MockData.favoriteFolders[i]; // 遍历三个收藏夹。
          for (let j: number = 0; j < folder.covers.length; j++) { // 逐项处理数据。
            const cover = folder.covers[j]; // 读取种子封面。
            if (cover.title.length > 0) { // 根据当前条件选择处理分支。
              const row: FavoriteRow = { id: 0, videoId: 'seed-' + i.toString() + '-' + j.toString(), // 保存本次计算或查询的结果。
                title: cover.title, upName: '哔哩哔哩', addTime: Date.now() - i * 100 - j, // 设置 title 字段的值。
                folderName: folder.name }; // 设置 folderName 字段的值。
              await DatabaseHelper.insertFavorite(row); // 首次写入对应收藏夹。
            } // 结束当前结构或调用。
          } // 结束当前结构或调用。
        } // 结束当前结构或调用。
      } // 结束当前结构或调用。
      await seedStore.put('favorite', true); // 清空后不会再次灌入。
      await seedStore.flush(); // 落盘。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  private static db(): relationalStore.RdbStore { // 定义 db 方法。
    const db: relationalStore.RdbStore | undefined = DatabaseHelper.store; // 获取已初始化连接。
    if (db === undefined) { // 防止页面在初始化之前使用数据库。
      throw new Error('bili.db 尚未初始化'); // 将明确的错误交给调用方处理。
    } // 结束当前结构或调用。
    return db; // 返回类型已确定的连接。
  } // 结束当前结构或调用。

  private static text(rs: relationalStore.ResultSet, name: string): string { // 定义 text 方法。
    return rs.getString(rs.getColumnIndex(name)); // 按列名读取当前行的文本。
  } // 结束当前结构或调用。

  private static num(rs: relationalStore.ResultSet, name: string): number { // 定义 num 方法。
    return rs.getLong(rs.getColumnIndex(name)); // 按列名读取整数或毫秒时间戳。
  } // 结束当前结构或调用。

  private static byId(table: string, id: number): relationalStore.RdbPredicates { // 定义 byId 方法。
    const p: relationalStore.RdbPredicates = new relationalStore.RdbPredicates(table); // 指定数据表。
    p.equalTo('id', id); // 限定记录主键。
    return p; // 供更新和删除复用。
  } // 结束当前结构或调用。

  private static byVideo(table: string, id: string): relationalStore.RdbPredicates { // 定义 byVideo 方法。
    const p: relationalStore.RdbPredicates = new relationalStore.RdbPredicates(table); // 指定数据表。
    p.equalTo('videoId', id); // 限定视频编号。
    return p; // 返回查询或更新条件。
  } // 结束当前结构或调用。

  static async insertFavorite(item: FavoriteRow): Promise<number> { // 定义 insertFavorite 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理预览模式。
      const found: FavoriteRow | undefined = DatabaseHelper.favorites.find((r: FavoriteRow): boolean => r.videoId === item.videoId); // 查找旧收藏。
      if (found !== undefined) { // 收藏已经存在。
        return found.id; // 重复点击返回原记录编号。
      } // 结束当前结构或调用。
      const row: FavoriteRow = { id: DatabaseHelper.nextId(), videoId: item.videoId, title: item.title, upName: item.upName, addTime: item.addTime, folderName: item.folderName }; // 建立独立记录。
      DatabaseHelper.favorites.push(row); // 保存到内存。
      return row.id; // 返回新记录编号。
    } // 结束当前结构或调用。
    const db: relationalStore.RdbStore = DatabaseHelper.db(); // 获取连接。
    await db.executeSql('INSERT OR IGNORE INTO t_favorite(videoId,title,upName,addTime,folderName) VALUES (?,?,?,?,?)', // 等待异步操作完成。
      [item.videoId, item.title, item.upName, item.addTime, item.folderName ?? '默认收藏夹']); // 参数绑定并通过唯一索引避免重复收藏。
    const rs: relationalStore.ResultSet = await db.query(DatabaseHelper.byVideo('t_favorite', item.videoId), ['id']); // 获取实际收藏编号。
    try { // 执行可能失败的操作。
      if (!rs.goToFirstRow()) { // 检查记录是否仍然存在。
        throw new Error('收藏记录已不存在'); // 告知调用方本次记录已被移除。
      } // 结束当前结构或调用。
      return DatabaseHelper.num(rs, 'id'); // 返回新记录或已有记录的编号。
    } finally { // 结束当前结构或调用。
      rs.close(); // 释放结果集。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  static async queryFavorites(): Promise<FavoriteRow[]> { // 定义 queryFavorites 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 预览模式按时间倒序。
      return DatabaseHelper.favorites.slice().sort((a: FavoriteRow, b: FavoriteRow): number => b.addTime - a.addTime || b.id - a.id); // 排序副本。
    } // 结束当前结构或调用。
    const p: relationalStore.RdbPredicates = new relationalStore.RdbPredicates('t_favorite'); // 选择收藏表。
    p.orderByDesc('addTime').orderByDesc('id'); // 最新收藏排在前面。
    const rs: relationalStore.ResultSet = await DatabaseHelper.db().query(p); // 执行查询。
    const rows: FavoriteRow[] = []; // 创建结果集合。
    try { // 执行可能失败的操作。
      while (rs.goToNextRow()) { // 逐行读取。
        const row: FavoriteRow = { // 把数据库记录映射为页面模型。
          id: DatabaseHelper.num(rs, 'id'), // 读取主键。
          videoId: DatabaseHelper.text(rs, 'videoId'), // 读取视频编号。
          title: DatabaseHelper.text(rs, 'title'), // 读取标题。
          upName: DatabaseHelper.text(rs, 'upName'), // 读取作者。
          addTime: DatabaseHelper.num(rs, 'addTime'), // 读取收藏时间。
          folderName: DatabaseHelper.text(rs, 'folderName') // 读取所属收藏夹。
        }; // 结束当前结构或调用。
        rows.push(row); // 加入结果。
      } // 结束当前结构或调用。
      return rows; // 返回所有收藏。
    } finally { // 结束当前结构或调用。
      rs.close(); // 无论成功与否都关闭结果集。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  static async deleteFavorite(videoId: string): Promise<number> { // 定义 deleteFavorite 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存预览。
      const before: number = DatabaseHelper.favorites.length; // 保存原记录数。
      DatabaseHelper.favorites = DatabaseHelper.favorites.filter((r: FavoriteRow): boolean => r.videoId !== videoId); // 移除匹配收藏。
      return before - DatabaseHelper.favorites.length; // 返回删除数量。
    } // 结束当前结构或调用。
    return await DatabaseHelper.db().delete(DatabaseHelper.byVideo('t_favorite', videoId)); // 删除指定视频收藏。
  } // 结束当前结构或调用。

  static async isFavorite(videoId: string): Promise<boolean> { // 定义 isFavorite 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 查询内存收藏。
      return DatabaseHelper.favorites.some((r: FavoriteRow): boolean => r.videoId === videoId); // 判断视频是否存在。
    } // 结束当前结构或调用。
    const rs: relationalStore.ResultSet = await DatabaseHelper.db().query(DatabaseHelper.byVideo('t_favorite', videoId), ['id']); // 只读取必要列。
    try { // 执行可能失败的操作。
      return rs.goToFirstRow(); // 有第一行即为已收藏。
    } finally { // 结束当前结构或调用。
      rs.close(); // 释放结果集。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  // 同一视频只展示最近一次观看，兼容旧版本留下的重复记录。
  private static latestHistory(rows: HistoryRow[]): HistoryRow[] { // 定义 latestHistory 方法。
    const seen = new Set<string>(); // 保存本次计算或查询的结果。
    return rows.filter((row: HistoryRow): boolean => { // 返回当前方法的处理结果。
      if (seen.has(row.videoId)) { return false; } // 根据当前条件选择处理分支。
      seen.add(row.videoId); // 完成当前数据处理或界面配置。
      return true; // 返回当前方法的处理结果。
    }); // 结束当前结构或调用。
  } // 结束当前结构或调用。

  static historyAuthor(id: string, fallback: string): string { // 定义 historyAuthor 方法。
    const video = MockData.videoList.concat(MockData.moreVideos, MockData.hotList).find(item => item.id === id); // 保存本次计算或查询的结果。
    const rank = MockData.rankList.concat(MockData.upExtraList).find(item => item.id === id); // 保存本次计算或查询的结果。
    const weekly = MockData.weeklyList.find(item => item.id === id); // 保存本次计算或查询的结果。
    const related = MockData.relatedList.find(item => item.id === id); // 保存本次计算或查询的结果。
    const seed = MockData.historyList.find(item => item.videoId === id); // 保存本次计算或查询的结果。
    return video?.upName ?? rank?.upName ?? weekly?.upName ?? related?.upName ?? seed?.upName ?? fallback; // 返回当前方法的处理结果。
  } // 结束当前结构或调用。

  // 再次打开只更新观看时间和视频信息，保留已保存的进度。
  static async visitHistory(item: HistoryRow): Promise<number> { // 定义 visitHistory 方法。
    const rows = await DatabaseHelper.queryHistory(item.videoId); // 保存本次计算或查询的结果。
    if (rows.length === 0) { // 根据当前条件选择处理分支。
      await DatabaseHelper.insertHistory(item); // 等待异步操作完成。
      return item.progressSec; // 返回当前方法的处理结果。
    } // 结束当前结构或调用。
    const row = rows[0]; // 保存本次计算或查询的结果。
    if (DatabaseHelper.DB_ENABLED) { // 根据当前条件选择处理分支。
      const values: relationalStore.ValuesBucket = { // 保存本次计算或查询的结果。
        watchTime: item.watchTime, title: item.title, upName: item.upName // 设置 watchTime 字段的值。
      }; // 结束当前结构或调用。
      await DatabaseHelper.db().update(values, DatabaseHelper.byId('t_history', row.id)); // 等待异步操作完成。
    } else { // 结束当前结构或调用。
      row.watchTime = item.watchTime; // 完成当前数据处理或界面配置。
      row.title = item.title; // 完成当前数据处理或界面配置。
      row.upName = item.upName; // 完成当前数据处理或界面配置。
    } // 结束当前结构或调用。
    return row.progressSec; // 返回当前方法的处理结果。
  } // 结束当前结构或调用。

  static async insertHistory(item: HistoryRow): Promise<number> { // 定义 insertHistory 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存预览。
      const row: HistoryRow = { id: DatabaseHelper.nextId(), videoId: item.videoId, title: item.title, upName: item.upName, progressSec: item.progressSec, watchTime: item.watchTime }; // 复制历史字段。
      DatabaseHelper.history.push(row); // 添加历史记录。
      return row.id; // 返回新主键。
    } // 结束当前结构或调用。
    const values: relationalStore.ValuesBucket = { // 声明字段桶类型。
      videoId: item.videoId, // 视频编号。
      title: item.title, // 视频标题。
      upName: item.upName, // UP 主昵称。
      progressSec: item.progressSec, // 观看秒数。
      watchTime: item.watchTime // 观看时间。
    }; // 结束当前结构或调用。
    return await DatabaseHelper.db().insert('t_history', values); // 返回数据库自增编号。
  } // 结束当前结构或调用。

  static async queryHistory(videoId: string = ''): Promise<HistoryRow[]> { // 定义 queryHistory 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理预览模式。
      const rows = DatabaseHelper.history.filter((r: HistoryRow): boolean => !videoId || r.videoId === videoId); // 保存本次计算或查询的结果。
      return DatabaseHelper.latestHistory(rows.sort((a: HistoryRow, b: HistoryRow): number => b.watchTime - a.watchTime || b.id - a.id)); // 返回当前方法的处理结果。
    } // 结束当前结构或调用。
    const p: relationalStore.RdbPredicates = new relationalStore.RdbPredicates('t_history'); // 指定历史表。
    if (videoId.length > 0) { p.equalTo('videoId', videoId); } // 根据当前条件选择处理分支。
    p.orderByDesc('watchTime').orderByDesc('id'); // 按观看时间和主键排序。
    const rs: relationalStore.ResultSet = await DatabaseHelper.db().query(p); // 执行查询。
    const rows: HistoryRow[] = []; // 保存结果。
    try { // 执行可能失败的操作。
      while (rs.goToNextRow()) { // 遍历每条历史。
        const row: HistoryRow = { // 映射到全局模型。
          id: DatabaseHelper.num(rs, 'id'), // 主键。
          videoId: DatabaseHelper.text(rs, 'videoId'), // 视频编号。
          title: DatabaseHelper.text(rs, 'title'), // 视频标题。
          upName: DatabaseHelper.text(rs, 'upName'), // 作者。
          progressSec: DatabaseHelper.num(rs, 'progressSec'), // 观看进度。
          watchTime: DatabaseHelper.num(rs, 'watchTime') // 观看时间。
        }; // 结束当前结构或调用。
        rows.push(row); // 加入结果集合。
      } // 结束当前结构或调用。
      return DatabaseHelper.latestHistory(rows); // 合并旧记录。
    } finally { // 结束当前结构或调用。
      rs.close(); // 释放游标。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  static async updateHistoryProgress(videoId: string, progressSec: number): Promise<number> { // 定义 updateHistoryProgress 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存模式。
      let count: number = 0; // 记录受影响的行数。
      DatabaseHelper.history.forEach((r: HistoryRow): void => { // 调用数据库封装方法。
        if (r.videoId === videoId) { // 找到指定视频的历史。
          r.progressSec = progressSec; // 更新观看秒数。
          count += 1; // 累计更新数量。
        } // 结束当前结构或调用。
      }); // 结束当前结构或调用。
      return count; // 返回修改数量。
    } // 结束当前结构或调用。
    const values: relationalStore.ValuesBucket = { progressSec: progressSec }; // 仅修改进度。
    return await DatabaseHelper.db().update(values, DatabaseHelper.byVideo('t_history', videoId)); // 按视频执行更新。
  } // 结束当前结构或调用。

  static async deleteHistory(videoId: string): Promise<number> { // 定义 deleteHistory 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存模式。
      const before: number = DatabaseHelper.history.length; // 保存原数量。
      DatabaseHelper.history = DatabaseHelper.history.filter((r: HistoryRow): boolean => r.videoId !== videoId); // 保留其余记录。
      return before - DatabaseHelper.history.length; // 返回删除数量。
    } // 结束当前结构或调用。
    return await DatabaseHelper.db().delete(DatabaseHelper.byVideo('t_history', videoId)); // 同时移除该视频的旧重复记录。
  } // 结束当前结构或调用。

  static async clearHistory(): Promise<number> { // 定义 clearHistory 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存模式。
      const count: number = DatabaseHelper.history.length; // 保存当前记录数。
      DatabaseHelper.history = []; // 清空内存历史。
      return count; // 返回清空数量。
    } // 结束当前结构或调用。
    return await DatabaseHelper.db().delete(new relationalStore.RdbPredicates('t_history')); // 无筛选条件表示清空历史。
  } // 结束当前结构或调用。

  static async insertComment(item: CommentRow): Promise<number> { // 定义 insertComment 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理预览模式。
      const row: CommentRow = { // 只保存真实数据库也会保留的字段。
        id: DatabaseHelper.nextId(), // 分配内存主键。
        videoId: item.videoId, // 保存视频编号。
        userName: item.userName, // 保存评论者。
        content: item.content, // 保存正文。
        createTime: item.createTime, // 保存时间。
        likeCount: item.likeCount, // 保存点赞数。
        isLiked: item.isLiked, // 保存当前用户点赞状态。
        parentId: item.parentId // 保存父评论编号。
      }; // 结束当前结构或调用。
      DatabaseHelper.comments.push(row); // 插入评论或回复。
      return row.id; // 返回评论编号。
    } // 结束当前结构或调用。
    const values: relationalStore.ValuesBucket = { // 构造明确类型的数据库字段。
      videoId: item.videoId, // 关联视频。
      userName: item.userName, // 用户名。
      content: item.content, // 正文。
      createTime: item.createTime, // 时间。
      likeCount: item.likeCount, // 点赞数。
      isLiked: item.isLiked, // 点赞状态。
      parentId: item.parentId // 父评论编号。
    }; // 结束当前结构或调用。
    return await DatabaseHelper.db().insert('t_comment', values); // 插入并返回主键。
  } // 结束当前结构或调用。

  private static async readCommentPage(p: relationalStore.RdbPredicates): Promise<CommentRow[]> { // 定义 readCommentPage 方法。
    const rs: relationalStore.ResultSet = await DatabaseHelper.db().query(p); // 执行配置好分页条件的查询。
    const rows: CommentRow[] = []; // 准备当前页结果。
    try { // 执行可能失败的操作。
      while (rs.goToNextRow()) { // 从游标读取每条评论。
        const row: CommentRow = { // 将 SQL 行映射为统一接口。
          id: DatabaseHelper.num(rs, 'id'), // 主键。
          videoId: DatabaseHelper.text(rs, 'videoId'), // 视频编号。
          userName: DatabaseHelper.text(rs, 'userName'), // 评论者。
          content: DatabaseHelper.text(rs, 'content'), // 正文。
          createTime: DatabaseHelper.num(rs, 'createTime'), // 时间。
          likeCount: DatabaseHelper.num(rs, 'likeCount'), // 点赞数。
          isLiked: DatabaseHelper.num(rs, 'isLiked'), // 点赞状态。
          parentId: DatabaseHelper.text(rs, 'parentId') // 父评论编号。
        }; // 结束当前结构或调用。
        rows.push(row); // 加入当前页。
      } // 结束当前结构或调用。
      return rows; // 交给页面展示。
    } finally { // 结束当前结构或调用。
      rs.close(); // 关闭结果集。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  static async queryCommentById(id: number): Promise<CommentRow | undefined> { // 定义 queryCommentById 方法。
    if (!Number.isFinite(id) || id <= 0) { return undefined; } // 无效主键没有匹配记录。
    if (!DatabaseHelper.DB_ENABLED) { // 根据当前条件选择处理分支。
      return DatabaseHelper.comments.find((row: CommentRow): boolean => row.id === id); // 返回当前方法的处理结果。
    } // 结束当前结构或调用。
    const rows: CommentRow[] = await DatabaseHelper.readCommentPage(DatabaseHelper.byId('t_comment', id)); // 保存本次计算或查询的结果。
    return rows.length > 0 ? rows[0] : undefined; // 按主键仅会返回一条。
  } // 结束当前结构或调用。

  static async countReplies(parentId: string): Promise<number> { // 定义 countReplies 方法。
    if (parentId.length === 0) { return 0; } // 一级评论没有父编号。
    if (!DatabaseHelper.DB_ENABLED) { // 根据当前条件选择处理分支。
      return DatabaseHelper.comments.filter((row: CommentRow): boolean => row.parentId === parentId).length; // 返回当前方法的处理结果。
    } // 结束当前结构或调用。
    const rs: relationalStore.ResultSet = await DatabaseHelper.db().querySql( // 保存本次计算或查询的结果。
      'SELECT COUNT(*) AS total FROM t_comment WHERE parentId = ?', [parentId]); // 数据库内聚合，不受分页上限影响。
    try { // 执行可能失败的操作。
      return rs.goToFirstRow() ? DatabaseHelper.num(rs, 'total') : 0; // 返回当前方法的处理结果。
    } finally { // 结束当前结构或调用。
      rs.close(); // 关闭查询游标。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  static async queryComments(videoId: string, offset: number, limit: number): Promise<CommentRow[]> { // 定义 queryComments 方法。
    const start: number = Math.max(0, Math.floor(offset)); // 将偏移规范成非负整数。
    const size: number = Math.max(0, Math.floor(limit)); // 将页大小规范成非负整数。
    if (size === 0) { // 页大小为零时无需查询。
      return []; // 返回空页。
    } // 结束当前结构或调用。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存分页。
      const rows: CommentRow[] = DatabaseHelper.comments.filter((r: CommentRow): boolean => r.videoId === videoId && r.parentId === ''); // 选择一级评论。
      rows.sort((a: CommentRow, b: CommentRow): number => b.createTime - a.createTime || b.id - a.id); // 最新评论在前。
      return rows.slice(start, start + size); // 截取当前页。
    } // 结束当前结构或调用。
    const p: relationalStore.RdbPredicates = DatabaseHelper.byVideo('t_comment', videoId); // 先筛选视频。
    p.equalTo('parentId', '').orderByDesc('createTime').orderByDesc('id'); // 再筛选一级评论并排序。
    p.limitAs(size).offsetAs(start); // 将分页条件交给数据库。
    return await DatabaseHelper.readCommentPage(p); // 返回当前页。
  } // 结束当前结构或调用。

  static async queryReplies(parentId: string, offset: number, limit: number): Promise<CommentRow[]> { // 定义 queryReplies 方法。
    const start: number = Math.max(0, Math.floor(offset)); // 规范偏移。
    const size: number = Math.max(0, Math.floor(limit)); // 规范页大小。
    if (parentId.length === 0 || size === 0) { // 空父编号不代表任何回复串。
      return []; // 返回空页。
    } // 结束当前结构或调用。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存分页。
      const rows: CommentRow[] = DatabaseHelper.comments.filter((r: CommentRow): boolean => r.parentId === parentId); // 找到同一父评论的回复。
      rows.sort((a: CommentRow, b: CommentRow): number => a.createTime - b.createTime || a.id - b.id); // 按对话时间正序。
      return rows.slice(start, start + size); // 截取当前页。
    } // 结束当前结构或调用。
    const p: relationalStore.RdbPredicates = new relationalStore.RdbPredicates('t_comment'); // 选择评论表。
    p.equalTo('parentId', parentId).orderByAsc('createTime').orderByAsc('id'); // 查同一串回复并正序排列。
    p.limitAs(size).offsetAs(start); // 应用分页。
    return await DatabaseHelper.readCommentPage(p); // 返回回复页。
  } // 结束当前结构或调用。

  static async updateCommentLike(id: number, isLiked: boolean, likeCount: number): Promise<number> { // 定义 updateCommentLike 方法。
    const liked: number = isLiked ? 1 : 0; // 将布尔值转为数据库整数。
    const total: number = Math.max(0, Math.floor(likeCount)); // 避免负数点赞数。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存模式。
      const row: CommentRow | undefined = DatabaseHelper.comments.find((r: CommentRow): boolean => r.id === id); // 查找目标。
      if (row === undefined) { // 评论已不存在。
        return 0; // 受影响行数为零。
      } // 结束当前结构或调用。
      row.isLiked = liked; // 更新当前用户状态。
      row.likeCount = total; // 同步更新总数。
      return 1; // 已更新一行。
    } // 结束当前结构或调用。
    const values: relationalStore.ValuesBucket = { isLiked: liked, likeCount: total }; // 把两个字段放进同一次更新。
    return await DatabaseHelper.db().update(values, DatabaseHelper.byId('t_comment', id)); // 按评论主键更新。
  } // 结束当前结构或调用。

  static async deleteComment(id: number): Promise<number> { // 定义 deleteComment 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 内存模式按主键删除一条回复。
      const before: number = DatabaseHelper.comments.length; // 记录删除前的数量。
      DatabaseHelper.comments = DatabaseHelper.comments.filter((row: CommentRow): boolean => row.id !== id); // 保留其他评论。
      return before - DatabaseHelper.comments.length; // 返回实际删除行数。
    } // 结束当前结构或调用。
    return await DatabaseHelper.db().delete(DatabaseHelper.byId('t_comment', id)); // 数据库模式按主键删除。
  } // 结束当前结构或调用。

  static async deleteCommentWithReplies(id: number): Promise<number> { // 定义 deleteCommentWithReplies 方法。
    const parentId: string = id.toString(); // 回复通过父评论主键关联。
    if (!DatabaseHelper.DB_ENABLED) { // 内存模式同时删除一级评论及直属回复。
      const before: number = DatabaseHelper.comments.length; // 记录删除前的数量。
      DatabaseHelper.comments = DatabaseHelper.comments.filter((row: CommentRow): boolean => // 调用数据库封装方法。
        row.id !== id && row.parentId !== parentId); // 移除本体及其回复。
      return before - DatabaseHelper.comments.length; // 返回实际删除行数。
    } // 结束当前结构或调用。
    const p: relationalStore.RdbPredicates = new relationalStore.RdbPredicates('t_comment'); // 选择评论表。
    p.equalTo('parentId', parentId); // 只匹配该一级评论的回复。
    const replyCount: number = await DatabaseHelper.db().delete(p); // 先删除回复。
    const selfCount: number = await DatabaseHelper.db().delete(DatabaseHelper.byId('t_comment', id)); // 再删除一级评论。
    return replyCount + selfCount; // 汇总受影响行数。
  } // 结束当前结构或调用。

  static async countComments(videoId: string): Promise<number> { // 定义 countComments 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理预览模式。
      return DatabaseHelper.comments.filter((r: CommentRow): boolean => r.videoId === videoId).length; // 统计一级评论及回复。
    } // 结束当前结构或调用。
    const rs: relationalStore.ResultSet = await DatabaseHelper.db().querySql('SELECT COUNT(*) AS total FROM t_comment WHERE videoId = ?', [videoId]); // 让数据库直接计数。
    try { // 执行可能失败的操作。
      return rs.goToFirstRow() ? DatabaseHelper.num(rs, 'total') : 0; // 读取总数。
    } finally { // 结束当前结构或调用。
      rs.close(); // 关闭结果集。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  static async insertSearchKeyword(keyword: string): Promise<number> { // 定义 insertSearchKeyword 方法。
    const word: string = keyword.trim(); // 清理首尾空白。
    if (word.length === 0) { // 跳过空搜索。
      return 0; // 0 表示没有新增记录。
    } // 结束当前结构或调用。
    const now: number = Date.now(); // 取得毫秒时间戳。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存模式。
      const row: SearchRow = { id: DatabaseHelper.nextId(), keyword: word, searchTime: now }; // 创建搜索记录。
      DatabaseHelper.searches.push(row); // 加入内存表。
      return row.id; // 返回记录编号。
    } // 结束当前结构或调用。
    const values: relationalStore.ValuesBucket = { keyword: word, searchTime: now }; // 设置搜索词及时间。
    return await DatabaseHelper.db().insert('t_search', values); // 插入搜索记录。
  } // 结束当前结构或调用。

  static async querySearchHistory(): Promise<string[]> { // 定义 querySearchHistory 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存模式。
      const sorted: SearchRow[] = DatabaseHelper.searches.slice().sort((a: SearchRow, b: SearchRow): number => b.searchTime - a.searchTime || b.id - a.id); // 最近搜索优先。
      return sorted.map((r: SearchRow): string => r.keyword); // 返回关键词。
    } // 结束当前结构或调用。
    const p: relationalStore.RdbPredicates = new relationalStore.RdbPredicates('t_search'); // 指定搜索表。
    p.orderByDesc('searchTime').orderByDesc('id'); // 最近搜索优先。
    const rs: relationalStore.ResultSet = await DatabaseHelper.db().query(p, ['keyword']); // 只读取关键词。
    const rows: string[] = []; // 保存结果。
    try { // 执行可能失败的操作。
      while (rs.goToNextRow()) { // 遍历搜索记录。
        rows.push(DatabaseHelper.text(rs, 'keyword')); // 加入关键词。
      } // 结束当前结构或调用。
      return rows; // 返回按时间排列的词组。
    } finally { // 结束当前结构或调用。
      rs.close(); // 关闭结果集。
    } // 结束当前结构或调用。
  } // 结束当前结构或调用。

  static async deleteSearchHistory(): Promise<number> { // 定义 deleteSearchHistory 方法。
    if (!DatabaseHelper.DB_ENABLED) { // 处理内存模式。
      const count: number = DatabaseHelper.searches.length; // 保存原记录数。
      DatabaseHelper.searches = []; // 清空搜索历史。
      return count; // 返回删除数量。
    } // 结束当前结构或调用。
    return await DatabaseHelper.db().delete(new relationalStore.RdbPredicates('t_search')); // 清空持久化搜索表。
  } // 结束当前结构或调用。
} // 结束当前结构或调用。
