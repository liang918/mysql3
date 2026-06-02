import databasehelter from '../toal/databasehelter';
import { Prompt, router } from '@kit.ArkUI';
import { caogao } from '../models/caogao';
import { fabu } from '../models/fabu';
import { BusinessError, systemDateTime } from '@kit.BasicServicesKit';
@Entry
@Component
struct Test10 {
@State areaText:string=''
  @State Userid:string=''
  @State uName:string='默认用户'
  @State uTouxiang:string='app.media.user'
  @State Time:string=''
  onPageShow(): void {
  this.uData()
  }
  aboutToAppear() {
    const params = router.getParams() as Record<string, string>;
    if (params?.id) {
      this.Userid = params.id
    }
  }
  async save(){
    try {
      let randomNum = Math.floor(Math.random() * 10000) + 1;
      let test = new caogao();
      test.setNum(randomNum)
      test.setMsg(this.areaText)
      test.setSend(false)
      test.setUid(this.Userid)
      let num = await databasehelter.caogaoUpset(test)
      Prompt.showToast({ message: '保存成功' });
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }

  async fabiao(){
    try {
      let test = new fabu();
      test.setMsg(this.areaText)
      test.setSend(true)
      test.setTouxiang(this.uTouxiang)
      test.setName(this.uName)
      // 添加await等待时间获取完成
      await this.getTime();
      test.setTime(this.Time)
      test.setUid(this.Userid)
      await databasehelter.sendUpset(test)
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
  async uData(){
    try {
      let data = await databasehelter.uid(this.Userid)
      this.uName=data[0].name
      this.uTouxiang=data[0].touxiang
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
  // 修改时间获取方法返回Promise
  async getTime(){
    try {
      return systemDateTime.getDate().then((date: Date) => { // 添加return
        const formattedDate = 
          `${date.getFullYear()}/${(date.getMonth()+1).toString().padStart(2, '0')}/${date.getDate().toString().padStart(2, '0')} ` +
          `${date.getHours().toString().padStart(2, '0')}:${date.getMinutes().toString().padStart(2, '0')}`;
        this.Time=formattedDate
      }).catch((error: BusinessError) => {
        console.info(`Failed to get date. message: ${error.message}, code: ${error.code}`);
      });
    } catch(e) {
      let error = e as BusinessError;
      console.info(`Failed to get date. message: ${error.message}, code: ${error.code}`);
    }
  }
  build() {
    Column(){
      Row(){
        Image($r('app.media.turn'))
          .width(30)
          .height(30)
          .margin({right:100,left:5})
          .onClick(()=>{
            if(this.areaText==''){
              router.back()
            }else {
              AlertDialog.show(
                {
                  title: '提示:',
                  message: '是否保存此次编辑？',
                  autoCancel: true,
                  alignment: DialogAlignment.Center,
                  gridCount: 4,
                  offset: { dx: 0, dy: -20 },
                  primaryButton: {
                    value: '取消',
                    action: () => {
                      console.info('取消');
                      Prompt.showToast({ message: '用户已取消' })  // 添加取消提示
                      router.back()
                    }
                  },
                  secondaryButton: {
                    enabled: true,
                    defaultFocus: true,
                    style: DialogButtonStyle.HIGHLIGHT,
                    value: '保存',
                    action: () => {
                      console.info('保存');
                      this.save()
                      Prompt.showToast({ message: '保存成功' })
                      router.back()
                    }
                  }
                }
              )
            }
          })
        Text('发表文字')
          .fontSize(20)
          .margin(10)
        Image($r('app.media.fabiao'))
          .width(33)
          .height(33)
          .margin({left:100})
          .onClick(()=>{
            if (this.areaText!='') {
              AlertDialog.show(
                {
                  title: '提示:',
                  message: '是否发布此次想法？',
                  autoCancel: true,
                  alignment: DialogAlignment.Center,
                  gridCount: 4,
                  offset: { dx: 0, dy: -20 },
                  primaryButton: {
                    value: '取消',
                    action: () => {
                      console.info('取消');
                      Prompt.showToast({ message: '用户已取消' })  // 添加取消提示
                    }
                  },
                  secondaryButton: {
                    enabled: true,
                    defaultFocus: true,
                    style: DialogButtonStyle.HIGHLIGHT,
                    value: '发布',
                    action: () => {
                      console.info('发布');
                      this.getTime()
                      this.uData()
                      this.fabiao()
                      Prompt.showToast({ message: '发布成功' })
                      router.back()
                    }
                  }
                }
              )
            }else {
              Prompt.showToast({ message: '无发布内容' })
            }
          })
      }.width('100%')
      TextArea({placeholder:'这一刻的想法...',text:$$this.areaText}).backgroundColor(Color.White).height('50%')
    }.height('100%').width('100%')
  }
}