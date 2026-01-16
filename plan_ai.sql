/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80019
 Source Host           : localhost:3306
 Source Schema         : plan_ai

 Target Server Type    : MySQL
 Target Server Version : 80019
 File Encoding         : 65001

 Date: 07/01/2026 10:33:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for mind_map
-- ----------------------------
DROP TABLE IF EXISTS `mind_map`;
CREATE TABLE `mind_map`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `study_plan_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `study_plan_id`(`study_plan_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mind_map
-- ----------------------------
INSERT INTO `mind_map` VALUES (34, 'Python简介与环境搭建学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"学习Python语言的特点、应用领域，安装Python解释器和IDE（如PyCharm或VS Code），配置开发环境。\"}],\"name\":\"Python简介与环境搭建\"},{\"children\":[{\"name\":\"掌握Python中的基本数据类型（整数、浮点数、字符串、布尔值），学习变量的定义与使用。\"}],\"name\":\"变量与数据类型\"},{\"children\":[{\"name\":\"学习算术、比较、逻辑等运算符的使用，理解表达式的求值顺序。\"}],\"name\":\"运算符与表达式\"},{\"children\":[{\"name\":\"掌握input()和print()函数的使用，进行简单的交互式程序编写。\"}],\"name\":\"输入与输出\"},{\"children\":[{\"name\":\"学习if、elif、else语句的语法，编写基于条件判断的程序。\"}],\"name\":\"条件语句\"},{\"children\":[{\"name\":\"学习while和for循环的语法，理解循环控制关键字break和continue。\"}],\"name\":\"循环结构\"},{\"children\":[{\"name\":\"掌握列表和元组的定义、访问、切片及常用方法，理解可变与不可变序列的区别。\"}],\"name\":\"列表与元组\"},{\"children\":[{\"name\":\"学习字符串的常用方法，如split、join、replace、strip等，进行文本处理练习。\"}],\"name\":\"字符串操作\"},{\"children\":[{\"name\":\"掌握字典的键值对操作和集合的去重特性，理解其应用场景。\"}],\"name\":\"字典与集合\"},{\"children\":[{\"name\":\"学习如何定义函数、传递参数、返回值，理解局部与全局变量。\"}],\"name\":\"函数定义与调用\"},{\"children\":[{\"name\":\"了解模块的概念，学习导入和使用标准库（如math、random）。\"}],\"name\":\"模块与标准库介绍\"},{\"children\":[{\"name\":\"回顾七天所学知识点，整理笔记，完成自我测试题，巩固基础知识。\"}],\"name\":\"复习与查漏补缺\"}],\"name\":\"其他\"},{\"children\":[{\"children\":[{\"name\":\"综合运用变量、输入输出和条件语句，编写一个基础的猜数字小游戏。\"}],\"name\":\"猜数字游戏\"}],\"name\":\"简单项目\"},{\"children\":[{\"children\":[{\"name\":\"结合所学知识，编写一个可在控制台增删改查笔记的简易记事本程序。\"}],\"name\":\"简易记事本\"}],\"name\":\"综合项目\"}],\"name\":\"Python简介与环境搭建学习计划\"}]', '2026-01-06 11:50:16', '2026-01-06 11:50:16', 41);
INSERT INTO `mind_map` VALUES (35, '了解她的兴趣爱好学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"花时间与她交流，询问她喜欢的电影、音乐、食物和活动，记录下来以便后续计划惊喜。\"}],\"name\":\"了解她的兴趣爱好\"},{\"children\":[{\"name\":\"练习积极倾听，不打断她说话，用眼神交流和回应表示关心，让她感受到被重视。\"}],\"name\":\"倾听并给予关注\"},{\"children\":[{\"name\":\"根据她的喜好挑选一份小礼物（如手写卡片、她爱吃的零食），表达你的心意。\"}],\"name\":\"准备温馨小礼物\"},{\"children\":[{\"name\":\"策划一次她感兴趣的活动，如看星空、野餐或参观展览，注重细节和氛围营造。\"}],\"name\":\"安排一次浪漫约会\"},{\"children\":[{\"name\":\"真诚地赞美她的外貌、性格或努力，避免敷衍，让她感受到你的欣赏。\"}],\"name\":\"赞美她的优点\"},{\"children\":[{\"name\":\"主动帮她完成一项日常事务，如整理房间、带早餐，体现体贴与关怀。\"}],\"name\":\"为她做一件小事\"},{\"children\":[{\"name\":\"观察她在不同情绪下的反应，学会识别她的需求和压力信号，及时安慰。\"}],\"name\":\"学习她的情绪语言\"},{\"children\":[{\"name\":\"一起做一件新鲜事，如DIY手工、短途旅行，增强情感连接。\"}],\"name\":\"创造共同回忆\"},{\"children\":[{\"name\":\"用语言或文字告诉她你有多珍惜她，回顾这几天的努力并感谢她的陪伴。\"}],\"name\":\"表达爱与感激\"},{\"children\":[{\"name\":\"总结前四天经验，列出可持续的关爱行为清单，形成习惯而非一时之举。\"}],\"name\":\"制定长期取悦计划\"}],\"name\":\"其他\"}],\"name\":\"了解她的兴趣爱好学习计划\"}]', '2026-01-06 11:59:27', '2026-01-06 11:59:27', 42);
INSERT INTO `mind_map` VALUES (36, 'Introduction学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"Review fundamental concepts and establish a strong foundation for upcoming topics.\"}],\"name\":\"Introduction to Basics\"},{\"children\":[{\"name\":\"Solve beginner-level problems related to the introduced concepts.\"}],\"name\":\"Practice Exercises\"},{\"children\":[{\"name\":\"Summarize key takeaways from the day and identify areas for improvement.\"}],\"name\":\"Review and Reflect\"},{\"children\":[{\"name\":\"Study more complex ideas building on Day 1 material.\"}],\"name\":\"Intermediate Concepts\"},{\"children\":[{\"name\":\"Work through guided problems with step-by-step solutions.\"}],\"name\":\"Interactive Problem Set\"},{\"children\":[{\"name\":\"Engage in a study group or online forum to discuss challenges.\"}],\"name\":\"Peer Discussion\"},{\"children\":[{\"name\":\"Explore real-world use cases and advanced implementations.\"}],\"name\":\"Advanced Applications\"},{\"children\":[{\"name\":\"Begin a small hands-on project integrating learned concepts.\"}],\"name\":\"Mini Project Work\"},{\"children\":[{\"name\":\"Take a short quiz to evaluate understanding of Days 1–3.\"}],\"name\":\"Progress Check Quiz\"},{\"children\":[{\"name\":\"Continue working on the mini project with focus on implementation details.\"}],\"name\":\"Project Development\"},{\"children\":[{\"name\":\"Identify and resolve issues in project code or logic.\"}],\"name\":\"Error Debugging Session\"},{\"children\":[{\"name\":\"Revisit challenging topics based on quiz and project feedback.\"}],\"name\":\"Concept Reinforcement\"},{\"children\":[{\"name\":\"Comprehensive recap of all topics covered during the plan.\"}],\"name\":\"Final Review\"},{\"children\":[{\"name\":\"Prepare summary and slides for presenting the mini project.\"}],\"name\":\"Project Presentation Prep\"},{\"children\":[{\"name\":\"Submit project, receive feedback, and plan next steps.\"}],\"name\":\"Feedback and Closure\"}],\"name\":\"其他\"}],\"name\":\"Introduction to Basics学习计划\"}]', '2026-01-06 13:41:31', '2026-01-06 13:41:31', 43);
INSERT INTO `mind_map` VALUES (37, 'PS界面介绍与基本操作学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"学习Photoshop的工作区布局，熟悉工具栏、图层面板、属性面板等基本界面元素；掌握新建文件、保存、撤销等基础操作。\"}],\"name\":\"PS界面介绍与基本操作\"},{\"children\":[{\"name\":\"了解分辨率、像素、画布大小等概念；练习缩放、平移、参考线和标尺的使用。\"}],\"name\":\"图像基础与视图控制\"},{\"children\":[{\"name\":\"学习矩形选框、套索、魔棒等选区工具的使用方法，练习创建和修改选区。\"}],\"name\":\"选区工具详解\"},{\"children\":[{\"name\":\"练习选区的羽化、扩展、反选等操作，并应用于图像抠图和局部调整。\"}],\"name\":\"选区编辑与应用\"},{\"children\":[{\"name\":\"理解图层的概念，学习创建、重命名、删除、合并图层，掌握图层顺序和透明度调整。\"}],\"name\":\"图层基础与管理\"},{\"children\":[{\"name\":\"学习添加阴影、发光等图层样式，了解常见混合模式的作用与应用场景。\"}],\"name\":\"图层样式与混合模式\"},{\"children\":[{\"name\":\"熟悉画笔工具设置，自定义笔刷，练习手绘与涂鸦技巧。\"}],\"name\":\"画笔与绘图工具\"},{\"children\":[{\"name\":\"学习使用渐变工具制作色彩过渡效果，掌握前景色/背景色填充技巧。\"}],\"name\":\"渐变与填充工具\"},{\"children\":[{\"name\":\"学习添加点文字和区域文字，设置字体、大小、颜色，进行简单排版设计。\"}],\"name\":\"文字工具与排版\"},{\"children\":[{\"name\":\"了解路径概念，练习使用钢笔工具绘制直线和曲线路径。\"}],\"name\":\"路径与钢笔工具入门\"},{\"children\":[{\"name\":\"通过临摹图标或轮廓，提升钢笔工具的精准绘制能力。\"}],\"name\":\"钢笔工具进阶练习\"},{\"children\":[{\"name\":\"学习图层蒙版的原理与使用方法，实现非破坏性图像显示控制。\"}],\"name\":\"蒙版基础（图层蒙版）\"},{\"children\":[{\"name\":\"掌握亮度/对比度、色阶、曲线等调整图层的使用，进行图像调色。\"}],\"name\":\"调整图层与色彩校正\"},{\"children\":[{\"name\":\"了解滤镜库，练习模糊、锐化、风格化等常用滤镜的应用。\"}],\"name\":\"滤镜基础与常用特效\"},{\"children\":[{\"name\":\"学习使用污点修复画笔、仿制图章、内容感知填充等工具进行图像修复。\"}],\"name\":\"图像修饰工具\"},{\"children\":[{\"name\":\"学习录制和使用动作，对多张图片进行批量处理操作。\"}],\"name\":\"动作与批处理入门\"},{\"children\":[{\"name\":\"掌握不同格式（JPG、PNG、PSD）的导出设置及适用场景。\"}],\"name\":\"导出与文件格式\"},{\"children\":[{\"name\":\"独立完成一个完整设计项目，如社交媒体封面图或产品修图，综合运用各项技能。\"}],\"name\":\"综合项目实战\"},{\"children\":[{\"name\":\"回顾前9天所学内容，整理笔记，查漏补缺，巩固关键技能点。\"}],\"name\":\"复习与知识点梳理\"}],\"name\":\"其他\"},{\"children\":[{\"children\":[{\"name\":\"结合所学知识，设计一张简单的宣传海报，整合图层、文字、效果等元素。\"}],\"name\":\"海报设计初探\"}],\"name\":\"综合案例\"}],\"name\":\"PS界面介绍与基本操作学习计划\"}]', '2026-01-06 13:48:44', '2026-01-06 13:48:44', 44);
INSERT INTO `mind_map` VALUES (38, 'PostgreSQL学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"了解 PostgreSQL 的基本概念、历史背景及其与其他数据库的对比。在本地系统（Windows/macOS/Linux）上安装 PostgreSQL 并完成初始配置，使用 psql 验证安装成功。\"}],\"name\":\"PostgreSQL 简介与安装\"},{\"children\":[{\"name\":\"学习 SELECT、INSERT、UPDATE、DELETE 语句的基本用法，使用示例数据库执行简单操作，熟悉 psql 命令行工具。\"}],\"name\":\"基本 SQL 语法入门\"},{\"children\":[{\"name\":\"学习 CREATE DATABASE 和 CREATE TABLE 语句，掌握数据类型（如 VARCHAR、INT、DATE）、主键、NOT NULL 约束的使用。\"}],\"name\":\"数据库与表的创建\"},{\"children\":[{\"name\":\"理解唯一约束、外键约束的作用，并创建简单索引提升查询效率，实践 ALTER TABLE 修改表结构。\"}],\"name\":\"约束与索引初步\"},{\"children\":[{\"name\":\"学习 COUNT、SUM、AVG、MIN、MAX 等聚合函数，结合 GROUP BY 和 HAVING 进行数据分组统计。\"}],\"name\":\"聚合函数与 GROUP BY\"},{\"children\":[{\"name\":\"掌握嵌套子查询的使用场景，学习使用 Common Table Expressions (CTE) 提高复杂查询的可读性。\"}],\"name\":\"子查询与 CTE\"},{\"children\":[{\"name\":\"了解 ROW_NUMBER、RANK、LEAD、LAG 等窗口函数，应用于排序和前后行数据比较场景。\"}],\"name\":\"窗口函数入门\"},{\"children\":[{\"name\":\"创建普通视图封装复杂查询，了解物化视图的使用场景及刷新机制。\"}],\"name\":\"视图与物化视图\"},{\"children\":[{\"name\":\"创建角色与用户，分配 LOGIN 权限，实践 GRANT 和 REVOKE 对表的访问控制。\"}],\"name\":\"用户权限与角色管理\"},{\"children\":[{\"name\":\"理解 BEGIN、COMMIT、ROLLBACK 的作用，实验脏读、不可重复读现象，掌握事务隔离级别设置。\"}],\"name\":\"事务与并发控制\"},{\"children\":[{\"name\":\"学习 PostgreSQL 中的 JSON 和 JSONB 类型，使用 ->、->>、#> 等操作符提取和查询 JSON 数据。\"}],\"name\":\"JSON 数据类型操作\"},{\"children\":[{\"name\":\"使用 EXPLAIN 和 EXPLAIN ANALYZE 查看查询执行计划，识别慢查询并优化索引策略。\"}],\"name\":\"性能优化与执行计划\"},{\"children\":[{\"name\":\"使用 pg_dump 和 pg_restore 进行逻辑备份，了解物理备份的基本方法与 PITR 概念。\"}],\"name\":\"备份与恢复策略\"},{\"children\":[{\"name\":\"编写简单的存储过程和函数，使用变量、条件判断（IF）、循环（LOOP）实现业务逻辑。\"}],\"name\":\"PL/pgSQL 基础编程\"},{\"children\":[{\"name\":\"创建触发器自动记录表变更日志，理解 BEFORE/AFTER、INSERT/UPDATE/DELETE 触发时机。\"}],\"name\":\"触发器实践\"},{\"children\":[{\"name\":\"为博客系统编写复杂查询，包括热门文章排行、用户发文统计、评论嵌套查询等。\"}],\"name\":\"项目查询功能实现\"},{\"children\":[{\"name\":\"回顾前九天所学知识点，整理笔记，查漏补缺，重点复习薄弱环节如窗口函数与事务机制。\"}],\"name\":\"复习与知识梳理\"},{\"children\":[{\"name\":\"完成一套涵盖全部主题的模拟试题，包括设计题、SQL 编写与性能优化建议，自我评估学习成果。\"}],\"name\":\"综合测试与结业练习\"}],\"name\":\"其他\"},{\"children\":[{\"children\":[{\"name\":\"设计博客系统的数据库模型（用户、文章、评论），实现所有表结构与关系，并填充测试数据。\"}],\"name\":\"构建博客系统数据库\"}],\"name\":\"项目实战\"},{\"children\":[{\"children\":[{\"name\":\"深入使用 WHERE 条件过滤数据，练习 INNER JOIN、LEFT JOIN 查询多表关联数据，理解笛卡尔积问题。\"}],\"name\":\"WHERE 与 JOIN\"}],\"name\":\"高级查询\"}],\"name\":\"PostgreSQL 简介与安装学习计划\"}]', '2026-01-06 16:38:01', '2026-01-06 16:38:01', 45);
INSERT INTO `mind_map` VALUES (39, '化学基本概念与物质分类学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"学习物质的分类（纯净物、混合物、单质、化合物）、物理变化与化学变化的区别，掌握常见物质的性质和用途。\"}],\"name\":\"化学基本概念与物质分类\"},{\"children\":[{\"name\":\"学习原子的构成（质子、中子、电子）、原子序数、质量数的概念，理解元素符号的含义。\"}],\"name\":\"原子结构初步\"},{\"children\":[{\"name\":\"掌握常见元素的化合价，学会书写简单化合物的化学式，如H₂O、CO₂、NaCl等。\"}],\"name\":\"化学式与化合价\"},{\"children\":[{\"name\":\"理解化学方程式的含义，学习如何配平简单的化学方程式，如氢气燃烧反应。\"}],\"name\":\"化学方程式基础\"},{\"children\":[{\"name\":\"认识元素周期表的结构，了解周期与族的划分，掌握前20号元素的位置与符号。\"}],\"name\":\"元素周期表入门\"},{\"children\":[{\"name\":\"学习典型金属（如钠、铁）和非金属（如氧、氯）的物理和化学性质差异。\"}],\"name\":\"金属与非金属性质对比\"},{\"children\":[{\"name\":\"理解离子键和共价键的形成原理，举例说明NaCl和H₂O中的化学键类型。\"}],\"name\":\"离子键与共价键\"},{\"children\":[{\"name\":\"学习分子极性的判断方法，了解其对物质熔沸点和溶解性的影响。\"}],\"name\":\"分子极性与物质状态\"},{\"children\":[{\"name\":\"掌握酸、碱、盐的定义与常见实例，学习pH值的基本概念。\"}],\"name\":\"酸碱盐基础知识\"},{\"children\":[{\"name\":\"学习复分解反应发生的条件（生成沉淀、气体或水），练习判断反应能否进行。\"}],\"name\":\"复分解反应条件\"},{\"children\":[{\"name\":\"理解氧化与还原的概念，学会从电子转移角度分析简单氧化还原反应。\"}],\"name\":\"氧化还原反应初步\"},{\"children\":[{\"name\":\"记忆常见的氧化剂（如氧气、高锰酸钾）和还原剂（如碳、氢气）及其应用。\"}],\"name\":\"常见氧化剂与还原剂\"},{\"children\":[{\"name\":\"学习标准状况下气体摩尔体积（22.4 L/mol），进行相关计算练习。\"}],\"name\":\"气体摩尔体积与计算\"},{\"children\":[{\"name\":\"根据化学方程式进行质量、物质的量之间的换算训练。\"}],\"name\":\"化学计量在反应中的应用\"},{\"children\":[{\"name\":\"学习溶液的组成，掌握质量分数和物质的量浓度的计算方法。\"}],\"name\":\"溶液与浓度计算\"},{\"children\":[{\"name\":\"理解溶解度概念，区分饱和、不饱和与过饱和溶液。\"}],\"name\":\"溶解度与饱和溶液\"},{\"children\":[{\"name\":\"学习浓度、温度、催化剂对反应速率的影响，并举例说明。\"}],\"name\":\"化学反应速率影响因素\"},{\"children\":[{\"name\":\"了解可逆反应与化学平衡状态的特征，知道平衡是动态的。\"}],\"name\":\"化学平衡初步\"}],\"name\":\"其他\"},{\"children\":[{\"children\":[{\"name\":\"回顾前四天内容，重点复习原子结构、元素周期表、化学键类型。\"}],\"name\":\"物质结构与化学键\"}],\"name\":\"综合复习一\"},{\"children\":[{\"children\":[{\"name\":\"复习化学方程式、氧化还原、酸碱盐及化学计量计算题。\"}],\"name\":\"反应类型与计算\"}],\"name\":\"综合复习二\"}],\"name\":\"化学基本概念与物质分类学习计划\"}]', '2026-01-06 16:52:01', '2026-01-06 16:52:01', 46);
INSERT INTO `mind_map` VALUES (40, '了解抗日战争背景学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"学习抗日战争爆发前的中国与日本历史背景，包括九一八事变、华北事变等重要事件。\"}],\"name\":\"了解抗日战争背景\"},{\"children\":[{\"name\":\"通过权威纪录片了解抗日战争的宏观进程，增强直观认识。\"}],\"name\":\"观看纪录片《抗战》第一集\"},{\"children\":[{\"name\":\"阅读《中国近代史》中关于抗日战争初期的章节，做简要笔记。\"}],\"name\":\"阅读相关史料摘要\"},{\"children\":[{\"name\":\"深入学习卢沟桥事变的经过及其引发全国抗战的意义。\"}],\"name\":\"七七事变与全面抗战\"},{\"children\":[{\"name\":\"总结前一天所学，撰写300字学习心得，梳理关键时间线。\"}],\"name\":\"小组讨论或撰写心得\"},{\"children\":[{\"name\":\"学习淞沪会战、太原会战的过程与战略意义。\"}],\"name\":\"正面战场主要战役（上）\"},{\"children\":[{\"name\":\"在历史地图上标出主要战役地点，理解地理因素对抗战的影响。\"}],\"name\":\"地图标注作战路线\"},{\"children\":[{\"name\":\"通过可视化资源了解战役动态过程，加深记忆。\"}],\"name\":\"观看战役动画演示\"},{\"children\":[{\"name\":\"学习八路军、新四军的敌后作战策略与百团大战。\"}],\"name\":\"敌后战场与游击战\"},{\"children\":[{\"name\":\"阅读抗战老兵回忆录，体会战争中的人文视角。\"}],\"name\":\"阅读回忆录选段\"},{\"children\":[{\"name\":\"制作从1931到1937年的关键事件时间轴。\"}],\"name\":\"整理关键词时间轴\"},{\"children\":[{\"name\":\"系统学习南京大屠杀的历史事实、国际反应与证据资料。\"}],\"name\":\"南京大屠杀与战争罪行\"},{\"children\":[{\"name\":\"观看《南京！南京！》或《东京审判》节选，注意历史还原度。\"}],\"name\":\"观看相关影视片段（节选）\"},{\"children\":[{\"name\":\"围绕战争暴行与和平价值写一篇200字反思。\"}],\"name\":\"撰写反思短文\"},{\"children\":[{\"name\":\"学习苏联援华、飞虎队、滇缅公路等国际援助内容。\"}],\"name\":\"抗战中的国际合作\"},{\"children\":[{\"name\":\"从门户开放到对日制裁，理解美国在抗战中的角色演变。\"}],\"name\":\"分析美国政策转变\"},{\"children\":[{\"name\":\"浏览抗战时期新闻照片与外交文件影印件，提升史料意识。\"}],\"name\":\"查阅原始档案图片\"},{\"children\":[{\"name\":\"了解抗战时期的文学、戏剧、报刊如何服务民族救亡。\"}],\"name\":\"文化抗战与宣传动员\"},{\"children\":[{\"name\":\"聆听《义勇军进行曲》《黄河大合唱》等，理解音乐鼓舞作用。\"}],\"name\":\"欣赏抗战歌曲\"},{\"children\":[{\"name\":\"以“全民抗战”为主题，绘制一页图文并茂的手抄报。\"}],\"name\":\"创作一幅主题手抄报\"},{\"children\":[{\"name\":\"学习豫湘桂战役、日本战略收缩及中国战场反攻准备。\"}],\"name\":\"抗战后期局势演变\"},{\"children\":[{\"name\":\"理解战后秩序安排与中国国际地位提升的法律基础。\"}],\"name\":\"阅读《开罗宣言》原文\"},{\"children\":[{\"name\":\"对比两岸及日本教科书对同一事件的叙述差异。\"}],\"name\":\"比较不同史料记载\"},{\"children\":[{\"name\":\"学习日本无条件投降过程、受降仪式及抗战胜利的历史意义。\"}],\"name\":\"日本投降与胜利意义\"},{\"children\":[{\"name\":\"观看国家公祭日或抗战胜利纪念活动视频，感受历史传承。\"}],\"name\":\"观看纪念活动视频\"},{\"children\":[{\"name\":\"汇总10天学习内容，形成结构化知识框架。\"}],\"name\":\"整理全期学习笔记\"},{\"children\":[{\"name\":\"完成一份包含选择、简答和论述的模拟测试题。\"}],\"name\":\"综合测试与自我评估\"},{\"children\":[{\"name\":\"向家人或朋友讲述自己学到的三个最重要知识点。\"}],\"name\":\"分享学习收获\"},{\"children\":[{\"name\":\"列出感兴趣的主题如‘抗战中的女性’或‘战时教育’，规划延伸阅读。\"}],\"name\":\"制定后续学习方向\"}],\"name\":\"其他\"},{\"children\":[{\"children\":[{\"name\":\"了解日本在中国东北建立伪政权的过程及其影响。\"}],\"name\":\"伪满洲国成立\"}],\"name\":\"拓展阅读\"}],\"name\":\"了解抗日战争背景学习计划\"}]', '2026-01-06 17:00:05', '2026-01-06 17:00:05', 47);
INSERT INTO `mind_map` VALUES (41, 'React基础概念与环境搭建学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"学习React的基本概念，如组件、JSX语法，安装Node.js和npm，使用Create React App创建第一个项目。\"}],\"name\":\"React基础概念与环境搭建\"},{\"children\":[{\"name\":\"复习HTML结构和CSS样式基础，为后续React组件样式打基础。\"}],\"name\":\"HTML与CSS基础回顾\"},{\"children\":[{\"name\":\"重点复习ES6+语法，包括箭头函数、解构赋值、模块化等，为React开发做准备。\"}],\"name\":\"JavaScript核心知识强化\"},{\"children\":[{\"name\":\"理解函数组件和类组件的区别，学习如何使用props传递数据，编写可复用组件。\"}],\"name\":\"React组件与Props学习\"},{\"children\":[{\"name\":\"掌握useState Hook，学习如何在组件中管理状态和处理用户交互事件。\"}],\"name\":\"State与事件处理\"},{\"children\":[{\"name\":\"学习使用if语句、三元运算符进行条件渲染，以及使用map渲染列表。\"}],\"name\":\"React条件渲染与列表渲染\"},{\"children\":[{\"name\":\"学习useEffect的基本用法，实现组件挂载、更新时的数据获取与清理。\"}],\"name\":\"使用Effect Hook管理副作用\"},{\"children\":[{\"name\":\"了解函数组件中的生命周期模拟，学习自定义Hook的创建与复用。\"}],\"name\":\"React组件生命周期与Hooks深入\"},{\"children\":[{\"name\":\"学习使用React Router实现页面导航，配置路由，实现多页面应用结构。\"}],\"name\":\"React Router基础\"},{\"children\":[{\"name\":\"学习React DevTools使用，了解React.memo、useCallback等优化手段。\"}],\"name\":\"性能优化与开发工具\"},{\"children\":[{\"name\":\"初步了解TypeScript在React中的应用，为进阶学习铺垫。\"}],\"name\":\"TypeScript与React结合（选学）\"},{\"children\":[{\"name\":\"回顾五天所学，整理学习笔记，部署React应用到GitHub Pages或Vercel。\"}],\"name\":\"总结与项目展示\"}],\"name\":\"其他\"},{\"children\":[{\"children\":[{\"name\":\"综合运用组件、props和state，完成一个带加减功能的计数器应用。\"}],\"name\":\"构建简单计数器应用\"}],\"name\":\"练习\"},{\"children\":[{\"children\":[{\"name\":\"开始构建待办事项应用，实现添加任务和展示列表功能。\"}],\"name\":\"待办事项列表（上）\"},{\"children\":[{\"name\":\"完善待办事项应用，增加删除、标记完成功能，并使用路由区分视图。\"}],\"name\":\"待办事项列表（下）\"}],\"name\":\"项目实践\"}],\"name\":\"React基础概念与环境搭建学习计划\"}]', '2026-01-07 09:22:23', '2026-01-07 09:22:23', 48);
INSERT INTO `mind_map` VALUES (42, 'CSS基础语法与选择器学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"学习CSS的基本语法结构，掌握常见选择器（如标签、类、ID、属性选择器）的使用方法，并通过简单练习应用这些选择器进行样式设置。\"}],\"name\":\"CSS基础语法与选择器\"},{\"children\":[{\"name\":\"理解CSS盒模型（content, padding, border, margin），学习块级与行内元素的区别，并实践使用margin和padding控制元素间距。\"}],\"name\":\"盒模型与布局基础\"},{\"children\":[{\"name\":\"学习如何设置字体类型、大小、粗细、颜色以及文本对齐、装饰等样式，提升页面可读性与美观度。\"}],\"name\":\"字体与文本样式\"},{\"children\":[{\"name\":\"掌握background属性（颜色、图片、位置、重复等）和border样式的使用，实现丰富的视觉效果。\"}],\"name\":\"背景与边框设计\"},{\"children\":[{\"name\":\"学习float属性实现简单布局，理解relative、absolute、fixed等定位方式的应用场景及使用方法。\"}],\"name\":\"浮动与定位基础\"},{\"children\":[{\"name\":\"掌握Flexbox布局模型，理解容器与项目属性（如display:flex, justify-content, align-items），实现响应式布局。\"}],\"name\":\"Flex布局入门\"},{\"children\":[{\"name\":\"学习CSS Grid布局，掌握网格容器与项目定义，使用grid-template-columns/rows等属性创建二维布局。\"}],\"name\":\"Grid网格布局\"},{\"children\":[{\"name\":\"学习使用媒体查询（@media）实现不同屏幕尺寸下的样式适配，理解移动优先的设计理念。\"}],\"name\":\"响应式设计与媒体查询\"},{\"children\":[{\"name\":\"掌握transition实现平滑过渡效果，学习keyframes与animation制作基本CSS动画。\"}],\"name\":\"CSS动画与过渡\"},{\"children\":[{\"name\":\"结合前四天所学知识，完成一个完整的静态网页样式开发，包括布局、响应式适配与交互效果。\"}],\"name\":\"综合项目实战\"}],\"name\":\"其他\"}],\"name\":\"CSS基础语法与选择器学习计划\"}]', '2026-01-07 09:31:25', '2026-01-07 09:31:25', 49);
INSERT INTO `mind_map` VALUES (43, 'AI基础概念学习学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"学习人工智能的基本定义、发展历程和主要应用领域，理解机器学习与深度学习的区别。\"}],\"name\":\"AI基础概念学习\"},{\"children\":[{\"name\":\"复习Python基础语法，重点掌握NumPy和Pandas库的使用，为后续AI实践打基础。\"}],\"name\":\"Python编程复习\"},{\"children\":[{\"name\":\"学习监督学习与无监督学习的基本概念，了解常见算法如线性回归、KNN等。\"}],\"name\":\"机器学习入门\"},{\"children\":[{\"name\":\"使用Scikit-learn实现简单的分类任务，如鸢尾花数据集分类。\"}],\"name\":\"Scikit-learn实践\"},{\"children\":[{\"name\":\"学习神经网络基本结构，包括神经元、激活函数、前向传播等概念。\"}],\"name\":\"神经网络初步\"},{\"children\":[{\"name\":\"搭建第一个神经网络模型，使用Keras在MNIST数据集上进行手写数字识别。\"}],\"name\":\"TensorFlow/Keras入门\"}],\"name\":\"其他\"}],\"name\":\"AI基础概念学习学习计划\"}]', '2026-01-07 09:34:19', '2026-01-07 09:34:19', 50);
INSERT INTO `mind_map` VALUES (44, 'Nest.js学习计划思维导图', '[{\"children\":[{\"children\":[{\"children\":[{\"name\":\"学习 Nest.js 框架的基本概念、架构设计思想（基于 Angular 的模块化理念），安装 Node.js 和 Nest CLI，创建第一个 Nest.js 项目，理解项目目录结构。\"}],\"name\":\"Nest.js 简介与环境搭建\"},{\"children\":[{\"name\":\"复习 TypeScript 的核心特性：接口、类、装饰器、泛型等，重点掌握装饰器在 Nest.js 中的应用机制。\"}],\"name\":\"TypeScript 基础回顾\"},{\"children\":[{\"name\":\"学习 Nest.js 中的 Controller 概念，使用 @Controller、@Get、@Post 等装饰器定义路由，处理 HTTP 请求并返回响应。\"}],\"name\":\"控制器与路由\"},{\"children\":[{\"name\":\"掌握如何获取路径参数、查询参数和请求体数据，结合 DTO 和管道进行基本的数据验证。\"}],\"name\":\"请求参数与验证\"},{\"children\":[{\"name\":\"理解 Service 的作用，使用 @Injectable 实现业务逻辑封装，并通过构造函数注入实现依赖管理。\"}],\"name\":\"服务与依赖注入\"},{\"children\":[{\"name\":\"学习 @Module 装饰器的使用，组织 Controllers 和 Providers，构建可复用的模块结构。\"}],\"name\":\"模块化开发\"},{\"children\":[{\"name\":\"引入 TypeORM，配置 PostgreSQL/MySQL 连接，定义实体类，实现基本的 CRUD 操作。\"}],\"name\":\"数据库集成（TypeORM）\"},{\"children\":[{\"name\":\"使用 Repository 模式封装数据库操作，提升代码可维护性与测试性。\"}],\"name\":\"仓储模式与数据访问层\"},{\"children\":[{\"name\":\"编写自定义中间件处理日志、CORS 等全局任务；使用拦截器实现请求响应的预处理和后处理。\"}],\"name\":\"中间件与拦截器\"},{\"children\":[{\"name\":\"创建全局异常过滤器，统一处理应用程序中的错误，返回标准化错误响应。\"}],\"name\":\"异常过滤器\"},{\"children\":[{\"name\":\"开发自定义管道进行数据验证和类型转换，结合 class-validator 使用内置管道。\"}],\"name\":\"管道与数据转换\"},{\"children\":[{\"name\":\"实现 AuthGuard 控制访问权限，集成 JWT 概念，为后续鉴权做准备。\"}],\"name\":\"守卫与身份认证基础\"},{\"children\":[{\"name\":\"集成 Passport 和 JwtStrategy，完成用户登录、生成 Token 及保护受控接口。\"}],\"name\":\"JWT 认证实现\"},{\"children\":[{\"name\":\"构建 User 实体、Service 和 Controller，实现注册、登录、信息获取等功能。\"}],\"name\":\"用户模块开发实践\"},{\"children\":[{\"name\":\"集成 Swagger UI，使用装饰器为 API 自动生成交互式文档。\"}],\"name\":\"API 文档生成（Swagger）\"},{\"children\":[{\"name\":\"配置 Redis 缓存，使用 CacheModule 提升接口性能，理解缓存策略。\"}],\"name\":\"缓存机制（Redis）\"},{\"children\":[{\"name\":\"了解 Nest.js 对微服务的支持，使用 MQTT 或 gRPC 构建简单服务间通信。\"}],\"name\":\"微服务入门（可选）\"},{\"children\":[{\"name\":\"编写单元测试和服务测试，使用 Jest 进行端到端测试，确保代码质量。\"}],\"name\":\"测试策略（单元与E2E）\"},{\"children\":[{\"name\":\"进行代码结构优化，打包应用，部署到服务器（如 VPS 或 Heroku），配置 PM2 守护进程。\"}],\"name\":\"代码优化与部署\"}],\"name\":\"其他\"},{\"children\":[{\"children\":[{\"name\":\"综合运用所学知识，开发一个包含文章管理、用户认证、评论功能的完整 Nest.js 应用。\"}],\"name\":\"博客系统\"}],\"name\":\"项目实战\"}],\"name\":\"Nest.js 简介与环境搭建学习计划\"}]', '2026-01-07 10:01:17', '2026-01-07 10:01:17', 51);

