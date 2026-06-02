import databasehelter from '../toal/databasehelter';
import { Prompt, router, TipsDialog } from '@kit.ArkUI';
import { caogao } from '../models/caogao';
import { fabu } from '../models/fabu';
import { BusinessError, systemDateTime } from '@kit.BasicServicesKit';
@Entry
@Component
struct CaogaoSendPage {

  // 新增接收路由参数的状态变量
  @State Userid: string = '';
  @State areaText:string=''
  @State areaTextStart:string=''
  @State uName:string='默认用户'
  @State uTouxiang:string='app.media.user'
  @State Time:string=''
  @State num:number=0
  onPageShow(): void {
    this.uData()
  }
  aboutToAppear() {
    const params = router.getParams() as Record<string, string>;
    if (params) {
      this.Userid = params.id || '';
      this.num = Number(params.num) || 0;  // 转换为number类型
      this.areaText = params.msg || '';
      this.areaTextStart=params.msg || '';
    }
  }
  dialogControllerImage: CustomDialogController = new CustomDialogController({
    builder: TipsDialog({
      imageRes: $r('app.media.del'),
      content: '想要删除这个草稿嘛?',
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
          this.delCaogao()
          router.back()
        }
      }
    }),
  })
  async save(){
    try {
      let randomNum = this.num
      let test = new caogao();
      test.setNum(randomNum)
      test.setMsg(this.areaText)
      test.setSend(false)
      test.setUid(this.Userid)
      await databasehelter.caogaoUpset(test)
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
      this.uName=await data[0].name
      this.uTouxiang=await data[0].touxiang
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
  async delCaogao(){
    try {
      let test = new caogao()
      test.setNum(this.num)
      await databasehelter.caogaoDel(test)
      Prompt.showToast({ message: `删除成功` });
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
    Column() {
      Row(){
        Image($r('app.media.turn'))
          .width(30)
          .height(30)
          .margin({right:100,left:5})
          .onClick(()=>{
            if(this.areaText==this.areaTextStart){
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
        Text('编辑文字')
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
                      this.fabiao()
                      this.delCaogao()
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
      TextArea({text:$$this.areaText}).backgroundColor('#f0f0f0').height('50%').width('94%')
      Row(){
        Image($r('app.media.delImage')).width(30).height(30).margin({right:10,top:14})
          .onClick(()=>{
            this.dialogControllerImage.open()
          })
      }.width('100%').justifyContent(FlexAlign.End)
    }
    .height('100%')
    .width('100%')
  }
}