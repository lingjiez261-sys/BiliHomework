# 鸿蒙大作业：BiliHomework

HarmonyOS NEXT / ArkTS / Stage 模型课程项目。完整 DevEco Studio 工程位于 [project](project) 目录，ArkTS 源码位于 [project/entry/src/main/ets](project/entry/src/main/ets)。

## 打开与运行

1. 用 DevEco Studio 打开仓库中的 `project` 目录。
2. 等待工程同步，选择 `entry` 模块和 HarmonyOS 模拟器或设备运行。
3. 页面路由配置见 [main_pages.json](project/entry/src/main/resources/base/profile/main_pages.json)。

## 功能与代码位置

- 首页分类、推荐、直播、热门、动画、关注、我的：`project/entry/src/main/ets/components/`
- 搜索、视频详情、评论详情、历史记录、收藏夹等页面：`project/entry/src/main/ets/pages/`
- 数据模型与演示数据：`project/entry/src/main/ets/model/`、`project/entry/src/main/ets/mock/`
- 数据库增删改查：`project/entry/src/main/ets/common/DatabaseHelper.ets`
- 自动播放、弹幕与列表密度设置：`project/entry/src/main/ets/common/PreferencesHelper.ets`

数据库使用 `relationalStore`，包含搜索、历史、评论和收藏四类数据。视频播放和封面为课程演示效果；运行中的交互请以模拟器或设备为准。
