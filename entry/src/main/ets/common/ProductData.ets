// 统一商品数据源 - 所有页面从本文件获取商品数据
// 禁止任何页面独立维护 productList

export interface ProductInfo {
  id: number
  name: string
  category: string
  price: number
  image: Resource
  desc: string
  tag?: string
  detail?: string
  categoryId?: string
  categoryName?: string
  detailImage?: Resource
  tags?: string[]
  features?: string[]
  sales?: number
  oldPrice?: number
  badge?: string
}

export interface CartItemInfo {
  id: number
  count: number
  temperature?: string
  sugar?: string
}

export interface CartProductInfo {
  id: number
  name: string
  category: string
  price: number
  image: Resource
  desc: string
  count: number
  temperature?: string
  sugar?: string
  tag?: string
  detail?: string
  categoryId?: string
  categoryName?: string
  detailImage?: Resource
  sales?: number
  oldPrice?: number
  badge?: string
}

export interface OrderProductInfo {
  id: number
  name: string
  category: string
  price: number
  image: Resource
  desc: string
  count: number
  temperature?: string
  sugar?: string
  tag?: string
  detail?: string
  categoryId?: string
  categoryName?: string
  detailImage?: Resource
  sales?: number
  oldPrice?: number
  badge?: string
}

export interface MenuParams {
  mode?: string
  storeName?: string
  deliveryAddress?: string
  category?: string
  productId?: number
}

// 分类信息接口
export interface CategoryInfo {
  id: number
  name: string
  categoryId: string
  icon?: Resource
  badge?: string
}

// 分类列表（供 MenuPage 使用）
export const categoryList: CategoryInfo[] = [
  { id: 1, name: '大师咖啡', categoryId: 'masterCoffee' },
  { id: 2, name: 'SOE小黑杯', categoryId: 'soe' },
  { id: 3, name: '果咖冰萃', categoryId: 'fruitCoffee' },
  { id: 4, name: '小鹿茶', categoryId: 'deerTea' },
  { id: 5, name: '瑞纳冰', categoryId: 'renaice' },
  { id: 6, name: '轻食烘焙', categoryId: 'bakery' },
  { id: 7, name: '甜品零食', categoryId: 'dessert' }
]

