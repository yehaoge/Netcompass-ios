# NetCompass

<p align="center">
  <img src="preview%20image/57D36BA7-00A7-4B03-B85C-37ECF8B680C6.png" width="320" alt="NetCompass 预览图">
</p>

<h1 align="center">NetCompass</h1>

## 软件介绍/Description
一款简洁的 iOS 网络测速工具，最高支持 10000 Mbps（10 Gbps）高速网络测试，支持下载、上传、延迟、抖动与丢包检测，带苹果风格指南针、牛眼/管状水平仪，可显示航向、日出日落、太阳当前位置、月出月落月相、黄金时刻、真北磁北磁偏角、海拔、气压、经纬度和位置，支持 IP 和手机号码归属地查询及离线查询，界面干净清爽，无多余干扰，支持在 iOS 15 及以上版本安装。

A clean network speed test tool for iOS, supporting up to 10000 Mbps (10 Gbps). Measure download, upload, latency, jitter and packet loss, with an Apple-style compass and bullseye/tube level, showing heading, sunrise and sunset, current sun position, moonrise/moonset and phase, golden hour, true/magnetic north and declination, altitude, pressure, coordinates and place, plus online/offline IP and phone number lookup. Neat, clutter-free interface. Supports installation on iOS 15 and above.
## 功能/Features
- 下载速度测试：多线路并行下载，优先选择最快路线
- 上传速度测试：多线路并行上传
- 延迟、抖动、丢包测试：TCP 握手测延迟，50 次采样
- 实时仪表盘：Mbps / MB/s 切换，启动默认 Mbps，刻度均匀分布，最大 10000 Mbps（MB/s 最大 1250）
- 延迟测试自动切换 ms 刻度
- 国内节点：
  - 自动：移动、联通、电信、广电、教育网全部节点一起测，优先最快
  - 中国移动：广州、深圳、北京、福州、南京、杭州、成都、郑州
  - 中国联通：福州、杭州、大连、太原、成都、南充、上海、北京、沈阳、绵阳、无锡、三亚
  - 中国电信：南京、镇江、苏州、杭州、宁波、武汉、新乡、兰州、上海、扬州、成都、长沙、天津
  - 中国广电：绥化、重庆
  - 中国教育网：清华大学、南京大学、浙江大学、中国科学技术大学、南京航空航天大学、同济大学、苏州昆山、上海交通大学、东北大学、武汉大学、北京语言大学、东南大学、上海大学
  - 下载镜像：华为云、阿里云、清华大学、南京大学、浙江大学
