import databasehelter from '../toal/databasehelter';
import { LengthMetrics, Prompt, router } from '@kit.ArkUI';
import {fabu} from '../models/fabu'

@Entry
@Component
struct SingleColumnLayout {
  @State data: fabu[] = []

  async getSend() {
    try {
      let data = await databasehelter.sendBool(true)
      this.data = data
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }

  build() {
    Column() {
      Button('获取数据')
        .onClick(() => {
          this.getSend()
        })
        .margin({bottom: 10})

      Row() {
        Text('发现')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
        Image($r('app.media.Switch'))
          .height(30)
          .width(30)
          .margin({left: 10})
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
      .margin({bottom: 15})

      Scroll() {
        Column() {
          ForEach(this.data, (item: fabu) => {
            Column() {
              Row() {
                Image($r(item.touxiang||'app.media.user'))
                  .width(33)
                  .height(33)
                  .borderRadius(15)
                  .margin({right:5})
                Column() {
                  Text('名字')
                    .fontSize(13)
                  Text('2025/5/9')
                    .fontSize(13)
                    .fontColor('#999999')
                }
              }
              .align(Alignment.Start)
              .width('100%')
              .padding(10)
              .backgroundColor('#F5F5F5')

              Text(item.msg || '暂无内容')
                .textAlign(TextAlign.Start)
                .lineSpacing(LengthMetrics.vp(16))
                .fontColor(Color.Black)
                .fontSize(16)
                .padding({ left: 16, right: 15, top: 20, bottom: 20 })
                .width('100%')
                .maxLines(Infinity)
                .textOverflow({ overflow: TextOverflow.None })
              Row(){
                Image($r('app.media.loveNot'))
                  .width(20)
                  .height(20)
              }.align(Alignment.End)
              .width('100%')
              .padding(10)
              .backgroundColor('#F5F5F5')
            }
            .borderRadius(10)
            .border({ width: 1, color: '#EEEEEE' })
            .width('100%')
            .margin({bottom: 15})
            .backgroundColor(Color.White)
          })
        }
        .width('100%')
        .padding(15)
      }
      .scrollable(ScrollDirection.Vertical)
      .width('100%')
      .height('85%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F8F8F8')
  }
}