// 统一商品列表 - id 为固定稳定编号，不可根据数组下标动态生成
export const productList: ProductInfo[] = [
  {
    id: 1, name: '标准美式', category: '大师咖啡', categoryId: 'masterCoffee', categoryName: '大师咖啡',
    price: 16, image: $r('app.media.product5'), detailImage: $r('app.media.product5'),
    desc: '经典美式，清爽提神',
    tag: '经典热卖', tags: ['经典', '清爽', '提神'],
    detail: '经典美式咖啡，选用优质咖啡豆萃取，口感干净清爽，回味悠长。适合需要提神醒脑的时刻，纯粹咖啡体验。',
    features: ['优质咖啡豆', '纯粹美式', '清爽提神']
  },
  {
    id: 2, name: '加浓美式', category: '大师咖啡', categoryId: 'masterCoffee', categoryName: '大师咖啡',
    price: 18, image: $r('app.media.product14'), detailImage: $r('app.media.product14'),
    desc: '加浓咖啡，醇厚浓郁',
    tag: '加浓升级', tags: ['加浓', '醇厚', '浓郁'],
    detail: '加浓美式咖啡，在经典美式基础上增加咖啡浓度，口感更加醇厚浓郁。适合喜欢浓咖啡的你。',
    features: ['加浓配方', '醇厚口感', '浓郁回甘']
  },
  {
    id: 3, name: '原味拿铁', category: '大师咖啡', categoryId: 'masterCoffee', categoryName: '大师咖啡',
    price: 19, image: $r('app.media.product12'), detailImage: $r('app.media.product12'),
    desc: '经典拿铁，奶香顺滑',
    tag: '奶香经典', tags: ['经典', '奶香', '顺滑'],
    detail: '经典原味拿铁，优质浓缩咖啡搭配新鲜牛乳，奶香与咖啡香完美融合，入口顺滑温和。',
    features: ['新鲜牛乳', '浓缩咖啡', '奶香顺滑']
  },
  {
    id: 4, name: '生椰拿铁', category: '大师咖啡', categoryId: 'masterCoffee', categoryName: '大师咖啡',
    price: 20, image: $r('app.media.product4'), detailImage: $r('app.media.product4'),
    desc: '椰香浓郁，咖啡顺滑',
    tag: '人气爆款', tags: ['椰香', '浓郁', '顺滑'],
    detail: '生椰拿铁，天然椰乳搭配浓缩咖啡，椰香自然浓郁，口感丝滑细腻，是本店人气爆款饮品。',
    features: ['天然椰乳', '人气爆款', '丝滑细腻']
  },
  {
    id: 5, name: '厚乳拿铁', category: '大师咖啡', categoryId: 'masterCoffee', categoryName: '大师咖啡',
    price: 21, image: $r('app.media.product5'), detailImage: $r('app.media.product5'),
    desc: '厚牛乳融合，浓郁醇香',
    tag: '厚乳浓郁', tags: ['厚乳', '浓郁', '醇香'],
    detail: '厚乳拿铁，采用加倍厚牛乳搭配浓缩咖啡，奶味更加浓郁醇厚，咖啡香气持久。',
    features: ['加倍厚乳', '浓郁醇香', '奶香持久']
  },
  {
    id: 6, name: '花魁·美式', category: 'SOE小黑杯', categoryId: 'soe', categoryName: 'SOE小黑杯',
    price: 22, image: $r('app.media.product6'), detailImage: $r('app.media.product6'),
    desc: '单一产地，花香馥郁',
    tag: 'SOE精选', tags: ['SOE', '花香', '单一产地'],
    detail: '花魁产地单一庄园咖啡豆，具有独特的花香和水果风味，美式做法保留咖啡原始风味层次。',
    features: ['单一产地', '花香风味', '限量供应']
  },
  {
    id: 7, name: '耶加雪菲·拿铁', category: 'SOE小黑杯', categoryId: 'soe', categoryName: 'SOE小黑杯',
    price: 23, image: $r('app.media.product7'), detailImage: $r('app.media.product7'),
    desc: '柑橘果香，奶香融合',
    tag: '果香咖啡', tags: ['柑橘', '果香', 'SOE'],
    detail: '埃塞俄比亚耶加雪菲产区咖啡豆，自带柑橘和花香调性，搭配牛乳制成拿铁，风味清新独特。',
    features: ['埃塞俄比亚', '柑橘花香', '清新独特']
  },
  {
    id: 8, name: '云南普洱·美式', category: 'SOE小黑杯', categoryId: 'soe', categoryName: 'SOE小黑杯',
    price: 22, image: $r('app.media.product8'), detailImage: $r('app.media.product8'),
    desc: '国货精品，醇厚回甘',
    tag: '国产精品', tags: ['国产', '醇厚', '回甘'],
    detail: '云南普洱产区精品咖啡豆，国产咖啡的骄傲。口感醇厚，回甘明显，美式做法凸显豆子本色。',
    features: ['云南产地', '国产精品', '醇厚回甘']
  },
  {
    id: 9, name: '哥斯达黎加·拿铁', category: 'SOE小黑杯', categoryId: 'soe', categoryName: 'SOE小黑杯',
    price: 25, image: $r('app.media.product9'), detailImage: $r('app.media.product9'),
    desc: '热带果酸，奶香丝滑',
    tag: '热带风味', tags: ['热带', '果酸', '丝滑'],
    detail: '哥斯达黎加产区咖啡豆，具有明亮的热带水果酸质，搭配牛乳后酸质柔和，口感丝滑。',
    features: ['哥斯达黎加', '热带果酸', '酸质柔和']
  },
  {
    id: 10, name: '闪光橙橙冰萃', category: '果咖冰萃', categoryId: 'fruitCoffee', categoryName: '果咖冰萃',
    price: 20, image: $r('app.media.product10'), detailImage: $r('app.media.product10'),
    desc: '橙香闪耀，冰爽激爽',
    tag: '果咖爆款', tags: ['橙香', '冰爽', '果咖'],
    detail: '闪光橙橙冰萃，新鲜橙汁搭配冰萃咖啡，橙香明亮闪耀，口感冰爽激爽，夏日必备果咖。',
    features: ['新鲜橙汁', '冰萃工艺', '夏日限定']
  },
  {
    id: 11, name: '橙C美式', category: '果咖冰萃', categoryId: 'fruitCoffee', categoryName: '果咖冰萃',
    price: 19, image: $r('app.media.product11'), detailImage: $r('app.media.product11'),
    desc: '鲜橙果香，美式清爽',
    tag: '清爽果咖', tags: ['鲜橙', '清爽', '美式'],
    detail: '橙C美式，鲜榨橙汁与经典美式咖啡的结合，维C满满的同时享受咖啡香气，清爽无负担。',
    features: ['鲜榨橙汁', '维C满满', '清爽无负担']
  },
  {
    id: 12, name: '葡萄冰萃咖啡', category: '果咖冰萃', categoryId: 'fruitCoffee', categoryName: '果咖冰萃',
    price: 21, image: $r('app.media.product12'), detailImage: $r('app.media.product12'),
    desc: '葡萄果香，咖啡冰萃',
    tag: '葡萄果咖', tags: ['葡萄', '果香', '冰萃'],
    detail: '葡萄冰萃咖啡，精选紫葡萄汁搭配冰萃咖啡，葡萄果香与咖啡苦香平衡，口感层次丰富。',
    features: ['精选紫葡萄', '果香平衡', '层次丰富']
  },
  {
    id: 13, name: '椰青冰萃美式', category: '果咖冰萃', categoryId: 'fruitCoffee', categoryName: '果咖冰萃',
    price: 22, image: $r('app.media.product13'), detailImage: $r('app.media.product13'),
    desc: '椰青清甜，美式冰爽',
    tag: '椰青特调', tags: ['椰青', '清甜', '冰爽'],
    detail: '椰青冰萃美式，新鲜椰青水搭配冰萃美式咖啡，清甜椰香与咖啡苦味完美平衡，解暑神器。',
    features: ['新鲜椰青', '清甜解暑', '完美平衡']
  },
  {
    id: 14, name: '轻轻茉莉·轻乳茶', category: '小鹿茶', categoryId: 'deerTea', categoryName: '小鹿茶',
    price: 18, image: $r('app.media.product14'), detailImage: $r('app.media.product14'),
    desc: '茉莉清香，轻乳顺滑',
    tag: '轻乳系列', tags: ['茉莉', '轻乳', '清香'],
    detail: '轻轻茉莉轻乳茶，茉莉花茶底搭配轻乳，花香清雅，口感轻盈顺滑，低负担的茶饮之选。',
    features: ['茉莉花茶', '轻乳配方', '低负担']
  },
  {
    id: 15, name: '如梦令·功夫轻乳茶', category: '小鹿茶', categoryId: 'deerTea', categoryName: '小鹿茶',
    price: 20, image: $r('app.media.product15'), detailImage: $r('app.media.product15'),
    desc: '功夫茶底，轻乳醇香',
    tag: '功夫茶底', tags: ['功夫茶', '轻乳', '醇香'],
    detail: '如梦令功夫轻乳茶，选用功夫红茶为茶底，搭配轻乳配方，茶香醇厚与奶香平衡，回味悠长。',
    features: ['功夫红茶', '茶香醇厚', '回味悠长']
  },
  {
    id: 16, name: '丝绒单丛轻乳茶', category: '小鹿茶', categoryId: 'deerTea', categoryName: '小鹿茶',
    price: 19, image: $r('app.media.product16'), detailImage: $r('app.media.product16'),
    desc: '单丛茶底，丝绒顺滑',
    tag: '丝绒口感', tags: ['单丛', '丝绒', '顺滑'],
    detail: '丝绒单丛轻乳茶，凤凰单丛茶底搭配轻乳，茶香高扬，口感如丝绒般顺滑细腻。',
    features: ['凤凰单丛', '丝绒口感', '茶香高扬']
  },
  {
    id: 17, name: '葡萄柠檬茶', category: '小鹿茶', categoryId: 'deerTea', categoryName: '小鹿茶',
    price: 17, image: $r('app.media.product17'), detailImage: $r('app.media.product17'),
    desc: '葡萄酸甜，柠檬清爽',
    tag: '酸甜清爽', tags: ['葡萄', '柠檬', '酸甜'],
    detail: '葡萄柠檬茶，葡萄汁与柠檬汁搭配茶底，酸甜平衡，清爽解腻，适合搭配轻食饮用。',
    features: ['葡萄柠檬', '酸甜平衡', '清爽解腻']
  },
  {
    id: 18, name: '蜜瓜乌龙茶', category: '小鹿茶', categoryId: 'deerTea', categoryName: '小鹿茶',
    price: 18, image: $r('app.media.product18'), detailImage: $r('app.media.product18'),
    desc: '蜜瓜清甜，乌龙茶香',
    tag: '蜜瓜乌龙', tags: ['蜜瓜', '乌龙', '清甜'],
    detail: '蜜瓜乌龙茶，新鲜蜜瓜汁搭配乌龙茶底，蜜瓜清甜与乌龙茶香相得益彰，果茶中的优雅之选。',
    features: ['新鲜蜜瓜', '乌龙茶底', '优雅之选']
  },
  {
    id: 19, name: '抹茶瑞纳冰', category: '瑞纳冰', categoryId: 'renaice', categoryName: '瑞纳冰',
    price: 24, image: $r('app.media.product19'), detailImage: $r('app.media.product19'),
    desc: '抹茶浓郁，冰沙绵密',
    tag: '抹茶冰沙', tags: ['抹茶', '冰沙', '绵密'],
    detail: '抹茶瑞纳冰，日本宇治抹茶粉与冰沙的完美结合，抹茶浓郁回甘，冰沙绵密细腻，夏日消暑圣品。',
    features: ['宇治抹茶', '绵密冰沙', '浓郁回甘']
  },
  {
    id: 20, name: '巧克力瑞纳冰', category: '瑞纳冰', categoryId: 'renaice', categoryName: '瑞纳冰',
    price: 24, image: $r('app.media.product20'), detailImage: $r('app.media.product20'),
    desc: '巧克力香，冰沙丝滑',
    tag: '巧克力冰沙', tags: ['巧克力', '冰沙', '丝滑'],
    detail: '巧克力瑞纳冰，浓郁可可粉搭配丝滑冰沙，巧克力香气扑鼻，每一口都像在吃巧克力冰淇淋。',
    features: ['浓郁可可', '丝滑冰沙', '巧克力控最爱']
  },
  {
    id: 21, name: '杨枝甘露瑞纳冰', category: '瑞纳冰', categoryId: 'renaice', categoryName: '瑞纳冰',
    price: 25, image: $r('app.media.product21'), detailImage: $r('app.media.product21'),
    desc: '芒果清甜，椰香冰沙',
    tag: '杨枝甘露', tags: ['芒果', '椰香', '冰沙'],
    detail: '杨枝甘露瑞纳冰，芒果与椰浆的经典组合做成冰沙，加上西柚粒和西米，港式甜品冰沙版。',
    features: ['鲜芒果', '椰浆西米', '港式甜品']
  },
  {
    id: 22, name: '卡布奇诺瑞纳冰', category: '瑞纳冰', categoryId: 'renaice', categoryName: '瑞纳冰',
    price: 23, image: $r('app.media.product22'), detailImage: $r('app.media.product22'),
    desc: '咖啡冰沙，奶泡绵密',
    tag: '咖啡冰沙', tags: ['咖啡', '冰沙', '奶泡'],
    detail: '卡布奇诺瑞纳冰，浓缩咖啡冰沙搭配绵密奶泡，咖啡香与奶香交织，冰爽中感受卡布奇诺的经典风味。',
    features: ['浓缩咖啡', '绵密奶泡', '经典风味']
  },
  {
    id: 23, name: '原味可颂', category: '轻食烘焙', categoryId: 'bakery', categoryName: '轻食烘焙',
    price: 16, image: $r('app.media.product23'), detailImage: $r('app.media.product23'),
    desc: '外酥内软，黄油飘香',
    tag: '经典烘焙', tags: ['可颂', '黄油', '酥软'],
    detail: '原味可颂，选用进口黄油层层折叠烘焙，外皮酥脆，内层柔软，黄油香气浓郁，经典法式面包。',
    features: ['进口黄油', '层层折叠', '法式经典']
  },
  {
    id: 24, name: '蔓越莓贝果', category: '轻食烘焙', categoryId: 'bakery', categoryName: '轻食烘焙',
    price: 18, image: $r('app.media.product24'), detailImage: $r('app.media.product24'),
    desc: '蔓越莓酸甜，贝果韧劲',
    tag: '健康轻食', tags: ['蔓越莓', '贝果', '健康'],
    detail: '蔓越莓贝果，贝果面包中融入蔓越莓干，酸甜可口，口感韧劲十足，健康轻食首选。',
    features: ['蔓越莓干', '韧劲口感', '健康轻食']
  },
  {
    id: 25, name: '鸡蛋沙拉三明治', category: '轻食烘焙', categoryId: 'bakery', categoryName: '轻食烘焙',
    price: 19, image: $r('app.media.product25'), detailImage: $r('app.media.product25'),
    desc: '蛋香浓郁，沙拉清爽',
    tag: '营养轻食', tags: ['鸡蛋', '沙拉', '三明治'],
    detail: '鸡蛋沙拉三明治，新鲜鸡蛋沙拉搭配软吐司，蛋香浓郁，沙拉酱清爽不腻，营养均衡的早餐选择。',
    features: ['新鲜鸡蛋', '沙拉清爽', '营养均衡']
  },
  {
    id: 26, name: '海盐芝士吐司', category: '轻食烘焙', categoryId: 'bakery', categoryName: '轻食烘焙',
    price: 17, image: $r('app.media.product26'), detailImage: $r('app.media.product26'),
    desc: '海盐微咸，芝士香浓',
    tag: '咸香烘焙', tags: ['海盐', '芝士', '吐司'],
    detail: '海盐芝士吐司，吐司表面撒海盐和芝士烤制，微咸口感带出芝士的香浓，简单却让人上瘾的美味。',
    features: ['海盐提味', '芝士香浓', '简单美味']
  },
  {
    id: 27, name: '半熟芝士', category: '甜品零食', categoryId: 'dessert', categoryName: '甜品零食',
    price: 22, image: $r('app.media.product27'), detailImage: $r('app.media.product27'),
    desc: '芝士浓郁，入口即化',
    tag: '人气甜品', tags: ['芝士', '半熟', '即化'],
    detail: '半熟芝士蛋糕，采用半熟工艺制作，外层微焦，内心柔软湿润，芝士香浓郁，入口即化。',
    features: ['半熟工艺', '柔软湿润', '入口即化']
  },
  {
    id: 28, name: '巴斯克芝士蛋糕', category: '甜品零食', categoryId: 'dessert', categoryName: '甜品零食',
    price: 26, image: $r('app.media.product28'), detailImage: $r('app.media.product28'),
    desc: '焦香外表，芝士丝滑',
    tag: '巴斯克风', tags: ['巴斯克', '焦香', '丝滑'],
    detail: '巴斯克芝士蛋糕，源自西班牙巴斯克地区的烤芝士蛋糕，焦香外表下是丝滑如云的芝士内心。',
    features: ['西班牙风味', '焦香外表', '丝滑内心']
  },
  {
    id: 29, name: '抹茶大福', category: '甜品零食', categoryId: 'dessert', categoryName: '甜品零食',
    price: 18, image: $r('app.media.product29'), detailImage: $r('app.media.product29'),
    desc: '抹茶清香，软糯Q弹',
    tag: '日式甜品', tags: ['抹茶', '大福', '软糯'],
    detail: '抹茶大福，日式糯米大福包裹抹茶奶油馅，外表Q弹软糯，内馅抹茶清香，精致和风甜品。',
    features: ['日式大福', '抹茶奶油', '精致和风']
  }
]

