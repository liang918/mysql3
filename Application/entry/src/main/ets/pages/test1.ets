
import cloud from '@hw-agconnect/cloud';
import  schema from '../../resources/rawfile/schema.json'
import { Prompt, promptAction } from '@kit.ArkUI';
import {beiwanglu} from  '../models/beiwanglu'
import databasehelter from '../toal/databasehelter';
import {shoucang} from '../toal/shoucang'
import { fabu } from '../models/fabu';

@Entry
@Component
struct test1 {
  @State message: string = 'Hello World';
  @State isColoucang: boolean = false
  build() {
    Column(){
      Button('查询全部')
        .onClick(async (event:ClickEvent)=>{
          let data=await databasehelter.GSend()
          Prompt.showToast({message:JSON.stringify(data)})
        })

      Button('查询false')
        .onClick(async (event:ClickEvent)=>{
          try {
            let data=await databasehelter.sendBool(false)
            if (data && data.length > 0) {
              // 假设每次查询结果最多只有一个匹配项，直接访问第一个元素的 message 属性
              Prompt.showToast({ message: `数据：${data[0].msg} `});
            } else {
              // 如果没有查询到数据，显示相应的提示信息
              Prompt.showToast({ message: '未查询到数据' });
            }
          } catch (error) {
            Prompt.showToast({ message: `操作失败：${error.message}` });
          }
        })
      Button('查询ture')
        .onClick(async (event:ClickEvent)=>{
          try {
            let data=await databasehelter.sendBool(true)
            Prompt.showToast({message:JSON.stringify(data)})
          } catch (error) {
            Prompt.showToast({ message: `操作失败：${error.message}` });
          }
        })
      Button('删除数据')
        .onClick(async (event:ClickEvent)=>{
          try {
            let test = new fabu();
            test.setMsg('1')
            let num = await databasehelter.sendDel(test)
            Prompt.showToast({ message: `添加成功，影响记录数：${num}` });
          } catch (error) {
            Prompt.showToast({ message: `操作失败：${error.message}` });
          }
        })
      Button('查询userId ：2')
        .onClick(async (event:ClickEvent)=>{
          try {
          let data=await databasehelter.TabbarInfo(2)
          Prompt.showToast({message:JSON.stringify(data)})
          } catch (error) {
            Prompt.showToast({ message: `操作失败：${error.message}` });
          }
        })

      Button('查询uId ：1')
        .onClick(async (event:ClickEvent)=>{
          try {
            let data=await databasehelter.TabbarInfo1('1681984429280490432')
            Prompt.showToast({message:JSON.stringify(data)})
          } catch (error) {
            Prompt.showToast({ message: `操作失败：${error.message}` });
          }
        })


      Button('查询userId ：2')
        .onClick(async (event: ClickEvent) => {
          try {
            let data = await databasehelter.TabbarInfo(9717);
            if (data && data.length > 0) {
              // 假设每次查询结果最多只有一个匹配项，直接访问第一个元素的 message 属性
              Prompt.showToast({ message: `数据：${data[0].message} `});
            } else {
              // 如果没有查询到数据，显示相应的提示信息
              Prompt.showToast({ message: '未查询到数据' });
            }
          } catch (error) {
            Prompt.showToast({ message: `操作失败：${error.message}` });
          }
        });

      Button('新增数据')
        .onClick(async (event:ClickEvent)=>{
          try {
            let test = new beiwanglu();
            test.setUserid(4)
            test.setUid('1681984429280490432')
            test.setMessage('津津');
            let num = await databasehelter.TabbarUpset(test);
            Prompt.showToast({ message: `添加成功，影响记录数：${num}` });
          } catch (error) {
            Prompt.showToast({ message: `操作失败：${error.message}` });
          }
        })

      Button('删除数据')
        .onClick(async (event:ClickEvent)=>{
          try {
            let test = new beiwanglu();
            test.setUserid(9717)

            let num = await databasehelter.TabbarDel(test);
            Prompt.showToast({ message: `添加成功，影响记录数：${num}` });
          } catch (error) {
            Prompt.showToast({ message: `操作失败：${error.message}` });
          }
        })

      Button('查询皮肤')
        .onClick(async (event:ClickEvent)=>{
          try {
            let data=await databasehelter.Userpifu('1681984429280490432')
            Prompt.showToast({message:JSON.stringify(data)})
          } catch (error) {
            Prompt.showToast({ message: `操作失败：${error.message}` });
          }
        })
      // Button('查询')
      //   .onClick(async (event: ClickEvent) => {
      //     try {
      //       let data = await databasehelter.Tabbar()
      //       if (data && data.length > 0) {
      //         let messages = data.map(item => item.message).join('\n');
      //         Prompt.showToast({ message: messages });
      //       } else {
      //         Prompt.showToast({ message: '未查询到数据' });
      //       }
      //     } catch (error) {
      //       Prompt.showToast({ message: `操作失败：${error.message}` });
      //     }
      //   });
      Image(this.isColoucang ? $r('app.media.YesShoucang') : $r('app.media.NotShoucang'))
        .onClick(() => { // 添加点击事件
          let panduan:boolean=false
          this.isColoucang = !this.isColoucang // 切换状态
          panduan=this.isColoucang
          // this.shou('信息',panduan)


        })
        .width(50)  // 建议设置图片尺寸
        .height(50)

    }
  }
  // async shou(Str:string,panduan:boolean){
  // if(panduan) {
  //   // let str = new shoucang()
  //   // str.setshoucang(Str)
  //   try {
  //     let test = new beiwanglu();
  //     test.setUserid(3)
  //     test.setMessage(Str);
  //     let num = await databasehelter.TabbarUpset(test);
  //     Prompt.showToast({ message: `添加成功，影响记录数：${num}` });
  //   } catch (error) {
  //     Prompt.showToast({ message: `操作失败：${error.message}` });
  //   }
  //   // promptAction.showToast({
  //   //   message: str.getshoucang()+'传数据',
  //   //   duration: 2000
  //   // })
  // }
  // else {
  //   try {
  //     let test = new beiwanglu();
  //     test.setUserid(3)
  //     test.setMessage(Str);
  //     let num = await databasehelter.TabbarDel(test);
  //     Prompt.showToast({ message: `删除成功，影响记录数：${num}` });
  //   } catch (error) {
  //     Prompt.showToast({ message: `操作失败：${error.message}` });
  //   }
  //   // promptAction.showToast({
  //   //   message: '取消收藏',
  //   //   duration: 2000
  //   // })
  // }
  //
  // }

}