- 全球节点：
  - 自动：所有全球节点全部线路一起测，优先最快
  - Cloudflare：全球
  - 香港：香港
  - 澳门：澳门
  - 台湾：台北、新北、桃园、新竹、台中、台南、高雄
  - 日本：东京、大阪
  - 韩国：首尔、龙仁
  - 新加坡：新加坡
  - 澳大利亚：悉尼、墨尔本、布里斯班、珀斯、阿德莱德、堪培拉、霍巴特、黄金海岸、纽卡斯尔、吉朗、汤斯维尔、阳光海岸、奥尔巴尼、布莱克敦、布鲁姆、查茨伍德、东伯伍德、费尔莱特、菲什维克、杰拉尔顿、卡尔古利、基尔赛斯、库努纳拉、朗塞斯顿、石灰岩海岸、马里恩、穆鲁卡、罗金厄姆、温莎
  - 美国：洛杉矶、西雅图、丹佛、圣何塞、华盛顿、纽约、芝加哥、阿什本、坦帕、印第安纳波利斯、哥伦布、圣路易斯、阿尔伯克基、圣克拉拉、匹兹堡、苏瀑、法戈
  - 加拿大：多伦多、蒙特利尔、温哥华、卡尔加里、渥太华、温尼伯、魁北克市、里贾纳、萨斯卡通、圣约翰、夏洛特敦、弗雷德里克顿、蒙克顿、基洛纳、坎卢普斯、纳奈莫、莱斯布里奇、红鹿、伊魁特、布兰登
  - 德国：法兰克福、柏林、汉堡、杜塞尔多夫、莱比锡、科隆、亚琛、纽伦堡
  - 荷兰：阿姆斯特丹、鹿特丹、埃因霍温、阿纳姆、阿尔梅勒、恩斯赫德、阿姆斯特尔芬、史基浦、阿默斯福特、布雷达、海牙、多克姆、德龙滕、弗里斯兰、格罗宁根、哈勒姆、哈尔德韦克、海尔伦、亨厄洛、霍伦、梅珀尔、纳尔德韦克、圣奥登罗德、费赫尔
  - 瑞典：斯德哥尔摩、哥德堡、马尔默、耶夫勒、卡尔斯港、希斯塔、于默奥、韦克舍
  - 印度：孟买、班加罗尔、德里、金奈、浦那、海得拉巴、加尔各答
  - 以色列：特拉维夫、耶路撒冷、海法、佩塔提克瓦、罗什艾因、阿什凯隆、吉夫阿特什穆埃尔、阿拉拉
  - 芬兰：赫尔辛基、坦佩雷、埃斯波、福尔萨、雅各布斯塔德、于韦斯屈莱、肯佩莱、科科拉、奥卢、萨洛、韦泰利、本奈斯
  - 波兰：华沙、克拉科夫、格但斯克
  - 意大利：米兰、罗马、都灵、那不勒斯、帕多瓦、维罗纳、博洛尼亚、巴里
  - 土耳其：伊斯坦布尔、安卡拉、伊兹密尔、布尔萨、安塔利亚、科尼亚
  - 西班牙：马德里、巴塞罗那、瓦伦西亚、毕尔巴鄂
  - 英国：伦敦、曼彻斯特、爱丁堡、伯明翰、格拉斯哥、布拉克内尔
  - 巴基斯坦：拉合尔、卡拉奇、费萨拉巴德、伊斯兰堡、木尔坦、拉瓦尔品第、古杰兰瓦拉、杰卢姆
  - 阿联酋：迪拜、阿布扎比、沙迦、阿治曼、艾因、富查伊拉
  - 乌克兰：基辅、利沃夫、第聂伯罗、敖德萨、哈尔科夫、波尔塔瓦、伊万诺-弗兰科夫斯克
  - 俄罗斯：莫斯科、哈巴罗夫斯克、顿河畔罗斯托夫、伊热夫斯克、克麦罗沃、梅日杜列琴斯克、塔甘罗格
  - 瑞士：苏黎世、洛桑、日内瓦、巴塞尔、贝林佐纳、布克斯、基亚索
  - 比利时：布鲁塞尔、安特卫普、根特、登德尔蒙德、梅赫伦、扎芬特姆
  - 巴西：圣保罗、里约热内卢、巴西利亚、福塔莱萨
  - 法国：巴黎、里昂、马赛、里尔、格勒诺布尔、亚眠
  - 罗马尼亚：布加勒斯特、克卢日、蒂米什瓦拉、巴克乌、博托沙尼、布拉索夫、康斯坦察、雅西、奥拉迪亚
  - 泰国：曼谷、清迈、普吉、大城、清莱、孔敬、佛统、春武里、宋卡、芭堤雅
  - 越南：河内、胡志明市、岘港
  - 南非：约翰内斯堡、开普敦、德班、布隆方丹、布里茨、伊丽莎白港、比勒陀利亚
  - 亚美尼亚：埃里温、阿博维扬、阿帕兰、阿尔马维尔、阿尔季克、诺尔阿钦、塞凡
  - 哥伦比亚：波哥大、麦德林、卡利、巴兰基亚、卡塔赫纳、库库塔、圣玛尔塔
  - 土库曼斯坦：阿什哈巴德
  - 菲律宾：马尼拉、宿务、马卡蒂、奎松、帕西格、卡加延德奥罗
  - 阿富汗：喀布尔、赫拉特、贾拉拉巴德、坎大哈、马扎里沙里夫
  - 阿曼：马斯喀特
  - 阿塞拜疆：巴库、阿格贾贝迪、占贾、古巴、苏姆盖特
  - 巴林：麦纳麦、贾斯拉、布代亚、图布利
  - 不丹：廷布、格勒普、帕罗、彭措林
  - 东帝汶：帝力
  - 格鲁吉亚：第比利斯
  - 哈萨克斯坦：阿拉木图、阿斯塔纳、卡拉干达、阿克托别、阿特劳、乌斯季卡缅诺戈尔斯克、阿克套、库斯塔奈、奇姆肯特
  - 吉尔吉斯斯坦：比什凯克
  - 柬埔寨：金边
  - 卡塔尔：多哈、赖扬、卢塞尔
  - 科威特：科威特城、艾哈迈迪、巴彦、法尔瓦尼亚
  - 老挝：万象、沙湾拿吉、芒赛
  - 黎巴嫩：贝鲁特、的黎波里、西顿、扎赫勒、朱尼耶
  - 马尔代夫：马累
  - 马来西亚：吉隆坡、新山、槟城、亚庇、民都鲁、依斯干达公主城
  - 蒙古：乌兰巴托
  - 孟加拉国：达卡、加济布尔、吉大港、库尔纳、迈门辛格、巴里萨尔
  - 缅甸：仰光、曼德勒、内比都、大其力
  - 尼泊尔：加德满都、博卡拉、布特瓦尔、奇特旺、黑道达、贾纳克布尔
  - 沙特阿拉伯：利雅得、吉达、达曼、艾卜哈、胡富夫
  - 斯里兰卡：科伦坡、阿努拉德普勒、霍马格马、韦拉维尔
  - 塔吉克斯坦：杜尚别
  - 文莱：斯里巴加湾市、瓜拉贝莱特、都东、淡布隆
  - 乌兹别克斯坦：塔什干、撒马尔罕
  - 叙利亚：大马士革、阿勒颇、哈塞克、卡米什利、巴卜
  - 也门：萨那
  - 伊拉克：巴格达、埃尔比勒、巴士拉、巴古拜、阿马拉
  - 伊朗：德黑兰、马什哈德、阿瓦士、伊斯法罕、设拉子、大不里士、卡拉季
  - 印度尼西亚：雅加达、泗水、日惹、唐格朗
  - 约旦：安曼、亚喀巴、扎尔卡
  - 塞浦路斯：尼科西亚、利马索尔、拉纳卡、帕拉利姆尼
  - 阿尔巴尼亚：地拉那、都拉斯、斯库台、发罗拉、莱什
  - 安道尔：安道尔城
  - 奥地利：维也纳、格拉茨、因斯布鲁克、林茨、克拉根福、韦尔斯
  - 白俄罗斯：明斯克、布列斯特、戈梅利、格罗德诺、莫吉廖夫、平斯克
  - 保加利亚：索非亚、布尔加斯
  - 北马其顿：斯科普里、比托拉、盖夫盖利亚、戈斯蒂瓦尔、韦莱斯
  - 冰岛：雷克雅未克、埃伊尔斯塔济、伊萨菲厄泽、雷克雅内斯拜尔
  - 波黑：萨拉热窝、巴尼亚卢卡、图兹拉、格拉查尼察、卡莱西亚
  - 丹麦：奥尔堡、哥本哈根、科灵、斯坎讷堡、特兰比约
  - 黑山：波德戈里察
  - 捷克：布拉格、俄斯特拉发、比尔森、赫拉德茨-克拉洛韦、捷克布杰约维采
  - 克罗地亚：萨格勒布、普拉、里耶卡、温科夫齐
  - 拉脱维亚：里加、利耶帕亚、卢扎、雷泽克内
  - 立陶宛：维尔纽斯、考纳斯、克莱佩达、帕涅韦日斯、希奥利艾、马热伊基艾
  - 列支敦士登：瓦杜兹、本登、特里森
  - 卢森堡：贝尔特朗日、卢森堡市、贝滕堡、孔特恩
  - 马耳他：莫斯塔、比尔基尔卡拉、马德利纳、圣塔韦内拉、泽伊通
  - 摩尔多瓦：基希讷乌、德罗基亚、亚洛韦尼、蒂拉斯波尔
  - 挪威：奥斯陆、卑尔根、特隆赫姆、斯塔万格、博德、奥勒松
  - 葡萄牙：里斯本、波尔图、科英布拉、丰沙尔、蓬塔德尔加达
  - 塞尔维亚：贝尔格莱德、诺维萨德、尼什、新帕扎尔、克拉多沃
  - 斯洛伐克：布拉迪斯拉发、科希策、班斯卡-比斯特里察、日利纳、普雷绍夫、尼特拉
  - 斯洛文尼亚：卢布尔雅那、马里博尔、多姆扎莱、伊佐拉
  - 希腊：雅典、塞萨洛尼基、伊拉克利翁、拉里萨、拉米亚、比雷埃夫斯、塞雷、伊古迈尼察、阿尔加拉斯蒂
  - 匈牙利：布达佩斯、德布勒森、杰尔、佩奇、塞格德、尼赖吉哈佐
  - 爱沙尼亚：塔林、纳尔瓦
  - 爱尔兰：都柏林、科克、利默里克
  - 阿尔及利亚：阿尔及尔、安纳巴、奥兰、君士坦丁、塞提夫、巴特纳
  - 埃及：开罗、亚历山大、曼苏拉、苏伊士、阿斯旺
  - 埃塞俄比亚：亚的斯亚贝巴
  - 安哥拉：罗安达、卢班戈
  - 贝宁：科托努
  - 博茨瓦纳：哈博罗内
  - 布基纳法索：瓦加杜古、博博迪乌拉索
  - 布隆迪：布琼布拉
  - 赤道几内亚：马拉博
  - 多哥：洛美
  - 冈比亚：班珠尔、塞雷昆达
  - 刚果（金）：金沙萨、卢本巴希、戈马
  - 加纳：阿克拉
  - 加蓬：让蒂尔港、利伯维尔、兰巴雷内
  - 吉布提：吉布提市
  - 几内亚：科纳克里
  - 津巴布韦：哈拉雷、布拉瓦约
  - 喀麦隆：杜阿拉、姆班、雅温得
  - 科摩罗：莫罗尼
  - 科特迪瓦：阿比让、巴萨姆
  - 肯尼亚：内罗毕、蒙巴萨、基安布、马林迪、纳纽基
  - 莱索托：马塞卢
  - 利比里亚：蒙罗维亚
  - 利比亚：的黎波里、班加西、米苏拉塔、扎维耶、德尔纳
  - 卢旺达：基加利
  - 马达加斯加：塔那那利佛
  - 马拉维：布兰太尔、利隆圭
  - 马里：巴马科
  - 毛里求斯：路易港、四臂区、弗洛雷亚尔、阿瑟纳尔、罗德里格斯、罗斯希尔
  - 毛里塔尼亚：努瓦克肖特、努瓦迪布
  - 摩洛哥：卡萨布兰卡、拉巴特、马拉喀什、非斯
  - 莫桑比克：马普托、马托拉、楠普拉
  - 纳米比亚：温得和克
  - 尼日尔：尼亚美
  - 尼日利亚：拉各斯、阿布贾、伊巴丹、卡诺、哈科特港、乌约
  - 塞拉利昂：弗里敦
  - 塞内加尔：达喀尔、迪安尼亚久、吕菲斯克、捷斯
  - 塞舌尔：维多利亚
  - 圣多美和普林西比：圣多美
  - 斯威士兰：姆巴巴内
  - 索马里：摩加迪沙、哈尔格萨、博萨索、加罗韦
  - 坦桑尼亚：达累斯萨拉姆、阿鲁沙
  - 突尼斯：突尼斯市、苏塞
  - 乌干达：坎帕拉
  - 乍得：恩贾梅纳
  - 中非共和国：班吉
  - 安提瓜和巴布达：圣约翰
  - 巴巴多斯：布里奇敦
  - 巴哈马：拿骚
  - 巴拿马：巴拿马城、科隆、拉斯塔布拉斯
  - 伯利兹：伯利兹城、贝尔莫潘、奥兰治沃克、圣佩德罗
  - 多米尼加：圣多明各、圣地亚哥、拉罗马纳、普拉塔港、蓬塔卡纳
  - 多米尼克：罗索
  - 格林纳达：圣乔治
  - 哥斯达黎加：卡塔戈、克萨达城、埃斯卡苏、圣克鲁斯、萨尔塞罗、佩雷斯塞莱东
  - 海地：太子港、佩蒂翁维尔
  - 洪都拉斯：阿萨夸尔帕、乔洛马、比利亚努埃瓦、拉塞瓦、罗阿坦、埃尔普罗格雷索
  - 墨西哥：墨西哥城、阿卡普尔科、库利亚坎、莱昂
  - 尼加拉瓜：马那瓜
  - 萨尔瓦多：圣萨尔瓦多、圣米格尔、阿波帕、安蒂瓜库斯卡特兰
  - 圣基茨和尼维斯：巴斯特尔
  - 圣卢西亚：格罗斯岛、马里苏尔
  - 圣文森特和格林纳丁斯：金斯敦
  - 特立尼达和多巴哥：查瓜纳斯、西班牙港、阿里马、普林塞斯镇
  - 危地马拉：危地马拉城、奇马尔特南戈、克萨尔特南戈、韦韦特南戈、圣马科斯
  - 牙买加：金斯敦、蒙特哥贝、圣凯瑟琳
  - 摩纳哥：摩纳哥
  - 苏丹：喀土穆
  - 南苏丹：朱巴
  - 赞比亚：卢萨卡
  - 佛得角：普拉亚
  - 阿根廷：科尔多瓦、罗萨里奥、门多萨、萨尔塔、布兰卡港
  - 巴拉圭：亚松森、费尔南多德拉莫拉、埃尔南达里亚斯、圣丽塔
  - 秘鲁：利马、皮乌拉、伊基托斯、普诺
  - 玻利维亚：拉巴斯、圣克鲁斯、科恰班巴、卡米里、埃尔阿尔托
  - 厄瓜多尔：瓜亚基尔、杜兰、安巴托、曼塔、圣多明各
  - 圭亚那：乔治敦
  - 苏里南：帕拉马里博、巴洛纳、拉图尔
  - 委内瑞拉：加拉加斯、瓦伦西亚、马拉开波、马拉凯、巴基西梅托、马图林、巴莱拉、巴塞罗那、梅里达、奥尔达斯港等全部地区
  - 乌拉圭：蒙得维的亚、里韦拉
  - 智利：圣地亚哥、康塞普西翁、安托法加斯塔、阿里卡、伊基克、拉塞雷纳、瓦尔帕莱索、比尼亚德尔马、兰卡瓜、塔尔卡、奇廉、特木科、瓦尔迪维亚、奥索尔诺、蒙特港、蓬塔阿雷纳斯等全部地区
  - 巴布亚新几内亚：莫尔兹比港、莱城
  - 斐济：苏瓦、劳托卡、纳西努、萨武萨武
  - 基里巴斯：拜里基、贝蒂奥
  - 马绍尔群岛：马朱罗
  - 密克罗尼西亚：波纳佩、雅浦
  - 瑙鲁：艾沃、博埃
  - 帕劳：科罗尔
  - 萨摩亚：阿皮亚
  - 所罗门群岛：霍尼亚拉
  - 汤加：努库阿洛法
  - 图瓦卢：富纳富提
  - 瓦努阿图：维拉港
  - 新西兰：奥克兰、惠灵顿、基督城、但尼丁、格拉夫顿、汉密尔顿、内皮尔、新普利茅斯、北帕默斯顿、陶朗加、旺阿雷
