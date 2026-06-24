import router from '@ohos.router'
import promptAction from '@ohos.promptAction'
import { productList, CartItemInfo, OrderProductInfo, ProductInfo, getProductById } from '../common/ProductData'




interface PaidOrderInfo {
  orderNo: string
  takeWay: string
  payWay: string
  totalCount: number
  goodsMoney: number
  couponMoney: number
  finalMoney: number
  pickupNo: string
  expressNo: string
  productText: string
  createTime: string
}


@Entry
@Component
struct OrderPage {
  @StorageLink('cartCount') cartCount: number = 0
  @StorageLink('cartTotal') cartTotal: number = 0
  @StorageLink('cartItems') cartItems: CartItemInfo[] = []

  @StorageLink('selectedCouponMoney') selectedCouponMoney: number = 0
  @StorageLink('selectedCouponTitle') selectedCouponTitle: string = ''
  @StorageLink('selectedCouponLimit') selectedCouponLimit: number = 0

  @StorageLink('paidOrders') paidOrders: PaidOrderInfo[] = []

  @State remark: string = ''
  @State takeWay: string = '到店自取'
  @State payWay: string = '微信支付'
  @State orderNo: string = 'MT20260608'

  aboutToAppear(): void {
    this.refreshOrderMoney()
    this.orderNo = 'MT' + Date.now().toString()
  }

  private goBack(): void {
    router.back()
  }

  private goMenu(): void {
    router.replaceUrl({
      url: 'pages/MenuPage'
    })
  }

  private goCoupon(): void {
    router.pushUrl({
      url: 'pages/CouponPage'
    })
  }

  private getProductById(id: number): ProductInfo | undefined {
    return getProductById(id)
  }

  private getSpecText(item: OrderProductInfo): string {
    if (item.category === '甜品') {
      return '默认规格'
    }

    return item.temperature + ' / ' + item.sugar
  }

