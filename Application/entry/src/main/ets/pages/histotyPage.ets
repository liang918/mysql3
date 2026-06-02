import { LengthMetrics, Prompt, router, TipsDialog } from '@kit.ArkUI';
import { fabu } from '../models/fabu'
import databasehelter from '../toal/databasehelter';
@Entry
@Component
struct HistotyPage {
 @State UId:string=''
  @State data: fabu[] = []
  @State selectedMsg: string = '' // 新增状态变量存储待删除的msg内容

  onPageShow(): void {
   this.getSend()
  }
  aboutToAppear() {
    const params = router.getParams() as Record<string, string>;
    if (params?.id) {
      this.UId = params.id;  // 接收路由参数并赋值给UId
    }
  }
  dialogControllerImage: CustomDialogController = new CustomDialogController({
    builder: TipsDialog({
      imageRes: $r('app.media.del'),
      content: '想要删除这个感想嘛?',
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
  build() {
    Column(){
      Row(){
        Text('历史记录').fontSize(20)
      }.width('100%').justifyContent(FlexAlign.Center).margin({top:5})

      Row(){
        Image($r('app.media.turn')).width(30).margin({left:7}).height(30).onClick(()=>{
          router.back()
        })
      }.width('100%').justifyContent(FlexAlign.Start)
      Scroll() {
        Column() {
          ForEach(this.data, (item: fabu, index: number) => { // 添加index参数
            Column() {
              Row(){
                Image($r('app.media.sandian')).width(34).height(34).margin({right:5})
                  .onClick(() => {
                    this.selectedMsg = item.msg // 点击时存储当前项的msg
                    this.dialogControllerImage.open()
                  })
              }.width('100%').justifyContent(FlexAlign.End)
              Row() {
                Text(item.msg || '暂无内容')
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
              }
              .backgroundColor('#94887e7e')
              .borderRadius(10)
              .border({ width: 1, color: '#94887e7e' })
              .width('100%')
              .margin({ bottom: 20 })
            }
          })
        }
        .width('100%')
        .padding(15)
      }
      .scrollable(ScrollDirection.Vertical)
      .width('100%')
      .height('auto')
    }
    // .backgroundColor('#c6c3b15c')
    .height('100%')
    .width('100%')
  }
  async getSend() {
    try {
      let data = await databasehelter.USend(true,this.UId)
      this.data = data
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
  async delSend(){
    try {
      // 构造包含msg的fabu对象进行删除
      let delItem: fabu = { msg: this.selectedMsg } as fabu
      let num = await databasehelter.sendDel(delItem)
      Prompt.showToast({ message: `删除成功-${num}` });
      this.getSend()
      this.dialogControllerImage.close()
      this.selectedMsg = ''
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }

}