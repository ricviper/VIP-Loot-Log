print("[VLL013] loaded\n");
if (!("VIPLootOverlay013" in getroottable())) {
 local handler=class extends IDarkOverlayHandler {
  player=0; last=-1; previous=null; total=null; notices=null; failed=false; wealthAt=-100000; wealthId=0; wealth=null; wealthPrevious=null; lastLoot=null;
  function RecordLoot(p,now,delta,pt){
   local labels=pt?["Ouro","Joia","Mercadoria"]:["Gold","Gem","Goods"];
   lastLoot=[];
   foreach(i,label in labels){
    if(delta[i]<=0)continue;
    local msg="+ "+label+" (+"+delta[i]+")";
    lastLoot.append(msg); notices.append([msg,now,true]);print("[VLL013] category loot "+msg+"\n");
   }
  }
  function DrawHUD(){
   if(failed)return;
   try {
    local p=Object.Named("Player"); if(!p)return;
    local now=Engine.SimTime();
    if(p!=player||now<last){player=p;previous=null;total=null;notices=[];last=-1;wealthAt=-100000;wealthId=0;wealth=null;wealthPrevious=null; lastLoot=null;}
    if(last<0||now-last>=150){
     local current={}; local lootNow=[0,0,0]; local lootId=0;
     foreach(l in Link.GetAll(LinkTools.LinkKindNamed("Contains"),p,0)){
      local id=sLink(l).dest; if(!Object.Exists(id))continue;
      local kind=null;
      try{kind=Container.IsHeld(p,id);}catch(e){try{kind=LinkTools.LinkGetData(l,"");}catch(e2){}}
      if(kind==null)continue;
      if(kind!=eDarkContainType.kContainTypeInventory)continue;
      local inv=null;
      try{if(Property.Possessed(id,"InvType"))inv=Property.Get(id,"InvType","");}catch(e){}
      if(inv!=eInventoryType.kInvTypeItem && inv!=eInventoryType.kInvTypeWeapon)continue;
      if(Property.Possessed(id,"Loot")){
       try{
        local a=Property.Get(id,"Loot","Gold"),b=Property.Get(id,"Loot","Gems"),c=Property.Get(id,"Loot","Art");
        if(typeof a=="integer"&&typeof b=="integer"&&typeof c=="integer"&&(a+b+c)>0){lootNow[0]+=a;lootNow[1]+=b;lootNow[2]+=c;lootId=id;continue;}
       }catch(e){}
      }
      local arch=Object.GetName(Object.Archetype(id)),name="";
      try{local n=Data.GetObjString(id,"objnames");if(typeof n=="string"&&n.len()>0)name=n;}catch(e){}
      if(name==""&&arch!=null){try{name=Data.GetString("objnames","Name_"+arch,"");}catch(e){}}
      if(name==null||name=="")continue;
      local count=1;try{local n=Property.Get(id,"StackCount","");if(typeof n=="integer"&&n>0)count=n;}catch(e){}
      // Inventory identity must not depend on mutable display names (holy water countdown).
      current[id]<-[count,name,Object.Archetype(id)];
     }
     local gold=Quest.Get("TOTAL_LOOT");
     if(previous!=null){
      // Compare counts by object identity, not by display text. Account for replaced stacks of the same archetype.
      local removed={};local added={};
      foreach(id,row in previous){
       local remain=id in current?current[id][0]:0;
       local loss=row[0]-remain;
       if(loss>0){local key=row[2];if(key in removed)removed[key]+=loss;else removed[key]<-loss;}
      }
      foreach(id,row in current){
       local old=id in previous?previous[id][0]:0;
       local gain=row[0]-old;
       if(gain<=0)continue;
       local key=row[2];
       if(key in removed){local skip=gain<removed[key]?gain:removed[key];gain-=skip;removed[key]-=skip;}
       if(gain<=0)continue;
       local name=row[1];
       if(name in added)added[name]+=gain;else added[name]<-gain;
      }
      foreach(name,count in added){local msg="+ "+name;if(count>1)msg+=" x"+count;notices.append([msg,now,false]);print("[VLL013] pickup "+msg+"\n");}
      if(wealthPrevious!=null && (lootNow[0]+lootNow[1]+lootNow[2])>(wealthPrevious[0]+wealthPrevious[1]+wealthPrevious[2])){wealthAt=now;local pt=false;try{local n=Data.GetObjString(lootId,"objnames");pt=typeof n=="string"&&n.find("Ouro")!=null;}catch(e){} RecordLoot(p,now,[lootNow[0]-wealthPrevious[0],lootNow[1]-wealthPrevious[1],lootNow[2]-wealthPrevious[2]],pt);print("[VLL013] wealth gold="+lootNow[0]+" gems="+lootNow[1]+" art="+lootNow[2]+" id="+lootId+"\n");}
     }else{print("[VLL013] baseline player="+p+" loot="+gold+"\n");}
     previous=current;total=gold;last=now;wealthPrevious=lootNow;wealth=lootNow;wealthId=lootId;
    }
    if(notices==null)return;
    while(notices.len()>0&&now-notices[0][1]>=5000)notices.remove(0);
    while(notices.len()>5)notices.remove(0);
    local w=int_ref(),h=int_ref();Engine.GetCanvasSize(w,h);
    local y=48;
    foreach(n in notices){local width=int_ref(),height=int_ref();DarkOverlay.GetStringSize(n[0],width,height);local x=w.tointeger()-width.tointeger()-32;DarkOverlay.SetTextColor(0,0,0);DarkOverlay.DrawString(n[0],x+1,y+1);if(n[2])DarkOverlay.SetTextColor(230,205,157);else DarkOverlay.SetTextColor(255,255,255);DarkOverlay.DrawString(n[0],x,y);y+=height.tointeger()+5;}
    if(wealth!=null&&wealthId!=0&&now-wealthAt<8000){
     local selected=0;try{selected=DarkUI.InvItem();}catch(e){}
     if(selected==wealthId){wealthAt=-100000;print("[VLL013] native loot selected; hidden\n");}
     else{
      local tw=int_ref(),th=int_ref();DarkOverlay.GetStringSize("Mg",tw,th);
      local wy=(h.tointeger()*0.57).tointeger();
      local lines=[];
      if(lastLoot!=null){foreach(msg in lastLoot)lines.append(msg);}
      lines.append("Total: "+(wealth[0]+wealth[1]+wealth[2]));
      foreach(msg in lines){local ww=int_ref(),hh=int_ref();DarkOverlay.GetStringSize(msg,ww,hh);local xx=w.tointeger()-ww.tointeger()-32;DarkOverlay.SetTextColor(0,0,0);DarkOverlay.DrawString(msg,xx+1,wy+1);DarkOverlay.SetTextColor(230,205,157);DarkOverlay.DrawString(msg,xx,wy);wy+=hh.tointeger()+5;}
     }
    }
   }catch(e){failed=true;print("[VLL013] error "+e+"\n");}
  }
 };
 getroottable().rawset("VIPLootOverlay013",handler());DarkOverlay.AddHandler(VIPLootOverlay013);print("[VLL013] overlay registered\n");
}