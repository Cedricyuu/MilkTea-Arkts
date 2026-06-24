import router from '@ohos.router'
import promptAction from '@ohos.promptAction'
import { productList, CartItemInfo, CartProductInfo, ProductInfo, getProductById } from '../common/ProductData'


@Entry
@Component
struct CartPage {
  @StorageLink('cartCount') cartCount: number = 0
  @StorageLink('cartTotal') cartTotal: number = 0
  @StorageLink('cartItems') cartItems: CartItemInfo[] = []

  aboutToAppear(): void {
    this.refreshCartMoney()
  }

  private goBack(): void {
    router.back()
  }

  private goMenu(): void {
    router.replaceUrl({
      url: 'pages/MenuPage'
    })
  }

  private getProductById(id: number): ProductInfo | undefined {
    return getProductById(id)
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
          count: cartItem.count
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

  private addItem(item: CartProductInfo): void {
    const newCartItems: CartItemInfo[] = []

    this.cartItems.forEach((cartItem: CartItemInfo) => {
      if (cartItem.id === item.id) {
        newCartItems.push({
          id: cartItem.id,
          count: cartItem.count + 1
        })
      } else {
        newCartItems.push(cartItem)
      }
    })

    this.cartItems = newCartItems
    this.refreshCartMoney()
  }

  private reduceItem(item: CartProductInfo): void {
    const newCartItems: CartItemInfo[] = []

    this.cartItems.forEach((cartItem: CartItemInfo) => {
      if (cartItem.id === item.id) {
        if (cartItem.count > 1) {
          newCartItems.push({
            id: cartItem.id,
            count: cartItem.count - 1
          })
        }
      } else {
        newCartItems.push(cartItem)
      }
    })

    this.cartItems = newCartItems
    this.refreshCartMoney()
  }

  private deleteItem(item: CartProductInfo): void {
    const newCartItems: CartItemInfo[] = []

    this.cartItems.forEach((cartItem: CartItemInfo) => {
      if (cartItem.id !== item.id) {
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
    Column() {
      Scroll() {
        Column() {
          this.TopArea()

          if (this.getCartProducts().length === 0) {
            this.EmptyCart()
          } else {
            this.TakeWayCard()
            this.CartTitle()

            ForEach(this.getCartProducts(), (item: CartProductInfo) => {
              this.CartCard(item)
            }, (item: CartProductInfo) => item.id.toString() + '_' + item.count.toString())

            this.PriceCard()
          }

          Blank()
            .height(110)
        }
        .width('100%')
        .padding({ left: 18, right: 18, top: 14 })
      }
      .layoutWeight(1)

      if (this.getCartProducts().length > 0) {
        this.BottomPayBar()
      }

      this.BottomNav()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#EEF7FF')
  }

  @Builder
  TopArea() {
    Row() {
      Stack({ alignContent: Alignment.Center }) {
        Text('←')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .fontColor('#347CBF')
      }
      .width(46)
      .height(46)
      .borderRadius(23)
      .backgroundColor('#FFFFFF')
      .border({
        width: 1,
        color: '#D8EAF7'
      })
      .shadow({
        radius: 10,
        color: '#12000000',
        offsetX: 0,
        offsetY: 4
      })
      .onClick(() => {
        this.goBack()
      })

      Column() {
        Text('购物车')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')

        Text('确认你的点单')
          .fontSize(12)
          .fontColor('#6B8195')
          .margin({ top: 2 })
      }
      .margin({ left: 14 })
      .alignItems(HorizontalAlign.Start)

      Blank()

      Text('共' + this.cartCount.toString() + '件')
        .fontSize(14)
        .fontColor('#347CBF')
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
        .backgroundColor('#DFF0FF')
        .borderRadius(16)
    }
    .width('100%')
    .padding({ left: 0, right: 0, top: 34, bottom: 12 })
  }
@Builder
  EmptyCart() {
    Column() {
      Stack({ alignContent: Alignment.Center }) {
        Text('🛒')
          .fontSize(48)
      }
      .width(110)
      .height(110)
      .borderRadius(55)
      .backgroundColor('#FFFFFF')
      .shadow({
        radius: 14,
        color: '#14000000',
        offsetX: 0,
        offsetY: 6
      })

      Text('购物车空空的')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#113B5F')
        .margin({ top: 26 })

      Text('快去挑选喜欢的奶茶、咖啡和甜品吧')
        .fontSize(14)
        .fontColor('#6B8195')
        .margin({ top: 10 })

      Button('去点单')
        .width(150)
        .height(48)
        .fontSize(17)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
        .backgroundColor('#347CBF')
        .borderRadius(24)
        .margin({ top: 30 })
        .onClick(() => {
          this.goMenu()
        })
    }
    .width('100%')
    .height(520)
    .justifyContent(FlexAlign.Center)
  }

  @Builder
  TakeWayCard() {
    Row() {
      Column() {
        Text('温馨提示')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .margin({ bottom: 6 })

        Text('饮品现点现做，请尽快取餐')
          .fontSize(14)
          .fontColor('#6B8195')

        Text('预计 10-15 分钟完成制作')
          .fontSize(13)
          .fontColor('#6B8195')
          .margin({ top: 6 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Text('推荐')
        .fontSize(13)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
        .backgroundColor('#347CBF')
        .borderRadius(16)
    }
    .width('100%')
    .padding(18)
    .backgroundColor('#FFFFFF')
    .borderRadius(26)
    .shadow({
      radius: 12,
      color: '#12000000',
      offsetX: 0,
      offsetY: 5
    })
  }

  @Builder
  CartTitle() {
    Row() {
      Text('已选商品')
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#113B5F')
        .layoutWeight(1)

      Text('清空')
        .fontSize(14)
        .fontColor('#6B8195')
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
        .backgroundColor('#DFF0FF')
        .borderRadius(15)
        .onClick(() => {
          this.clearCart()
        })
    }
    .width('100%')
    .margin({ top: 26, bottom: 14 })
  }

  @Builder
  CartCard(item: CartProductInfo) {
    Row() {
      Image(item.image)
        .width(88)
        .height(88)
        .objectFit(ImageFit.Cover)
        .borderRadius(20)
        .backgroundColor('#DFF0FF')

      Column() {
        Row() {
          Text(item.name)
            .fontSize(17)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
            .layoutWeight(1)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })

          Text(item.category)
            .fontSize(12)
            .fontColor('#347CBF')
            .padding({ left: 8, right: 8, top: 4, bottom: 4 })
            .backgroundColor('#DFF0FF')
            .borderRadius(12)
        }
        .width('100%')

        Text(item.desc)
          .fontSize(12)
          .fontColor('#6B8195')
          .margin({ top: 6 })
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .width('100%')

        Row() {
          Text('￥' + item.price.toString())
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor('#347CBF')

          Blank()

          Stack({ alignContent: Alignment.Center }) {
            Text('-')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#347CBF')
          }
          .width(32)
          .height(32)
          .borderRadius(16)
          .backgroundColor('#DFF0FF')
          .onClick(() => {
            this.reduceItem(item)
          })

          Text(item.count.toString())
            .fontSize(17)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
            .margin({ left: 12, right: 12 })

          Stack({ alignContent: Alignment.Center }) {
            Text('＋')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
          }
          .width(32)
          .height(32)
          .borderRadius(16)
          .backgroundColor('#347CBF')
          .onClick(() => {
            this.addItem(item)
          })
        }
        .width('100%')
        .margin({ top: 10 })

        Text('删除')
          .fontSize(12)
          .fontColor('#E85D5D')
          .margin({ top: 8 })
          .onClick(() => {
            this.deleteItem(item)
          })
      }
      .layoutWeight(1)
      .margin({ left: 14 })
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .padding(14)
    .margin({ bottom: 14 })
    .backgroundColor('#FFFFFF')
    .borderRadius(24)
    .shadow({
      radius: 10,
      color: '#12000000',
      offsetX: 0,
      offsetY: 4
    })
  }

  @Builder
  PriceCard() {
    Column() {
      Row() {
        Text('商品数量')
          .fontSize(15)
          .fontColor('#6B8195')
          .layoutWeight(1)

        Text(this.cartCount.toString() + ' 件')
          .fontSize(15)
          .fontColor('#113B5F')
      }
      .width('100%')

      Row() {
        Text('商品金额')
          .fontSize(15)
          .fontColor('#6B8195')
          .layoutWeight(1)

        Text('￥' + this.cartTotal.toString())
          .fontSize(15)
          .fontColor('#113B5F')
      }
      .width('100%')
      .margin({ top: 12 })

      Row() {
        Text('优惠金额')
          .fontSize(15)
          .fontColor('#6B8195')
          .layoutWeight(1)

        Text('￥0')
          .fontSize(15)
          .fontColor('#113B5F')
      }
      .width('100%')
      .margin({ top: 12 })

      Row() {
        Text('实付合计')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .layoutWeight(1)

        Text('￥' + this.cartTotal.toString())
          .fontSize(26)
          .fontWeight(FontWeight.Bold)
          .fontColor('#347CBF')
      }
      .width('100%')
      .margin({ top: 18 })
    }
    .width('100%')
    .padding(18)
    .margin({ top: 10 })
    .backgroundColor('#FFFFFF')
    .borderRadius(24)
    .shadow({
      radius: 10,
      color: '#12000000',
      offsetX: 0,
      offsetY: 4
    })
  }

  @Builder
  BottomPayBar() {
    Row() {
      Column() {
        Text('合计')
          .fontSize(14)
          .fontColor('#6B8195')

        Text('￥' + this.cartTotal.toString())
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor('#347CBF')
          .margin({ top: 2 })
      }
      .alignItems(HorizontalAlign.Start)

      Blank()

      Button('去结算')
        .width(132)
        .height(50)
        .fontSize(17)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
        .backgroundColor(this.cartCount === 0 ? '#B8CDDC' : '#347CBF')
        .borderRadius(25)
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
      color: '#18000000',
      offsetX: 0,
      offsetY: -4
    })
  }

  @Builder
  BottomNav() {
    Row() {
      this.BottomItem($r('app.media.home'), '首页', false, 'pages/HomePage')
      this.BottomItem($r('app.media.menu'), '点单', false, 'pages/MenuPage')
      this.BottomItem($r('app.media.cart'), '购物车', true, '')
      this.BottomItem($r('app.media.mine'), '我的', false, 'pages/MinePage')
    }
    .width('100%')
    .height(72)
    .padding({ left: 8, right: 8 })
    .backgroundColor('#FFFFFF')
  }

  @Builder
  BottomItem(icon: Resource, title: string, selected: boolean, pageUrl: string) {
    Column() {
      Image(icon)
        .width(24)
        .height(24)
        .objectFit(ImageFit.Contain)
        .opacity(selected ? 1 : 0.5)

      Text(title)
        .fontSize(12)
        .fontColor(selected ? '#347CBF' : '#9AADBD')
        .margin({ top: 4 })
    }
    .layoutWeight(1)
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      if (pageUrl !== '') {
        router.pushUrl({
          url: pageUrl
        })
      }
    })
  }}