  private getOrderProducts(): OrderProductInfo[] {
    const result: OrderProductInfo[] = []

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

  private refreshOrderMoney(): void {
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

  private getRealCouponMoney(): number {
    if (this.selectedCouponMoney <= 0) {
      return 0
    }

    if (this.selectedCouponLimit > 0 && this.cartTotal < this.selectedCouponLimit) {
      return 0
    }

    return this.selectedCouponMoney
  }

  private getFinalPrice(): number {
    let finalPrice: number = this.cartTotal - this.getRealCouponMoney()

    if (finalPrice < 0) {
      return 0
    }

    return finalPrice
  }

  private getPickupNo(): string {
    const num: number = Date.now() % 900 + 100
    return 'A' + num.toString()
  }

  private getExpressNo(): string {
    return 'MTKD' + Date.now().toString()
  }

  private getCreateTime(): string {
    const now = new Date()
    const minuteText: string = now.getMinutes() < 10 ? '0' + now.getMinutes().toString() : now.getMinutes().toString()

    return (now.getMonth() + 1).toString() + '月' +
    now.getDate().toString() + '日 ' +
    now.getHours().toString() + ':' +
      minuteText
  }

  private getOrderProductText(): string {
    const products: OrderProductInfo[] = this.getOrderProducts()
    let text: string = ''

    products.forEach((item: OrderProductInfo, index: number) => {
      if (index < 2) {
        if (text !== '') {
          text += '，'
        }

        text += item.name + ' x' + item.count.toString()
      }
    })

    if (products.length > 2) {
      text += ' 等' + this.cartCount.toString() + '件'
    }

    return text
  }

  private submitOrder(): void {
    if (this.cartCount === 0) {
      promptAction.showToast({
        message: '请先选择商品'
      })
      return
    }

    const pickupNo: string = this.takeWay === '到店自取' ? this.getPickupNo() : ''
    const expressNo: string = this.takeWay === '外卖配送' ? this.getExpressNo() : ''

    const newOrder: PaidOrderInfo = {
      orderNo: this.orderNo,
      takeWay: this.takeWay,
      payWay: this.payWay,
      totalCount: this.cartCount,
      goodsMoney: this.cartTotal,
      couponMoney: this.getRealCouponMoney(),
      finalMoney: this.getFinalPrice(),
      pickupNo: pickupNo,
      expressNo: expressNo,
      productText: this.getOrderProductText(),
      createTime: this.getCreateTime()
    }

    const newPaidOrders: PaidOrderInfo[] = [newOrder]

    this.paidOrders.forEach((item: PaidOrderInfo) => {
      newPaidOrders.push(item)
    })

    this.paidOrders = newPaidOrders

    if (this.takeWay === '到店自取') {
      promptAction.showToast({
        message: '支付成功，取餐号：' + pickupNo
      })
    } else {
      promptAction.showToast({
        message: '支付成功，快递号：' + expressNo
      })
    }

    this.cartItems = []
    this.cartCount = 0
    this.cartTotal = 0

    this.selectedCouponMoney = 0
    this.selectedCouponTitle = ''
    this.selectedCouponLimit = 0

    router.replaceUrl({
      url: 'pages/MinePage'
    })
  }

  build() {
    Column() {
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
          radius: 14,
          color: '#22000000',
          offsetX: 0,
          offsetY: 5
        })
        .onClick(() => {
          this.goBack()
        })

        Column() {
          Text('确认订单')
            .fontSize(25)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')

          Text('请确认取餐与商品信息')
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
      .height(82)
      .padding({ left: 18, right: 18 })
      .backgroundColor('#EEF7FF')

      Scroll() {
        Column() {
          if (this.getOrderProducts().length === 0) {
            this.EmptyOrder()
          } else {
            this.StoreCard()
            this.TakeWayCard()
            this.OrderProductTitle()

            ForEach(this.getOrderProducts(), (item: OrderProductInfo) => {
              this.OrderProductCard(item)
            }, (item: OrderProductInfo) => {
              return item.id.toString() + '_' + item.temperature + '_' + item.sugar + '_' + item.count.toString()
            })

            this.RemarkCard()
            this.PayWayCard()
            this.PriceCard()

            Blank()
              .height(120)
          }
        }
        .width('100%')
        .padding({ left: 18, right: 18, top: 14 })
      }
      .layoutWeight(1)
      .backgroundColor('#EEF7FF')

      this.BottomSubmitBar()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#EEF7FF')
  }

  @Builder
  EmptyOrder() {
    Column() {
      Stack({ alignContent: Alignment.Center }) {
        Text('🧾')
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

      Text('暂无订单商品')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor('#113B5F')
        .margin({ top: 26 })

      Text('请先去菜单选择你喜欢的商品')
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
  StoreCard() {
    Row() {
      Stack({ alignContent: Alignment.Center }) {
        Text('☕')
          .fontSize(26)
      }
      .width(54)
      .height(54)
      .borderRadius(27)
      .backgroundColor('#DFF0FF')

      Column() {
        Text('Milk Tea 高级奶茶店')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')

        Text('订单编号：' + this.orderNo)
          .fontSize(13)
          .fontColor('#6B8195')
          .margin({ top: 6 })
      }
      .layoutWeight(1)
      .margin({ left: 14 })
      .alignItems(HorizontalAlign.Start)

      Text('待支付')
        .fontSize(13)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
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
  TakeWayCard() {
    Column() {
      Text('取餐方式')
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#113B5F')

      Row() {
        this.TakeWayItem('到店自取', '预计 10-15 分钟完成制作')
        this.TakeWayItem('外卖配送', '配送到宿舍 / 教室附近')
      }
      .width('100%')
      .margin({ top: 14 })
    }
    .width('100%')
    .padding(18)
    .margin({ top: 16 })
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
  TakeWayItem(title: string, desc: string) {
    Column() {
      Text(title)
        .fontSize(17)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.takeWay === title ? '#FFFFFF' : '#113B5F')

      Text(desc)
        .fontSize(11)
        .fontColor(this.takeWay === title ? '#F7E6D3' : '#6B8195')
        .margin({ top: 6 })
        .maxLines(2)
    }
    .layoutWeight(1)
    .height(90)
    .padding(14)
    .margin({ right: title === '到店自取' ? 10 : 0 })
    .backgroundColor(this.takeWay === title ? '#347CBF' : '#DFF0FF')
    .borderRadius(22)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Start)
    .onClick(() => {
      this.takeWay = title
    })
  }

  @Builder
  OrderProductTitle() {
    Row() {
      Text('商品明细')
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#113B5F')
        .layoutWeight(1)

      Text(this.cartCount.toString() + ' 件商品')
        .fontSize(14)
        .fontColor('#347CBF')
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
        .backgroundColor('#DFF0FF')
        .borderRadius(15)
    }
    .width('100%')
    .margin({ top: 26, bottom: 14 })
  }

  @Builder
  OrderProductCard(item: OrderProductInfo) {
    Row() {
      Image(item.image)
        .width(76)
        .height(76)
        .objectFit(ImageFit.Cover)
        .borderRadius(18)

      Column() {
        Row() {
          Text(item.name)
            .fontSize(17)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
            .layoutWeight(1)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })

          Text('￥' + item.price.toString())
            .fontSize(17)
            .fontWeight(FontWeight.Bold)
            .fontColor('#347CBF')
        }
        .width('100%')

        Text(this.getSpecText(item))
          .fontSize(12)
          .fontColor('#6B8195')
          .margin({ top: 6 })
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Row() {
          Text(item.category)
            .fontSize(12)
            .fontColor('#347CBF')
            .padding({ left: 10, right: 10, top: 4, bottom: 4 })
            .backgroundColor('#DFF0FF')
            .borderRadius(12)

          Blank()

          Text('x' + item.count.toString())
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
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
  RemarkCard() {
    Column() {
      Text('订单备注')
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#113B5F')

      TextInput({
        placeholder: '例如：不要吸管、分开打包、加一份餐具',
        text: this.remark
      })
        .width('100%')
        .height(52)
        .fontSize(15)
        .fontColor('#113B5F')
        .placeholderColor('#B9A38F')
        .backgroundColor('#DFF0FF')
        .borderRadius(18)
        .padding({ left: 14, right: 14 })
        .margin({ top: 14 })
        .onChange((value: string) => {
          this.remark = value
        })
    }
    .width('100%')
    .padding(18)
    .margin({ top: 10 })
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
  PayWayCard() {
    Column() {
      Text('支付方式')
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#113B5F')

      this.PayWayItem('微信支付', '推荐使用，方便快捷')
      this.PayWayItem('支付宝支付', '安全支付，快速完成')
      this.PayWayItem('到店支付', '到店后再进行付款')
    }
    .width('100%')
    .padding(18)
    .margin({ top: 16 })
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
  PayWayItem(title: string, desc: string) {
    Row() {
      Column() {
        Text(title)
          .fontSize(17)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')

        Text(desc)
          .fontSize(12)
          .fontColor('#6B8195')
          .margin({ top: 5 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Stack({ alignContent: Alignment.Center }) {
        if (this.payWay === title) {
          Text('✓')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')
        }
      }
      .width(26)
      .height(26)
      .borderRadius(13)
      .backgroundColor(this.payWay === title ? '#347CBF' : '#DFF0FF')
    }
    .width('100%')
    .padding(14)
    .margin({ top: 12 })
    .backgroundColor('#DFF0FF')
    .borderRadius(20)
    .onClick(() => {
      this.payWay = title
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
        Column() {
          Text('优惠券')
            .fontSize(15)
            .fontColor('#6B8195')

          if (this.selectedCouponTitle !== '') {
            Text(this.selectedCouponTitle)
              .fontSize(12)
              .fontColor('#6B8195')
              .margin({ top: 4 })
          }
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        if (this.getRealCouponMoney() > 0) {
          Text('-￥' + this.getRealCouponMoney().toString())
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2E9D52')
        } else {
          Text(this.selectedCouponMoney > 0 ? '暂不可用' : '去选择')
            .fontSize(14)
            .fontColor('#347CBF')
            .padding({ left: 12, right: 12, top: 5, bottom: 5 })
            .backgroundColor('#DFF0FF')
            .borderRadius(14)
        }
      }
      .width('100%')
      .margin({ top: 12 })
      .onClick(() => {
        this.goCoupon()
      })

      if (this.selectedCouponMoney > 0 && this.cartTotal < this.selectedCouponLimit) {
        Text('当前商品金额不足，满 ' + this.selectedCouponLimit.toString() + ' 元才可使用该优惠券')
          .fontSize(12)
          .fontColor('#347CBF')
          .margin({ top: 8 })
          .width('100%')
      }

      Divider()
        .color('#EFE1D2')
        .margin({ top: 16, bottom: 16 })

      Row() {
        Text('实付合计')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .layoutWeight(1)

        Text('￥' + this.getFinalPrice().toString())
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor('#347CBF')
      }
      .width('100%')
    }
    .width('100%')
    .padding(18)
    .margin({ top: 16 })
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
  BottomSubmitBar() {
    Row() {
      Column() {
        Text('实付')
          .fontSize(14)
          .fontColor('#6B8195')

        Text('￥' + this.getFinalPrice().toString())
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor('#347CBF')
          .margin({ top: 2 })
      }
      .alignItems(HorizontalAlign.Start)

      Blank()

      Button('提交订单')
        .width(140)
        .height(50)
        .fontSize(17)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
        .backgroundColor(this.cartCount === 0 ? '#B8CDDC' : '#347CBF')
        .borderRadius(25)
        .onClick(() => {
          this.submitOrder()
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
}