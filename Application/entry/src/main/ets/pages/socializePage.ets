import databasehelter from '../toal/databasehelter';
import { LengthMetrics, Prompt, router } from '@kit.ArkUI';
import {fabu} from '../models/fabu'
import { shoucang } from '../models/shoucang';

@Entry
@Component
struct SingleColumnLayout {
  @State data: fabu[] = []
  @State loveStates: boolean[] = [] // 新增收藏状态数组，每个元素对应一条数据的收藏状态

onPageShow(): void {
    this.getSend()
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

  build() {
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
                id: "1681984429280490432"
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
  }

  // 修改方法参数添加index
  async Addlove(msg:string, index: number){
    try {
      let test = new shoucang();
      test.setLove(msg)
      test.setUid('1681984429280490432')
      let num = await databasehelter.loveUpset(test)
      // 保持状态与数据库同步
      this.loveStates[index] = true // 显式设置状态确保同步
      Prompt.showToast({ message: `添加成功，影响记录数：${num}` });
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
      Prompt.showToast({ message: `取消成功，影响记录数：${num}` }); // 修改提示文案
    } catch (error) {
      this.loveStates[index] = true // 操作失败回滚状态
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
}
