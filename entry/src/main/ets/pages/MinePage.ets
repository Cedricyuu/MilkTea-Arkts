import router from '@ohos.router'
import promptAction from '@ohos.promptAction'
import { AppInfo } from '../common/AppInfo'

interface AssetItem {
  icon: string
  value: string
  unit: string
  label: string
}

interface OrderEntry {
  icon: string
  label: string
  status: string
}

interface ServiceEntry {
  icon: string
  title: string
  action: string
}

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
struct MinePage {
  @State userName: string = '小陈同学'
  @State memberLevel: string = '顶级会员'
  @State points: number = 1280
  @State couponCount: number = 5
  @State growthValue: number = 2680
  @State growthTarget: number = 3000

  @StorageLink('paidOrders') paidOrders: PaidOrderInfo[] = []

  private getAssetList(): AssetItem[] {
    return [
      { icon: '🎫', value: this.couponCount.toString(), unit: '张', label: '待使用优惠券' },
      { icon: '⭐', value: this.points.toString(), unit: '分', label: '可兑换好礼' },
      { icon: '📋', value: this.paidOrders.length.toString(), unit: '单', label: '本月订单' }
    ]
  }

  private orderEntries: OrderEntry[] = [
    { icon: '💳', label: '待付款', status: 'unpaid' },
    { icon: '☕', label: '制作中', status: 'making' },
    { icon: '🛍', label: '待取餐', status: 'pickup' },
    { icon: '✓', label: '已完成', status: 'done' }
  ]

  private serviceEntries: ServiceEntry[] = [
    { icon: '📍', title: '地址管理', action: 'address' },
    { icon: '❤️', title: '我的收藏', action: 'favorite' },
    { icon: '🎧', title: '联系客服', action: 'service' },
    { icon: '🏪', title: '门店选择', action: 'store' },
    { icon: '🧾', title: '发票助手', action: 'invoice' },
    { icon: '🎁', title: '兑换中心', action: 'exchange' },
    { icon: '⚙', title: '设置', action: 'settings' },
    { icon: 'ℹ️', title: '关于我们', action: 'about' }
  ]

  private goHome(): void {
    router.replaceUrl({
      url: 'pages/HomePage'
    })
  }

  private goMenu(): void {
    router.pushUrl({
      url: 'pages/MenuPage'
    })
  }

  private goCoupon(): void {
    router.pushUrl({
      url: 'pages/CouponPage'
    })
  }

  private goOrderList(): void {
    this.showTip('全部订单')
  }

  private showTip(message: string): void {
    promptAction.showToast({
      message: message
    })
  }

