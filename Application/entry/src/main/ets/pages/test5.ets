import databasehelter from '../toal/databasehelter';
import { Prompt, promptAction, router } from '@kit.ArkUI';

interface beiwang{
  userid:number
  uid:string
  message: string  // 将msg改为message保持接口字段一致
}

// 新增原始数据接口类型声明
interface RawDataItem {
  userid: number;
  message: string;
  uid?: string;
}

@Entry
@Component
struct Test5 {
  @State iddata: string=''
  @State num:beiwang[]=[]

  // 新增生命周期函数接收路由参数
  aboutToAppear() {
    const params = router.getParams() as Record<string, string>;
    if (params?.id) {
      this.iddata = params.id
    }
  }

  onPageShow(): void {
    console.info('加载');
    this.Getdata()
  }
  build() {
    Column() {
      Row(){
        Image($r('app.media.turn'))
          .width(30)
          .height(30)
          .margin({right:150})
          .onClick(()=>{
            router.back()
          })
        Image($r('app.media.add'))
          .width(30)
          .height(30)
          .margin({left:150})
          .onClick(()=>{
            router.pushUrl({
              url: "pages/test7",
              params:{
                id:this.iddata
              }
            })
          })
      }
      .margin({bottom:10})

      Scroll() {
        Grid() {
          ForEach(this.num, (item: beiwang) => {
            GridItem() {
              Text(item.message)
                // 优化文本样式
                .fontSize(18)
                .fontWeight(FontWeight.Medium)
                .textAlign(TextAlign.Start)
                .margin({ top: 8, bottom: 8 })
                .maxLines(1) // 新增行数限制
                .textOverflow({ overflow: TextOverflow.Ellipsis }) // 添加省略号
                .onClick(() => {
                  // 添加点击时实际截取前5个字符的逻辑
                  const displayText = item.message.slice(0,5) + (item.message.length > 5 ? '...' : '');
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
                url: 'pages/test6',
                params:{
                  id:item.userid
                }
              })
            })
            // 调整GridItem尺寸适配双列布局
            .height(120)
            .width('100%')
            .borderRadius(16)
            .margin(5)
            .backgroundColor('#20afac')
          }, (item: beiwang) => JSON.stringify(item)) // 添加唯一键生成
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
      .height('90%') // 留出顶部导航空间

    }.height('100%').width('100%').backgroundImage($r('app.media.background2')).backgroundImageSize(ImageSize.Cover)
    .opacity(1)
    .grayscale(0)
    .backgroundImagePosition(Alignment.Top)
  }
  async Getdata(){
    let data=await databasehelter.TabbarInfo1(this.iddata)
    if (data && data.length > 0) {
      this.num = data.map((item: RawDataItem) => ({
        // 显式声明对象类型并保持字段一致性
        userid: item.userid,
        uid: item.uid || '',
        message: item.message // 使用接口定义的message字段
      } as beiwang)); // 添加类型断言
    }
  }
}
