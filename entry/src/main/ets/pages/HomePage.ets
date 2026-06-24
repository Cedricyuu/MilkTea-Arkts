import router from '@ohos.router'

interface CategoryItemData {
  icon: Resource
  title: string
  category: string
}

interface RecommendItemData {
  id: number
  image: Resource
  name: string
  desc: string
  price: number
  category: string
}

interface QuickActionData {
  image: Resource
  title: string
  subtitle: string
}

@Entry
@Component
struct HomePage {
  private categories: CategoryItemData[] = [
    { icon: $r('app.media.milkTea'), title: '奶茶', category: 'milkTea' },
    { icon: $r('app.media.fruitTea'), title: '果茶', category: 'fruitTea' },
    { icon: $r('app.media.coffee'), title: '咖啡', category: 'coffee' },
    { icon: $r('app.media.dessert'), title: '甜品', category: 'dessert' }
  ]

  private recommends: RecommendItemData[] = [
    { id: 1, image: $r('app.media.product5'), name: '标准美式', desc: '经典美式，清爽提神', price: 16, category: '大师咖啡' },
    { id: 3, image: $r('app.media.product12'), name: '原味拿铁', desc: '经典拿铁，奶香顺滑', price: 19, category: '大师咖啡' },
    { id: 4, image: $r('app.media.product4'), name: '生椰拿铁', desc: '椰香浓郁，咖啡顺滑', price: 20, category: '大师咖啡' },
    { id: 6, image: $r('app.media.product6'), name: '花魁·美式', desc: '单一产地，花香馥郁', price: 22, category: 'SOE小黑杯' },
    { id: 10, image: $r('app.media.product10'), name: '闪光橙橙冰萃', desc: '橙香闪耀，冰爽激爽', price: 20, category: '果咖冰萃' },
    { id: 14, image: $r('app.media.product14'), name: '轻轻茉莉·轻乳茶', desc: '茉莉清香，轻乳顺滑', price: 18, category: '小鹿茶' },
    { id: 19, image: $r('app.media.product19'), name: '抹茶瑞纳冰', desc: '抹茶浓郁，冰沙绵密', price: 24, category: '瑞纳冰' },
    { id: 27, image: $r('app.media.product27'), name: '半熟芝士', desc: '芝士浓郁，入口即化', price: 22, category: '甜品零食' }
  ]

  private quickActions: QuickActionData[] = [
    {
      image: $r('app.media.ChatGPT1'),
      title: '到店取',
      subtitle: '附近门店 即刻取餐'
    },
    {
      image: $r('app.media.ChatGPT2'),
      title: '幸运送',
      subtitle: '热饮冷饮 火速送达'
    },
    {
      image: $r('app.media.ChatGPT3'),
      title: '即享咖啡',
      subtitle: '新品福利 随心享'
    }
  ]

  private goProductBuy(productId: number): void {
    router.pushUrl({
      url: 'pages/MenuPage',
      params: {
        productId: productId
      }
    })
  }

