import databasehelter from '../toal/databasehelter';
import { Prompt, promptAction, router } from '@kit.ArkUI';
import {beiwanglu} from  '../models/beiwanglu'
@Entry
@Component
struct Test7 {
  @State iddata: string=''
  @State text:string=''
  @State numWord:number=0
  @State pifu:string=''
  aboutToAppear() {
    const params = router.getParams() as Record<string, string>;
    if (params?.id) {
      this.iddata = params.id
    }
  }
onPageShow(): void {
    this.getpifu()
}
async getpifu(){
  try {
    let data = await databasehelter.Userpifu(this.iddata)
    if (data && data.length > 0) {
      this.pifu=data[0].pifu
    } else {
      Prompt.showToast({ message: '未查询到数据' });
    }
  } catch (error) {
    Prompt.showToast({ message: `操作失败：${error.message}` });
  }
}
  build() {
    Column() {
      Row(){
        Image($r('app.media.turn'))
          .width(30)
          .height(30)
          .onClick(()=>{
            if(this.numWord>200){
              Prompt.showToast({
                message: '超过字数,无法保存',
                duration: 2000
              });
            }else if(this.text==''){
              router.back()
            }else {
              this.save()
              router.back()
            }

          })
        Text(this.numWord+'/200').margin({left:250})
      }.width('100%').align(Alignment.Start).padding({left:10})
      TextArea({text:$$this.text})
        .fontSize(21)
        .margin(5)
        .height('93%')
        .onChange((value: string) => {  // 新增文本变化监听
          this.numWord = value.length;  // 更新字符统计数值
          if(this.numWord>200){
            Prompt.showToast({
              message: '超过规定字数',
              duration: 2000
            });
          }
        })
        .backgroundImage($r(this.pifu)).backgroundImageSize(ImageSize.Cover)
        .opacity(1)
        .grayscale(0)
        .backgroundImagePosition(Alignment.Center)
    }
    .height('100%').width('100%')
  }
  async save(){
    try {
      let test = new beiwanglu();
      //更新数据
      let userid:number=Math.floor(Math.random() * 10000) + 1; // 新增：生成唯一随机ID
      test.setUserid(userid)
      test.setUid(this.iddata)
      test.setMessage(this.text);
      let num = await databasehelter.TabbarUpset(test);
      Prompt.showToast({ message: '保存成功' });
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
}