  build() {
    Column() {
      Scroll() {
        Column() {
          this.TopArea()
          this.UserCard()
          this.MemberCard()
          this.AssetCard()
          this.OrderCard()
          this.BenefitCard()
          this.ServiceCard()
          this.AppVersionFooter()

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
        Text('个人中心')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')

        Text('查看会员、优惠券、积分和订单')
          .fontSize(13)
          .fontColor('#6B8195')
          .margin({ top: 4 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Stack({ alignContent: Alignment.Center }) {
        Text('⚙')
          .fontSize(22)
          .fontColor('#6B8195')
      }
      .width(46)
      .height(46)
      .borderRadius(23)
      .backgroundColor('#FFFFFF')
      .shadow({
        radius: 8,
        color: '#10000000',
        offsetX: 0,
        offsetY: 3
      })
      .onClick(() => {
        this.showTip('设置')
      })
    }
    .width('100%')
    .padding({ left: 18, right: 18, top: 34, bottom: 16 })
  }

  @Builder
  UserCard() {
    Row() {
      Stack({ alignContent: Alignment.Center }) {
        Image(('app.media.mine'))
          .width(64)
          .height(64)
          .objectFit(ImageFit.Cover)
          .borderRadius(32)
      }
      .width(74)
      .height(74)
      .borderRadius(37)
      .backgroundColor('#FFFFFF')
      .border({
        width: 3,
        color: '#D8EAF7'
      })
      .shadow({
        radius: 8,
        color: '#10000000',
        offsetX: 0,
        offsetY: 3
      })

      Column() {
        Row() {
          Text(this.userName)
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor('#113B5F')

          Text(this.memberLevel)
            .fontSize(12)
            .fontColor('#347CBF')
            .fontWeight(FontWeight.Medium)
            .padding({ left: 10, right: 10, top: 3, bottom: 3 })
            .backgroundColor('#DFF0FF')
            .borderRadius(12)
            .margin({ left: 10 })
        }

        Text('欢迎回来，今天也要喝一杯喜欢的' + ' ☕')
          .fontSize(13)
          .fontColor('#6B8195')
          .margin({ top: 6 })
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .layoutWeight(1)
      .margin({ left: 16 })
      .alignItems(HorizontalAlign.Start)

      Text('>')
        .fontSize(20)
        .fontColor('#9AADBD')
    }
    .width('92%')
    .padding(18)
    .margin({ left: 16, right: 16, top: 4 })
    .backgroundColor('#FFFFFF')
    .borderRadius(24)
    .shadow({
      radius: 8,
      color: '#0A000000',
      offsetX: 0,
      offsetY: 2
    })
  }

  @Builder
  MemberCard() {
    Column() {
      Row() {
        Column() {
          Text('Milk Tea 会员卡')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')

          Text('今日下单可累积成长值')
            .fontSize(12)
            .fontColor('#B8D6F0')
            .margin({ top: 4 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        Text('会员中心')
          .fontSize(13)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Medium)
          .padding({ left: 14, right: 14, top: 6, bottom: 6 })
          .backgroundColor('#FFFFFF22')
          .borderRadius(16)
          .onClick(() => {
            this.showTip('会员中心暂未开放')
          })
      }
      .width('100%')

      Column() {
        Row() {
          Text('成长值')
            .fontSize(13)
            .fontColor('#FFFFFF')
            .fontWeight(FontWeight.Medium)

          Blank()

          Text(this.growthValue.toString() + ' / ' + this.growthTarget.toString())
            .fontSize(13)
            .fontColor('#B8D6F0')
        }
        .width('100%')

        Progress({
          value: this.growthValue,
          total: this.growthTarget,
          type: ProgressType.Linear
        })
          .width('100%')
          .height(6)
          .margin({ top: 10, bottom: 8 })
          .color('#FFFFFF')
          .backgroundColor('#FFFFFF33')
          .style({ strokeWidth: 6, strokeRadius: 3 })

        Text('距离铂金会员还差 ' + (this.growthTarget - this.growthValue).toString() + ' 成长值')
          .fontSize(12)
          .fontColor('#B8D6F0')
          .width('100%')
      }
      .width('100%')
      .margin({ top: 20 })

      Row() {
        Column() {
          Text(this.growthValue.toString())
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')

          Text('成长值')
            .fontSize(12)
            .fontColor('#B8D6F0')
            .margin({ top: 4 })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        Column() {
          Text('8 项')
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')

          Text('本月权益')
            .fontSize(12)
            .fontColor('#B8D6F0')
            .margin({ top: 4 })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        Column() {
          Text(this.paidOrders.length.toString() + ' 单')
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')

          Text('已下单')
            .fontSize(12)
            .fontColor('#B8D6F0')
            .margin({ top: 4 })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .width('100%')
      .margin({ top: 24 })
    }
    .width('92%')
    .padding({ left: 22, right: 22, top: 22, bottom: 22 })
    .margin({ left: 16, right: 16, top: 18 })
    .borderRadius(24)
    .linearGradient({
      angle: 135,
      colors: [['#347CBF', 0], ['#1A5F8A', 0.5], ['#116AA5', 1]]
    })
    .shadow({
      radius: 12,
      color: '#18000000',
      offsetX: 0,
      offsetY: 4
    })
  }

  @Builder
  AssetCard() {
    Row() {
      ForEach(this.getAssetList(), (item: AssetItem) => {
        Column() {
          Text(item.icon)
            .fontSize(26)
            .margin({ bottom: 8 })

          Row() {
            Text(item.value)
              .fontSize(26)
              .fontWeight(FontWeight.Bold)
              .fontColor('#113B5F')

            Text(item.unit)
              .fontSize(14)
              .fontColor('#6B8195')
              .margin({ left: 2, top: 8 })
          }

          Text(item.label)
            .fontSize(12)
            .fontColor('#9AADBD')
            .margin({ top: 6 })
        }
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
        .onClick(() => {
          if (item.label.includes('优惠券')) {
            this.goCoupon()
          } else {
            this.showTip(item.label)
          }
        })
      }, (item: AssetItem) => item.label)
    }
    .width('92%')
    .padding({ top: 18, bottom: 18 })
    .margin({ left: 16, right: 16, top: 18 })
    .backgroundColor('#FFFFFF')
    .borderRadius(24)
    .shadow({
      radius: 8,
      color: '#0A000000',
      offsetX: 0,
      offsetY: 2
    })
  }

  @Builder
  OrderCard() {
    Column() {
      Row() {
        Text('我的订单')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .layoutWeight(1)

        Text('全部订单 >')
          .fontSize(13)
          .fontColor('#6B8195')
          .onClick(() => {
            this.goOrderList()
          })
      }
      .width('100%')
      .margin({ bottom: 16 })

      Row() {
        ForEach(this.orderEntries, (item: OrderEntry) => {
          Column() {
            Stack({ alignContent: Alignment.Center }) {
              Text(item.icon)
                .fontSize(24)
            }
            .width(50)
            .height(50)
            .borderRadius(25)
            .backgroundColor('#DFF0FF')
            .margin({ bottom: 8 })

            Text(item.label)
              .fontSize(13)
              .fontColor('#2B526F')
          }
          .layoutWeight(1)
          .justifyContent(FlexAlign.Center)
          .onClick(() => {
            this.showTip(item.label)
          })
        }, (item: OrderEntry) => item.status)
      }
      .width('100%')
    }
    .width('92%')
    .padding(18)
    .margin({ left: 16, right: 16, top: 18 })
    .backgroundColor('#FFFFFF')
    .borderRadius(24)
    .shadow({
      radius: 8,
      color: '#0A000000',
      offsetX: 0,
      offsetY: 2
    })
  }

  @Builder
  BenefitCard() {
    Row() {
      Column() {
        Text('今日权益')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .margin({ bottom: 6 })

        Text('今日下单可获得 2 倍积分')
          .fontSize(13)
          .fontColor('#6B8195')

        Text('会员专享：第 2 杯 7 折')
          .fontSize(13)
          .fontColor('#6B8195')
          .margin({ top: 4 })
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)

      Button('去点一杯')
        .width(90)
        .height(36)
        .fontSize(14)
        .fontWeight(FontWeight.Medium)
        .fontColor('#FFFFFF')
        .backgroundColor('#347CBF')
        .borderRadius(18)
        .onClick(() => {
          this.goMenu()
        })
    }
    .width('92%')
    .padding(18)
    .margin({ left: 16, right: 16, top: 18 })
    .backgroundColor('#FFFFFF')
    .borderRadius(24)
    .shadow({
      radius: 8,
      color: '#0A000000',
      offsetX: 0,
      offsetY: 2
    })
  }

  @Builder
  ServiceCard() {
    Column() {
      Text('常用服务')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#113B5F')
        .width('100%')
        .margin({ bottom: 14 })

      Grid() {
        ForEach(this.serviceEntries, (item: ServiceEntry) => {
          GridItem() {
            Column() {
              Stack({ alignContent: Alignment.Center }) {
                Text(item.icon)
                  .fontSize(24)
              }
              .width(48)
              .height(48)
              .borderRadius(24)
              .backgroundColor('#DFF0FF')
              .margin({ bottom: 8 })

              Text(item.title)
                .fontSize(13)
                .fontColor('#2B526F')
            }
            .width('100%')
            .padding({ top: 8, bottom: 8 })
            .justifyContent(FlexAlign.Center)
            .onClick(() => {
              this.showTip(item.title)
            })
          }
        }, (item: ServiceEntry) => item.action)
      }
      .columnsTemplate('1fr 1fr 1fr 1fr')
      .rowsTemplate('1fr 1fr')
      .width('100%')
      .height(180)
    }
    .width('92%')
    .padding(18)
    .margin({ left: 16, right: 16, top: 18 })
    .backgroundColor('#FFFFFF')
    .borderRadius(24)
    .shadow({
      radius: 8,
      color: '#0A000000',
      offsetX: 0,
      offsetY: 2
    })
  }

  @Builder
  AppVersionFooter() {
    Column() {
      Text(AppInfo.APP_NAME + ' v' + AppInfo.VERSION)
        .fontSize(12)
        .fontColor('#9AADBD')

      Text(AppInfo.BUILD_ID)
        .fontSize(10)
        .fontColor('#C8D4E0')
        .margin({ top: 4 })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Center)
    .margin({ top: 22, bottom: 8 })
  }

  @Builder
  BottomNav() {
    Row() {
      this.BottomItem($r('app.media.home'), '首页', false, 'pages/HomePage')
      this.BottomItem($r('app.media.menu'), '点单', false, 'pages/MenuPage')
      this.BottomItem($r('app.media.cart'), '购物车', false, 'pages/CartPage')
      this.BottomItem($r('app.media.mine'), '我的', true, '')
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
  }

}