-- ----------------------------
-- Table structure for study_plan
-- ----------------------------
DROP TABLE IF EXISTS `study_plan`;
CREATE TABLE `study_plan`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `day` int NOT NULL,
  `order_in_day` int NOT NULL,
  `duration` int NOT NULL,
  `completed` tinyint(1) NULL DEFAULT 0,
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `complete_time` datetime NULL DEFAULT NULL,
  `category_id` bigint NULL DEFAULT NULL,
  `focus` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `priority` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'medium',
  `total_days` int NULL DEFAULT 30,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_study_plan_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_study_plan_day`(`day` ASC) USING BTREE,
  INDEX `idx_study_plan_completed`(`completed` ASC) USING BTREE,
  CONSTRAINT `study_plan_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `study_plan_category` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 384 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of study_plan
-- ----------------------------
INSERT INTO `study_plan` VALUES (511, 'Python简介与环境搭建', '学习Python语言的特点、应用领域，安装Python解释器和IDE（如PyCharm或VS Code），配置开发环境。', 1, 1, 60, 1, '2026-01-06 11:50:14', '2026-01-06 17:00:17', '2026-01-06 17:00:17', 41, '环境搭建与入门', 'high', 7);
INSERT INTO `study_plan` VALUES (512, '变量与数据类型', '掌握Python中的基本数据类型（整数、浮点数、字符串、布尔值），学习变量的定义与使用。', 1, 2, 90, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '变量与数据类型', 'high', 7);
INSERT INTO `study_plan` VALUES (513, '运算符与表达式', '学习算术、比较、逻辑等运算符的使用，理解表达式的求值顺序。', 2, 1, 75, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '运算符基础', 'medium', 7);
INSERT INTO `study_plan` VALUES (514, '输入与输出', '掌握input()和print()函数的使用，进行简单的交互式程序编写。', 2, 2, 45, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, 'IO操作入门', 'medium', 7);
INSERT INTO `study_plan` VALUES (515, '条件语句', '学习if、elif、else语句的语法，编写基于条件判断的程序。', 3, 1, 90, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '条件控制流程', 'high', 7);
INSERT INTO `study_plan` VALUES (516, '简单项目：猜数字游戏', '综合运用变量、输入输出和条件语句，编写一个基础的猜数字小游戏。', 3, 2, 60, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '实战：猜数字', 'high', 7);
INSERT INTO `study_plan` VALUES (517, '循环结构', '学习while和for循环的语法，理解循环控制关键字break和continue。', 4, 1, 90, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '循环语法', 'high', 7);
INSERT INTO `study_plan` VALUES (518, '列表与元组', '掌握列表和元组的定义、访问、切片及常用方法，理解可变与不可变序列的区别。', 4, 2, 75, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '序列类型基础', 'medium', 7);
INSERT INTO `study_plan` VALUES (519, '字符串操作', '学习字符串的常用方法，如split、join、replace、strip等，进行文本处理练习。', 5, 1, 60, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '字符串处理', 'medium', 7);
INSERT INTO `study_plan` VALUES (520, '字典与集合', '掌握字典的键值对操作和集合的去重特性，理解其应用场景。', 5, 2, 75, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '映射与集合', 'medium', 7);
INSERT INTO `study_plan` VALUES (521, '函数定义与调用', '学习如何定义函数、传递参数、返回值，理解局部与全局变量。', 6, 1, 90, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '函数基础', 'high', 7);
INSERT INTO `study_plan` VALUES (522, '模块与标准库介绍', '了解模块的概念，学习导入和使用标准库（如math、random）。', 6, 2, 60, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '模块化编程', 'low', 7);
INSERT INTO `study_plan` VALUES (523, '综合项目：简易记事本', '结合所学知识，编写一个可在控制台增删改查笔记的简易记事本程序。', 7, 1, 120, 0, '2026-01-06 11:50:14', '2026-01-06 11:50:14', NULL, 41, '综合实战项目', 'high', 7);
INSERT INTO `study_plan` VALUES (525, '了解她的兴趣爱好', '花时间与她交流，询问她喜欢的电影、音乐、食物和活动，记录下来以便后续计划惊喜。', 1, 1, 30, 1, '2026-01-06 11:59:24', '2026-01-06 17:00:16', '2026-01-06 17:00:16', 42, '了解她的喜好', 'high', 5);
INSERT INTO `study_plan` VALUES (526, '倾听并给予关注', '练习积极倾听，不打断她说话，用眼神交流和回应表示关心，让她感受到被重视。', 1, 2, 25, 0, '2026-01-06 11:59:24', '2026-01-06 11:59:24', NULL, 42, '专注倾听', 'medium', 5);
INSERT INTO `study_plan` VALUES (527, '准备温馨小礼物', '根据她的喜好挑选一份小礼物（如手写卡片、她爱吃的零食），表达你的心意。', 2, 1, 40, 0, '2026-01-06 11:59:24', '2026-01-06 11:59:24', NULL, 42, '送贴心小礼', 'high', 5);
INSERT INTO `study_plan` VALUES (528, '安排一次浪漫约会', '策划一次她感兴趣的活动，如看星空、野餐或参观展览，注重细节和氛围营造。', 2, 2, 60, 0, '2026-01-06 11:59:24', '2026-01-06 11:59:24', NULL, 42, '策划浪漫约', 'high', 5);
INSERT INTO `study_plan` VALUES (529, '赞美她的优点', '真诚地赞美她的外貌、性格或努力，避免敷衍，让她感受到你的欣赏。', 3, 1, 20, 0, '2026-01-06 11:59:24', '2026-01-06 11:59:24', NULL, 42, '真诚赞美', 'medium', 5);
INSERT INTO `study_plan` VALUES (530, '为她做一件小事', '主动帮她完成一项日常事务，如整理房间、带早餐，体现体贴与关怀。', 3, 2, 35, 0, '2026-01-06 11:59:25', '2026-01-06 11:59:25', NULL, 42, '贴心小举动', 'medium', 5);
INSERT INTO `study_plan` VALUES (531, '学习她的情绪语言', '观察她在不同情绪下的反应，学会识别她的需求和压力信号，及时安慰。', 4, 1, 30, 0, '2026-01-06 11:59:25', '2026-01-06 11:59:25', NULL, 42, '理解情绪变化', 'low', 5);
INSERT INTO `study_plan` VALUES (532, '创造共同回忆', '一起做一件新鲜事，如DIY手工、短途旅行，增强情感连接。', 4, 2, 50, 0, '2026-01-06 11:59:25', '2026-01-06 11:59:25', NULL, 42, '共创美好回忆', 'medium', 5);
INSERT INTO `study_plan` VALUES (533, '表达爱与感激', '用语言或文字告诉她你有多珍惜她，回顾这几天的努力并感谢她的陪伴。', 5, 1, 25, 0, '2026-01-06 11:59:25', '2026-01-06 11:59:25', NULL, 42, '表达爱意', 'high', 5);
INSERT INTO `study_plan` VALUES (534, '制定长期取悦计划', '总结前四天经验，列出可持续的关爱行为清单，形成习惯而非一时之举。', 5, 2, 35, 0, '2026-01-06 11:59:25', '2026-01-06 11:59:25', NULL, 42, '建立长久关怀', 'low', 5);
INSERT INTO `study_plan` VALUES (535, 'Introduction to Basics', 'Review fundamental concepts and establish a strong foundation for upcoming topics.', 1, 1, 60, 1, '2026-01-06 13:41:28', '2026-01-06 16:55:09', '2026-01-06 16:55:09', 43, 'Foundational knowledge', 'high', 5);
INSERT INTO `study_plan` VALUES (536, 'Practice Exercises', 'Solve beginner-level problems related to the introduced concepts.', 1, 2, 45, 0, '2026-01-06 13:41:28', '2026-01-06 13:41:28', NULL, 43, 'Application practice', 'medium', 5);
INSERT INTO `study_plan` VALUES (537, 'Review and Reflect', 'Summarize key takeaways from the day and identify areas for improvement.', 1, 3, 30, 0, '2026-01-06 13:41:28', '2026-01-06 13:41:28', NULL, 43, 'Daily reflection', 'low', 5);
INSERT INTO `study_plan` VALUES (538, 'Intermediate Concepts', 'Study more complex ideas building on Day 1 material.', 2, 1, 75, 0, '2026-01-06 13:41:28', '2026-01-06 13:41:28', NULL, 43, 'Core topic deep dive', 'high', 5);
INSERT INTO `study_plan` VALUES (539, 'Interactive Problem Set', 'Work through guided problems with step-by-step solutions.', 2, 2, 60, 0, '2026-01-06 13:41:28', '2026-01-06 13:41:28', NULL, 43, 'Guided practice', 'medium', 5);
INSERT INTO `study_plan` VALUES (540, 'Peer Discussion', 'Engage in a study group or online forum to discuss challenges.', 2, 3, 30, 0, '2026-01-06 13:41:29', '2026-01-06 13:41:29', NULL, 43, 'Collaborative learning', 'medium', 5);
INSERT INTO `study_plan` VALUES (541, 'Advanced Applications', 'Explore real-world use cases and advanced implementations.', 3, 1, 90, 0, '2026-01-06 13:41:29', '2026-01-06 13:41:29', NULL, 43, 'Real-world usage', 'high', 5);
INSERT INTO `study_plan` VALUES (542, 'Mini Project Work', 'Begin a small hands-on project integrating learned concepts.', 3, 2, 60, 0, '2026-01-06 13:41:29', '2026-01-06 13:41:29', NULL, 43, 'Project initiation', 'medium', 5);
INSERT INTO `study_plan` VALUES (543, 'Progress Check Quiz', 'Take a short quiz to evaluate understanding of Days 1–3.', 3, 3, 30, 0, '2026-01-06 13:41:29', '2026-01-06 13:41:29', NULL, 43, 'Knowledge assessment', 'high', 5);
INSERT INTO `study_plan` VALUES (544, 'Project Development', 'Continue working on the mini project with focus on implementation details.', 4, 1, 120, 0, '2026-01-06 13:41:29', '2026-01-06 13:41:29', NULL, 43, 'Project execution', 'high', 5);
INSERT INTO `study_plan` VALUES (545, 'Error Debugging Session', 'Identify and resolve issues in project code or logic.', 4, 2, 45, 0, '2026-01-06 13:41:29', '2026-01-06 13:41:29', NULL, 43, 'Troubleshooting', 'medium', 5);
INSERT INTO `study_plan` VALUES (546, 'Concept Reinforcement', 'Revisit challenging topics based on quiz and project feedback.', 4, 3, 30, 0, '2026-01-06 13:41:29', '2026-01-06 13:41:29', NULL, 43, 'Targeted review', 'low', 5);
INSERT INTO `study_plan` VALUES (547, 'Final Review', 'Comprehensive recap of all topics covered during the plan.', 5, 1, 60, 0, '2026-01-06 13:41:29', '2026-01-06 13:41:29', NULL, 43, 'Full revision', 'medium', 5);
INSERT INTO `study_plan` VALUES (548, 'Project Presentation Prep', 'Prepare summary and slides for presenting the mini project.', 5, 2, 45, 0, '2026-01-06 13:41:29', '2026-01-06 13:41:29', NULL, 43, 'Presentation skills', 'medium', 5);
INSERT INTO `study_plan` VALUES (549, 'Feedback and Closure', 'Submit project, receive feedback, and plan next steps.', 5, 3, 30, 0, '2026-01-06 13:41:29', '2026-01-06 13:41:29', NULL, 43, 'Plan closure', 'low', 5);
INSERT INTO `study_plan` VALUES (550, 'PS界面介绍与基本操作', '学习Photoshop的工作区布局，熟悉工具栏、图层面板、属性面板等基本界面元素；掌握新建文件、保存、撤销等基础操作。', 1, 1, 60, 1, '2026-01-06 13:48:42', '2026-01-06 17:00:19', '2026-01-06 17:00:19', 44, '熟悉PS基础界面', 'high', 10);
INSERT INTO `study_plan` VALUES (551, '图像基础与视图控制', '了解分辨率、像素、画布大小等概念；练习缩放、平移、参考线和标尺的使用。', 1, 2, 45, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '掌握图像视图控制', 'medium', 10);
INSERT INTO `study_plan` VALUES (552, '选区工具详解', '学习矩形选框、套索、魔棒等选区工具的使用方法，练习创建和修改选区。', 2, 1, 60, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '掌握选区工具使用', 'high', 10);
INSERT INTO `study_plan` VALUES (553, '选区编辑与应用', '练习选区的羽化、扩展、反选等操作，并应用于图像抠图和局部调整。', 2, 2, 60, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '选区高级编辑技巧', 'medium', 10);
INSERT INTO `study_plan` VALUES (554, '图层基础与管理', '理解图层的概念，学习创建、重命名、删除、合并图层，掌握图层顺序和透明度调整。', 3, 1, 60, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '掌握图层基本操作', 'high', 10);
INSERT INTO `study_plan` VALUES (555, '图层样式与混合模式', '学习添加阴影、发光等图层样式，了解常见混合模式的作用与应用场景。', 3, 2, 60, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '图层样式与混合', 'medium', 10);
INSERT INTO `study_plan` VALUES (556, '画笔与绘图工具', '熟悉画笔工具设置，自定义笔刷，练习手绘与涂鸦技巧。', 4, 1, 50, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '掌握画笔工具使用', 'medium', 10);
INSERT INTO `study_plan` VALUES (557, '渐变与填充工具', '学习使用渐变工具制作色彩过渡效果，掌握前景色/背景色填充技巧。', 4, 2, 40, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '渐变与填充应用', 'low', 10);
INSERT INTO `study_plan` VALUES (558, '文字工具与排版', '学习添加点文字和区域文字，设置字体、大小、颜色，进行简单排版设计。', 5, 1, 50, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '文字输入与排版', 'medium', 10);
INSERT INTO `study_plan` VALUES (559, '路径与钢笔工具入门', '了解路径概念，练习使用钢笔工具绘制直线和曲线路径。', 5, 2, 70, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '钢笔工具基础绘制', 'high', 10);
INSERT INTO `study_plan` VALUES (560, '钢笔工具进阶练习', '通过临摹图标或轮廓，提升钢笔工具的精准绘制能力。', 6, 1, 90, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '钢笔工具精准绘制', 'high', 10);
INSERT INTO `study_plan` VALUES (561, '蒙版基础（图层蒙版）', '学习图层蒙版的原理与使用方法，实现非破坏性图像显示控制。', 6, 2, 60, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '图层蒙版应用', 'medium', 10);
INSERT INTO `study_plan` VALUES (562, '调整图层与色彩校正', '掌握亮度/对比度、色阶、曲线等调整图层的使用，进行图像调色。', 7, 1, 70, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '图像调色技术', 'medium', 10);
INSERT INTO `study_plan` VALUES (563, '滤镜基础与常用特效', '了解滤镜库，练习模糊、锐化、风格化等常用滤镜的应用。', 7, 2, 50, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '常用滤镜应用', 'low', 10);
INSERT INTO `study_plan` VALUES (564, '图像修饰工具', '学习使用污点修复画笔、仿制图章、内容感知填充等工具进行图像修复。', 8, 1, 60, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '图像修复技巧', 'medium', 10);
INSERT INTO `study_plan` VALUES (565, '综合案例：海报设计初探', '结合所学知识，设计一张简单的宣传海报，整合图层、文字、效果等元素。', 8, 2, 90, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '海报设计实践', 'high', 10);
INSERT INTO `study_plan` VALUES (566, '动作与批处理入门', '学习录制和使用动作，对多张图片进行批量处理操作。', 9, 1, 50, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '自动化批处理', 'low', 10);
INSERT INTO `study_plan` VALUES (567, '导出与文件格式', '掌握不同格式（JPG、PNG、PSD）的导出设置及适用场景。', 9, 2, 40, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '文件导出设置', 'medium', 10);
INSERT INTO `study_plan` VALUES (568, '综合项目实战', '独立完成一个完整设计项目，如社交媒体封面图或产品修图，综合运用各项技能。', 10, 1, 120, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '综合项目实践', 'high', 10);
INSERT INTO `study_plan` VALUES (569, '复习与知识点梳理', '回顾前9天所学内容，整理笔记，查漏补缺，巩固关键技能点。', 10, 2, 60, 0, '2026-01-06 13:48:42', '2026-01-06 13:48:42', NULL, 44, '全面复习总结', 'medium', 10);
INSERT INTO `study_plan` VALUES (571, 'PostgreSQL 简介与安装', '了解 PostgreSQL 的基本概念、历史背景及其与其他数据库的对比。在本地系统（Windows/macOS/Linux）上安装 PostgreSQL 并完成初始配置，使用 psql 验证安装成功。', 1, 1, 90, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '安装与环境配置', 'high', 10);
INSERT INTO `study_plan` VALUES (572, '基本 SQL 语法入门', '学习 SELECT、INSERT、UPDATE、DELETE 语句的基本用法，使用示例数据库执行简单操作，熟悉 psql 命令行工具。', 1, 2, 60, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '基础SQL操作', 'high', 10);
INSERT INTO `study_plan` VALUES (573, '数据库与表的创建', '学习 CREATE DATABASE 和 CREATE TABLE 语句，掌握数据类型（如 VARCHAR、INT、DATE）、主键、NOT NULL 约束的使用。', 2, 1, 75, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '建库建表', 'high', 10);
INSERT INTO `study_plan` VALUES (574, '约束与索引初步', '理解唯一约束、外键约束的作用，并创建简单索引提升查询效率，实践 ALTER TABLE 修改表结构。', 2, 2, 45, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '约束与索引', 'medium', 10);
INSERT INTO `study_plan` VALUES (575, '高级查询：WHERE 与 JOIN', '深入使用 WHERE 条件过滤数据，练习 INNER JOIN、LEFT JOIN 查询多表关联数据，理解笛卡尔积问题。', 3, 1, 90, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '多表连接查询', 'high', 10);
INSERT INTO `study_plan` VALUES (576, '聚合函数与 GROUP BY', '学习 COUNT、SUM、AVG、MIN、MAX 等聚合函数，结合 GROUP BY 和 HAVING 进行数据分组统计。', 3, 2, 60, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '数据聚合分析', 'medium', 10);
INSERT INTO `study_plan` VALUES (577, '子查询与 CTE', '掌握嵌套子查询的使用场景，学习使用 Common Table Expressions (CTE) 提高复杂查询的可读性。', 4, 1, 75, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '子查询与CTE', 'medium', 10);
INSERT INTO `study_plan` VALUES (578, '窗口函数入门', '了解 ROW_NUMBER、RANK、LEAD、LAG 等窗口函数，应用于排序和前后行数据比较场景。', 4, 2, 75, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '窗口函数应用', 'medium', 10);
INSERT INTO `study_plan` VALUES (579, '视图与物化视图', '创建普通视图封装复杂查询，了解物化视图的使用场景及刷新机制。', 5, 1, 60, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '视图管理', 'medium', 10);
INSERT INTO `study_plan` VALUES (580, '用户权限与角色管理', '创建角色与用户，分配 LOGIN 权限，实践 GRANT 和 REVOKE 对表的访问控制。', 5, 2, 60, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '权限控制', 'low', 10);
INSERT INTO `study_plan` VALUES (581, '事务与并发控制', '理解 BEGIN、COMMIT、ROLLBACK 的作用，实验脏读、不可重复读现象，掌握事务隔离级别设置。', 6, 1, 90, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '事务处理', 'high', 10);
INSERT INTO `study_plan` VALUES (582, 'JSON 数据类型操作', '学习 PostgreSQL 中的 JSON 和 JSONB 类型，使用 ->、->>、#> 等操作符提取和查询 JSON 数据。', 6, 2, 60, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, 'JSON数据处理', 'medium', 10);
INSERT INTO `study_plan` VALUES (583, '性能优化与执行计划', '使用 EXPLAIN 和 EXPLAIN ANALYZE 查看查询执行计划，识别慢查询并优化索引策略。', 7, 1, 90, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '查询性能调优', 'high', 10);
INSERT INTO `study_plan` VALUES (584, '备份与恢复策略', '使用 pg_dump 和 pg_restore 进行逻辑备份，了解物理备份的基本方法与 PITR 概念。', 7, 2, 60, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '数据备份恢复', 'medium', 10);
INSERT INTO `study_plan` VALUES (585, 'PL/pgSQL 基础编程', '编写简单的存储过程和函数，使用变量、条件判断（IF）、循环（LOOP）实现业务逻辑。', 8, 1, 90, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '存储过程开发', 'low', 10);
INSERT INTO `study_plan` VALUES (586, '触发器实践', '创建触发器自动记录表变更日志，理解 BEFORE/AFTER、INSERT/UPDATE/DELETE 触发时机。', 8, 2, 60, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '触发器实现', 'low', 10);
INSERT INTO `study_plan` VALUES (587, '项目实战：构建博客系统数据库', '设计博客系统的数据库模型（用户、文章、评论），实现所有表结构与关系，并填充测试数据。', 9, 1, 120, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '项目设计建模', 'high', 10);
INSERT INTO `study_plan` VALUES (588, '项目查询功能实现', '为博客系统编写复杂查询，包括热门文章排行、用户发文统计、评论嵌套查询等。', 9, 2, 90, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '项目查询开发', 'high', 10);
INSERT INTO `study_plan` VALUES (589, '复习与知识梳理', '回顾前九天所学知识点，整理笔记，查漏补缺，重点复习薄弱环节如窗口函数与事务机制。', 10, 1, 90, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '知识体系梳理', 'medium', 10);
INSERT INTO `study_plan` VALUES (590, '综合测试与结业练习', '完成一套涵盖全部主题的模拟试题，包括设计题、SQL 编写与性能优化建议，自我评估学习成果。', 10, 2, 90, 0, '2026-01-06 16:37:59', '2026-01-06 16:37:59', NULL, 45, '综合能力检测', 'high', 10);
INSERT INTO `study_plan` VALUES (591, '化学基本概念与物质分类', '学习物质的分类（纯净物、混合物、单质、化合物）、物理变化与化学变化的区别，掌握常见物质的性质和用途。', 1, 1, 60, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '物质分类基础', 'high', 10);
INSERT INTO `study_plan` VALUES (592, '原子结构初步', '学习原子的构成（质子、中子、电子）、原子序数、质量数的概念，理解元素符号的含义。', 1, 2, 45, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '原子组成', 'medium', 10);
INSERT INTO `study_plan` VALUES (593, '化学式与化合价', '掌握常见元素的化合价，学会书写简单化合物的化学式，如H₂O、CO₂、NaCl等。', 2, 1, 50, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '化学式书写', 'high', 10);
INSERT INTO `study_plan` VALUES (594, '化学方程式基础', '理解化学方程式的含义，学习如何配平简单的化学方程式，如氢气燃烧反应。', 2, 2, 60, 1, '2026-01-06 16:51:59', '2026-01-06 16:57:15', '2026-01-06 16:57:15', 46, '方程式配平', 'high', 10);
INSERT INTO `study_plan` VALUES (595, '元素周期表入门', '认识元素周期表的结构，了解周期与族的划分，掌握前20号元素的位置与符号。', 3, 1, 55, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '周期表结构', 'medium', 10);
INSERT INTO `study_plan` VALUES (596, '金属与非金属性质对比', '学习典型金属（如钠、铁）和非金属（如氧、氯）的物理和化学性质差异。', 3, 2, 45, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '金属性对比', 'low', 10);
INSERT INTO `study_plan` VALUES (597, '离子键与共价键', '理解离子键和共价键的形成原理，举例说明NaCl和H₂O中的化学键类型。', 4, 1, 60, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '化学键类型', 'high', 10);
INSERT INTO `study_plan` VALUES (598, '分子极性与物质状态', '学习分子极性的判断方法，了解其对物质熔沸点和溶解性的影响。', 4, 2, 40, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '分子极性', 'medium', 10);
INSERT INTO `study_plan` VALUES (599, '酸碱盐基础知识', '掌握酸、碱、盐的定义与常见实例，学习pH值的基本概念。', 5, 1, 50, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '酸碱盐入门', 'high', 10);
INSERT INTO `study_plan` VALUES (600, '复分解反应条件', '学习复分解反应发生的条件（生成沉淀、气体或水），练习判断反应能否进行。', 5, 2, 50, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '复分解条件', 'medium', 10);
INSERT INTO `study_plan` VALUES (601, '氧化还原反应初步', '理解氧化与还原的概念，学会从电子转移角度分析简单氧化还原反应。', 6, 1, 60, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '氧化还原基础', 'high', 10);
INSERT INTO `study_plan` VALUES (602, '常见氧化剂与还原剂', '记忆常见的氧化剂（如氧气、高锰酸钾）和还原剂（如碳、氢气）及其应用。', 6, 2, 40, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '常见氧化还原剂', 'medium', 10);
INSERT INTO `study_plan` VALUES (603, '气体摩尔体积与计算', '学习标准状况下气体摩尔体积（22.4 L/mol），进行相关计算练习。', 7, 1, 55, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '气体摩尔体积', 'medium', 10);
INSERT INTO `study_plan` VALUES (604, '化学计量在反应中的应用', '根据化学方程式进行质量、物质的量之间的换算训练。', 7, 2, 60, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '化学计量计算', 'high', 10);
INSERT INTO `study_plan` VALUES (605, '溶液与浓度计算', '学习溶液的组成，掌握质量分数和物质的量浓度的计算方法。', 8, 1, 50, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '溶液浓度', 'medium', 10);
INSERT INTO `study_plan` VALUES (606, '溶解度与饱和溶液', '理解溶解度概念，区分饱和、不饱和与过饱和溶液。', 8, 2, 40, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '溶解度概念', 'low', 10);
INSERT INTO `study_plan` VALUES (607, '化学反应速率影响因素', '学习浓度、温度、催化剂对反应速率的影响，并举例说明。', 9, 1, 45, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '反应速率因素', 'medium', 10);
INSERT INTO `study_plan` VALUES (608, '化学平衡初步', '了解可逆反应与化学平衡状态的特征，知道平衡是动态的。', 9, 2, 55, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '化学平衡概念', 'medium', 10);
INSERT INTO `study_plan` VALUES (609, '综合复习一：物质结构与化学键', '回顾前四天内容，重点复习原子结构、元素周期表、化学键类型。', 10, 1, 50, 1, '2026-01-06 16:51:59', '2026-01-06 16:53:04', '2026-01-06 16:53:04', 46, '结构复习', 'high', 10);
INSERT INTO `study_plan` VALUES (610, '综合复习二：反应类型与计算', '复习化学方程式、氧化还原、酸碱盐及化学计量计算题。', 10, 2, 60, 0, '2026-01-06 16:51:59', '2026-01-06 16:51:59', NULL, 46, '反应与计算', 'high', 10);
INSERT INTO `study_plan` VALUES (611, '了解抗日战争背景', '学习抗日战争爆发前的中国与日本历史背景，包括九一八事变、华北事变等重要事件。', 1, 1, 60, 1, '2026-01-06 17:00:02', '2026-01-06 17:00:47', '2026-01-06 17:00:47', 47, '战争背景知识', 'high', 10);
INSERT INTO `study_plan` VALUES (612, '观看纪录片《抗战》第一集', '通过权威纪录片了解抗日战争的宏观进程，增强直观认识。', 1, 2, 45, 1, '2026-01-06 17:00:02', '2026-01-06 17:00:49', '2026-01-06 17:00:49', 47, '纪录片学习', 'medium', 10);
INSERT INTO `study_plan` VALUES (613, '阅读相关史料摘要', '阅读《中国近代史》中关于抗日战争初期的章节，做简要笔记。', 1, 3, 30, 1, '2026-01-06 17:00:02', '2026-01-06 17:00:48', '2026-01-06 17:00:48', 47, '史料阅读', 'low', 10);
INSERT INTO `study_plan` VALUES (614, '七七事变与全面抗战', '深入学习卢沟桥事变的经过及其引发全国抗战的意义。', 2, 1, 50, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '七七事变分析', 'high', 10);
INSERT INTO `study_plan` VALUES (615, '小组讨论或撰写心得', '总结前一天所学，撰写300字学习心得，梳理关键时间线。', 2, 2, 30, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '学习总结', 'medium', 10);
INSERT INTO `study_plan` VALUES (616, '拓展阅读：伪满洲国成立', '了解日本在中国东北建立伪政权的过程及其影响。', 2, 3, 25, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '伪满洲国研究', 'low', 10);
INSERT INTO `study_plan` VALUES (617, '正面战场主要战役（上）', '学习淞沪会战、太原会战的过程与战略意义。', 3, 1, 60, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '正面战场战役', 'high', 10);
INSERT INTO `study_plan` VALUES (618, '地图标注作战路线', '在历史地图上标出主要战役地点，理解地理因素对抗战的影响。', 3, 2, 30, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '战区地图练习', 'medium', 10);
INSERT INTO `study_plan` VALUES (619, '观看战役动画演示', '通过可视化资源了解战役动态过程，加深记忆。', 3, 3, 20, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '动画辅助学习', 'low', 10);
INSERT INTO `study_plan` VALUES (620, '敌后战场与游击战', '学习八路军、新四军的敌后作战策略与百团大战。', 4, 1, 55, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '游击战研究', 'high', 10);
INSERT INTO `study_plan` VALUES (621, '阅读回忆录选段', '阅读抗战老兵回忆录，体会战争中的人文视角。', 4, 2, 35, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '口述历史阅读', 'medium', 10);
INSERT INTO `study_plan` VALUES (622, '整理关键词时间轴', '制作从1931到1937年的关键事件时间轴。', 4, 3, 25, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '时间轴整理', 'low', 10);
INSERT INTO `study_plan` VALUES (623, '南京大屠杀与战争罪行', '系统学习南京大屠杀的历史事实、国际反应与证据资料。', 5, 1, 60, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '南京大屠杀研究', 'high', 10);
INSERT INTO `study_plan` VALUES (624, '观看相关影视片段（节选）', '观看《南京！南京！》或《东京审判》节选，注意历史还原度。', 5, 2, 40, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '影视片段学习', 'medium', 10);
INSERT INTO `study_plan` VALUES (625, '撰写反思短文', '围绕战争暴行与和平价值写一篇200字反思。', 5, 3, 20, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '反思写作', 'low', 10);
INSERT INTO `study_plan` VALUES (626, '抗战中的国际合作', '学习苏联援华、飞虎队、滇缅公路等国际援助内容。', 6, 1, 50, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '国际援助研究', 'medium', 10);
INSERT INTO `study_plan` VALUES (627, '分析美国政策转变', '从门户开放到对日制裁，理解美国在抗战中的角色演变。', 6, 2, 35, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '外交政策分析', 'medium', 10);
INSERT INTO `study_plan` VALUES (628, '查阅原始档案图片', '浏览抗战时期新闻照片与外交文件影印件，提升史料意识。', 6, 3, 25, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '档案图像浏览', 'low', 10);
INSERT INTO `study_plan` VALUES (629, '文化抗战与宣传动员', '了解抗战时期的文学、戏剧、报刊如何服务民族救亡。', 7, 1, 45, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '文化抗战研究', 'medium', 10);
INSERT INTO `study_plan` VALUES (630, '欣赏抗战歌曲', '聆听《义勇军进行曲》《黄河大合唱》等，理解音乐鼓舞作用。', 7, 2, 30, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '抗战音乐欣赏', 'low', 10);
INSERT INTO `study_plan` VALUES (631, '创作一幅主题手抄报', '以“全民抗战”为主题，绘制一页图文并茂的手抄报。', 7, 3, 40, 0, '2026-01-06 17:00:02', '2026-01-06 17:00:02', NULL, 47, '创意表达', 'medium', 10);
INSERT INTO `study_plan` VALUES (632, '抗战后期局势演变', '学习豫湘桂战役、日本战略收缩及中国战场反攻准备。', 8, 1, 55, 0, '2026-01-06 17:00:03', '2026-01-06 17:00:03', NULL, 47, '后期战局分析', 'high', 10);
INSERT INTO `study_plan` VALUES (633, '阅读《开罗宣言》原文', '理解战后秩序安排与中国国际地位提升的法律基础。', 8, 2, 30, 0, '2026-01-06 17:00:03', '2026-01-06 17:00:03', NULL, 47, '国际文件研读', 'medium', 10);
INSERT INTO `study_plan` VALUES (634, '比较不同史料记载', '对比两岸及日本教科书对同一事件的叙述差异。', 8, 3, 25, 0, '2026-01-06 17:00:03', '2026-01-06 17:00:03', NULL, 47, '史料对比分析', 'low', 10);
INSERT INTO `study_plan` VALUES (635, '日本投降与胜利意义', '学习日本无条件投降过程、受降仪式及抗战胜利的历史意义。', 9, 1, 50, 0, '2026-01-06 17:00:03', '2026-01-06 17:00:03', NULL, 47, '胜利历程解析', 'high', 10);
INSERT INTO `study_plan` VALUES (636, '观看纪念活动视频', '观看国家公祭日或抗战胜利纪念活动视频，感受历史传承。', 9, 2, 35, 0, '2026-01-06 17:00:03', '2026-01-06 17:00:03', NULL, 47, '纪念仪式观摩', 'medium', 10);
INSERT INTO `study_plan` VALUES (637, '整理全期学习笔记', '汇总10天学习内容，形成结构化知识框架。', 9, 3, 30, 0, '2026-01-06 17:00:03', '2026-01-06 17:00:03', NULL, 47, '笔记系统化', 'low', 10);
INSERT INTO `study_plan` VALUES (638, '综合测试与自我评估', '完成一份包含选择、简答和论述的模拟测试题。', 10, 1, 60, 0, '2026-01-06 17:00:03', '2026-01-06 17:00:03', NULL, 47, '学习成果检测', 'high', 10);
INSERT INTO `study_plan` VALUES (639, '分享学习收获', '向家人或朋友讲述自己学到的三个最重要知识点。', 10, 2, 30, 0, '2026-01-06 17:00:03', '2026-01-06 17:00:03', NULL, 47, '知识分享', 'medium', 10);
INSERT INTO `study_plan` VALUES (640, '制定后续学习方向', '列出感兴趣的主题如‘抗战中的女性’或‘战时教育’，规划延伸阅读。', 10, 3, 20, 0, '2026-01-06 17:00:03', '2026-01-06 17:00:03', NULL, 47, '未来学习规划', 'low', 10);
INSERT INTO `study_plan` VALUES (641, 'React基础概念与环境搭建', '学习React的基本概念，如组件、JSX语法，安装Node.js和npm，使用Create React App创建第一个项目。', 1, 1, 120, 0, '2026-01-07 09:22:14', '2026-01-07 09:22:14', NULL, 48, 'React基础与环境', 'high', 5);
INSERT INTO `study_plan` VALUES (642, 'HTML与CSS基础回顾', '复习HTML结构和CSS样式基础，为后续React组件样式打基础。', 1, 2, 60, 0, '2026-01-07 09:22:14', '2026-01-07 09:22:14', NULL, 48, '前端基础回顾', 'medium', 5);
INSERT INTO `study_plan` VALUES (643, 'JavaScript核心知识强化', '重点复习ES6+语法，包括箭头函数、解构赋值、模块化等，为React开发做准备。', 1, 3, 90, 0, '2026-01-07 09:22:15', '2026-01-07 09:22:15', NULL, 48, 'ES6+语法强化', 'high', 5);
INSERT INTO `study_plan` VALUES (644, 'React组件与Props学习', '理解函数组件和类组件的区别，学习如何使用props传递数据，编写可复用组件。', 2, 1, 120, 0, '2026-01-07 09:22:15', '2026-01-07 09:22:15', NULL, 48, '组件与Props', 'high', 5);
INSERT INTO `study_plan` VALUES (645, 'State与事件处理', '掌握useState Hook，学习如何在组件中管理状态和处理用户交互事件。', 2, 2, 90, 0, '2026-01-07 09:22:15', '2026-01-07 09:22:15', NULL, 48, 'State与事件', 'high', 5);
INSERT INTO `study_plan` VALUES (646, '练习：构建简单计数器应用', '综合运用组件、props和state，完成一个带加减功能的计数器应用。', 2, 3, 60, 0, '2026-01-07 09:22:15', '2026-01-07 09:22:15', NULL, 48, '计数器实战', 'medium', 5);
INSERT INTO `study_plan` VALUES (647, 'React条件渲染与列表渲染', '学习使用if语句、三元运算符进行条件渲染，以及使用map渲染列表。', 3, 1, 90, 0, '2026-01-07 09:22:16', '2026-01-07 09:22:16', NULL, 48, '条件与列表渲染', 'medium', 5);
INSERT INTO `study_plan` VALUES (648, '使用Effect Hook管理副作用', '学习useEffect的基本用法，实现组件挂载、更新时的数据获取与清理。', 3, 2, 90, 0, '2026-01-07 09:22:16', '2026-01-07 09:22:16', NULL, 48, 'Effect Hook应用', 'high', 5);
INSERT INTO `study_plan` VALUES (649, '项目实践：待办事项列表（上）', '开始构建待办事项应用，实现添加任务和展示列表功能。', 3, 3, 120, 0, '2026-01-07 09:22:17', '2026-01-07 09:22:17', NULL, 48, 'TodoList开发（1）', 'high', 5);
INSERT INTO `study_plan` VALUES (650, 'React组件生命周期与Hooks深入', '了解函数组件中的生命周期模拟，学习自定义Hook的创建与复用。', 4, 1, 90, 0, '2026-01-07 09:22:17', '2026-01-07 09:22:17', NULL, 48, 'Hooks深入', 'medium', 5);
INSERT INTO `study_plan` VALUES (651, 'React Router基础', '学习使用React Router实现页面导航，配置路由，实现多页面应用结构。', 4, 2, 90, 0, '2026-01-07 09:22:18', '2026-01-07 09:22:18', NULL, 48, '路由基础', 'medium', 5);
INSERT INTO `study_plan` VALUES (652, '项目实践：待办事项列表（下）', '完善待办事项应用，增加删除、标记完成功能，并使用路由区分视图。', 4, 3, 120, 0, '2026-01-07 09:22:18', '2026-01-07 09:22:18', NULL, 48, 'TodoList开发（2）', 'high', 5);
INSERT INTO `study_plan` VALUES (653, '性能优化与开发工具', '学习React DevTools使用，了解React.memo、useCallback等优化手段。', 5, 1, 90, 0, '2026-01-07 09:22:19', '2026-01-07 09:22:19', NULL, 48, '性能与调试', 'low', 5);
INSERT INTO `study_plan` VALUES (654, 'TypeScript与React结合（选学）', '初步了解TypeScript在React中的应用，为进阶学习铺垫。', 5, 2, 60, 0, '2026-01-07 09:22:20', '2026-01-07 09:22:20', NULL, 48, 'TS入门', 'low', 5);
INSERT INTO `study_plan` VALUES (655, '总结与项目展示', '回顾五天所学，整理学习笔记，部署React应用到GitHub Pages或Vercel。', 5, 3, 90, 0, '2026-01-07 09:22:20', '2026-01-07 09:22:20', NULL, 48, '总结与部署', 'medium', 5);
INSERT INTO `study_plan` VALUES (656, 'CSS基础语法与选择器', '学习CSS的基本语法结构，掌握常见选择器（如标签、类、ID、属性选择器）的使用方法，并通过简单练习应用这些选择器进行样式设置。', 1, 1, 90, 0, '2026-01-07 09:31:23', '2026-01-07 09:31:23', NULL, 49, 'CSS语法与选择器', 'high', 5);
INSERT INTO `study_plan` VALUES (657, '盒模型与布局基础', '理解CSS盒模型（content, padding, border, margin），学习块级与行内元素的区别，并实践使用margin和padding控制元素间距。', 1, 2, 60, 0, '2026-01-07 09:31:23', '2026-01-07 09:31:23', NULL, 49, '盒模型基础', 'medium', 5);
INSERT INTO `study_plan` VALUES (658, '字体与文本样式', '学习如何设置字体类型、大小、粗细、颜色以及文本对齐、装饰等样式，提升页面可读性与美观度。', 2, 1, 45, 0, '2026-01-07 09:31:23', '2026-01-07 09:31:23', NULL, 49, '文本样式设置', 'medium', 5);
INSERT INTO `study_plan` VALUES (659, '背景与边框设计', '掌握background属性（颜色、图片、位置、重复等）和border样式的使用，实现丰富的视觉效果。', 2, 2, 60, 0, '2026-01-07 09:31:23', '2026-01-07 09:31:23', NULL, 49, '背景边框设计', 'high', 5);
INSERT INTO `study_plan` VALUES (660, '浮动与定位基础', '学习float属性实现简单布局，理解relative、absolute、fixed等定位方式的应用场景及使用方法。', 3, 1, 75, 0, '2026-01-07 09:31:23', '2026-01-07 09:31:23', NULL, 49, '浮动与定位', 'high', 5);
INSERT INTO `study_plan` VALUES (661, 'Flex布局入门', '掌握Flexbox布局模型，理解容器与项目属性（如display:flex, justify-content, align-items），实现响应式布局。', 3, 2, 90, 0, '2026-01-07 09:31:23', '2026-01-07 09:31:23', NULL, 49, 'Flex布局基础', 'high', 5);
INSERT INTO `study_plan` VALUES (662, 'Grid网格布局', '学习CSS Grid布局，掌握网格容器与项目定义，使用grid-template-columns/rows等属性创建二维布局。', 4, 1, 90, 0, '2026-01-07 09:31:23', '2026-01-07 09:31:23', NULL, 49, 'Grid布局', 'medium', 5);
INSERT INTO `study_plan` VALUES (663, '响应式设计与媒体查询', '学习使用媒体查询（@media）实现不同屏幕尺寸下的样式适配，理解移动优先的设计理念。', 4, 2, 60, 0, '2026-01-07 09:31:23', '2026-01-07 09:31:23', NULL, 49, '响应式设计', 'high', 5);
INSERT INTO `study_plan` VALUES (664, 'CSS动画与过渡', '掌握transition实现平滑过渡效果，学习keyframes与animation制作基本CSS动画。', 5, 1, 75, 0, '2026-01-07 09:31:23', '2026-01-07 09:31:23', NULL, 49, 'CSS动画基础', 'medium', 5);
INSERT INTO `study_plan` VALUES (665, '综合项目实战', '结合前四天所学知识，完成一个完整的静态网页样式开发，包括布局、响应式适配与交互效果。', 5, 2, 120, 0, '2026-01-07 09:31:23', '2026-01-07 09:31:23', NULL, 49, '综合项目实践', 'low', 5);
INSERT INTO `study_plan` VALUES (666, 'AI基础概念学习', '学习人工智能的基本定义、发展历程和主要应用领域，理解机器学习与深度学习的区别。', 1, 1, 60, 0, '2026-01-07 09:34:17', '2026-01-07 09:34:17', NULL, 50, 'AI基础理论', 'high', 3);
INSERT INTO `study_plan` VALUES (667, 'Python编程复习', '复习Python基础语法，重点掌握NumPy和Pandas库的使用，为后续AI实践打基础。', 1, 2, 90, 0, '2026-01-07 09:34:17', '2026-01-07 09:34:17', NULL, 50, 'Python数据处理', 'medium', 3);
INSERT INTO `study_plan` VALUES (668, '机器学习入门', '学习监督学习与无监督学习的基本概念，了解常见算法如线性回归、KNN等。', 2, 1, 120, 0, '2026-01-07 09:34:17', '2026-01-07 09:34:17', NULL, 50, '机器学习原理', 'high', 3);
INSERT INTO `study_plan` VALUES (669, 'Scikit-learn实践', '使用Scikit-learn实现简单的分类任务，如鸢尾花数据集分类。', 2, 2, 90, 0, '2026-01-07 09:34:17', '2026-01-07 09:34:17', NULL, 50, 'ML代码实践', 'high', 3);
INSERT INTO `study_plan` VALUES (670, '神经网络初步', '学习神经网络基本结构，包括神经元、激活函数、前向传播等概念。', 3, 1, 90, 0, '2026-01-07 09:34:17', '2026-01-07 09:34:17', NULL, 50, '神经网络基础', 'medium', 3);
INSERT INTO `study_plan` VALUES (671, 'TensorFlow/Keras入门', '搭建第一个神经网络模型，使用Keras在MNIST数据集上进行手写数字识别。', 3, 2, 120, 0, '2026-01-07 09:34:17', '2026-01-07 09:34:17', NULL, 50, '深度学习实践', 'low', 3);
INSERT INTO `study_plan` VALUES (672, 'Nest.js 简介与环境搭建', '学习 Nest.js 框架的基本概念、架构设计思想（基于 Angular 的模块化理念），安装 Node.js 和 Nest CLI，创建第一个 Nest.js 项目，理解项目目录结构。', 1, 1, 90, 0, '2026-01-07 10:01:12', '2026-01-07 10:01:12', NULL, 51, '框架介绍与初始化', 'high', 10);
INSERT INTO `study_plan` VALUES (673, 'TypeScript 基础回顾', '复习 TypeScript 的核心特性：接口、类、装饰器、泛型等，重点掌握装饰器在 Nest.js 中的应用机制。', 1, 2, 60, 0, '2026-01-07 10:01:12', '2026-01-07 10:01:12', NULL, 51, 'TypeScript 装饰器基础', 'medium', 10);
INSERT INTO `study_plan` VALUES (674, '控制器与路由', '学习 Nest.js 中的 Controller 概念，使用 @Controller、@Get、@Post 等装饰器定义路由，处理 HTTP 请求并返回响应。', 2, 1, 75, 0, '2026-01-07 10:01:13', '2026-01-07 10:01:13', NULL, 51, 'HTTP 路由控制', 'high', 10);
INSERT INTO `study_plan` VALUES (675, '请求参数与验证', '掌握如何获取路径参数、查询参数和请求体数据，结合 DTO 和管道进行基本的数据验证。', 2, 2, 45, 0, '2026-01-07 10:01:13', '2026-01-07 10:01:13', NULL, 51, '参数解析与校验', 'medium', 10);
INSERT INTO `study_plan` VALUES (676, '服务与依赖注入', '理解 Service 的作用，使用 @Injectable 实现业务逻辑封装，并通过构造函数注入实现依赖管理。', 3, 1, 75, 0, '2026-01-07 10:01:13', '2026-01-07 10:01:13', NULL, 51, 'DI 与服务层设计', 'high', 10);
INSERT INTO `study_plan` VALUES (677, '模块化开发', '学习 @Module 装饰器的使用，组织 Controllers 和 Providers，构建可复用的模块结构。', 3, 2, 45, 0, '2026-01-07 10:01:13', '2026-01-07 10:01:13', NULL, 51, '模块系统详解', 'medium', 10);
INSERT INTO `study_plan` VALUES (678, '数据库集成（TypeORM）', '引入 TypeORM，配置 PostgreSQL/MySQL 连接，定义实体类，实现基本的 CRUD 操作。', 4, 1, 90, 0, '2026-01-07 10:01:13', '2026-01-07 10:01:13', NULL, 51, 'ORM 数据持久化', 'high', 10);
INSERT INTO `study_plan` VALUES (679, '仓储模式与数据访问层', '使用 Repository 模式封装数据库操作，提升代码可维护性与测试性。', 4, 2, 30, 0, '2026-01-07 10:01:13', '2026-01-07 10:01:13', NULL, 51, '数据访问抽象', 'medium', 10);
INSERT INTO `study_plan` VALUES (680, '中间件与拦截器', '编写自定义中间件处理日志、CORS 等全局任务；使用拦截器实现请求响应的预处理和后处理。', 5, 1, 60, 0, '2026-01-07 10:01:13', '2026-01-07 10:01:13', NULL, 51, '中间件与拦截流程', 'medium', 10);
INSERT INTO `study_plan` VALUES (681, '异常过滤器', '创建全局异常过滤器，统一处理应用程序中的错误，返回标准化错误响应。', 5, 2, 45, 0, '2026-01-07 10:01:14', '2026-01-07 10:01:14', NULL, 51, '错误处理机制', 'high', 10);
INSERT INTO `study_plan` VALUES (682, '管道与数据转换', '开发自定义管道进行数据验证和类型转换，结合 class-validator 使用内置管道。', 6, 1, 60, 0, '2026-01-07 10:01:15', '2026-01-07 10:01:15', NULL, 51, '数据验证与转换', 'medium', 10);
INSERT INTO `study_plan` VALUES (683, '守卫与身份认证基础', '实现 AuthGuard 控制访问权限，集成 JWT 概念，为后续鉴权做准备。', 6, 2, 60, 0, '2026-01-07 10:01:15', '2026-01-07 10:01:15', NULL, 51, '访问权限控制', 'high', 10);
INSERT INTO `study_plan` VALUES (684, 'JWT 认证实现', '集成 Passport 和 JwtStrategy，完成用户登录、生成 Token 及保护受控接口。', 7, 1, 90, 0, '2026-01-07 10:01:15', '2026-01-07 10:01:15', NULL, 51, 'JWT 登录认证', 'high', 10);
INSERT INTO `study_plan` VALUES (685, '用户模块开发实践', '构建 User 实体、Service 和 Controller，实现注册、登录、信息获取等功能。', 7, 2, 60, 0, '2026-01-07 10:01:15', '2026-01-07 10:01:15', NULL, 51, '用户功能实现', 'medium', 10);
INSERT INTO `study_plan` VALUES (686, 'API 文档生成（Swagger）', '集成 Swagger UI，使用装饰器为 API 自动生成交互式文档。', 8, 1, 60, 0, '2026-01-07 10:01:15', '2026-01-07 10:01:15', NULL, 51, 'API 文档自动化', 'medium', 10);
INSERT INTO `study_plan` VALUES (687, '缓存机制（Redis）', '配置 Redis 缓存，使用 CacheModule 提升接口性能，理解缓存策略。', 8, 2, 60, 0, '2026-01-07 10:01:15', '2026-01-07 10:01:15', NULL, 51, 'Redis 缓存集成', 'low', 10);
INSERT INTO `study_plan` VALUES (688, '微服务入门（可选）', '了解 Nest.js 对微服务的支持，使用 MQTT 或 gRPC 构建简单服务间通信。', 9, 1, 75, 0, '2026-01-07 10:01:15', '2026-01-07 10:01:15', NULL, 51, '微服务基础', 'low', 10);
INSERT INTO `study_plan` VALUES (689, '测试策略（单元与E2E）', '编写单元测试和服务测试，使用 Jest 进行端到端测试，确保代码质量。', 9, 2, 45, 0, '2026-01-07 10:01:15', '2026-01-07 10:01:15', NULL, 51, '自动化测试实践', 'medium', 10);
INSERT INTO `study_plan` VALUES (690, '项目实战：博客系统', '综合运用所学知识，开发一个包含文章管理、用户认证、评论功能的完整 Nest.js 应用。', 10, 1, 120, 0, '2026-01-07 10:01:15', '2026-01-07 10:01:15', NULL, 51, '全栈项目实战', 'high', 10);
INSERT INTO `study_plan` VALUES (691, '代码优化与部署', '进行代码结构优化，打包应用，部署到服务器（如 VPS 或 Heroku），配置 PM2 守护进程。', 10, 2, 60, 0, '2026-01-07 10:01:15', '2026-01-07 10:01:15', NULL, 51, '部署上线流程', 'medium', 10);

