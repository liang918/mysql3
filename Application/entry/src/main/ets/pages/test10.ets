import databasehelter from '../toal/databasehelter';
import { Prompt, router } from '@kit.ArkUI';
import { caogao } from '../models/caogao';

@Entry
@Component
struct Test10 {
@State areaText:string=''
@State panduan:string=''
  async save(){
    try {
      let randomNum = Math.floor(Math.random() * 10000) + 1;
      let test = new caogao();
      test.setNum(randomNum)
      test.setMsg(this.areaText)
      test.setSend(false)
      test.setUid('1681984429280490432')
      let num = await databasehelter.caogaoUpset(test)
      Prompt.showToast({ message: `添加成功，影响记录数：${num}` });
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
  // fabiao(){
  //
  // }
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
                      this.panduan='取消'
                    }
                  },
                  secondaryButton: {
                    enabled: true,
                    defaultFocus: true,
                    style: DialogButtonStyle.HIGHLIGHT,
                    value: '保存',
                    action: () => {
                      this.panduan='保存'
                      console.info('保存');
                    }
                  }
                }
              )
              if(this.panduan=='取消'){
                // router.back()
                Prompt.showToast({ message: '取消' });
              }
              else if(this.panduan=='保存') {
                // this.save()
                Prompt.showToast({ message: '保存' });
              }
            }
          })
        Text('发表文字')
          .fontSize(20)
          .margin(10)
        Image($r('app.media.fabiao'))
          .width(33)
          .height(33)
          .margin({left:80})
      }.width('100%')
      TextArea({placeholder:'这一刻的想法...',text:$$this.areaText}).backgroundColor(Color.White).height('50%')
    }.height('100%').width('100%')
  }
}