// 默认兜底商品 - 使用项目中真实存在的图片资源
export const DEFAULT_PRODUCT: ProductInfo = {
  id: 0,
  name: '未知商品',
  category: '',
  price: 0,
  image: $r('app.media.product1'),
  desc: ''
}

// 根据ID查找商品，找不到返回 undefined
export function getProductById(id: number): ProductInfo | undefined {
  return productList.find((item: ProductInfo) => item.id === id)
}

// 根据分类名查找商品列表
export function getProductsByCategory(category: string): ProductInfo[] {
  return productList.filter((item: ProductInfo) => item.category === category)
}

// 根据关键词搜索商品
export function searchProducts(keyword: string): ProductInfo[] {
  const text: string = keyword.trim().toLowerCase()
  if (text === '') {
    return [...productList]
  }
  return productList.filter((item: ProductInfo) => {
    return item.name.toLowerCase().includes(text) ||
      item.desc.toLowerCase().includes(text) ||
      (item.categoryName ?? item.category).toLowerCase().includes(text) ||
      item.category.toLowerCase().includes(text) ||
      (item.tag ?? '').toLowerCase().includes(text)
  })
}

// 根据ID数组获取推荐商品列表，过滤掉不存在的ID
export function getRecommendProducts(ids: number[]): ProductInfo[] {
  const result: ProductInfo[] = []
  ids.forEach((id: number) => {
    const product = getProductById(id)
    if (product !== undefined) {
      result.push(product)
    }
  })
  return result
}