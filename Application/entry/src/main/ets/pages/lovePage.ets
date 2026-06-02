import { LengthMetrics, Prompt, router, TipsDialog } from '@kit.ArkUI'
import databasehelter from '../toal/databasehelter';
import {shoucang} from '../models/shoucang'
@Entry
@Component
struct LovePage {
  @State UId:string=''
  @State data: shoucang[] = []
  // 新增状态变量存储要删除的love值
  @State selectedLove: string = ''
  dialogControllerImage: CustomDialogController = new CustomDialogController({
    builder: TipsDialog({
      imageRes: $r('app.media.del'),
      content: '想要删除这个收藏嘛?',
      primaryButton: {
        value: '取消',
        action: () => {
          Prompt.showToast({ message: '用户取消' });
        },
      },
      secondaryButton: {
        value: '删除',
        role: ButtonRole.ERROR,
        action: () => {
          this.delSend()
        }
      }
    }),
  })
  onPageShow(): void {
    this.getLove()
  }
  aboutToAppear() {
    const params = router.getParams() as Record<string, string>;
    if (params?.id) {
      this.UId = params.id;  // 接收路由参数并赋值给UId
    }
  }
  build() {
    Column() {
      Text('收藏')
        .fontSize(20)
      Row() {
        Image($r('app.media.turn'))
          .width(30).height(30).margin({ left: 7 })
          .onClick(() => {
            router.back()
          })
      }.width('100%').justifyContent(FlexAlign.Start)
      Scroll() {
        Column() {
          ForEach(this.data, (item: shoucang, index: number) => {
      Column() {
        Row(){
          Image($r('app.media.sandian')).width(34).height(34).margin({right:5})
            .onClick(() => {
              // 点击时存储当前项的love值
              this.selectedLove = item.love
              this.dialogControllerImage.open()
            })
        }.width('100%').justifyContent(FlexAlign.End)
        Row() {
          Text(item.love)
            .textAlign(TextAlign.Center)
            .lineSpacing(LengthMetrics.vp(16))
            .fontColor(Color.Black)
            .fontSize(16)
            .padding({
              left: 16,
              right: 15,
              top: 20,
              bottom: 20
            })
            .width('100%')
            .maxLines(Infinity)
            .textOverflow({ overflow: TextOverflow.None })
          Divider()
            .margin({ top: 10, bottom: 10 })
        }.backgroundColor('#77be61c6')
        .borderRadius(10)
        .border({ width: 1, color: '#77be61c6' })
        .width('100%')
        .margin({ bottom: 20 })
      }.width('100%').justifyContent(FlexAlign.Center)
          })
        }
        .width('100%')
        .padding(15)
    }
    }
    .height('100%')
    .width('100%')
  }
 async getLove(){
   try {
     let data=await databasehelter.Glove(this.UId)
     this.data=data
     console.log(JSON.stringify(data))
   } catch (error) {
     Prompt.showToast({ message: `操作失败：${error.message}` });
   }
 }
  async delSend(){
    try {
      let test = new shoucang();
      // 使用存储的selectedLove作为主键
      test.setLove(this.selectedLove)
      let num = await databasehelter.loveDel(test)
      Prompt.showToast({ message: `删除成功${num}` });
      // 删除成功后刷新数据
      this.getLove()
      this.selectedLove = '' // 清空选中值
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
}