-- ----------------------------
-- Table structure for study_plan_category
-- ----------------------------
DROP TABLE IF EXISTS `study_plan_category`;
CREATE TABLE `study_plan_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of study_plan_category
-- ----------------------------
INSERT INTO `study_plan_category` VALUES (41, 'Python简介与环境搭建学习计划', 'AI生成的学习计划', '2026-01-06 11:50:14', '2026-01-06 11:50:14');
INSERT INTO `study_plan_category` VALUES (42, '了解她的兴趣爱好学习计划', 'AI生成的学习计划', '2026-01-06 11:59:24', '2026-01-06 11:59:24');
INSERT INTO `study_plan_category` VALUES (43, 'Introduction学习计划', 'AI生成的学习计划', '2026-01-06 13:41:28', '2026-01-06 13:41:28');
INSERT INTO `study_plan_category` VALUES (44, 'PS界面介绍与基本操作学习计划', 'AI生成的学习计划', '2026-01-06 13:48:42', '2026-01-06 13:48:42');
INSERT INTO `study_plan_category` VALUES (45, 'PostgreSQL学习计划', 'AI生成的学习计划', '2026-01-06 16:37:59', '2026-01-06 16:37:59');
INSERT INTO `study_plan_category` VALUES (46, '化学基本概念与物质分类学习计划', 'AI生成的学习计划', '2026-01-06 16:51:59', '2026-01-06 16:51:59');
INSERT INTO `study_plan_category` VALUES (47, '了解抗日战争背景学习计划', 'AI生成的学习计划', '2026-01-06 17:00:02', '2026-01-06 17:00:02');
INSERT INTO `study_plan_category` VALUES (48, 'React基础概念与环境搭建学习计划', 'AI生成的学习计划', '2026-01-07 09:22:10', '2026-01-07 09:22:10');
INSERT INTO `study_plan_category` VALUES (49, 'CSS基础语法与选择器学习计划', 'AI生成的学习计划', '2026-01-07 09:31:22', '2026-01-07 09:31:22');
INSERT INTO `study_plan_category` VALUES (50, 'AI基础概念学习学习计划', 'AI生成的学习计划', '2026-01-07 09:34:17', '2026-01-07 09:34:17');
INSERT INTO `study_plan_category` VALUES (51, 'Nest.js学习计划', 'AI生成的学习计划', '2026-01-07 10:01:11', '2026-01-07 10:01:11');

-- ----------------------------
-- Table structure for test_answer_record
-- ----------------------------
DROP TABLE IF EXISTS `test_answer_record`;
CREATE TABLE `test_answer_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `question_id` bigint NOT NULL COMMENT '题目ID',
  `user_answer` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户选择的答案',
  `is_correct` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否正确',
  `answer_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '答题时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `question_id`(`question_id` ASC) USING BTREE,
  CONSTRAINT `test_answer_record_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `test_question` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 171 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '答题记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of test_answer_record
