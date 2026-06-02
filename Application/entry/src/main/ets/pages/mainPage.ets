
import { shoucang } from '../models/shoucang';
import databasehelter from '../toal/databasehelter';
import { LengthMetrics, Prompt, promptAction, router } from '@kit.ArkUI';
import cloud from '@hw-agconnect/cloud';
import { Auth, VerifyCodeAction } from '@hw-agconnect/cloud';
import { fabu } from '../models/fabu';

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
struct OpenAIPage {
  @State iddata: string=''
  @State name:string=''
  @State image:string='app.media.user'
  @State data: fabu[] = []
  @State loveStates: boolean[] = [] // 新增收藏状态数组，每个元素对应一条数据的收藏状态
  @State num:beiwang[]=[]
  @State fontColor: string = '#182431'
  @State selectedFontColor: string = '#007DFF'
  @State currentIndex: number = 0
  @State selectedIndex: number = 0
  private controller: TabsController = new TabsController()
  // 新增生命周期函数接收路由参数
  aboutToAppear() {
    const params = router.getParams() as Record<string, string>;
    if (params?.uid) {  // 修改：将id改为uid保持参数名一致
      this.iddata = params.uid
    }
  }

  onPageShow(): void {
    console.info('加载');
    this.Getdata()
    this.getSend()
    this.GUData()
  }
  @Builder
  tabBuilder(index: number,imageyes:string,imagenot:string,title:string) {
    Column() {
      Image(this.selectedIndex === index ? $r(imageyes) : $r(imagenot))
        .width(24)
        .height(24)
        .margin({ bottom: 4 })
      Text(title)
        .fontColor(this.selectedIndex === index ? this.selectedFontColor : this.fontColor)
        .fontSize(10)
        .fontWeight(500)
    }.width('100%')
  }

