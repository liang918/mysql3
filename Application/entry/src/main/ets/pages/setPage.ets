import { Prompt, router } from '@kit.ArkUI'
import { user } from '../models/user'
import databasehelter from '../toal/databasehelter';

@Entry
@Component
struct Test11 {
  @State UId:string=''
  @State UName:string=''
  @State UImage:string='app.media.Myuser'
  private select: number | number[] = 0;
  private fruits: string[] = ['头像1', '头像2', '头像3', '头像4', '头像5'];
  @State touxiang:string[] = ['app.media.image1', 'app.media.image2', 'app.media.image3', 'app.media.image4', 'app.media.image5'];
  aboutToAppear() {
    const params = router.getParams() as Record<string, string>;
    if (params?.id) {
      this.UId = params.id;  // 接收路由参数并赋值给UId
    }
  }
  build() {
    Column(){
      Row(){
        Row(){
          Image($r('app.media.turn'))
            .width(30)
            .height(30)
            .margin({left:10})
            .onClick(()=>{
              router.back()
            })
        }.width('50%').justifyContent(FlexAlign.Start)
        Row(){
          Button('保存').margin({right:5})
            .onClick(()=>{
              this.upset()
            })
        }.width('50%').justifyContent(FlexAlign.End)
      }.width('100%')
      Row(){
        Image($r(this.UImage))
          .width(100)
          .height(100)
      }.width('100%').justifyContent(FlexAlign.Center).margin({bottom:20})
      Column(){
        TextInput({placeholder:'请输入姓名',text:$$this.UName}).width('88%').backgroundColor(Color.White)
        Row().width('85%').backgroundColor('#79736e6e').height(0.5)
      }
      Row(){
        Column(){
          Text('选择头像')
            .fontColor(Color.White)
        }.backgroundColor('#ff255de5').height(30).justifyContent(FlexAlign.Center).margin({top:10,left:30})
        .onClick(()=>{
          this.action()
        })
      }.width('100%').justifyContent(FlexAlign.Start)
    }
    .height('100%')
    .width('100%')
  }

  async upset(){
    try {
      let test = new user();
      test.setId(this.UId)
      test.setName(this.UName)
      test.setTouxiang(this.UImage)
      await databasehelter.userUpset(test)
      router.back()
      Prompt.showToast({ message: `保存成功` });
    } catch (error) {
      Prompt.showToast({ message: `操作失败：${error.message}` });
    }
  }
  action(){
    TextPickerDialog.show({ // 建议使用 this.getUIContext().showTextPickerDialog()接口
      range: this.fruits,
      selected: this.select,
      disappearTextStyle: {color: Color.Red, font: {size: 15, weight: FontWeight.Lighter}},
      textStyle: {color: Color.Black, font: {size: 20, weight: FontWeight.Normal}},
      selectedTextStyle: {color: Color.Blue, font: {size: 30, weight: FontWeight.Bolder}},
      onAccept: (value: TextPickerResult) => {
        // 设置select为按下确定按钮时候的选中项index，这样当弹窗再次弹出时显示选中的是上一次确定的选项
        this.select = value.index;
        this.UImage=this.touxiang[this.select as number]
      },
    });
  }
}