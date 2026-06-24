import router from '@ohos.router'
import promptAction from '@ohos.promptAction'

interface MenuParams {
  category?: string
  productId?: number
}

interface CategoryInfo {
  id: number
  name: string
}

interface ProductInfo {
  id: number
  name: string
  category: string
  price: number
  image: Resource
  desc: string
}

interface CartItemInfo {
  id: number
  count: number
  temperature: string
  sugar: string
}

interface CartProductInfo {
  id: number
  name: string
  category: string
  price: number
  image: Resource
  desc: string
  count: number
  temperature: string
  sugar: string
}

const categoryList: CategoryInfo[] = [
  { id: 1, name: '大师咖啡' },
  { id: 2, name: 'SOE小黑杯' },
  { id: 3, name: '果咖冰萃' },
  { id: 4, name: '小鹿茶' },
  { id: 5, name: '瑞纳冰' },
  { id: 6, name: '轻食烘焙' },
  { id: 7, name: '甜品零食' }
]

const productList: ProductInfo[] = [
  { id: 1, name: '标准美式', category: '大师咖啡', price: 16, image: $r('app.media.product5'), desc: '经典美式，清爽提神' },
  { id: 2, name: '加浓美式', category: '大师咖啡', price: 18, image: $r('app.media.product14'), desc: '加浓咖啡，醇厚浓郁' },
  { id: 3, name: '原味拿铁', category: '大师咖啡', price: 19, image: $r('app.media.product12'), desc: '经典拿铁，奶香顺滑' },
  { id: 4, name: '生椰拿铁', category: '大师咖啡', price: 20, image: $r('app.media.product4'), desc: '椰香浓郁，咖啡顺滑' },
  { id: 5, name: '厚乳拿铁', category: '大师咖啡', price: 21, image: $r('app.media.product5'), desc: '厚牛乳融合，浓郁醇香' },

  { id: 6, name: '花魁·美式', category: 'SOE小黑杯', price: 22, image: $r('app.media.product6'), desc: '单一产地，花香馥郁' },
  { id: 7, name: '耶加雪菲·拿铁', category: 'SOE小黑杯', price: 23, image: $r('app.media.product7'), desc: '柑橘果香，奶香融合' },
  { id: 8, name: '云南普洱·美式', category: 'SOE小黑杯', price: 22, image: $r('app.media.product8'), desc: '国货精品，醇厚回甘' },
  { id: 9, name: '哥斯达黎加·拿铁', category: 'SOE小黑杯', price: 25, image: $r('app.media.product9'), desc: '热带果酸，奶香丝滑' },

  { id: 10, name: '闪光橙橙冰萃', category: '果咖冰萃', price: 20, image: $r('app.media.product10'), desc: '橙香闪耀，冰爽激爽' },
  { id: 11, name: '橙C美式', category: '果咖冰萃', price: 19, image: $r('app.media.product11'), desc: '鲜橙果香，美式清爽' },
  { id: 12, name: '葡萄冰萃咖啡', category: '果咖冰萃', price: 21, image: $r('app.media.product12'), desc: '葡萄果香，咖啡冰萃' },
  { id: 13, name: '椰青冰萃美式', category: '果咖冰萃', price: 22, image: $r('app.media.product13'), desc: '椰青清甜，美式冰爽' },

  { id: 14, name: '轻轻茉莉·轻乳茶', category: '小鹿茶', price: 18, image: $r('app.media.product14'), desc: '茉莉清香，轻乳顺滑' },
  { id: 15, name: '如梦令·功夫轻乳茶', category: '小鹿茶', price: 20, image: $r('app.media.product15'), desc: '功夫茶底，轻乳醇香' },
  { id: 16, name: '丝绒单丛轻乳茶', category: '小鹿茶', price: 19, image: $r('app.media.product16'), desc: '单丛茶底，丝绒顺滑' },
  { id: 17, name: '葡萄柠檬茶', category: '小鹿茶', price: 17, image: $r('app.media.product17'), desc: '葡萄酸甜，柠檬清爽' },
  { id: 18, name: '蜜瓜乌龙茶', category: '小鹿茶', price: 18, image: $r('app.media.product18'), desc: '蜜瓜清甜，乌龙茶香' },

  { id: 19, name: '抹茶瑞纳冰', category: '瑞纳冰', price: 24, image: $r('app.media.product19'), desc: '抹茶浓郁，冰沙绵密' },
  { id: 20, name: '巧克力瑞纳冰', category: '瑞纳冰', price: 24, image: $r('app.media.product20'), desc: '巧克力香，冰沙丝滑' },
  { id: 21, name: '杨枝甘露瑞纳冰', category: '瑞纳冰', price: 25, image: $r('app.media.product21'), desc: '芒果清甜，椰香冰沙' },
  { id: 22, name: '卡布奇诺瑞纳冰', category: '瑞纳冰', price: 23, image: $r('app.media.product22'), desc: '咖啡冰沙，奶泡绵密' },

  { id: 23, name: '原味可颂', category: '轻食烘焙', price: 16, image: $r('app.media.product23'), desc: '外酥内软，黄油飘香' },
  { id: 24, name: '蔓越莓贝果', category: '轻食烘焙', price: 18, image: $r('app.media.product24'), desc: '蔓越莓酸甜，贝果韧劲' },
  { id: 25, name: '鸡蛋沙拉三明治', category: '轻食烘焙', price: 19, image: $r('app.media.product25'), desc: '蛋香浓郁，沙拉清爽' },
  { id: 26, name: '海盐芝士吐司', category: '轻食烘焙', price: 17, image: $r('app.media.product26'), desc: '海盐微咸，芝士香浓' },

  { id: 27, name: '半熟芝士', category: '甜品零食', price: 22, image: $r('app.media.product27'), desc: '芝士浓郁，入口即化' },
  { id: 28, name: '巴斯克芝士蛋糕', category: '甜品零食', price: 26, image: $r('app.media.product28'), desc: '焦香外表，芝士丝滑' },
  { id: 29, name: '抹茶大福', category: '甜品零食', price: 18, image: $r('app.media.product29'), desc: '抹茶清香，软糯Q弹' }
]

