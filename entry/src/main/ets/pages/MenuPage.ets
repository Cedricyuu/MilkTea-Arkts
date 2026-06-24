import router from '@ohos.router'
import promptAction from '@ohos.promptAction'
import { productList, categoryList, CartItemInfo, ProductInfo, CartProductInfo, CategoryInfo, MenuParams, getProductById } from '../common/ProductData'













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
    return getProductById(id)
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
        productId: item.id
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