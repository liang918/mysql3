// pages/test5.ets
import { Prompt, promptAction, router } from '@kit.ArkUI';
import {beiwanglu} from  '../models/beiwanglu'
import databasehelter from '../toal/databasehelter';
@Entry
@Component
struct Test5Page {
  @State receivedData: string | number | boolean | null = null
  // 修改：重命名属性避免与基类冲突
  @State recordId: number =0 // 将id改为recordId并限定为数值类型
  @State text:string=''
  aboutToAppear() {
    const params = router.getParams() as Record<string, string | number | boolean | null>;

    if (params?.message !== undefined) { // 修改参数名为id以匹配调用方
      const idValue = params.message // 变量名修改为反映参数用途
      if (typeof idValue === 'number') {
        this.receivedData = idValue;
      } else if (typeof idValue === 'boolean') {
        this.receivedData = idValue;
      } else {
        this.receivedData = idValue?.toString() ?? null;
        this.text=this.receivedData?.toString() ?? '';
      }
    }
    if (params?.userid !== undefined) { // 修改参数名为id以匹配调用方
      const idValue = params.userid // 变量名修改为反映参数用途
      if (typeof idValue === 'number') {
        this.recordId = idValue;  // 同步修改属性名
      } else if (typeof idValue === 'boolean') {
        this.recordId = Number(idValue);  // 布尔值转数值处理
      }
    }

  }

  build() {
    Column() {
      Row(){
        Image($r('app.media.turn'))
          .width(30)
          .height(30)
          .margin({right:140})
          .onClick(()=>{
            router.back()
          })
        Button('保存')
          .onClick(async (event:ClickEvent)=>{
             this.save(this.recordId)
          })
          .margin({left:140})
      }
      TextArea({text:$$this.text})
        .fontSize(21)
        .margin(5)
        .height('93%')
    }
    .height('100%').width('100%')
  }
  async save(userid:number){
    try {
      let test = new beiwanglu();
      //查找id
      let data = await databasehelter.TabbarInfo(userid);
      //更新数据
      test.setUserid(userid)
      test.setUid(data[0].uid)
      test.setMessage(this.text);
      let num = await databasehelter.TabbarUpset(test);
      router.back()
      Prompt.showToast({ message: '保存成功' });
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
}