  build() {
    Column(){
      Tabs({ barPosition: BarPosition.End, controller: this.controller }) {

        TabContent() {
          Column(){
            Row(){
              Row(){
                Image($r('app.media.add'))
                  .width(30)
                  .height(30)
                  .margin({right:7})
                  .onClick(()=>{
                    router.pushUrl({
                      url: "pages/addPage",
                      params:{
                        id:this.iddata
                      }
                    })
                  })
              }.width('100%').justifyContent(FlexAlign.End)
            }
            .margin(5)

            Scroll() {
              Grid() {
                ForEach(this.num, (item: beiwang) => {
                  GridItem() {
                    Text(item.message)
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
                      url: 'pages/showPage',
                      params:{
                        id:item.userid,
                        uid:item.uid
                      }
                    })
                  })
                  // 调整GridItem尺寸适配双列布局
                  .height(120)
                  .width('100%')
                  .borderRadius(16)
                  .margin(5)
                  .backgroundColor('#57c5d780')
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
            .height('100%') // 留出顶部导航空间
          }.width('100%').height('100%')  .backgroundColor(Color.White)
        }.tabBar(this.tabBuilder(0,"app.media.beiwangyes","app.media.beiwangnot","备忘录"))

        TabContent() {
          Column(){
            Row(){
              Image($r('app.media.ainot'))
                .width(30).height(30).margin({right:10})
                .onClick(()=>{
                  router.pushUrl({
                    url:"pages/AIPage",
                    params:{
                      id:this.iddata,
                      sel:3
                    }
                  })
                })
            }.justifyContent(FlexAlign.End).width('100%').margin({bottom:5})
            Stack({ alignContent: Alignment.TopStart }) {
              Scroll() {
                Column() {
                  Row() {
                    Image($r('app.media.travel'))
                      .width(50)
                      .height(50)
                      .borderRadius(30)
                      .margin({ left: 10 })
                    Column() {
                      Row() {
                        Text('小路').fontSize(20)
                      }.width('100%').justifyContent(FlexAlign.Start).margin({ left: 10 })

                      Row() {
                        Text('(超级会规划的旅游大师)').fontSize(15)
                      }.width('100%').align(Alignment.Start).margin({ left: 50 })
                    }
                  }.width('100%')
                  .border({ width: 1, color: '#EEEEEE' })
                  .onClick(()=>{
                    router.pushUrl({
                      url:"pages/AIPage",
                      params:{
                        id:this.iddata,
                        sel:0
                      }
                    })
                  })

                  Row() {
                    Image($r('app.media.emotion'))
                      .width(50)
                      .height(50)
                      .borderRadius(30)
                      .margin({ left: 10 })
                    Column() {
                      Row() {
                        Text('小倩').fontSize(20)
                      }.width('100%').justifyContent(FlexAlign.Start).margin({ left: 10 })
                      Row() {
                        Text('(解决情感问题的小能手)').fontSize(15)
                      }.width('100%').align(Alignment.Start).margin({ left: 50 })
                    }
                  }.width('100%')
                  .border({ width: 1, color: '#EEEEEE' })
                  .onClick(()=>{
                    router.pushUrl({
                      url:"pages/AIPage",
                      params:{
                        id:this.iddata,
                        sel:1
                      }
                    })
                  })
                }
              }
            }
          }
          .height('100%')
          .width('100%')
        }.tabBar(this.tabBuilder(1,"app.media.aiyes","app.media.ainot","小助手"))

        TabContent() {
          Column() {
            Row() {
              Row() {
                Text('发现')
                  .fontSize(20)
                  .fontColor(Color.Black)
                  .fontWeight(FontWeight.Bold).margin({left:10})
              }.width('50%').justifyContent(FlexAlign.Start)
              Row() {
                Image($r('app.media.fabu'))
                  .height(30)
                  .width(30)
                  .margin({right:10})
                  .onClick(()=>{
                    router.pushUrl({
                      url:"pages/sendPage",
                      params:
                      {
                        id: this.iddata
                      }
                    })
                  })
              }.width('50%').justifyContent(FlexAlign.End)
            }
            .width('100%')
            // .justifyContent(FlexAlign.Center)
            .margin({top:5})

            Scroll() {
              Column() {
                ForEach(this.data, (item: fabu, index: number) => { // 添加index参数
                  Column() {
                    Row() {
                      Image($r(item.touxiang||'app.media.user'))
                        .width(33)
                        .height(33)
                        .borderRadius(15)
                        .margin({right:5})
                      Column() {
                        Text(item.name||'默认用户')
                          .fontSize(13)
                        Text(item.time||'')
                          .fontSize(13)
                          .fontColor('#999999')
                      }
                    }
                    .align(Alignment.Start)
                    .width('100%')
                    .padding(10)
                    .backgroundColor('#F5F5F5')

                    Text(item.msg || '暂无内容')
                      .textAlign(TextAlign.Center)
                      .lineSpacing(LengthMetrics.vp(16))
                      .fontColor(Color.Black)
                      .fontSize(16)
                      .padding({ left: 16, right: 15, top: 20, bottom: 20 })
                      .width('100%')
                      .maxLines(Infinity)
                      .textOverflow({ overflow: TextOverflow.None })
                    Divider()
                      .color('#ffd6d4d4')
                      .margin({ top: 10, bottom: 10 })

                    Row(){
                      // 修改为使用数组中的对应状态
                      Image(this.loveStates[index] ? $r('app.media.loveYes') : $r('app.media.loveNot'))
                        .width(20)
                        .height(20)
                        .onClick(()=>{
                          this.loveStates[index] = !this.loveStates[index] // 修改对应索引的状态
                          if (this.loveStates[index]) {
                            this.Addlove(item.msg, index) // 传递索引
                          }
                          else {
                            this.DelLove(item.msg, index) // 传递索引
                          }
                        })
                    }

                    .justifyContent(FlexAlign.End)
                    .width('100%')
                    .padding(10)
                    .backgroundColor(Color.White)
                  }
                  // .borderRadius(10)
                  // .border({ width: 1, color: '#EEEEEE' })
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
            .height('auto')
          }
          .width('100%')
          .height('100%')
          .backgroundColor('#F5F5F5')
        }.tabBar(this.tabBuilder(2,"app.media.quanyes","app.media.quannot","圈子"))

        TabContent() {
          Column(){
            Row(){
              Image($r(this.image))
                .width(50)
                .height(50)
                .margin({left:17})
                .borderRadius(30)
              Row(){
                Row(){
                  Text(this.name)
                    .fontSize(24).margin({left:17})
                }.width('50%').justifyContent(FlexAlign.Start)
                Text('编辑')
                  .fontSize(18).margin({left:35})
                  .onClick(()=>{
                    router.pushUrl({
                      url:'pages/setPage',
                      params:{
                        id:this.iddata
                      }
                    })
                  })
              }.width('100%')
            }.width('100%')
            .margin({top:40,bottom:50})

            List() {
              ListItem(){
                Column() {
                  Row() {
                    Image($r('app.media.Mysend'))
                      .width(30)
                      .height(30)
                      .margin({ right: 5 })
                    Column() {
                      Text('发表历史')
                    }.margin({ left: 12 })
                    Image($r('app.media.entry'))
                      .width(20)
                      .height(20)
                      .margin({ left: 180 })
                  }
                  .align(Alignment.Start)
                  .width('100%')
                  .padding(10)
                  .onClick(()=>{
                    router.pushUrl({
                      url:'pages/histotyPage',
                      params:{
                        id:this.iddata
                      }
                    })
                  })
                  Row().width('80%').backgroundColor('#79736e6e').height(0.5)
                }.width('100%')
              }
              ListItem(){
                Column() {
                  Row() {
                    Image($r('app.media.Mylove'))
                      .width(33)
                      .height(33)
                      .margin({ right: 5 })
                    Column() {
                      Text('收藏历史')
                    }.margin({ left: 10 })
                    Image($r('app.media.entry'))
                      .width(20)
                      .height(20)
                      .margin({ left: 178 })
                  }
                  .align(Alignment.Start)
                  .width('100%')
                  .padding(10)
                  .onClick(()=>{
                    router.pushUrl({
                      url:'pages/lovePage',
                      params:{
                        id:this.iddata
                      }
                    })
                  })
                  Row().width('80%').backgroundColor('#79736e6e').height(0.5)
                }.width('100%')
              }

              ListItem() {
                Column() {
                  Row() {
                    Image($r('app.media.Mycaogao'))
                      .width(30)
                      .height(30)
                      .margin({ right: 5 })
                    Column() {
                      Text('草稿箱')
                    }.margin({ left: 13 })
                    Image($r('app.media.entry'))
                      .width(20)
                      .height(20)
                      .margin({ left: 194 })
                  }
                  .align(Alignment.Start)
                  .width('100%')
                  .padding(10)
                  .onClick(()=>{
                    router.pushUrl({
                      url:'pages/caogaoPage',
                      params:{
                        id:this.iddata
                      }
                    })
                  })
                  Row().width('80%').backgroundColor('#79736e6e').height(0.5)
                }
              }
              ListItem() {
                Column() {
                  Row() {
                    Image($r('app.media.pifu'))
                      .width(30)
                      .height(30)
                      .margin({ right: 5 })
                    Column() {
                      Text('皮肤中心')
                    }.margin({ left: 13 })
                    Image($r('app.media.entry'))
                      .width(20)
                      .height(20)
                      .margin({ left: 177 })
                  }
                  .align(Alignment.Start)
                  .width('100%')
                  .padding(10)
                  .onClick(()=>{
                    router.pushUrl({
                      url:'pages/pifuPage',
                      params:{
                        id:this.iddata
                      }
                    })
                  })
                }
              }
            }.width('90%')
            .borderRadius(10)
            .backgroundColor('#319f9a9a')
            .border({ width: 1, color: '#EEEEEE' })
            Button('退出登录')
              .height(48)
              .margin({top:50})
              .backgroundColor('#cf7dc5')
              .enabled(true)
              .width('80%')
              .onClick(() => {
                try {
                  cloud.auth().signOut().then(() => {
                    //登出成功
                    Prompt.showToast({ message: '退出成功' })
                    router.pushUrl({
                      url:'pages/loginPage'
                    })
                  })
                }catch (error) {
                  Prompt.showToast({ message: `登出失败：${error.message}` });
                }
              })
          }.width('100%').height('100%')
        }.tabBar(this.tabBuilder(3,"app.media.myyes","app.media.mynot","我的"))
      }
      .barHeight(56)
      .onChange((index: number) => {
        this.currentIndex = index
        this.selectedIndex = index
      })
      .onAnimationStart((index: number, targetIndex: number) => {
        if (index !== targetIndex) {
          this.selectedIndex = targetIndex
        }
      })
      .backgroundColor(Color.White)
    }.height('100%').width('100%').backgroundImage($r('app.media.background2')).backgroundImageSize(ImageSize.Cover)
    .opacity(1)
    .grayscale(0)
    .backgroundImagePosition(Alignment.Top)
  }
  async Getdata(){
    let data=await databasehelter.TabbarInfo1(this.iddata)
    this.num = data.map((item: RawDataItem) => ({
        userid: item.userid,
        uid: item.uid ?? '',
        message: item.message
      } as beiwang));
  }
  async Addlove(msg:string, index: number){
    try {
      let test = new shoucang();
      test.setLove(msg)
      test.setUid(this.iddata)
      let num = await databasehelter.loveUpset(test)
      // 保持状态与数据库同步
      this.loveStates[index] = true // 显式设置状态确保同步
      Prompt.showToast({ message: `收藏成功+${num}` });
    } catch (error) {
      this.loveStates[index] = false // 操作失败回滚状态
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }

  // 修改方法参数添加index
  async DelLove(msg:string, index: number){
    try {
      let test = new shoucang();
      test.setLove(msg)
      let num = await databasehelter.loveDel(test)
      // 保持状态与数据库同步
      this.loveStates[index] = false // 显式设置状态确保同步
      Prompt.showToast({ message: `取消成功-${num}` }); // 修改提示文案
    } catch (error) {
      this.loveStates[index] = true // 操作失败回滚状态
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
  async getSend() {
    try {
      let data = await databasehelter.sendBool(true)
      this.data = data
      // 新增初始化收藏状态数组
      this.loveStates = new Array(data.length).fill(false) // 初始化为false数组
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
  async GUData(){
    try {
      let data=await databasehelter.uid(this.iddata)
      if (data && data.length > 0) {
        this.name=data[0].name
        this.image=data[0].touxiang
      } else {
        // 如果没有查询到数据，显示相应的提示信息
        Prompt.showToast({ message: '未查询到数据' });
      }
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
}