@Entry
@Component
struct MenuPage {
  @State currentCategory: string = '大师咖啡'
  @State showCartSheet: boolean = false
  @State showSpecSheet: boolean = false
  @State selectedProductId: number = 1
  @State selectedCount: number = 1
  @State selectedTemperature: string = '正常冰'
  @State selectedSugar: string = '正常糖'

  @StorageLink('cartCount') cartCount: number = 0
  @StorageLink('cartTotal') cartTotal: number = 0
  @StorageLink('cartItems') cartItems: CartItemInfo[] = []

  private temperatureList: string[] = ['正常冰', '少冰', '去冰', '常温', '热']
  private sugarList: string[] = ['正常糖', '七分糖', '五分糖', '三分糖', '无糖']

  aboutToAppear(): void {
    const params = router.getParams() as MenuParams

    if (params && params.category !== undefined) {
      this.currentCategory = this.getCategoryNameByParam(params.category)
    }

    if (params && params.productId !== undefined) {
      const product = this.getProductById(Number(params.productId))

      if (product !== undefined) {
        this.currentCategory = product.category
        this.openSpecSheet(product)
      }
    }

    this.refreshCartMoney()
  }

  private getCategoryNameByParam(category: string): string {
    if (category === 'masterCoffee' || category === 'coffee') {
      return '大师咖啡'
    }

    if (category === 'soeCoffee') {
      return 'SOE小黑杯'
    }

    if (category === 'fruitCoffee' || category === 'fruitTea') {
      return '果咖冰萃'
    }

    if (category === 'luckyTea' || category === 'milkTea') {
      return '小鹿茶'
    }

    if (category === 'ruinaIce') {
      return '瑞纳冰'
    }

    if (category === 'bakery') {
      return '轻食烘焙'
    }

    if (category === 'dessert') {
      return '甜品零食'
    }

    return '大师咖啡'
  }

