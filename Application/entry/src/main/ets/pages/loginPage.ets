import { Prompt, promptAction, router } from '@kit.ArkUI';
import cloud from '@hw-agconnect/cloud';
import { Auth, VerifyCodeAction } from '@hw-agconnect/cloud';

@Entry
@Component
struct Test8 {
  @State
  timeCount: number = 60
  timer: number = -1 //定时器的句柄
  @State
  mobile: string = "13702881761"
  @State
  code: string = ""
onPageShow(): void {
  cloud.auth().getCurrentUser().then(user=>{
    if(user){
      // 业务逻辑
      let uid:string =user.getUid()
      Prompt.showToast({ message: '登录成功' })
      router.pushUrl({
        url:'pages/mainPage',
        params: { uid: uid }  // 修改：将uid改为params对象传参
      })
    }
  });
}
  checkMobile() {
    return !!(this.mobile && new RegExp('^1[3-9]\\d{9}$').test(this.mobile))
  }

  // 检查验证码合法性
  checkCode() {
    return !!(this.code && new RegExp('^\\d{6}$').test(this.code))
  }

  beginRunCount() {
    this.timer = setInterval(() => {

      if (this.timeCount === 0) {
        clearInterval(this.timer)
        this.timeCount = 60
        return
      }
      this.timeCount--
    }, 1000)

  }
  build() {
    Column(){

      Text('')
        .fontWeight(FontWeight.Bold)
        .margin({bottom:30.,top:250})

      TextInput({ placeholder: '请输入手机号', text: $$this.mobile })
        .width('87%')
        .height(48)
        .margin({bottom:7})


      Stack({ alignContent: Alignment.End }) {
        TextInput({ placeholder: '请输入验证码', text: $$this.code })
          .height(48).width('87%')

        Text(this.timeCount < 60 ? `还剩${this.timeCount}秒` : '获取验证码')
          .fontSize(13)
          .fontColor(this.timeCount < 60 ? '#4fb99d' : '#39639f')
          .margin({
            right: 10
          })
          .onClick(() => {
            if (this.checkMobile()) {
              if (this.timeCount < 60) {
                return
              } //此时刻验证码已经发送了，需要等待1分钟

              cloud.auth().requestVerifyCode({
                action: VerifyCodeAction.REGISTER_LOGIN,
                lang: 'zh_CN',
                sendInterval: 60,
                verifyCodeType: {
                  phoneNumber: this.mobile,
                  countryCode: '86',
                  kind: 'phone'
                }
              }).then(verifyCodeResult => {
                // 验证码申请成功
                Prompt.showToast({ message:"获取验证码成功"});
              })

              //开启定时器进行倒计时
              this.beginRunCount()

            } else {
              Prompt.showToast({ message: '手机号码格式不符合要求！' })
            }
          })
      }
      Button('登录')
        .height(48)
        .fontColor(Color.Black)
        .margin({top:40})
        .backgroundColor('#5e7dcfc3')
        .enabled(true)
        .width('80%')
        .onClick(() => {
          try {
            cloud.auth().signIn({
              credentialInfo: {
                kind: 'phone',
                phoneNumber: this.mobile,
                countryCode: '86',
                verifyCode: this.code
              }
            }).then(user => {
              // 登录成功
              let id:string=''
              Prompt.showToast({ message: '登陆成功' })
              cloud.auth().getCurrentUser().then(user=>{
                if(user){
                  // 业务逻辑
                  id=user.getUid()
                }
              });
              router.pushUrl({
                url:'pages/mainPage',
                params: { uid: id }  // 修改：将uid改为params对象传参
              })
              router.back()
              router.pushUrl({
                url:'pages/mainPage',
                params: { uid: id }  // 修改：将uid改为params对象传参
              })
            })
          }catch (error) {
            Prompt.showToast({ message: `登录失败：${error.message}` });
          }
        })

    }.height('100%').width('100%').backgroundImage($r('app.media.backgroundLogin')).backgroundImageSize(ImageSize.Cover)
    .opacity(1)
    .grayscale(0)
    .backgroundImagePosition(Alignment.Top)
  }

}