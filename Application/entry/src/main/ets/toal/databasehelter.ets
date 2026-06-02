import cloud from '@hw-agconnect/cloud';
import  schema from '../../resources/rawfile/schema.json'
import {beiwanglu} from  '../models/beiwanglu'
import {fabu} from  '../models/fabu'
import {user} from  '../models/user'
import {caogao} from  '../models/caogao'
import {shoucang} from  '../models/shoucang'
import {pifu} from  '../models/pifu'
import {Userpifu} from  '../models/Userpifu'
import { Database } from '@hw-agconnect/cloud';
const dbZone='sql'
class databasehelter{
  static database: Database=cloud.database({objectTypeInfo:schema,zoneName:dbZone})

  //获取所有信息
  static async Tabbar():Promise<beiwanglu[]>{
    return await databasehelter.database.collection(beiwanglu).query().get();
  }

  //2.根据setId查询详细信息
  static async TabbarInfo(SetId:number):Promise<beiwanglu[]>{
    return await databasehelter.database.collection(beiwanglu).query().equalTo('userid',SetId).get();
  }

  static async TabbarInfo1(SetId:string):Promise<beiwanglu[]>{
    return await databasehelter.database.collection(beiwanglu).query().equalTo('uid',SetId).get();
  }

  //3.新增或者更新信息
  static async TabbarUpset(Add:beiwanglu):Promise<number>{
    return await databasehelter.database.collection(beiwanglu).upsert(Add);
  }

  //4.删除
  static async TabbarDel(Del:beiwanglu):Promise<number>{
    return await databasehelter.database.collection(beiwanglu).delete(Del);
  }

  //用户
  //1.查询全部
  static async uid(SetId:string):Promise<user[]>{
    return await databasehelter.database.collection(user).query().equalTo('id',SetId).get();
  }
  //查询name
  static async userName(name:string):Promise<user[]>{
    return await databasehelter.database.collection(user).query().equalTo('name',name).get();
  }
  //查询头像
  static async usertouxiang(touxiang:string):Promise<user[]>{
    return await databasehelter.database.collection(user).query().equalTo('touxiang',touxiang).get();
  }
  //更改信息
  static async userUpset(Add:user):Promise<number>{
    return await databasehelter.database.collection(user).upsert(Add);
  }

  //草稿
  //根据id查询全部
  static async Gcaogao(uid:string):Promise<caogao[]>{
    return await databasehelter.database.collection(caogao).query().equalTo('uid',uid).get();
  }
  //更新草稿
  static async caogaoUpset(Add:caogao):Promise<number>{
    return await databasehelter.database.collection(caogao).upsert(Add);
  }
  //删除草稿
  static async caogaoDel(Del:caogao):Promise<number>{
    return await databasehelter.database.collection(caogao).delete(Del);
  }

  //收藏
  //根据id查询love
  static async Glove(uid:string):Promise<shoucang[]>{
    return await databasehelter.database.collection(shoucang).query().equalTo('uid',uid).get();
  }
  //添加love
  static async loveUpset(Add:shoucang):Promise<number>{
    return await databasehelter.database.collection(shoucang).upsert(Add);
  }
  //删除love
  static async loveDel(Del:shoucang):Promise<number>{
    return await databasehelter.database.collection(shoucang).delete(Del);
  }

  //社区
  //查询全部
  static async GSend():Promise<fabu[]>{
    return await databasehelter.database.collection(fabu).query().get();
  }
  //查询false,ture
  static async sendBool(bool:boolean):Promise<fabu[]>{
    return await databasehelter.database.collection(fabu).query().equalTo('send',bool).get();
  }
  //查询ture
  static async USend(bool:boolean,uid:string):Promise<fabu[]>{
    return await databasehelter.database.collection(fabu).query().equalTo('send',bool).and().equalTo('uid',uid).get();
  }
  //更新草稿
  static async sendUpset(Add:fabu):Promise<number>{
    return await databasehelter.database.collection(fabu).upsert(Add);
  }
  //删除
  static async sendDel(Del:fabu):Promise<number>{
    return await databasehelter.database.collection(fabu).delete(Del);
  }

//全部皮肤
  static async GPifu():Promise<pifu[]>{
    return await databasehelter.database.collection(pifu).query().get();
  }

  //用户皮肤
  static async setPF(Add:Userpifu):Promise<number>{
    return await databasehelter.database.collection(Userpifu).upsert(Add);
  }
  //用户使用皮肤
  static async Userpifu(uid:string):Promise<Userpifu[]>{
    return await databasehelter.database.collection(Userpifu).query().equalTo('uid',uid).get();
  }
}


export default databasehelter