  private getCurrentProducts(): ProductInfo[] {
    return productList.filter((item: ProductInfo) => item.category === this.currentCategory)
  }

  private getProductById(id: number): ProductInfo | undefined {
    return productList.find((item: ProductInfo) => item.id === id)
  }

  private getSelectedProduct(): ProductInfo {
    const product = this.getProductById(this.selectedProductId)

    if (product !== undefined) {
      return product
    }

    return productList[0]
  }

  private isNoSpecCategory(category: string): boolean {
    return category === '甜品零食' || category === '轻食烘焙'
  }

  private goHome(): void {
    router.replaceUrl({
      url: 'pages/HomePage'
    })
  }

  private goDetail(item: ProductInfo): void {
    this.showSpecSheet = false

    router.pushUrl({
      url: 'pages/DetailPage',
      params: {
        id: item.id
      }
    }).catch(() => {
      promptAction.showToast({
        message: '详情页跳转失败，请检查 DetailPage 是否注册'
      })
    })
  }

  private openSpecSheet(item: ProductInfo): void {
    this.selectedProductId = item.id
    this.selectedCount = 1

    if (this.isNoSpecCategory(item.category)) {
      this.selectedTemperature = '默认'
      this.selectedSugar = '默认'
    } else {
      this.selectedTemperature = '正常冰'
      this.selectedSugar = '正常糖'
    }

    this.showSpecSheet = true
  }

  private closeSpecSheet(): void {
    this.showSpecSheet = false
  }

  private addSelectedCount(): void {
    this.selectedCount++
  }

  private reduceSelectedCount(): void {
    if (this.selectedCount > 1) {
      this.selectedCount--
    }
  }

  private getProductTotalCount(id: number): number {
    let count: number = 0

    this.cartItems.forEach((item: CartItemInfo) => {
      if (item.id === id && item.count > 0) {
        count += item.count
      }
    })

    return count
  }

  private getSpecText(item: CartProductInfo): string {
    if (this.isNoSpecCategory(item.category)) {
      return '默认规格'
    }

    return item.temperature + ' / ' + item.sugar
  }

  private getSelectedSpecText(): string {
    const product = this.getSelectedProduct()

    if (this.isNoSpecCategory(product.category)) {
      return '默认规格'
    }

    return this.selectedTemperature + ' / ' + this.selectedSugar
  }

  private getCartProducts(): CartProductInfo[] {
    const result: CartProductInfo[] = []

    this.cartItems.forEach((cartItem: CartItemInfo) => {
      const product = this.getProductById(cartItem.id)

      if (product !== undefined && cartItem.count > 0) {
        result.push({
          id: product.id,
          name: product.name,
          category: product.category,
          price: product.price,
          image: product.image,
          desc: product.desc,
          count: cartItem.count,
          temperature: cartItem.temperature,
          sugar: cartItem.sugar
        })
      }
    })

    return result
  }

  private refreshCartMoney(): void {
    let count: number = 0
    let total: number = 0

    this.cartItems.forEach((cartItem: CartItemInfo) => {
      const product = this.getProductById(cartItem.id)

      if (product !== undefined && cartItem.count > 0) {
        count += cartItem.count
        total += product.price * cartItem.count
      }
    })

    this.cartCount = count
    this.cartTotal = total
  }

  private addCartWithSpec(): void {
    const product = this.getSelectedProduct()
    let hasItem: boolean = false
    const newCartItems: CartItemInfo[] = []

    this.cartItems.forEach((item: CartItemInfo) => {
      if (
        item.id === product.id &&
          item.temperature === this.selectedTemperature &&
          item.sugar === this.selectedSugar
      ) {
        hasItem = true
        newCartItems.push({
          id: item.id,
          count: item.count + this.selectedCount,
          temperature: item.temperature,
          sugar: item.sugar
        })
      } else {
        newCartItems.push(item)
      }
    })

    if (!hasItem) {
      newCartItems.push({
        id: product.id,
        count: this.selectedCount,
        temperature: this.selectedTemperature,
        sugar: this.selectedSugar
      })
    }

    this.cartItems = newCartItems
    this.refreshCartMoney()
    this.showSpecSheet = false

    promptAction.showToast({
      message: product.name + ' 已加入购物车'
    })
  }