- 网络信息：连接类型、蜂窝制式、本地 IP、子网掩码、公网 IPv4 / IPv6、出口节点、IP 归属地、运营商
- 指南针：苹果风格刻度盘、十六方位、锁定目标方向、牛眼/管状水平仪、日出日落方向和时间、太阳当前位置、月出月落月相、黄金时刻、真北磁北磁偏角、海拔、气压、定位精度、GPS 经纬度、位置（在线优先，离线可用），点按复制经纬度和位置
- IP 地址和手机号码归属地查询，支持国际号码识别，国内 IP 和手机号码都可以离线查询
- 历史记录、趋势图、最高 / 最低 / 平均对比
- 下载、上传结束时短暂停留显示最终结果
- 首页 / 指南针 / 设置三个页面，钴蓝液态玻璃风格界面
- 设置：语言切换（跟随系统 / 中文 / 英文）
- 测速中可随时停止

- Download speed test: multi-route parallel download, fastest route first
- Upload speed test: multi-route parallel upload
- Latency, jitter, packet loss: TCP handshake latency, 50 samples
- Live gauge: Mbps / MB/s switch, Mbps by default, evenly spaced ticks, max 10000 Mbps (1250 MB/s)
- Latency test auto-switches to ms ticks
  
• China nodes:
  - Auto: Mobile, Unicom, Telecom, Broadnet, Education routes together, fastest first
  - China Mobile: Guangzhou, Shenzhen, Beijing, Fuzhou, Nanjing, Hangzhou, Chengdu, Zhengzhou
  - China Unicom: Fuzhou, Hangzhou, Dalian, Taiyuan, Chengdu, Nanchong, Shanghai, Beijing, Shenyang, Mianyang, Wuxi, Sanya
  - China Telecom: Nanjing, Zhenjiang, Suzhou, Hangzhou, Ningbo, Wuhan, Xinxiang, Lanzhou, Shanghai, Yangzhou, Chengdu, Changsha, Tianjin
  - China Broadnet: Suihua, Chongqing
  - China Education: Tsinghua, Nanjing University, Zhejiang University, USTC, NUAA, Tongji, Suzhou Kunshan, Shanghai Jiao Tong University, Northeastern University, Wuhan University, Beijing Language and Culture University, Southeast University, Shanghai University
  - Download mirrors: Huawei Cloud, Aliyun, Tsinghua University, Nanjing University, Zhejiang University
