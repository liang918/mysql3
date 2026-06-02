import { router } from '@kit.ArkUI'
import {Prompt} from '@kit.ArkUI'
import databasehelter from '../toal/databasehelter';
import {pifu} from '../models/pifu'
import { Userpifu } from '../models/Userpifu';

@Entry
@Component
struct Mypifu {
  @State UId:string=''
  @State data: pifu[] = []
  @State pifu:string=''
  onPageShow(): void {
    this.Gpifu()
  }
  async Gpifu(){
    try {
      let data=await databasehelter.GPifu()
      if (data && data.length > 0) {
        this.data=data
      } else {
        Prompt.showToast({ message: '未查询到数据' });
      }
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
  async SPifu(){
    try {
      let test = new Userpifu()
      test.setPifu(this.pifu)
      test.setUid(this.UId)
      await databasehelter.setPF(test)
      Prompt.showToast({ message: `设置成功` });
      router.back()
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
  aboutToAppear() {
    const params = router.getParams() as Record<string, string>;
    if (params?.id) {
      this.UId = params.id;  // 接收路由参数并赋值给UId
    }
  }
  build() {
    Column() {
      Text('皮肤中心')
        .fontSize(20)
      Row() {
        Image($r('app.media.turn'))
          .width(30).height(30).margin({ left: 7 })
          .onClick(() => {
            router.back()
          })
      }.width('100%').justifyContent(FlexAlign.Start).margin({bottom:7})
      Scroll() {
        Grid() {
          ForEach(this.data, (item: pifu) => {
            GridItem() {
            }
            // 调整背景图片填充模式为COVER
            .backgroundImageSize(ImageSize.Cover)
            .height(300)
            .padding(8)
            .borderRadius(16)
            .backgroundColor(Color.White)
            .backgroundImage($r(item.pifu))
            .backgroundImagePosition(Alignment.Center)
            .shadow({ radius: 8, color: Color.Gray, offsetX: 2, offsetY: 2 })
            .onClick(() => {
              this.pifu=item.pifu
              this.SPifu()
            })
            // 调整GridItem尺寸适配双列布局
            .height(300)
            .width('100%')
            .borderRadius(16)
            .margin(5)
            .backgroundColor('#9466e9c4')
          }, (item: pifu) => JSON.stringify(item)) // 添加唯一键生成
        }
        // 修正布局参数
        .layoutDirection(GridDirection.Row)
        .columnsTemplate('1fr 1fr') // 仅保留双列模板
        .rowsGap(20)
        .columnsGap(20)
        .width('100%')
        .height('100%')
      }
      .scrollable(ScrollDirection.Vertical)
      .width('100%')
      .height('100%') // 留出顶部导航空间
    }
    .height('100%')
    .width('100%')
  }
}