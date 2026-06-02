
import {  Prompt, router } from '@kit.ArkUI'
import databasehelter from '../toal/databasehelter';
import {caogao} from '../models/caogao'
@Entry
@Component
struct CaogaoPage {
  @State UId:string=''
  @State data: caogao[] = []
onPageShow(): void {
  this.getcaogao()
}
  aboutToAppear() {
    const params = router.getParams() as Record<string, string>;
    if (params?.id) {
      this.UId = params.id;  // 接收路由参数并赋值给UId
    }
  }
  build() {
    Column() {
      Text('草稿箱')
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
          ForEach(this.data, (item: caogao) => {
            GridItem() {
              Text(item.msg)
                // 优化文本样式
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .textAlign(TextAlign.Start)
                .margin({ top: 8, bottom: 8 })
                .maxLines(1) // 新增行数限制
                .textOverflow({ overflow: TextOverflow.Ellipsis }) // 添加省略号
                .onClick(() => {
                  // 添加点击时实际截取前5个字符的逻辑
                  const displayText = item.msg.slice(0,5) + (item.msg.length > 5 ? '...' : '');
                  console.log(displayText);
                })
            }
            // 调整GridItem样式
            .height(140)
            .padding(8)
            .borderRadius(16)
            .backgroundColor(Color.White)
            .shadow({ radius: 8, color: Color.Gray, offsetX: 2, offsetY: 2 })
            .onClick(() => {
              router.pushUrl({
                url: 'pages/caogaoSendPage',
                params:{
                  id:item.uid,
                  num:item.num,
                  msg:item.msg
                }
              })
            })
            // 调整GridItem尺寸适配双列布局
            .height(120)
            .width('100%')
            .borderRadius(16)
            .margin(5)
            .backgroundColor('#9466e9c4')
          }, (item: caogao) => JSON.stringify(item)) // 添加唯一键生成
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
  async getcaogao(){
    try {
      let data=await databasehelter.Gcaogao(this.UId)
      this.data=data
      console.log(JSON.stringify(data))
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
}