  build() {
    Column() {
      Scroll() {
        Column() {
          this.TopArea()
          this.BannerArea()
          this.QuickActions()
          this.CategoryArea()
          this.ActivityArea()
          this.RecommendArea()

          Blank()
            .height(90)
        }
        .width('100%')
      }
      .layoutWeight(1)

      this.BottomNav()
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#EEF7FF')
  }

  @Builder
  TopArea() {
    Row() {
      Column() {
        Text('瑞喜咖啡')
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')

        Text('今天想喝点什么？')
          .fontSize(15)
          .fontColor('#6B8195')
          .margin({ top: 4 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Row() {
        Image($r('app.media.search'))
          .width(22)
          .height(22)
          .objectFit(ImageFit.Contain)
      }
      .width(46)
      .height(46)
      .borderRadius(23)
      .backgroundColor('#FFFFFF')
      .justifyContent(FlexAlign.Center)
      .shadow({
        radius: 8,
        color: '#10000000',
        offsetX: 0,
        offsetY: 3
      })
      .onClick(() => {
        router.pushUrl({
          url: 'pages/SearchPage'
        })
      })
    }
    .width('100%')
    .padding({ left: 18, right: 18, top: 34, bottom: 12 })
  }

  @Builder
  BannerArea() {
    Swiper() {
      Image($r('app.media.ChatGPT4'))
        .width('100%')
        .height(170)
        .borderRadius(28)
        .objectFit(ImageFit.Fill)
        .onClick(() => {
          this.goProductBuy(26)
        })

      Image($r('app.media.ChatGPT5'))
        .width('100%')
        .height(170)
        .borderRadius(28)
        .objectFit(ImageFit.Fill)
        .onClick(() => {
          this.goProductBuy(6)
        })

      Image($r('app.media.ChatGPT6'))
        .width('100%')
        .height(170)
        .borderRadius(28)
        .objectFit(ImageFit.Fill)
        .onClick(() => {
          this.goProductBuy(4)
        })
    }
    .width('92%')
    .height(170)
    .margin({ left: 18, right: 18, top: 12 })
    .borderRadius(28)
    .autoPlay(true)
    .interval(3000)
    .indicator(true)
    .loop(true)
  }

  @Builder
  QuickActions() {
    Row() {
      ForEach(this.quickActions, (item: QuickActionData) => {
        Column() {
          Image(item.image)
            .width(56)
            .height(56)
            .objectFit(ImageFit.Contain)
            .borderRadius(16)

          Text(item.title)
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
            .margin({ top: 10 })

          Text(item.subtitle)
            .fontSize(11)
            .fontColor('#6B8195')
            .margin({ top: 4 })
        }
        .padding({ top: 16, bottom: 16 })
        .borderRadius(20)
        .backgroundColor('#FFFFFF')
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Center)
        .shadow({
          radius: 8,
          color: '#10000000',
          offsetX: 0,
          offsetY: 3
        })
      }, (item: QuickActionData) => item.title)
    }
    .width('92%')
    .justifyContent(FlexAlign.SpaceBetween)
    .margin({ left: 16, right: 16, top: 16 })
  }

  @Builder
  CategoryArea() {
    Column() {
      Row() {
        Text('饮品分类')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .layoutWeight(1)

        Text('全部')
          .fontSize(14)
          .fontColor('#6B8195')
          .onClick(() => {
            router.pushUrl({
              url: 'pages/MenuPage'
            })
          })
      }
      .width('100%')
      .padding({ left: 18, right: 18, top: 26, bottom: 14 })

      Row() {
        ForEach(this.categories, (item: CategoryItemData) => {
          this.CategoryItem(item.icon, item.title, item.category)
        }, (item: CategoryItemData) => item.category)
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceAround)
      .padding({ left: 14, right: 14 })
    }
  }

  @Builder
  CategoryItem(icon: Resource, title: string, category: string) {
    Column() {
      Image(icon)
        .width(46)
        .height(46)
        .objectFit(ImageFit.Contain)

      Text(title)
        .fontSize(14)
        .fontColor('#113B5F')
        .margin({ top: 8 })
    }
    .width(76)
    .height(88)
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#FFFFFF')
    .borderRadius(24)
    .shadow({
      radius: 10,
      color: '#12000000',
      offsetX: 0,
      offsetY: 4
    })
    .onClick(() => {
      router.pushUrl({
        url: 'pages/MenuPage',
        params: {
          category: category
        }
      })
    })
  }

  @Builder
  ActivityArea() {
    Row() {
      Column() {
        Text('新人优惠券')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')

        Text('登录账号后可领取下单立减 8 元')
          .fontSize(13)
          .fontColor('#6B8195')
          .margin({ top: 6 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Text('去领取')
        .fontSize(14)
        .fontColor('#FFFFFF')
        .fontWeight(FontWeight.Bold)
        .padding({ left: 18, right: 18, top: 8, bottom: 8 })
        .backgroundColor('#347CBF')
        .borderRadius(18)
    }
    .width('92%')
    .padding(18)
    .margin({ left: 16, right: 16, top: 24 })
    .backgroundColor('#DFF0FF')
    .borderRadius(26)
    .onClick(() => {
      router.pushUrl({
        url: 'pages/CouponPage'
      })
    })
  }

  @Builder
  RecommendArea() {
    Column() {
      Row() {
        Text('热门推荐')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .layoutWeight(1)

        Text('更多')
          .fontSize(14)
          .fontColor('#6B8195')
          .onClick(() => {
            router.pushUrl({
              url: 'pages/MenuPage'
            })
          })
      }
      .width('100%')
      .padding({ left: 18, right: 18, top: 26, bottom: 14 })

      ForEach(this.recommends, (item: RecommendItemData) => {
        this.RecommendCard(item)
      }, (item: RecommendItemData) => item.name)
    }
  }

  @Builder
  RecommendCard(item: RecommendItemData) {
    Row() {
      Image(item.image)
        .width(94)
        .height(94)
        .borderRadius(22)
        .objectFit(ImageFit.Cover)
        .backgroundColor('#DFF0FF')
        .onClick(() => {
          this.goProductBuy(item.id)
        })

      Column() {
        Row() {
          Text(item.name)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')
            .layoutWeight(1)

          Text('推荐')
            .fontSize(12)
            .fontColor('#FFFFFF')
            .padding({ left: 9, right: 9, top: 4, bottom: 4 })
            .backgroundColor('#347CBF')
            .borderRadius(12)
        }
        .width('100%')

        Text(item.desc)
          .fontSize(13)
          .fontColor('#6B8195')
          .margin({ top: 10 })

        Row() {
          Text('¥' + item.price.toString())
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor('#347CBF')
            .layoutWeight(1)

          Text('+')
            .fontSize(26)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')
            .width(44)
            .height(44)
            .textAlign(TextAlign.Center)
            .backgroundColor('#347CBF')
            .borderRadius(22)
            .onClick(() => {
              this.goProductBuy(item.id)
            })
        }
        .width('100%')
        .margin({ top: 14 })
      }
      .layoutWeight(1)
      .margin({ left: 18 })
      .alignItems(HorizontalAlign.Start)
      .onClick(() => {
        this.goProductBuy(item.id)
      })
    }
    .width('92%')
    .padding(18)
    .margin({ left: 16, right: 16, bottom: 18 })
    .backgroundColor('#FFFFFF')
    .borderRadius(28)
    .shadow({
      radius: 8,
      color: '#10000000',
      offsetX: 0,
      offsetY: 3
    })
  }

  @Builder
  BottomNav() {
    Row() {
      this.BottomItem($r('app.media.home'), '首页', true, '')
      this.BottomItem($r('app.media.menu'), '点单', false, 'pages/MenuPage')
      this.BottomItem($r('app.media.cart'), '购物车', false, 'pages/CartPage')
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
        .fontColor(selected ? '#347CBF' : '#A0B8CC')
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
  }
}