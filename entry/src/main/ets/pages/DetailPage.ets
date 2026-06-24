import router from '@ohos.router'
import promptAction from '@ohos.promptAction'
import { productList, CartItemInfo, ProductInfo, getProductById, DEFAULT_PRODUCT } from '../common/ProductData'





interface DetailParams {
  productId?: number
}

@Entry
@Component
struct DetailPage {
  @State productId: number = 0
  // using getCurrentProduct() for type safety
  @State count: number = 1
  @State selectedTemperature: string = '正常冰'
  @State selectedSugar: string = '正常糖'

  @StorageLink('cartCount') cartCount: number = 0
  @StorageLink('cartTotal') cartTotal: number = 0
  @StorageLink('cartItems') cartItems: CartItemInfo[] = []

  private temperatureList: string[] = ['正常冰', '少冰', '去冰', '常温', '热']
  private sugarList: string[] = ['正常糖', '七分糖', '五分糖', '三分糖', '无糖']

  aboutToAppear(): void {
    const params = router.getParams() as DetailParams

    if (params.productId !== undefined) {
      this.productId = params.productId
    } else {
      this.productId = 1
    }

    this.resetSpec()
    this.refreshCartMoney()
  }


  private getCurrentProduct(): ProductInfo {
    const found: ProductInfo | undefined = getProductById(this.productId)
    if (found !== undefined) {
      return found
    }
    return DEFAULT_PRODUCT
  }

  private resetSpec(): void {
    const product: ProductInfo = this.getCurrentProduct()

    if (product.category === '甜品') {
      this.selectedTemperature = '默认'
      this.selectedSugar = '默认'
    } else {
      this.selectedTemperature = '正常冰'
      this.selectedSugar = '正常糖'
    }
  }

  private getSelectedSpecText(): string {
    const product: ProductInfo = this.getCurrentProduct()

    if (product.category === '甜品') {
      return '默认规格'
    }

    return this.selectedTemperature + ' / ' + this.selectedSugar
  }

  private goBack(): void {
    router.back()
  }

  private addCount(): void {
    this.count++
  }

  private reduceCount(): void {
    if (this.count > 1) {
      this.count--
    }
  }

  private refreshCartMoney(): void {
    let totalCount: number = 0
    let totalMoney: number = 0

    this.cartItems.forEach((item: CartItemInfo) => {
      const product: ProductInfo | undefined = getProductById(item.id)

      if (product !== undefined && item.count > 0) {
        totalCount += item.count
        totalMoney += product.price * item.count
      }
    })

    this.cartCount = totalCount
    this.cartTotal = totalMoney
  }

  private updateCartItem(id: number, addCount: number): void {
    const product: ProductInfo = this.getCurrentProduct()
    let hasItem: boolean = false
    const newCartItems: CartItemInfo[] = []

    this.cartItems.forEach((item: CartItemInfo) => {
      if (
        item.id === id &&
          item.temperature === this.selectedTemperature &&
          item.sugar === this.selectedSugar
      ) {
        hasItem = true
        newCartItems.push({
          id: item.id,
          count: item.count + addCount,
          temperature: item.temperature,
          sugar: item.sugar
        })
      } else {
        newCartItems.push(item)
      }
    })

    if (!hasItem) {
      newCartItems.push({
        id: id,
        count: addCount,
        temperature: product.category === '甜品' ? '默认' : this.selectedTemperature,
        sugar: product.category === '甜品' ? '默认' : this.selectedSugar
      })
    }

    this.cartItems = newCartItems
    this.refreshCartMoney()
  }

  private addToCart(): void {
    const product: ProductInfo = this.getCurrentProduct()

    this.updateCartItem(product.id, this.count)

    promptAction.showToast({
      message: product.name + ' 已加入购物车'
    })
  }

