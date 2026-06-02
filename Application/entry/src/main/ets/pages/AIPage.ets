import http from '@ohos.net.http';
import { Prompt, promptAction, router } from '@kit.ArkUI';
import {beiwanglu} from  '../models/beiwanglu'
import databasehelter from '../toal/databasehelter';

@Entry
@Component
struct OpenAIPage {
  @State Userid:string=''
  @State randomIds: number[] = [] // 新增：存储每个回答的随机ID
  @State responseList: string[] = [];//回答消息数组存储历史消息
  @State message:string=''
  @State numMessage: number = 0
  @State messageList: string[] = [] // 发送消息数组存储历史消息
  @State arr: number[] = []
  @State isColoucang: boolean[] = [] // 改为数组存储每个回答的收藏状态
  @State sele:string=''
  @State beizhu:string=''
  @State touxiang:string=''
  private httpRequest = http.createHttp();
  @State select: number = 0
  @State content:string=''
  onPageShow(): void {
    if(this.select==0){
      this.sele='小路'
      this.beizhu='（旅游小助手）'
      this.touxiang='app.media.travel'
      this.content='你是一个非常会规划的旅游ai大师，用户输入一个地点，你能够准确的给出合适的旅游路线，并且给出当地有啥好吃的地方菜，并且你需要回答3次我的问题，每次回答的建议都不同。回答的内容（包括符号）不能超过200个字符,回复格式按照我给出的来回复。\\n\' +\n' +
        '          \'旅行路线：......->......->......\\n\' +\n' +
        '          \'美食推荐：'
    }
    else if(this.select==1){
      this.sele='小倩'
      this.beizhu='（情感小助手）'
      this.touxiang='app.media.emotion'
      this.content='你是一个非常擅长处理情感的心理咨询大师和情感导师,用户输入情绪状态和情感需求时，你能够根据用户的语气状态处境合理的分析后用简短精辟的语句去开导用户目前的处境和疏导用户的情感，并且用简短的语句总结出用户目前如何去解决问题，也可以引用名人名言的句子进行安慰，回答的内容（包括符号）不能超过200个字符，具体可以按照我下面的模板去答复用户：\\n\' +\n' +
        '          \'目前大致状态：\\n\' +\n' +
        '          \'1.\\n\' +\n' +
        '          \'2.\\n\' +\n' +
        '          \'.....\\n\' +\n' +
        '          \'目前大致可以\\n\' +\n' +
        '          \'1.\\n\' +\n' +
        '          \'2.\\n\' +\n' +
        '          \'.....'
    }else {
      this.sele='小助手'
      this.touxiang='app.media.ai'
      this.content='你是一个全能的ai小助手，用户询问的任何问题，你都要回答用户，并且回答的内容（包括符号）不能超过200个字符'
    }
  }
  aboutToAppear() {
    const params = router.getParams() as Record<string, string|number|string>;
    if (params?.id !== undefined) {
      const idValue = params.id
      // 新增：接收传入的id参数并赋值给Userid
      this.Userid = idValue.toString();
    }
    // 新增：接收传入的sel参数并赋值给select
    if (params?.sel !== undefined) {
      this.select = Number(params.sel);
    }
    // 删除原有无效的类型检查代码
  }
  // 点击按钮触发API调用
  handleClick(sel:number) {
    if(sel==0) {
      this.callOpenAI0();
    }else if(sel==1) {
      this.callOpenAI1();
    }else {
      this.otherOpenAI()
    }
  }

