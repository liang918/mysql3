// pages/test5.ets
import databasehelter from '../toal/databasehelter';
import { Prompt, promptAction, router } from '@kit.ArkUI';
import {beiwanglu} from  '../models/beiwanglu'
@Entry
@Component
struct Test6 {
  @State receivedData: string | number | boolean | null = null
  @State msg: string = ''
  private select: number = 0
  @State Userid:string=''
  @State pifu:string=''
  private fruits: string[] = ['编辑', '删除']

  async onPageShow(): Promise<void> {
    try {
      if (typeof this.receivedData !== 'number') {
        Prompt.showToast({ message: '无效的ID类型，需要数字类型' });
        return;
      }
      let data = await databasehelter.TabbarInfo(this.receivedData as number)
      // 新增数据解析逻辑
      if (data && data.length > 0) {
        this.msg = data[0].message // 提取第一个元素的message字段
        this.Userid=data[0].uid
      }
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
    this.getpifu()
  }

  async getpifu(){
    try {
      let data = await databasehelter.Userpifu(this.Userid)
      if (data && data.length > 0) {
        this.pifu=data[0].pifu
      } else {
        Prompt.showToast({ message: '未设置皮肤' });
      }
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }

  aboutToAppear() {
    const params = router.getParams() as Record<string, string | number | boolean | null>;

    if (params?.id !== undefined) { // 修改参数名为id以匹配调用方
      const idValue = params.id // 变量名修改为反映参数用途
      if (typeof idValue === 'number') {
        this.receivedData = idValue;
      } else if (typeof idValue === 'boolean') {
        this.receivedData = idValue;
      } else {
        this.receivedData = idValue?.toString() ?? null;
      }
    }
  }

  build() {
    Column() {
      Row(){
        Image($r('app.media.turn'))
          .width(30)
          .height(30)
          .margin({right:100})
          .onClick(()=>{
            router.back()
          })
        Text(`备忘录`)
          .fontSize(20)
          .margin(10)
          .fontColor(this.receivedData !== null ? 0x000000 : 0xFF0000)
        Image($r('app.media.choose'))
          .width(30)
          .height(30)
          .margin({left:100})
          .onClick(() => {
            TextPickerDialog.show({ // 建议使用 this.getUIContext().showTextPickerDialog()接口
              range: this.fruits,
              selected: this.select,
              disappearTextStyle: {color: Color.Red, font: {size: 15, weight: FontWeight.Lighter}},
              textStyle: {color: Color.Black, font: {size: 20, weight: FontWeight.Normal}},
              selectedTextStyle: {color: Color.Blue, font: {size: 30, weight: FontWeight.Bolder}},
              onAccept: (value: TextPickerResult) => {
                this.select = value.index as number // 添加类型断言确保数值类型
                this.del(this.select)
              }
            })
          })

      }

      List(){
        ListItem(){
          Text(this.msg)
            .fontSize(21)
            .margin(10)
            .copyOption(200)
        }
        .align(Alignment.Start)
        .width('100%')
      }.width('100%')
    }
    .height('100%').width('100%').backgroundImage($r(this.pifu)).backgroundImageSize(ImageSize.Cover)
    .opacity(1)
    .grayscale(0)
    .backgroundImagePosition(Alignment.Top)
  }
  async del(message:number){
    try {
      if(message==1){
        let test = new beiwanglu();
        // 添加非空断言确保数值类型
        test.setUserid(this.receivedData as number)  // 使用类型断言确保数值类型
        await databasehelter.TabbarDel(test);
        Prompt.showToast({ message: '删除成功' });
        router.back()
      }
      else {
        router.pushUrl({
          url: "pages/editPage",
          params:{
            message:this.msg,
            userid:this.receivedData
          }
        })
      }
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
}