  private buyNow(): void {
    const product: ProductInfo = this.getCurrentProduct()

    this.updateCartItem(product.id, this.count)

    router.pushUrl({
      url: 'pages/OrderPage'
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

        Text('商品详情')
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .margin({ left: 14 })

        Blank()

        Text(this.getCurrentProduct().category)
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
          Stack() {
            Image(this.getCurrentProduct().image)
              .width('100%')
              .height(300)
              .objectFit(ImageFit.Cover)
              .borderRadius(30)

            Text(this.getCurrentProduct().tag ?? '')
              .fontSize(14)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
              .padding({ left: 14, right: 14, top: 7, bottom: 7 })
              .backgroundColor('#347CBF')
              .borderRadius(18)
              .position({ x: 18, y: 18 })
          }
          .width('100%')
          .height(300)
          .margin({ top: 8 })

          Column() {
            Row() {
              Text(this.getCurrentProduct().name)
                .fontSize(28)
                .fontWeight(FontWeight.Bold)
                .fontColor('#113B5F')
                .layoutWeight(1)
                .maxLines(2)
                .lineHeight(34)

              Text('￥' + this.getCurrentProduct().price.toString())
                .fontSize(30)
                .fontWeight(FontWeight.Bold)
                .fontColor('#347CBF')
                .margin({ left: 10 })
            }
            .width('100%')
            .margin({ top: 22 })

            Text(this.getCurrentProduct().desc)
              .fontSize(15)
              .fontColor('#6B8195')
              .margin({ top: 10 })
              .width('100%')

            Row() {
              Text('商品介绍')
                .fontSize(21)
                .fontWeight(FontWeight.Bold)
                .fontColor('#113B5F')

              Blank()

              Text('精选制作')
                .fontSize(13)
                .fontColor('#347CBF')
                .padding({ left: 10, right: 10, top: 5, bottom: 5 })
                .backgroundColor('#DFF0FF')
                .borderRadius(14)
            }
            .width('100%')
            .margin({ top: 30 })

            Text(this.getCurrentProduct().detail ?? '')
              .fontSize(15)
              .fontColor('#2B526F')
              .lineHeight(26)
              .margin({ top: 12 })
              .width('100%')

            this.SpecCard()

            Row() {
              Text('购买数量')
                .fontSize(19)
                .fontWeight(FontWeight.Bold)
                .fontColor('#113B5F')

              Blank()

              Stack({ alignContent: Alignment.Center }) {
                Text('-')
                  .fontSize(22)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#347CBF')
              }
              .width(38)
              .height(38)
              .borderRadius(19)
              .backgroundColor('#DFF0FF')
              .onClick(() => {
                this.reduceCount()
              })

              Text(this.count.toString())
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#113B5F')
                .margin({ left: 18, right: 18 })

              Stack({ alignContent: Alignment.Center }) {
                Text('＋')
                  .fontSize(22)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#FFFFFF')
              }
              .width(38)
              .height(38)
              .borderRadius(19)
              .backgroundColor('#347CBF')
              .onClick(() => {
                this.addCount()
              })
            }
            .width('100%')
            .height(70)
            .padding({ left: 16, right: 16 })
            .margin({ top: 20 })
            .backgroundColor('#FFFFFF')
            .borderRadius(22)
            .shadow({
              radius: 10,
              color: '#10000000',
              offsetX: 0,
              offsetY: 4
            })

            Row() {
              Column() {
                Text('已选规格')
                  .fontSize(14)
                  .fontColor('#6B8195')

                Text(this.getSelectedSpecText())
                  .fontSize(15)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#113B5F')
                  .margin({ top: 4 })
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Column() {
                Text('合计')
                  .fontSize(14)
                  .fontColor('#6B8195')

                Text('￥' + (this.getCurrentProduct().price * this.count).toString())
                  .fontSize(28)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#347CBF')
                  .margin({ top: 4 })
              }
              .alignItems(HorizontalAlign.End)
            }
            .width('100%')
            .margin({ top: 24, bottom: 120 })
          }
          .width('100%')
          .padding({ left: 20, right: 20 })
        }
        .width('100%')
      }
      .layoutWeight(1)
      .backgroundColor('#EEF7FF')

      Row() {
        Button('加入购物车')
          .width('46%')
          .height(52)
          .fontSize(17)
          .fontWeight(FontWeight.Bold)
          .fontColor('#347CBF')
          .backgroundColor('#F2DDC7')
          .borderRadius(26)
          .onClick(() => {
            this.addToCart()
          })

        Button('立即购买')
          .width('46%')
          .height(52)
          .fontSize(17)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFFFFF')
          .backgroundColor('#347CBF')
          .borderRadius(26)
          .onClick(() => {
            this.buyNow()
          })
      }
      .width('100%')
      .height(86)
      .padding({ left: 18, right: 18 })
      .justifyContent(FlexAlign.SpaceBetween)
      .backgroundColor('#FFFFFF')
      .shadow({
        radius: 14,
        color: '#18000000',
        offsetX: 0,
        offsetY: -4
      })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#EEF7FF')
  }

  @Builder
  SpecCard() {
    Column() {
      Text('选择规格')
        .fontSize(21)
        .fontWeight(FontWeight.Bold)
        .fontColor('#113B5F')
        .width('100%')

      if (this.getCurrentProduct().category !== '甜品') {
        Text('温度')
          .fontSize(16)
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
          .fontSize(16)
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
        Text('甜品无需选择温度和糖度，默认规格加入购物车')
          .fontSize(14)
          .fontColor('#6B8195')
          .width('100%')
          .padding(14)
          .margin({ top: 14 })
          .backgroundColor('#DFF0FF')
          .borderRadius(18)
      }
    }
    .width('100%')
    .padding(16)
    .margin({ top: 24 })
    .backgroundColor('#FFFFFF')
    .borderRadius(22)
    .shadow({
      radius: 10,
      color: '#10000000',
      offsetX: 0,
      offsetY: 4
    })
  }

  @Builder
  TemperatureChip(title: string) {
    Text(title)
      .fontSize(14)
      .fontWeight(this.selectedTemperature === title ? FontWeight.Bold : FontWeight.Normal)
      .fontColor(this.selectedTemperature === title ? '#FFFFFF' : '#2B526F')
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
      .fontColor(this.selectedSugar === title ? '#FFFFFF' : '#2B526F')
      .padding({ left: 16, right: 16, top: 9, bottom: 9 })
      .margin({ right: 10, bottom: 10 })
      .backgroundColor(this.selectedSugar === title ? '#347CBF' : '#DFF0FF')
      .borderRadius(18)
      .onClick(() => {
        this.selectedSugar = title
      })
  }
}