-- ----------------------------
INSERT INTO `test_answer_record` VALUES (162, 109, 'A', 1, '2026-01-06 11:50:50');
INSERT INTO `test_answer_record` VALUES (163, 110, 'A,B', 0, '2026-01-06 11:50:57');
INSERT INTO `test_answer_record` VALUES (164, 111, 'A', 1, '2026-01-06 11:51:01');
INSERT INTO `test_answer_record` VALUES (165, 112, 'A', 0, '2026-01-06 11:51:05');
INSERT INTO `test_answer_record` VALUES (166, 113, 'A', 0, '2026-01-06 11:51:07');
INSERT INTO `test_answer_record` VALUES (167, 114, 'A', 1, '2026-01-06 11:51:10');
INSERT INTO `test_answer_record` VALUES (168, 115, 'B', 1, '2026-01-06 12:00:29');
INSERT INTO `test_answer_record` VALUES (171, 109, 'B', 0, '2026-01-06 15:22:01');
INSERT INTO `test_answer_record` VALUES (172, 123, 'A', 0, '2026-01-06 16:39:30');
INSERT INTO `test_answer_record` VALUES (173, 124, 'B', 0, '2026-01-06 16:39:33');
INSERT INTO `test_answer_record` VALUES (174, 139, 'B', 1, '2026-01-06 16:55:36');
INSERT INTO `test_answer_record` VALUES (175, 140, 'C', 1, '2026-01-06 16:55:44');
INSERT INTO `test_answer_record` VALUES (176, 141, 'D', 0, '2026-01-06 16:56:00');
INSERT INTO `test_answer_record` VALUES (177, 142, 'C', 0, '2026-01-06 16:56:10');
INSERT INTO `test_answer_record` VALUES (178, 143, 'C,B', 0, '2026-01-06 16:56:36');
INSERT INTO `test_answer_record` VALUES (179, 144, 'A', 1, '2026-01-06 16:56:44');
INSERT INTO `test_answer_record` VALUES (180, 145, 'A', 1, '2026-01-06 16:56:54');
INSERT INTO `test_answer_record` VALUES (181, 146, 'B', 0, '2026-01-06 16:57:58');
INSERT INTO `test_answer_record` VALUES (182, 147, 'A', 0, '2026-01-06 16:58:13');
INSERT INTO `test_answer_record` VALUES (183, 152, 'B', 1, '2026-01-06 17:01:18');
INSERT INTO `test_answer_record` VALUES (184, 153, 'B', 0, '2026-01-06 17:01:29');
INSERT INTO `test_answer_record` VALUES (185, 154, 'A', 1, '2026-01-06 17:01:39');
INSERT INTO `test_answer_record` VALUES (186, 120, 'A', 0, '2026-01-06 17:31:54');
INSERT INTO `test_answer_record` VALUES (187, 121, 'A', 0, '2026-01-06 17:31:59');
INSERT INTO `test_answer_record` VALUES (188, 122, 'A', 0, '2026-01-06 17:32:02');
INSERT INTO `test_answer_record` VALUES (189, 155, 'B', 1, '2026-01-06 17:33:22');
INSERT INTO `test_answer_record` VALUES (190, 156, 'B,A', 0, '2026-01-06 17:33:30');