• Global nodes:
  - Auto: all global routes together, fastest first
  - Cloudflare: Global
  - Hong Kong: Hong Kong
  - Macau: Macau
  - Taiwan: Taipei, New Taipei, Taoyuan, Hsinchu, Taichung, Tainan, Kaohsiung
  - Japan: Tokyo, Osaka
  - Korea: Seoul, Yongin
  - Singapore: Singapore
  - Australia: Sydney, Melbourne, Brisbane, Perth, Adelaide, Canberra, Hobart, Gold Coast, Newcastle, Geelong, Townsville, Sunshine Coast, Albany, Blacktown, Broome, Chatswood, East Burwood, Fairlight, Fyshwick, Geraldton, Kalgoorlie, Kilsyth, Kununurra, Launceston, Limestone Coast, Marion, Moorooka, Rockingham, Windsor
  - USA: Los Angeles, Seattle, Denver, San Jose, Washington
  - Canada: Toronto, Montreal, Calgary
  - Germany: Frankfurt, Hamburg, Nuremberg
  - Netherlands: Amsterdam, Rotterdam, Eindhoven, Arnhem, Almere, Enschede, Amstelveen, Schiphol, Amersfoort, Breda, Den Haag, Dokkum, Dronten, Frysland, Groningen, Haarlem, Harderwijk, Heerlen, Hengelo, Hoorn, Meppel, Naaldwijk, Sint-Oedenrode, Veghel
  - Sweden: Gothenburg, Malmo
  - India: Bangalore, Mumbai
  - Israel: Haifa
  - Finland: Helsinki, Tampere
  - Poland: Gdansk, Krakow
  - Italy: Milan, Rome, Turin, Naples, Padova, Verona, Bologna, Bari
  - Turkey: Istanbul
  - Spain: Madrid, Valencia
  - UK: London, Edinburgh, Manchester, Liverpool
  - Pakistan: Pakistan
  - UAE: Dubai, Abu Dhabi
  - Ukraine: Kyiv, Lviv, Odesa, Dnipro
  - Russia: Moscow, Khabarovsk, Rostov-on-Don
  - Switzerland: Zurich, Geneva
  - Belgium: Brussels
  - Brazil: Sao Paulo, Rio de Janeiro
  - France: Paris, Lyon, Marseille
  - Romania: Bucharest, Cluj, Timisoara
  - Thailand: Bangkok, Chiang Mai, Phuket
  - Vietnam: Hanoi, Ho Chi Minh City
  - South Africa: Johannesburg, Cape Town, Durban
  - Armenia: Yerevan
  - Colombia: Bogota, Medellin, Cali
  - Turkmenistan: Ashgabat
  - Philippines: Manila
  - Afghanistan: Kabul
  - Oman: Muscat
  - Azerbaijan: Baku
  - Bahrain: Manama
  - Bhutan: Thimphu
  - Timor-Leste: Dili
  - Georgia: Tbilisi
  - Kazakhstan: Almaty, Astana, Karaganda
  - Kyrgyzstan: Bishkek
  - Cambodia: Phnom Penh
  - Qatar: Doha
  - Kuwait: Kuwait City
  - Laos: Vientiane, Savannakhet
  - Lebanon: Beirut
  - Maldives: Male
  - Malaysia: Kuala Lumpur
  - Mongolia: Ulaanbaatar
  - Bangladesh: Dhaka
  - Myanmar: Yangon
  - Nepal: Kathmandu
  - Saudi Arabia: Riyadh
  - Sri Lanka: Colombo
  - Tajikistan: Dushanbe
  - Brunei: Bandar Seri Begawan
  - Uzbekistan: Tashkent
  - Syria: Damascus
  - Yemen: Sanaa
  - Iraq: Baghdad, Erbil
  - Iran: Tehran, Mashhad, Ahvaz
  - Indonesia: Jakarta
  - Jordan: Amman
  - Cyprus: Nicosia
  - Albania: Tirana
  - Andorra: Andorra la Vella
  - Austria: Vienna
  - Belarus: Minsk
  - Bulgaria: Sofia
  - North Macedonia: Skopje
  - Iceland: Reykjavik
  - Bosnia and Herzegovina: Sarajevo, Banja Luka
  - Denmark: Copenhagen
  - Montenegro: Podgorica
  - Czechia: Prague
  - Croatia: Zagreb
  - Latvia: Riga
  - Lithuania: Vilnius
  - Liechtenstein: Vaduz
  - Luxembourg: Luxembourg City
  - Malta: Valletta
  - Moldova: Chisinau
  - Norway: Oslo
  - Portugal: Lisbon
  - Serbia: Belgrade
  - Slovakia: Bratislava
  - Slovenia: Ljubljana
  - Greece: Athens
  - Hungary: Budapest
  - Estonia: Tallinn
  - Ireland: Dublin
  - Algeria: Algiers, Annaba
  - Egypt: Cairo
  - Ethiopia: Addis Ababa
  - Angola: Luanda
  - Benin: Cotonou
  - Botswana: Gaborone
  - Burkina Faso: Ouagadougou
  - Burundi: Bujumbura
  - Equatorial Guinea: Malabo
  - Togo: Lome
  - Gambia: Banjul
  - DR Congo: Kinshasa
  - Ghana: Accra
  - Gabon: Libreville
  - Djibouti: Djibouti City
  - Guinea: Conakry
  - Zimbabwe: Harare
  - Cameroon: Yaounde, Douala
  - Comoros: Moroni
  - Cote d'Ivoire: Abidjan
  - Kenya: Nairobi
  - Lesotho: Maseru
  - Liberia: Monrovia
  - Libya: Tripoli
  - Rwanda: Kigali
  - Madagascar: Antananarivo
  - Malawi: Blantyre, Lilongwe
  - Mali: Bamako
  - Mauritius: Port Louis
  - Mauritania: Nouakchott
  - Morocco: Casablanca
  - Mozambique: Maputo
  - Namibia: Windhoek
  - Niger: Niamey
  - Nigeria: Lagos, Abuja
  - Sierra Leone: Freetown
  - Senegal: Dakar
  - Seychelles: Victoria
  - Sao Tome and Principe: Sao Tome
  - Eswatini: Mbabane
  - Somalia: Mogadishu, Hargeisa
  - Tanzania: Dar es Salaam
  - Tunisia: Tunis
  - Uganda: Kampala
  - Chad: N'Djamena
  - Central African Republic: Bangui
  - Antigua and Barbuda: St. John's
  - Barbados: Bridgetown
  - Bahamas: Nassau
  - Panama: Panama City
  - Belize: Belize City, Belmopan
  - Dominican Republic: Santo Domingo
  - Dominica: Roseau
  - Grenada: St. George's
  - Costa Rica: San Jose
  - Haiti: Port-au-Prince
  - Honduras: Tegucigalpa
  - Mexico: Mexico City
  - Nicaragua: Managua
  - El Salvador: San Salvador
  - Saint Kitts and Nevis: Basseterre
  - Saint Lucia: Castries
  - Saint Vincent and the Grenadines: Kingston
  - Trinidad and Tobago: Port of Spain
  - Guatemala: Guatemala City
  - Jamaica: Kingston
  - Monaco: Monaco
  - Sudan: Khartoum
  - South Sudan: Juba
  - Zambia: Lusaka
  - Cape Verde: Praia
  - Argentina: Cordoba, Rosario
  - Paraguay: Asuncion
  - Peru: Lima
  - Bolivia: La Paz, Santa Cruz
  - Ecuador: Guayaquil, Duran
  - Guyana: Georgetown
  - Suriname: Paramaribo
  - Venezuela: Maracay, Barquisimeto
  - Uruguay: Montevideo
  - Chile: Concepcion, Santiago
  - Papua New Guinea: Port Moresby
  - Fiji: Suva
  - Kiribati: Tarawa
  - Marshall Islands: Majuro
  - Micronesia: Palikir, Yap
  - Nauru: Yaren
  - Palau: Koror
  - Samoa: Apia
  - Solomon Islands: Honiara
  - Tonga: Nuku'alofa
  - Tuvalu: Funafuti
  - Vanuatu: Port Vila
  - New Zealand: Auckland
  - Network info: connection type, cellular radio, local IP, subnet mask, public IPv4 / IPv6, exit node, IP location, ISP
  - Compass: Apple-style dial, sixteen-point direction, target-direction lock, bullseye/tube level, sunrise/sunset direction and times, current sun position, moonrise/moonset and phase, golden hour, true/magnetic north and declination, altitude, pressure, location accuracy, GPS coordinates, place (online first, offline available), tap to copy coordinates and place
  - IP and phone number lookup, international numbers recognized, offline China IP and phone lookup
  - History, trend chart, max / min / average comparison
  - Download/upload briefly hold the final result at the end
  - Home / Compass / Settings tabs with a cobalt liquid-glass style interface
  - Settings: language (System / Chinese / English)
  - Stop anytime during test

## 安装/Install
下载 IPA 后，用 AltStore 或 Sideloadly 签名安装。

Download the IPA and sign it for installation using AltStore or Sideloadly

## 免责与开源声明/Disclaimer & Open Source Notice
本项目源码公开，免费使用，仅供个人学习、研究使用。

禁止将本项目用于商业及任何违法违规用途。

本软件按现状提供，不提供任何担保。

仓库内测速节点链接收集自公开网络，作者不运营这些节点。

使用本项目代码、测速节点链接产生的全部风险与后果，由使用者自行承担，作者不承担任何责任。

如节点链接涉及侵权，请联系我，核实后及时删除。

This project is source-available and free to use, for personal learning and research only.

Commercial use and illegal use of this project are prohibited.

The software is provided "as is" without any warranty.

Speed test node links in this repository are collected from public sources. The author does not operate these nodes.

All risks and consequences arising from the use of the code or node links shall be borne by the user. 
The author assumes no liability.

If any link infringes your rights, please contact me and it will be removed after verification.