  // 调用火山引擎/OpenAI风格API
  async callOpenAI0() {
    const apiKey = '69d08232-3b93-40a6-ba73-ff36d620ca54'; // 密钥
    const url = 'https://ark.cn-beijing.volces.com/api/v3/chat/completions';

    // 新增类型声明
    interface Header {
      'Content-Type': string;
      'Authorization': string;
    }

    interface Message {
      role: string;
      content: string;
    }

    interface Body {
      model: string;
      messages: Message[];
      stream: boolean;
    }

    // 修改请求头构建部分
    const headers: Header = {
      'Content-Type': 'application/json',
      'Authorization': `Bearer ${apiKey}`
    };

    // 修改请求体构建部分
    const body: Body = {
      model: 'ep-20250428204211-kmlqs',
      messages: [
        { role: 'system', content: this.content },
        { role: 'user', content: this.message }
      ],
      stream: false
    };

    try {
      // 发送请求
      const response = await this.httpRequest.request(
        url,
        {
          method: http.RequestMethod.POST,
          header: headers,
          extraData: JSON.stringify(body)
        }
      );

      // 新增响应类型
      interface Message {
        content: string;
      }

      interface Choice {
        message?: Message;
      }

      interface ResponseData {
        choices: Array<Choice>;
      }

      // 修改响应处理部分
      if (response.responseCode === 200) {
        const result = JSON.parse(response.result.toString()) as ResponseData;
        // 将新响应追加到数组末尾
        this.responseList = [...this.responseList, result.choices[0]?.message?.content || '无内容'];
      } else {
        this.responseList = [...this.responseList, `请求失败，状态码：${response.responseCode}`];
      }
    } catch (err) {
      console.error('API调用错误:', JSON.stringify(err));

    }
  }
  async callOpenAI1() {
    const apiKey = '69d08232-3b93-40a6-ba73-ff36d620ca54'; // 密钥
    const url = 'https://ark.cn-beijing.volces.com/api/v3/chat/completions';

    // 新增类型声明
    interface Header {
      'Content-Type': string;
      'Authorization': string;
    }

    interface Message {
      role: string;
      content: string;
    }

    interface Body {
      model: string;
      messages: Message[];
      stream: boolean;
    }

    // 修改请求头构建部分
    const headers: Header = {
      'Content-Type': 'application/json',
      'Authorization': `Bearer ${apiKey}`
    };

    // 修改请求体构建部分
    const body: Body = {
      model: 'ep-20250428204211-kmlqs',
      messages: [
        { role: 'system', content: this.content },
        { role: 'user', content: this.message }
      ],
      stream: false
    };

    try {
      // 发送请求
      const response = await this.httpRequest.request(
        url,
        {
          method: http.RequestMethod.POST,
          header: headers,
          extraData: JSON.stringify(body)
        }
      );

      // 新增响应类型
      interface Message {
        content: string;
      }

      interface Choice {
        message?: Message;
      }

      interface ResponseData {
        choices: Array<Choice>;
      }

      // 修改响应处理部分
      if (response.responseCode === 200) {
        const result = JSON.parse(response.result.toString()) as ResponseData;
        // 将新响应追加到数组末尾
        this.responseList = [...this.responseList, result.choices[0]?.message?.content || '无内容'];
      } else {
        this.responseList = [...this.responseList, `请求失败，状态码：${response.responseCode}`];
      }
    } catch (err) {
      console.error('API调用错误:', JSON.stringify(err));

    }
  }
  async otherOpenAI() {
    const apiKey = '69d08232-3b93-40a6-ba73-ff36d620ca54'; // 密钥
    const url = 'https://ark.cn-beijing.volces.com/api/v3/chat/completions';

    // 新增类型声明
    interface Header {
      'Content-Type': string;
      'Authorization': string;
    }

    interface Message {
      role: string;
      content: string;
    }

    interface Body {
      model: string;
      messages: Message[];
      stream: boolean;
    }

    // 修改请求头构建部分
    const headers: Header = {
      'Content-Type': 'application/json',
      'Authorization': `Bearer ${apiKey}`
    };

    // 修改请求体构建部分
    const body: Body = {
      model: 'ep-20250428204211-kmlqs',
      messages: [
        { role: 'system', content: this.content },
        { role: 'user', content: this.message }
      ],
      stream: false
    };

    try {
      // 发送请求
      const response = await this.httpRequest.request(
        url,
        {
          method: http.RequestMethod.POST,
          header: headers,
          extraData: JSON.stringify(body)
        }
      );

      // 新增响应类型
      interface Message {
        content: string;
      }

      interface Choice {
        message?: Message;
      }

      interface ResponseData {
        choices: Array<Choice>;
      }

      // 修改响应处理部分
      if (response.responseCode === 200) {
        const result = JSON.parse(response.result.toString()) as ResponseData;
        // 将新响应追加到数组末尾
        this.responseList = [...this.responseList, result.choices[0]?.message?.content || '无内容'];
      } else {
        this.responseList = [...this.responseList, `请求失败，状态码：${response.responseCode}`];
      }
    } catch (err) {
      console.error('API调用错误:', JSON.stringify(err));

    }
  }
  build() {
    Column() {
      Column() {
        Row(){
          Image($r('app.media.turn'))
            .width(30)
            .height(30)
            .margin({left:7})
            .onClick(() => {
              router.back()
            })
               Text(this.sele)
                 .margin({left:135})
                .fontSize(25)
        }.justifyContent(FlexAlign.Start).width('100%')
        Row(){
          Text(this.beizhu)
        }.justifyContent(FlexAlign.Center).width('100%')
        .margin(10)
        .width('100%')
        .align(Alignment.Start)
        List({ space: 20 }) {
          ForEach(
            this.arr,
            (item: number) => {
              ListItem() {
                Column(){
                  Row(){
                    Text(`${this.messageList[item]}`)
                      .width('80%')
                      .margin({left:30})
                      .fontSize(20)
                      .textAlign(TextAlign.Center)
                      .borderRadius(10)
                      .backgroundColor('#d82593cf')
                    Image($r('app.media.user'))
                      .width(33)
                      .height(33)
                      .margin({left:5})
                  }
                  .width('100%')
                  Row(){
                    Image($r(this.touxiang))
                      .width(33)
                      .height(33)
                      .borderRadius(15)
                      .margin({right:5})

                    if(this.responseList[item]==undefined) {
                      Image($r("app.media.access"))
                        .width(33)
                        .height(33)
                    }
                    else {
                      Text(`${this.responseList[item]}`)
                        .width('80%')
                        .margin({ right: 6 })
                        .fontSize(20)
                        .textAlign(TextAlign.Center)
                        .borderRadius(10)
                        .backgroundColor('#74cbc1c1')
                      Image(this.isColoucang[item] ? $r('app.media.YesShoucang') : $r('app.media.NotShoucang'))
                        .onClick(() => {
                          let panduan:boolean = !this.isColoucang[item]
                          this.isColoucang[item] = panduan // 更新对应索引的状态
                          this.shou(this.responseList[item], panduan, item)
                        })
                        .width(30)
                        .height(30)
                    }
                  }
                  .width('100%')
                }
                .width('100%')
              }
            },
            (item: number) => item.toString()
          )
        }
        .width('100%')
        .scrollBar(BarState.Off)
      }
      .height('92%')
      Column() {
        Row() {
          TextInput({ text: $$this.message })
            .width('80%')

          Button('发送')
            .margin({ left: 4 })
            .onClick(() => {
              if (this.message != '') {
                this.messageList = [...this.messageList, this.message]
                this.handleClick(this.select)
                this.arr = [...this.arr, this.numMessage++]
                // 新增收藏状态初始化
                this.isColoucang = [...this.isColoucang, false]
                this.message=''
              } else {
                promptAction.showToast({
                  message: '内容不能为空白,请输入内容',
                  duration: 2000
                });
              }
            })
        }
        .padding('10')
        .width('100%')
      }
    }
    .width('100%')
    .height('100%')
  }

  async shou(Str:string, panduan:boolean, index: number){
    if(panduan) {
      try {
        let randomId = Math.floor(Math.random() * 10000) + 1; // 新增：生成唯一随机ID
        this.randomIds[index] = randomId // 存储当前项的随机ID
        let test = new beiwanglu();
        test.setUserid(randomId) // 使用新生成的随机ID
        test.setUid(this.Userid)
        test.setMessage(Str);
        let num = await databasehelter.TabbarUpset(test);
        Prompt.showToast({ message: `添加成功+${num}` });
        this.isColoucang[index] = true
      } catch (error) {
        this.isColoucang[index] = false
      }
    } else {
      try {
        let test = new beiwanglu();
        test.setUserid(this.randomIds[index]) // 使用存储的随机ID进行删除
        let num = await databasehelter.TabbarDel(test);
        Prompt.showToast({ message: `删除成功-${num}` });
        this.isColoucang[index] = false
      } catch (error) {
        this.isColoucang[index] = true
      }
    }
  }
}