-- ----------------------------
-- Table structure for test_question
-- ----------------------------
DROP TABLE IF EXISTS `test_question`;
CREATE TABLE `test_question`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '题目内容',
  `options` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '选项（JSON格式）',
  `answer` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '答案',
  `explanation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '题目解析',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '题型：single（单选）、multiple（多选）、judgment（判断）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `study_plan_id` bigint NOT NULL COMMENT '关联的学习计划ID',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `study_plan_id`(`study_plan_id` ASC) USING BTREE,
  CONSTRAINT `test_question_ibfk_1` FOREIGN KEY (`study_plan_id`) REFERENCES `study_plan` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 120 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '测试题' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of test_question
-- ----------------------------
INSERT INTO `test_question` VALUES (109, '下列关于Python语言特点的描述，错误的是？', '[\"A. Python是一种编译型语言\",\"B. Python语法简洁易读\",\"C. Python支持多种编程范式\",\"D. Python具有丰富的第三方库\"]', 'A', 'Python是解释型语言，不是编译型语言，代码通过解释器逐行执行。', 'single', '2026-01-06 11:50:46', 511);
INSERT INTO `test_question` VALUES (110, '以下哪些是Python的应用领域？', '[\"A. Web开发\",\"B. 数据分析\",\"C. 游戏开发\",\"D. 人工智能\"]', 'ABCD', 'Python广泛应用于Web开发、数据分析、人工智能等领域，也可用于游戏开发（如使用Pygame）。', 'multiple', '2026-01-06 11:50:46', 511);
INSERT INTO `test_question` VALUES (111, '在安装Python时，建议同时安装pip工具以便管理第三方包。', '[]', 'true', 'pip是Python的包管理工具，用于安装和管理第三方库，安装Python时通常会默认安装pip。', 'judgment', '2026-01-06 11:50:46', 511);
INSERT INTO `test_question` VALUES (112, '以下哪个数据类型不属于Python的基本数据类型？', '[\"A. int\",\"B. float\",\"C. char\",\"D. bool\"]', 'C', 'Python中没有char类型，字符使用字符串str表示。', 'single', '2026-01-06 11:50:46', 511);
INSERT INTO `test_question` VALUES (113, '关于Python变量，下列说法正确的是？', '[\"A. 变量必须在使用前声明类型\",\"B. 变量名区分大小写\",\"C. 可以使用关键字作为变量名\",\"D. 变量赋值后其类型可以改变\"]', 'BD', 'Python是动态类型语言，变量无需声明类型且类型可变；变量名区分大小写；不能使用关键字（如if、for）作为变量名。', 'multiple', '2026-01-06 11:50:46', 511);
INSERT INTO `test_question` VALUES (114, '字符串（str）是Python中的一种不可变数据类型。', '[]', 'true', 'Python中的字符串是不可变的，一旦创建，其内容不能被修改。', 'judgment', '2026-01-06 11:50:47', 511);
INSERT INTO `test_question` VALUES (115, '在第五天的‘表达爱与感激’环节中，主要建议通过什么方式传达珍惜之情？', '[\"A. 送礼物表达心意\",\"B. 用语言或文字表达感激\",\"C. 给予对方空间和时间\",\"D. 通过行动默默付出\"]', 'B', '根据学习计划，第五天‘表达爱与感激’强调使用语言或文字来表达对她的珍惜和感谢陪伴。', 'single', '2026-01-06 12:00:18', 533);
INSERT INTO `test_question` VALUES (116, '‘制定长期取悦计划’这一环节的主要目的是什么？', '[\"A. 记录每天的花费\",\"B. 总结经验并形成可持续的习惯\",\"C. 安排一次浪漫旅行\",\"D. 短期内提升对方好感\"]', 'B', '该环节强调总结前四天的经验，列出可长期坚持的关爱行为，将关爱转化为稳定习惯，而非短暂行为。', 'single', '2026-01-06 12:00:18', 533);
INSERT INTO `test_question` VALUES (117, '以下哪些属于‘表达爱与感激’的具体做法？', '[\"A. 回顾这几天的努力\",\"B. 感谢她的陪伴\",\"C. 制定未来一周的工作计划\",\"D. 写一封表达珍惜的信\"]', 'ABD', '表达爱与感激包括回顾努力、感谢陪伴以及用语言或文字表达珍惜，写信是具体形式之一；制定工作计划与此主题无关。', 'multiple', '2026-01-06 12:00:18', 533);
INSERT INTO `test_question` VALUES (118, '在‘制定长期取悦计划’中，应避免将关爱行为变成一时之举。', '[]', 'true', '学习计划明确指出要“形成习惯而非一时之举”，因此应避免短期、临时性的行为。', 'judgment', '2026-01-06 12:00:18', 533);
INSERT INTO `test_question` VALUES (119, '只要表达了感激，就不需要再制定长期计划。', '[]', 'false', '表达感激是情感传递，而制定长期计划是为了持续关爱，二者互补，缺一不可。', 'judgment', '2026-01-06 12:00:18', 533);
INSERT INTO `test_question` VALUES (120, 'Java中，以下哪个是基本数据类型？', '[\"A. String\",\"B. Integer\",\"C. char\",\"D. ArrayList\"]', 'C', 'Java的基本数据类型包括byte、short、int、long、float、double、char和boolean。String、Integer和ArrayList都是引用类型。', 'single', '2026-01-06 14:41:38', 527);
INSERT INTO `test_question` VALUES (121, '以下哪些是Java中的循环结构？', '[\"A. for\",\"B. while\",\"C. if-else\",\"D. do-while\"]', 'ABD', 'Java中的循环结构包括for、while和do-while。if-else是条件判断结构，不是循环结构。', 'multiple', '2026-01-06 14:41:39', 527);
INSERT INTO `test_question` VALUES (122, 'Java中，String是不可变的。', '[\"A. 正确\",\"B. 错误\"]', 'A', 'Java中的String对象是不可变的，一旦创建，其值就不能被修改。任何修改String的操作都会创建新的String对象。', 'judgment', '2026-01-06 14:41:39', 527);
INSERT INTO `test_question` VALUES (123, 'PostgreSQL 最初是由哪个大学的项目发展而来的？', '[\"A. 斯坦福大学\",\"B. 加州大学伯克利分校\",\"C. 麻省理工学院\",\"D. 卡内基梅隆大学\"]', 'B', 'PostgreSQL 起源于加州大学伯克利分校的 Ingres 项目，最初称为 Postgres，后来发展为 PostgreSQL。', 'single', '2026-01-06 16:39:23', 571);
INSERT INTO `test_question` VALUES (124, '以下哪些操作系统支持 PostgreSQL 的本地安装？（可多选）', '[\"A. Windows\",\"B. macOS\",\"C. Linux\",\"D. Android\"]', 'ABC', 'PostgreSQL 官方支持 Windows、macOS 和 Linux 系统的安装，但不支持 Android 平台作为数据库服务器运行。', 'multiple', '2026-01-06 16:39:23', 571);
INSERT INTO `test_question` VALUES (125, '使用 psql 工具可以连接并操作 PostgreSQL 数据库。', '[]', 'true', 'psql 是 PostgreSQL 提供的交互式命令行工具，用于执行 SQL 命令、管理数据库和查看数据，是验证安装是否成功的重要手段。', 'judgment', '2026-01-06 16:39:23', 571);
INSERT INTO `test_question` VALUES (126, '在 SQL 中，用于从表中查询数据的语句是：', '[\"A. INSERT\",\"B. UPDATE\",\"C. SELECT\",\"D. DELETE\"]', 'C', 'SELECT 语句用于从数据库表中检索数据，是 SQL 中最基本的查询命令。', 'single', '2026-01-06 16:39:23', 571);
INSERT INTO `test_question` VALUES (127, '以下哪些是基本的 SQL 数据操作语句？（可多选）', '[\"A. SELECT\",\"B. INSERT\",\"C. UPDATE\",\"D. DROP\"]', 'ABC', 'SELECT、INSERT、UPDATE 和 DELETE 是基本的数据操作语言（DML）语句，DROP 属于数据定义语言（DDL），不在此列。', 'multiple', '2026-01-06 16:39:23', 571);
INSERT INTO `test_question` VALUES (128, '在 PostgreSQL 中，执行 UPDATE 语句时若未加 WHERE 条件，将只更新第一条匹配记录。', '[]', 'false', 'UPDATE 语句若未加 WHERE 条件，将会更新表中所有行的数据，可能导致数据意外修改，需谨慎使用。', 'judgment', '2026-01-06 16:39:23', 571);
INSERT INTO `test_question` VALUES (129, '下列哪项不是Python语言的特点？', '[\"A. 语法简洁易读\",\"B. 编译型语言\",\"C. 跨平台\",\"D. 支持面向对象编程\"]', 'B', 'Python是解释型语言，不是编译型语言，其代码由解释器逐行执行。', 'single', '2026-01-06 16:54:40', 511);
INSERT INTO `test_question` VALUES (130, '在Photoshop中，以下哪些面板属于基本界面元素？', '[\"A. 工具栏\",\"B. 图层面板\",\"C. 属性面板\",\"D. 时间轴面板\"]', 'ABC', '工具栏、图层面板和属性面板是PS基础操作中的核心界面组件，时间轴面板用于动画处理，不属于基本操作范畴。', 'multiple', '2026-01-06 16:54:40', 511);
INSERT INTO `test_question` VALUES (131, 'PostgreSQL是一种关系型数据库管理系统。', '[]', 'true', 'PostgreSQL是一个功能强大的开源关系型数据库系统，支持SQL标准和复杂查询。', 'judgment', '2026-01-06 16:54:41', 511);
INSERT INTO `test_question` VALUES (132, '在Python中，布尔值的数据类型包括True、False和None。', '[]', 'false', 'None是空类型（NoneType）的值，并非布尔值；布尔类型只有True和False两个取值。', 'judgment', '2026-01-06 16:54:41', 511);
INSERT INTO `test_question` VALUES (133, '下列关于原子结构的说法正确的是：', '[\"A. 质子带正电，位于原子核内\",\"B. 中子带负电，围绕原子核运动\",\"C. 电子质量与质子相近\",\"D. 原子序数等于中子数\"]', 'A', '质子带正电且位于原子核内；中子不带电；电子质量远小于质子；原子序数等于质子数而非中子数。', 'single', '2026-01-06 16:54:42', 511);
INSERT INTO `test_question` VALUES (134, '配置Python开发环境时，可以使用的IDE包括：', '[\"A. PyCharm\",\"B. VS Code\",\"C. Photoshop\",\"D. Jupyter Notebook\"]', 'ABD', 'PyCharm、VS Code 和 Jupyter Notebook 都是常用的Python开发工具，而Photoshop是图像处理软件。', 'multiple', '2026-01-06 16:54:42', 511);
INSERT INTO `test_question` VALUES (135, '使用psql命令行工具可以验证PostgreSQL是否安装成功。', '[]', 'true', 'psql是PostgreSQL自带的交互式命令行客户端，可用于连接数据库并执行SQL语句，常用来测试安装结果。', 'judgment', '2026-01-06 16:54:43', 511);
INSERT INTO `test_question` VALUES (136, '在Photoshop中，新建文件时需要设置的参数通常包括：', '[\"A. 宽度和高度\",\"B. 分辨率\",\"C. 背景内容\",\"D. 字体大小\"]', 'ABC', '新建文件时需设定画布尺寸、分辨率和背景颜色/透明等，字体大小属于文字工具设置，不在新建文档选项中。', 'multiple', '2026-01-06 16:54:43', 511);
INSERT INTO `test_question` VALUES (137, '化学变化过程中一定伴随着物理变化。', '[]', 'true', '化学变化常伴随状态、颜色、温度等物理性质的改变，因此总会伴有物理变化，但反之不成立。', 'judgment', '2026-01-06 16:54:44', 511);
INSERT INTO `test_question` VALUES (138, '在SQL语句中，用于从表中查询数据的是哪个命令？', '[\"A. INSERT\",\"B. SELECT\",\"C. UPDATE\",\"D. DELETE\"]', 'B', 'SELECT语句用于从数据库表中检索数据，是查询操作的核心命令。', 'single', '2026-01-06 16:54:44', 511);
INSERT INTO `test_question` VALUES (139, '下列属于纯净物的是？', '[\"A. 空气\",\"B. 蒸馏水\",\"C. 牛奶\",\"D. 盐酸\"]', 'B', '蒸馏水是纯水，只含一种物质，属于纯净物；空气、牛奶、盐酸均为多种物质组成，属于混合物。', 'single', '2026-01-06 16:55:23', 591);
INSERT INTO `test_question` VALUES (140, '下列变化中属于化学变化的是？', '[\"A. 冰融化成水\",\"B. 酒精挥发\",\"C. 铁生锈\",\"D. 玻璃破碎\"]', 'C', '铁生锈生成了新物质Fe2O3·xH2O，属于化学变化；其余为状态或形态改变，无新物质生成，属于物理变化。', 'single', '2026-01-06 16:55:23', 591);
INSERT INTO `test_question` VALUES (141, '关于原子结构的说法，正确的是？', '[\"A. 质子带正电，电子带负电\",\"B. 中子带负电，质子不带电\",\"C. 电子质量大于质子\",\"D. 原子核由质子和电子构成\"]', 'A', '质子带正电，电子带负电，中子不带电；原子核由质子和中子构成，电子在核外运动，且电子质量远小于质子。', 'single', '2026-01-06 16:55:23', 591);
INSERT INTO `test_question` VALUES (142, '以下属于化合物的是？', '[\"A. 氧气（O₂）\",\"B. 水（H₂O）\",\"C. 二氧化碳（CO₂）\",\"D. 铁（Fe）\"]', 'BC', '化合物是由两种或以上不同元素组成的纯净物；氧气和铁是单质，水和二氧化碳是化合物。', 'multiple', '2026-01-06 16:55:23', 591);
INSERT INTO `test_question` VALUES (143, '下列关于混合物的说法正确的是？', '[\"A. 混合物中各成分保持原有性质\",\"B. 混合物有固定组成\",\"C. 混合物可通过物理方法分离\",\"D. 混合物属于纯净物的一种\"]', 'AC', '混合物没有固定组成，各成分保持原有性质，可用过滤、蒸馏等物理方法分离；混合物不属于纯净物。', 'multiple', '2026-01-06 16:55:23', 591);
INSERT INTO `test_question` VALUES (144, '原子序数等于原子核内的质子数。', '[]', 'true', '原子序数在数值上等于原子核内质子的数目，也等于核电荷数和核外电子数（原子电中性时）。', 'judgment', '2026-01-06 16:55:23', 591);
INSERT INTO `test_question` VALUES (145, '质量数是原子核内质子数与中子数之和。', '[]', 'true', '质量数（A）= 质子数（Z）+ 中子数（N），用于表示原子的相对质量。', 'judgment', '2026-01-06 16:55:23', 591);
INSERT INTO `test_question` VALUES (146, '下列化合物中，化学式书写正确的是？', '[\"A. H2O\",\"B. CO\",\"C. NaCl2\",\"D. HCl2\"]', 'A', 'H₂O是水的正确化学式；CO是一氧化碳，也正确，但题目要求选择‘正确’且常见的例子；NaCl₂错误，钠为+1价，氯为-1价，应为NaCl；HCl₂不符合化合价规则。综合判断选A。', 'single', '2026-01-06 16:57:37', 593);
INSERT INTO `test_question` VALUES (147, '已知氧元素通常显-2价，氢元素通常显+1价，下列物质中，符合化合价代数和为零原则的是？', '[\"A. H₂O\",\"B. CO₂\",\"C. NaCl\",\"D. H₂O₂\"]', 'ABCD', 'H₂O：(+1)×2 + (-2) = 0；CO₂：C为+4，(-2)×2=-4，总和为0；NaCl：+1 + (-1)=0；H₂O₂中H为+1×2=+2，两个O平均为-1价，总和为0，符合过氧化氢结构。所有选项均满足化合价代数和为零。', 'multiple', '2026-01-06 16:57:37', 593);
INSERT INTO `test_question` VALUES (148, '在化学方程式中，反应前后原子种类和数目必须守恒。', '[]', 'true', '这是化学方程式配平的基本原则，即质量守恒定律的体现，反应前后各原子的种类和数量必须相等。', 'judgment', '2026-01-06 16:57:37', 593);
INSERT INTO `test_question` VALUES (149, '氢气燃烧生成水的化学方程式为：H₂ + O₂ → H₂O，该方程式已经配平。', '[]', 'false', '未配平。左边有2个H和2个O，右边有2个H和1个O。正确配平应为：2H₂ + O₂ → 2H₂O。', 'judgment', '2026-01-06 16:57:37', 593);
INSERT INTO `test_question` VALUES (150, '下列关于常见元素化合价的说法，错误的是？', '[\"A. 钠元素通常为+1价\",\"B. 氧元素通常为-2价\",\"C. 氯元素在氯化物中通常为-2价\",\"D. 氢元素在化合物中通常为+1价\"]', 'C', '氯元素在氯化物中通常显-1价，如NaCl中Cl为-1价，不是-2价，故C错误。', 'single', '2026-01-06 16:57:37', 593);
INSERT INTO `test_question` VALUES (151, '下列哪些化合物的化学式书写符合元素化合价规则？', '[\"A. MgO\",\"B. AlCl₃\",\"C. Ca₂O\",\"D. FeCl₂\"]', 'ABD', 'MgO：Mg为+2，O为-2，合理；AlCl₃：Al为+3，Cl为-1×3=-3，总和为0；Ca₂O错误，Ca为+2，O为-2，应为CaO；FeCl₂中铁为+2价，Cl为-1×2=-2，合理。因此ABD正确。', 'multiple', '2026-01-06 16:57:37', 593);
INSERT INTO `test_question` VALUES (152, '以下哪一事件标志着抗日战争的局部爆发？', '[\"A. 七七事变\",\"B. 九一八事变\",\"C. 华北事变\",\"D. 一二八事变\"]', 'B', '九一八事变发生于1931年，日本关东军炸毁南满铁路并嫁祸中国军队，随后进攻沈阳，标志着日本侵华战争的开始，也是抗日战争的局部爆发起点。', 'single', '2026-01-06 17:00:58', 611);
INSERT INTO `test_question` VALUES (153, '下列哪些事件属于抗日战争爆发前日本对中国的侵略行为？', '[\"A. 九一八事变\",\"B. 华北事变\",\"C. 西安事变\",\"D. 七七事变\"]', 'AB', '九一八事变和华北事变均发生在全面抗战爆发前，是日本逐步侵华的重要步骤；西安事变是张学良、杨虎城发动的兵谏，旨在逼蒋抗日；七七事变标志着全面抗战的开始。', 'multiple', '2026-01-06 17:00:58', 611);
INSERT INTO `test_question` VALUES (154, '观看纪录片《抗战》第一集有助于直观理解抗日战争的整体进程。', '[]', 'true', '纪录片通过影像资料、专家讲解和历史画面，能够帮助学习者建立对抗日战争宏观进程的直观认识，符合学习目标。', 'judgment', '2026-01-06 17:00:58', 611);
INSERT INTO `test_question` VALUES (155, '在赞美她的优点时，最重要的是什么？', '[\"A. 使用夸张的语言让她开心\",\"B. 真诚地表达对她外貌、性格或努力的欣赏\",\"C. 频繁赞美以留下深刻印象\",\"D. 只赞美她明显的外在优点\"]', 'B', '根据学习计划，真诚地赞美她的外貌、性格或努力，避免敷衍，才能让她真正感受到你的欣赏。', 'single', '2026-01-06 17:33:09', 529);
INSERT INTO `test_question` VALUES (156, '下列哪些行为符合‘为她做一件小事’的原则？', '[\"A. 主动帮她整理房间\",\"B. 在她忙碌时带早餐给她\",\"C. 承诺将来为她做大事但暂无行动\",\"D. 做完事后反复强调自己的付出\"]', 'AB', '学习计划中提到主动帮她完成日常事务如整理房间、带早餐，体现体贴与关怀。C和D缺乏实际行动或动机不纯，不符合要求。', 'multiple', '2026-01-06 17:33:09', 529);
INSERT INTO `test_question` VALUES (157, '赞美他人时，敷衍的言辞也能有效传达欣赏之情。', '[]', 'false', '根据学习计划，应避免敷衍，只有真诚的赞美才能让对方感受到真正的欣赏。', 'judgment', '2026-01-06 17:33:09', 529);

-- ----------------------------
-- Table structure for test_result
-- ----------------------------
DROP TABLE IF EXISTS `test_result`;
CREATE TABLE `test_result`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '测试结果ID',
  `study_plan_id` bigint NOT NULL COMMENT '关联的学习计划ID',
  `finish_time` datetime NOT NULL COMMENT '测试完成时间',
  `total_questions` int NOT NULL COMMENT '总题数',
  `correct_answers` int NOT NULL COMMENT '正确题数',
  `wrong_answers` int NOT NULL COMMENT '错误题数',
  `score` int NOT NULL COMMENT '得分',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_study_plan_id`(`study_plan_id` ASC) USING BTREE,
  CONSTRAINT `fk_test_result_study_plan` FOREIGN KEY (`study_plan_id`) REFERENCES `study_plan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '测试结果表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of test_result
-- ----------------------------
INSERT INTO `test_result` VALUES (2, 511, '2026-01-06 11:51:12', 6, 3, 3, 50);
INSERT INTO `test_result` VALUES (3, 511, '2026-01-06 16:19:14', 7, 2, 5, 29);
INSERT INTO `test_result` VALUES (4, 511, '2026-01-06 16:36:40', 7, 2, 5, 29);
INSERT INTO `test_result` VALUES (5, 511, '2026-01-06 16:36:40', 7, 2, 5, 29);
INSERT INTO `test_result` VALUES (6, 511, '2026-01-06 16:36:40', 7, 2, 5, 29);
INSERT INTO `test_result` VALUES (7, 591, '2026-01-06 16:57:03', 7, 4, 3, 57);
INSERT INTO `test_result` VALUES (8, 591, '2026-01-06 16:57:05', 7, 4, 3, 57);
INSERT INTO `test_result` VALUES (9, 591, '2026-01-06 16:57:09', 7, 4, 3, 57);
INSERT INTO `test_result` VALUES (10, 611, '2026-01-06 17:01:43', 3, 2, 1, 67);
INSERT INTO `test_result` VALUES (11, 611, '2026-01-06 17:01:44', 3, 2, 1, 67);
INSERT INTO `test_result` VALUES (12, 611, '2026-01-06 17:01:46', 3, 2, 1, 67);

SET FOREIGN_KEY_CHECKS = 1;