  private addCartItem(item: CartProductInfo): void {
    const newCartItems: CartItemInfo[] = []

    this.cartItems.forEach((cartItem: CartItemInfo) => {
      if (
        cartItem.id === item.id &&
          cartItem.temperature === item.temperature &&
          cartItem.sugar === item.sugar
      ) {
        newCartItems.push({
          id: cartItem.id,
          count: cartItem.count + 1,
          temperature: cartItem.temperature,
          sugar: cartItem.sugar
        })
      } else {
        newCartItems.push(cartItem)
      }
    })

    this.cartItems = newCartItems
    this.refreshCartMoney()
  }

  private reduceCartItem(item: CartProductInfo): void {
    const newCartItems: CartItemInfo[] = []

    this.cartItems.forEach((cartItem: CartItemInfo) => {
      if (
        cartItem.id === item.id &&
          cartItem.temperature === item.temperature &&
          cartItem.sugar === item.sugar
      ) {
        if (cartItem.count > 1) {
          newCartItems.push({
            id: cartItem.id,
            count: cartItem.count - 1,
            temperature: cartItem.temperature,
            sugar: cartItem.sugar
          })
        }
      } else {
        newCartItems.push(cartItem)
      }
    })

    this.cartItems = newCartItems
    this.refreshCartMoney()
  }

  private deleteCartItem(item: CartProductInfo): void {
    const newCartItems: CartItemInfo[] = []

    this.cartItems.forEach((cartItem: CartItemInfo) => {
      if (
        cartItem.id !== item.id ||
          cartItem.temperature !== item.temperature ||
          cartItem.sugar !== item.sugar
      ) {
        newCartItems.push(cartItem)
      }
    })

    this.cartItems = newCartItems
    this.refreshCartMoney()

    promptAction.showToast({
      message: item.name + ' 已删除'
    })
  }

  private clearCart(): void {
    if (this.cartCount === 0) {
      promptAction.showToast({
        message: '购物车已经是空的'
      })
      return
    }

    this.cartItems = []
    this.cartCount = 0
    this.cartTotal = 0

    promptAction.showToast({
      message: '购物车已清空'
    })
  }

  private getCartSheetHeight(): string {
    const typeCount: number = this.getCartProducts().length

    if (typeCount <= 0) {
      return '34%'
    }

    if (typeCount === 1) {
      return '42%'
    }

    if (typeCount === 2) {
      return '52%'
    }

    if (typeCount === 3) {
      return '62%'
    }

    return '75%'
  }

  private checkout(): void {
    if (this.cartCount === 0) {
      promptAction.showToast({
        message: '请先选择商品'
      })
      return
    }

    router.pushUrl({
      url: 'pages/OrderPage'
    })
  }

