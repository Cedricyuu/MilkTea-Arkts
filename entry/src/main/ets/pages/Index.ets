import router from '@ohos.router';
import { AppInfo } from '../common/AppInfo';

@Entry
@Component
struct Index {
  aboutToAppear(): void {
    router.replaceUrl({
      url: 'pages/HomePage'
    });
  }

  build() {
    Column() {
      Text('瑞喜咖啡')
          .fontSize(36)
          .fontWeight(FontWeight.Bold)
          .fontColor('#113B5F')
          .margin({ bottom: 14 })

        Text('正在进入首页...')
        .fontSize(18)
        .fontColor('#347CBF')

      Text(`${AppInfo.APP_NAME} v${AppInfo.VERSION}`)
        .fontSize(12)
        .fontColor('#347CBF')
        .margin({ top: 10 })

      Text(AppInfo.BUILD_ID)
        .fontSize(10)
        .fontColor('#9AADBD')
        .margin({ top: 4 })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#EEF7FF')
  }
}