  build() {
    Stack() {
      Column() {
        this.TopBar()

        Row() {
          this.CategoryList()
          this.ProductList()
        }
        .layoutWeight(1)
        .width('100%')

        this.BottomCartBar()
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#EEF6FF')

      if (this.showCartSheet) {
        this.CartSheetMask()
      }

      if (this.showSpecSheet) {
        this.SpecSheetMask()
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#EEF6FF')
  }

  @Builder
  TopBar() {
    Row() {
      Stack({ alignContent: Alignment.Center }) {
        Text('←')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor('#347CBF')
      }
      .width(48)
      .height(48)
      .borderRadius(24)
      .backgroundColor('#FFFFFF')
      .border({
        width: 1,
        color: '#D5E8F7'
      })
      .shadow({
        radius: 12,
        color: '#12000000',
        offsetX: 0,
        offsetY: 5
      })
      .onClick(() => {
        this.goHome()
      })

      Column() {
        Text('商品菜单')
          .fontSize(26)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')

        Text('点击商品查看详情，点 + 选择规格')
          .fontSize(12)
          .fontColor('#6B8195')
          .margin({ top: 3 })
      }
      .margin({ left: 14 })
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Text('共' + productList.length.toString() + '件')
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor('#347CBF')
        .padding({ left: 13, right: 13, top: 7, bottom: 7 })
        .backgroundColor('#DFF0FF')
        .borderRadius(18)
    }
    .width('100%')
    .height(88)
    .padding({ left: 18, right: 18 })
    .backgroundColor('#EEF6FF')
  }

  @Builder
  CategoryList() {
    Column() {
      ForEach(categoryList, (item: CategoryInfo) => {
        Column() {
          Text(item.name)
            .fontSize(16)
            .fontWeight(this.currentCategory === item.name ? FontWeight.Bold : FontWeight.Medium)
            .fontColor(this.currentCategory === item.name ? '#FFFFFF' : '#6B8195')
        }
        .width(72)
        .height(52)
        .justifyContent(FlexAlign.Center)
        .backgroundColor(this.currentCategory === item.name ? '#347CBF' : '#FFFFFF')
        .borderRadius(18)
        .shadow({
          radius: this.currentCategory === item.name ? 10 : 6,
          color: this.currentCategory === item.name ? '#20347CBF' : '#0A000000',
          offsetX: 0,
          offsetY: this.currentCategory === item.name ? 4 : 2
        })
        .margin({ bottom: 14 })
        .onClick(() => {
          this.currentCategory = item.name
        })
      }, (item: CategoryInfo) => item.id.toString())
    }
    .width(94)
    .height('100%')
    .alignItems(HorizontalAlign.Center)
    .padding({ left: 10, right: 10, top: 14 })
    .backgroundColor('#EEF6FF')
  }

  @Builder
  ProductList() {
    Scroll() {
      Column() {
        ForEach(this.getCurrentProducts(), (item: ProductInfo) => {
          this.ProductCard(item)
        }, (item: ProductInfo) => item.id.toString())

        Blank()
          .height(22)
      }
      .width('100%')
      .padding({ left: 6, right: 14, top: 12 })
    }
    .layoutWeight(1)
    .height('100%')
    .backgroundColor('#F6FAFF')
  }

  @Builder
  ProductCard(item: ProductInfo) {
    Row() {
      Stack({ alignContent: Alignment.Center }) {
        Image(item.image)
          .width(74)
          .height(74)
          .objectFit(ImageFit.Contain)
      }
      .width(88)
      .height(88)
      .borderRadius(22)
      .backgroundColor('#F4F9FF')
      .onClick(() => {
        this.goDetail(item)
      })

      Column() {
        Row() {
          Text(item.name)
            .fontSize(17)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .layoutWeight(1)

          if (this.getProductTotalCount(item.id) > 0) {
            Text('已选' + this.getProductTotalCount(item.id).toString())
              .fontSize(11)
              .fontWeight(FontWeight.Medium)
              .fontColor('#347CBF')
              .padding({ left: 8, right: 8, top: 4, bottom: 4 })
              .backgroundColor('#DFF0FF')
              .borderRadius(12)
          }
        }
        .width('100%')

        Text(item.desc)
          .fontSize(12)
          .fontColor('#6B8195')
          .margin({ top: 6 })
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Row() {
          Text('￥' + item.price.toString())
            .fontSize(23)
            .fontWeight(FontWeight.Bold)
            .fontColor('#347CBF')
            .layoutWeight(1)

          Stack({ alignContent: Alignment.Center }) {
            Text('+')
              .fontSize(25)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
          }
          .width(38)
          .height(38)
          .borderRadius(19)
          .backgroundColor('#347CBF')
          .shadow({
            radius: 8,
            color: '#20347CBF',
            offsetX: 0,
            offsetY: 4
          })
          .onClick(() => {
            this.openSpecSheet(item)
          })
        }
        .width('100%')
        .margin({ top: 13 })
      }
      .layoutWeight(1)
      .margin({ left: 13 })
      .alignItems(HorizontalAlign.Start)
      .onClick(() => {
        this.goDetail(item)
      })
    }
    .width('100%')
    .padding({ left: 12, right: 12, top: 12, bottom: 12 })
    .margin({ bottom: 14 })
    .backgroundColor('#FFFFFF')
    .borderRadius(24)
    .shadow({
      radius: 10,
      color: '#10000000',
      offsetX: 0,
      offsetY: 4
    })
  }

  @Builder
  BottomCartBar() {
    Row() {
      Row() {
        Stack({ alignContent: Alignment.Center }) {
          Image($r('app.media.shopping'))
            .width(28)
            .height(28)
            .objectFit(ImageFit.Contain)

          if (this.cartCount > 0) {
            Text(this.cartCount.toString())
              .fontSize(10)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
              .width(18)
              .height(18)
              .textAlign(TextAlign.Center)
              .backgroundColor('#347CBF')
              .borderRadius(9)
              .position({ x: 28, y: -4 })
          }
        }
        .width(50)
        .height(50)
        .borderRadius(25)
        .backgroundColor('#DFF0FF')

        Column() {
          Text('购物车')
            .fontSize(12)
            .fontColor('#6B8195')

          Text('已选 ' + this.cartCount.toString() + ' 件')
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
            .margin({ top: 3 })
        }
        .margin({ left: 10 })
        .alignItems(HorizontalAlign.Start)
      }
      .onClick(() => {
        this.showCartSheet = true
      })

      Blank()

      Column() {
        Text('合计')
          .fontSize(11)
          .fontColor('#6B8195')

        Text('￥' + this.cartTotal.toString())
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#347CBF')
          .margin({ top: 1 })
      }
      .alignItems(HorizontalAlign.End)
      .margin({ right: 12 })

      Button('去结算')
        .width(116)
        .height(48)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
        .backgroundColor(this.cartCount === 0 ? '#B8CDDC' : '#347CBF')
        .borderRadius(24)
        .onClick(() => {
          this.checkout()
        })
    }
    .width('100%')
    .height(88)
    .padding({ left: 18, right: 18 })
    .backgroundColor('#FFFFFF')
    .shadow({
      radius: 14,
      color: '#14000000',
      offsetX: 0,
      offsetY: -4
    })
  }

  @Builder
  SpecSheetMask() {
    Column() {
      Blank()
        .layoutWeight(1)
        .onClick(() => {
          this.closeSpecSheet()
        })

      this.SpecSheet()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#66000000')
  }

  @Builder
  SpecSheet() {
    Column() {
      Row() {
        Text('选择规格')
          .fontSize(23)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .layoutWeight(1)

        Text('×')
          .fontSize(26)
          .fontColor('#6B8195')
          .onClick(() => {
            this.closeSpecSheet()
          })
      }
      .width('100%')
      .margin({ bottom: 16 })

      Row() {
        Image(this.getSelectedProduct().image)
          .width(88)
          .height(88)
          .objectFit(ImageFit.Cover)
          .borderRadius(20)

        Column() {
          Text(this.getSelectedProduct().name)
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })

          Text(this.getSelectedProduct().desc)
            .fontSize(13)
            .fontColor('#6B8195')
            .margin({ top: 6 })
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })

          Row() {
            Text('￥' + this.getSelectedProduct().price.toString())
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor('#347CBF')
              .layoutWeight(1)

            Text('查看详情 >')
              .fontSize(12)
              .fontColor('#347CBF')
          }
          .width('100%')
          .margin({ top: 8 })
        }
        .layoutWeight(1)
        .margin({ left: 14 })
        .alignItems(HorizontalAlign.Start)
      }
      .width('100%')
      .padding(14)
      .backgroundColor('#F4F9FF')
      .borderRadius(22)
      .onClick(() => {
        this.goDetail(this.getSelectedProduct())
      })

      if (!this.isNoSpecCategory(this.getSelectedProduct().category)) {
        Text('温度')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .margin({ top: 18 })
          .width('100%')

        Flex({ wrap: FlexWrap.Wrap }) {
          ForEach(this.temperatureList, (item: string) => {
            this.TemperatureChip(item)
          }, (item: string) => item)
        }
        .width('100%')
        .margin({ top: 10 })

        Text('糖度')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .margin({ top: 18 })
          .width('100%')

        Flex({ wrap: FlexWrap.Wrap }) {
          ForEach(this.sugarList, (item: string) => {
            this.SugarChip(item)
          }, (item: string) => item)
        }
        .width('100%')
        .margin({ top: 10 })
      } else {
        Text('该商品无需选择温度和糖度')
          .fontSize(14)
          .fontColor('#6B8195')
          .width('100%')
          .padding(14)
          .margin({ top: 18 })
          .backgroundColor('#F4F9FF')
          .borderRadius(18)
      }

      Row() {
        Column() {
          Text('数量')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')

          Text(this.getSelectedSpecText())
            .fontSize(12)
            .fontColor('#6B8195')
            .margin({ top: 5 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        Stack({ alignContent: Alignment.Center }) {
          Text('－')
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#347CBF')
        }
        .width(34)
        .height(34)
        .borderRadius(17)
        .backgroundColor('#DFF0FF')
        .onClick(() => {
          this.reduceSelectedCount()
        })

        Text(this.selectedCount.toString())
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .margin({ left: 14, right: 14 })

        Stack({ alignContent: Alignment.Center }) {
          Text('＋')
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')
        }
        .width(34)
        .height(34)
        .borderRadius(17)
        .backgroundColor('#347CBF')
        .onClick(() => {
          this.addSelectedCount()
        })
      }
      .width('100%')
      .margin({ top: 20 })

      Button('加入购物车')
        .width('100%')
        .height(52)
        .fontSize(17)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
        .backgroundColor('#347CBF')
        .borderRadius(26)
        .margin({ top: 22 })
        .onClick(() => {
          this.addCartWithSpec()
        })
    }
    .width('100%')
    .padding({ left: 20, right: 20, top: 22, bottom: 22 })
    .backgroundColor('#FFFFFF')
    .borderRadius({ topLeft: 30, topRight: 30 })
  }

  @Builder
  TemperatureChip(title: string) {
    Text(title)
      .fontSize(14)
      .fontWeight(this.selectedTemperature === title ? FontWeight.Bold : FontWeight.Normal)
      .fontColor(this.selectedTemperature === title ? '#FFFFFF' : '#6B8195')
      .padding({ left: 16, right: 16, top: 9, bottom: 9 })
      .margin({ right: 10, bottom: 10 })
      .backgroundColor(this.selectedTemperature === title ? '#347CBF' : '#DFF0FF')
      .borderRadius(18)
      .onClick(() => {
        this.selectedTemperature = title
      })
  }

  @Builder
  SugarChip(title: string) {
    Text(title)
      .fontSize(14)
      .fontWeight(this.selectedSugar === title ? FontWeight.Bold : FontWeight.Normal)
      .fontColor(this.selectedSugar === title ? '#FFFFFF' : '#6B8195')
      .padding({ left: 16, right: 16, top: 9, bottom: 9 })
      .margin({ right: 10, bottom: 10 })
      .backgroundColor(this.selectedSugar === title ? '#347CBF' : '#DFF0FF')
      .borderRadius(18)
      .onClick(() => {
        this.selectedSugar = title
      })
  }

  @Builder
  CartSheetMask() {
    Column() {
      Blank()
        .layoutWeight(1)
        .onClick(() => {
          this.showCartSheet = false
        })

      this.CartSheet()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#66000000')
  }

  @Builder
  CartSheet() {
    Column() {
      Row() {
        Text('购物车')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .layoutWeight(1)

        if (this.cartCount > 0) {
          Text('清空')
            .fontSize(14)
            .fontColor('#E85D5D')
            .padding({ left: 12, right: 12, top: 6, bottom: 6 })
            .backgroundColor('#DFF0FF')
            .borderRadius(15)
            .margin({ right: 12 })
            .onClick(() => {
              this.clearCart()
            })
        }

        Text('×')
          .fontSize(26)
          .fontColor('#6B8195')
          .onClick(() => {
            this.showCartSheet = false
          })
      }
      .width('100%')
      .margin({ bottom: 14 })

      if (this.getCartProducts().length === 0) {
        this.EmptyCartInSheet()
      } else {
        Scroll() {
          Column() {
            ForEach(this.getCartProducts(), (item: CartProductInfo) => {
              this.CartSheetItem(item)
            }, (item: CartProductInfo) => {
              return item.id.toString() + '_' + item.temperature + '_' + item.sugar + '_' + item.count.toString()
            })
          }
          .width('100%')
        }
        .layoutWeight(1)

        this.CartSheetBottom()
      }
    }
    .width('100%')
    .height(this.getCartSheetHeight())
    .padding({ left: 18, right: 18, top: 20, bottom: 18 })
    .backgroundColor('#EEF6FF')
    .borderRadius({ topLeft: 30, topRight: 30 })
  }

  @Builder
  EmptyCartInSheet() {
    Column() {
      Text('🛒')
        .fontSize(44)

      Text('购物车空空的')
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#113B5F')
        .margin({ top: 16 })

      Text('先选择喜欢的咖啡、茶饮、轻食吧')
        .fontSize(13)
        .fontColor('#6B8195')
        .margin({ top: 8 })
    }
    .width('100%')
    .height(190)
    .justifyContent(FlexAlign.Center)
  }

  @Builder
  CartSheetItem(item: CartProductInfo) {
    Row() {
      Image(item.image)
        .width(72)
        .height(72)
        .objectFit(ImageFit.Cover)
        .borderRadius(18)

      Column() {
        Row() {
          Text(item.name)
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
            .layoutWeight(1)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })

          Text('￥' + item.price.toString())
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor('#347CBF')
        }
        .width('100%')

        Text(this.getSpecText(item))
          .fontSize(12)
          .fontColor('#6B8195')
          .margin({ top: 5 })

        Row() {
          Stack({ alignContent: Alignment.Center }) {
            Text('－')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor('#347CBF')
          }
          .width(30)
          .height(30)
          .borderRadius(15)
          .backgroundColor('#DFF0FF')
          .onClick(() => {
            this.reduceCartItem(item)
          })

          Text(item.count.toString())
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
            .margin({ left: 12, right: 12 })

          Stack({ alignContent: Alignment.Center }) {
            Text('＋')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
          }
          .width(30)
          .height(30)
          .borderRadius(15)
          .backgroundColor('#347CBF')
          .onClick(() => {
            this.addCartItem(item)
          })

          Blank()

          Text('删除')
            .fontSize(12)
            .fontColor('#E85D5D')
            .onClick(() => {
              this.deleteCartItem(item)
            })
        }
        .width('100%')
        .margin({ top: 8 })
      }
      .layoutWeight(1)
      .margin({ left: 12 })
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .padding(12)
    .margin({ bottom: 12 })
    .backgroundColor('#FFFFFF')
    .borderRadius(22)
    .shadow({
      radius: 8,
      color: '#10000000',
      offsetX: 0,
      offsetY: 3
    })
  }

  @Builder
  CartSheetBottom() {
    Row() {
      Column() {
        Text('合计 ' + this.cartCount.toString() + ' 件')
          .fontSize(13)
          .fontColor('#6B8195')

        Text('￥' + this.cartTotal.toString())
          .fontSize(27)
          .fontWeight(FontWeight.Bold)
          .fontColor('#347CBF')
          .margin({ top: 2 })
      }
      .alignItems(HorizontalAlign.Start)

      Blank()

      Button('去结算')
        .width(132)
        .height(48)
        .fontSize(17)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
        .backgroundColor(this.cartCount === 0 ? '#B8CDDC' : '#347CBF')
        .borderRadius(24)
        .onClick(() => {
          this.checkout()
        })
    }
    .width('100%')
    .height(72)
    .margin({ top: 10 })
  }
}