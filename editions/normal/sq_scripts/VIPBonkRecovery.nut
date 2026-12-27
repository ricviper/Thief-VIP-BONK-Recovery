print("[VBR062] native BONK gated recovery loaded (15s extended native KO proof and spatial sample lab)\n");
class VIPBonkRecovery extends SqRootScript
{
	function VIP062Log(phase)
	{
		local a="?";try{a=AI.GetAlertLevel(self);}catch(e){}
		local aw="?";try{local k=LinkTools.LinkKindNamed("AIAwareness"),p=Object.Named("Player");if(k&&p){aw="0";foreach(l in Link.GetAll(k,self,p))aw="1";}}catch(e){}
		print("[VBR062] "+phase+" id="+self+" KO="+Object.HasMetaProperty(self,"M-KnockedOut")+" hp="+GetProperty("HitPoints")+" mode="+GetProperty("AI_Mode")+" vision="+GetProperty("AI_Vision")+" hearing="+GetProperty("AI_Hearing")+" behavior="+GetProperty("AI","Behavior set")+" alert="+a+" awareness="+aw+"\n");
	}
	function VIP062Voice()
	{
		try{local x=Property.Get(self,"SpchVoice","");if(typeof x=="string")return x.tolower();}catch(e){}
		return "";
	}
	function VIP062VoiceSample(phase)
	{
		local v=VIP062Voice(),concept=phase=="escape"?"comhithigh":"comhitlow";
		local db={
			["drunk1:comhithigh"] = ["sg2hhi_1","sg2hhi_2","sg2hhi_3"],
			["drunk1:comhitlow"] = ["sg2hlo_1","sg2hlo_2","sg2hlo_3","sg2hlo_4"],
			["guard1:comhithigh"] = ["sg1hhi_1","sg1hhi_2","sg1hhi_3"],
			["guard1:comhitlow"] = ["sg1hlo_1","sg1hlo_2","sg1hlo_3"],
			["guard2:comhithigh"] = ["sg2hhi_1","sg2hhi_2","sg2hhi_3"],
			["guard2:comhitlow"] = ["sg2hlo_1","sg2hlo_2","sg2hlo_3","sg2hlo_4"],
			["guard3:comhithigh"] = ["sg3hhi_1","sg3hhi_2","sg3hhi_3"],
			["guard3:comhitlow"] = ["sg3hlo_1","sg3hlo_2","sg3hlo_3"],
			["hammer1:comhithigh"] = ["hm1hhi_1","hm1hhi_2","hm1hhi_3"],
			["hammer1:comhitlow"] = ["hm1hlo_1","hm1hlo_2","hm1hlo_3","hm1hlo_4"],
			["hammer2:comhithigh"] = ["hm2hhi_1","hm2hhi_2","hm2hhi_3"],
			["hammer2:comhitlow"] = ["hm2hlo_1","hm2hlo_2","hm2hlo_3","hm2hlo_4"],
			["hammer3:comhithigh"] = ["hm3hhi_1","hm3hhi_2","hm3hhi_3"],
			["hammer3:comhitlow"] = ["hm3hlo_1","hm3hlo_2","hm3hlo_3","hm3hlo_4"],
			["normal1:comhithigh"] = ["sv1hlo_1","sv1hlo_3"],
			["normal1:comhitlow"] = ["sv1hlo_1","sv1hlo_3"],
			["normal2:comhithigh"] = ["sv2hlo_1","sv2hlo_3"],
			["normal2:comhitlow"] = ["sv2hlo_1","sv2hlo_3"],
			["pris1:comhithigh"] = ["pr1hhi_1","pr1hhi_2"],
			["pris1:comhitlow"] = ["pr1hlo_1","pr1hlo_2"],
			["pris2:comhithigh"] = ["pr2hhi_1","pr2hhi_2"],
			["pris2:comhitlow"] = ["pr2hlo_1","pr2hlo_2"],
			["vactor1:comhithigh"] = ["op1hlo_1","op1hlo_2","op1hlo_3"],
			["vactor1:comhitlow"] = ["op1hlo_1","op1hlo_2","op1hlo_3"],
			["vactor2:comhithigh"] = ["op2hlo_1","op2hlo_2","op2hlo_3"],
			["vactor2:comhitlow"] = ["op2hlow1","op2hlow2"],
			["vape1:comhithigh"] = ["ab1hhi_1","ab1hhi_2","ab1hhi_3"],
			["vape1:comhitlow"] = ["ab1hlo_1","ab1hlo_2","ab1hlo_3"],
			["vape2:comhithigh"] = ["ab2hhi_1","ab2hhi_2","ab2hhi_3"],
			["vape2:comhitlow"] = ["ab2hlo_1","ab2hlo_2","ab2hlo_3"],
			["vappar:comhithigh"] = ["apphhi_1","apphhi_2"],
			["vappar:comhitlow"] = ["apphlo_1","apphlo_2"],
			["vass1:comhithigh"] = ["sg1hhi_1","sg1hhi_2","sg1hhi_3"],
			["vass1:comhitlow"] = ["sg1hlo_1","sg1hlo_2","sg1hlo_3","th1hlo_1","th1hlo_2","th1hlo_3"],
			["vass2:comhithigh"] = ["sg2hhi_1","sg2hhi_2","sg2hhi_3"],
			["vass2:comhitlow"] = ["sg2hlo_1","sg2hlo_2","sg2hlo_3","sg2hlo_4"],
			["vbug:comhithigh"] = ["bb1hhi_1","bb1hhi_2","bb1hhi_3"],
			["vbug:comhitlow"] = ["bb1hlo_1","bb1hlo_2","bb1hlo_3"],
			["vburr:comhithigh"] = ["bk1hhi_1","bk1hhi_2"],
			["vburr:comhitlow"] = ["bk1hlo_1","bk1hlo_2"],
			["vcray:comhithigh"] = ["cr1hlo_1","cr1hlo_2"],
			["vcray:comhitlow"] = ["cr1hlo_1","cr1hlo_2"],
			["vfire:comhithigh"] = ["efhithi1","efhithi2"],
			["vfire:comhitlow"] = ["efhitlo1"],
			["vfrog:comhithigh"] = ["fb1hhi_1","fb1hhi_2"],
			["vfrog:comhitlow"] = ["fb1hhi_1","fb1hhi_2"],
			["vhaunt:comhithigh"] = ["hh1to1_1"],
			["vhaunt:comhitlow"] = ["hh1to1_1"],
			["vhermit:comhithigh"] = ["hmthhi_1","hmthhi_2"],
			["vhermit:comhitlow"] = ["hmthlo_1","hmthlo_2","hmthlo_3","hmthlo_4"],
			["vmage1:comhithigh"] = ["mg1hhi_1","mg1hhi_2","mg1hhi_3","mg1hhi_4","mg1hhi_5"],
			["vmage1:comhitlow"] = ["mg1hlo_1","mg1hlo_2","mg1hlo_3","mg1hlow1"],
			["vmage2:comhithigh"] = ["mg2hhi_1","mg2hhi_2","mg2hhi_3","mg2m1609"],
			["vmage2:comhitlow"] = ["mg2hlo_1","mg2hlo_2","mg2hlo_3","mg2hlow1"],
			["vpatron1:comhithigh"] = ["op1hlo_1","op1hlo_2","op1hlo_3"],
			["vpatron1:comhitlow"] = ["op1hlo_1","op1hlo_2","op1hlo_3"],
			["vpatron2:comhithigh"] = ["op2hlo_1","op2hlo_2","op2hlo_3"],
			["vpatron2:comhitlow"] = ["op2hlow1","op2hlow2"],
			["vramirez:comhithigh"] = ["rmzhhi_1","rmzhhi_2","rmzhhi_3"],
			["vramirez:comhitlow"] = ["rmzhlo_1","rmzhlo_2","rmzhlo_3"],
			["vshrimp:comhithigh"] = ["ss1hhi_1","ss1hhi_2","ss1hhi_3"],
			["vshrimp:comhitlow"] = ["ss1hlo_2","ss1hlo_4"],
			["vspar:comhithigh"] = ["sg3hhi_1","sg3hhi_2","sg3hhi_3"],
			["vspar:comhitlow"] = ["sg3hlo_1","sg3hlo_2","sg3hlo_3"],
			["vspider:comhithigh"] = ["sp1hhi_1","sp1hhi_2"],
			["vspider:comhitlow"] = ["sp1hlo_1"],
			["vthief1:comhithigh"] = ["th1hhi_1","th1hhi_2","th1hhi_3"],
			["vthief1:comhitlow"] = ["th1hlo_1","th1hlo_2","th1hlo_3"],
			["vthief2:comhithigh"] = ["th2hhi_1","th2hhi_2","th2hhi_3"],
			["vthief2:comhitlow"] = ["th2hlo_1","th2hlo_2"],
			["vzomb:comhithigh"] = ["zm2att_7","zm2att_8","zm2att_9"],
			["vzomb:comhitlow"] = ["zm2att_6","zm2att_5"]
		};
		local groups={
			["guards"] = ["guard1","guard2","guard3"],
			["hammrs"] = ["hammer1","hammer2","hammer3"],
			["normals"] = ["normal1","normal2"],
			["prisoners"] = ["pris1","pris2"],
			["vapes"] = ["vape1","vape2"],
			["vmages"] = ["vmage1","vmage2"],
			["vthieves"] = ["vthief1","vthief2"]
		};
		local chosen=v;
		if(!((chosen+":"+concept) in db)&&(v in groups)){
			local variants=groups[v];
			chosen=variants[self%variants.len()];
		}
		local key=chosen+":"+concept;
		if(key in db){
			local list=db[key],sample=list[self%list.len()];
			print("[VBR062] SAMPLE SELECT id="+self+" voice="+v+" variant="+chosen+" concept="+concept+" sample="+sample+" exact="+(v==chosen)+"\n");
			return sample;
		}
		print("[VBR062] SAMPLE UNRESOLVED id="+self+" voice="+v+" concept="+concept+"\n");
		return "";
	}
	function VIP062PlaySample(phase)
	{
		try{
			if(GetProperty("HitPoints")<=0)return;
			local sample=VIP062VoiceSample(phase);
			if(sample=="")return;
			local held=VIP062Held(),p=Object.Named("Player"),target=held?p:self;
			local human=Object.Named("Human"),nonhuman=human&&!Object.InheritsFrom(self,human);
			local pos=Object.Position(target),dist=-1.0,ok=false,route="object";
			if(p)dist=(Object.Position(p)-pos).Length();
			SetData("VIP062DirectSampleAt",Engine.SimTime());
			if(!held&&(nonhuman||(phase=="warn"&&(VIP062Voice()=="vactor2"||VIP062Voice()=="vpatron2")))){
				route="location";
				ok=Sound.PlayAtLocation(self,sample,pos);
				if(!ok){route="object fallback";ok=Sound.PlayAtObject(self,sample,target);}
			}else ok=Sound.PlayAtObject(self,sample,target);
			print("[VBR062] DIRECT SAMPLE id="+self+" phase="+phase+" sample="+sample+" target="+target+" held="+held+" route="+route+" pos="+pos+" distance="+dist+" ret="+ok+"\n");
		}catch(e){print("[VBR062] DIRECT SAMPLE ERROR id="+self+" "+e+"\n");}
	}
	function VIP062Sound(schema,phase)
	{
		// No generic snore.
	}
	function VIP062Settled()
	{
		local p=Object.Named("Player"),held=2147483647,linked=false,physical=false;
		try{if(p)held=Container.IsHeld(p,self);}catch(e){return false;}
		try{linked=Link.AnyExist("Contains",0,self)||Link.AnyExist("DetailAttachement",self,0);}catch(e){}
		try{physical=Physics.HasPhysics(self);}catch(e){}
		local now=Engine.SimTime();
		if(held!=2147483647||linked||!physical||GetProperty("AI_Mode")!=5){
			if(IsDataSet("VIP062StableSince"))ClearData("VIP062StableSince");
			if(IsDataSet("VIP062LastPos"))ClearData("VIP062LastPos");
			if(!IsDataSet("VIP062WaitLogged")){SetData("VIP062WaitLogged",1);print("[VBR062] WAIT HELD/PHYS id="+self+" held="+held+" link="+linked+" physics="+physical+"\n");}
			return false;
		}
		if(IsDataSet("VIP062WaitLogged")){ClearData("VIP062WaitLogged");print("[VBR062] DROPPED id="+self+"\n");}
		local v=Object.Position(self);
		if(!IsDataSet("VIP062LastPos")){
			SetData("VIP062LastPos",v);SetData("VIP062StableSince",now);return false;
		}
		local old=GetData("VIP062LastPos");
		if((v-old).Length()>0.15){
			SetData("VIP062LastPos",v);SetData("VIP062StableSince",now);return false;
		}
		if(!IsDataSet("VIP062StableSince")){SetData("VIP062StableSince",now);return false;}
		local settle=1800;
		if(IsDataSet("VIP062UrgentWake")){
			try{
				local vel=vector(0);
				local r=Physics.GetVelocity(self,vel);
				if(r==0&&Physics.ValidPos(self)&&vel.Length()<0.15)settle=400;
			}catch(e){}
		}
		if(now-GetData("VIP062StableSince")<settle)return false;
		return true;
	}

	function VIP062Held()
	{
		local p=Object.Named("Player");
		if(!p)return false;
		return Container.IsHeld(p,self)!=2147483647;
	}
	function VIP062Warn()
	{
		if(!Object.HasMetaProperty(self,"M-KnockedOut")||!IsDataSet("VIP062Due"))return;
		VIP062PlaySample("warn");
	}
	function VIP062Escape()
	{
		if(!VIP062Held()){
			if(IsDataSet("VIP062RepeatDropDue"))ClearData("VIP062RepeatDropDue");
			if(IsDataSet("VIP062DropTried")&&!IsDataSet("VIP062DroppedAt")){
				SetData("VIP062DroppedAt",Engine.SimTime());
				print("[VBR062] DROP CONFIRMED id="+self+" t="+Engine.SimTime()+"\n");
			}
			return;
		}
		if(IsDataSet("VIP062DroppedAt"))ClearData("VIP062DroppedAt");
		if(IsDataSet("VIP062LastPos"))ClearData("VIP062LastPos");
		if(IsDataSet("VIP062StableSince"))ClearData("VIP062StableSince");
		if(IsDataSet("VIP062DropTried")){
			SetData("VIP062UrgentWake",true);
			if(IsDataSet("VIP062LastUrgentDrop")&&Engine.SimTime()-GetData("VIP062LastUrgentDrop")<200)return;
			SetData("VIP062LastUrgentDrop",Engine.SimTime());
			print("[VBR062] RECAPTURE IMMEDIATE DROP id="+self+"\n");
		}
		SetData("VIP062DropTried",1); SetData("VIP062WasCarried",1);
		local p=Object.Named("Player");
		try{
			VIP062PlaySample("escape");
		}catch(e){print("[VBR062] SHOUT ERROR "+e+"\n");}
		try{
			local r=Debug.Command("drop_item");
			print("[VBR062] NATIVE DROP id="+self+" ret="+r+" held="+VIP062Held()+"\n");
			if(!VIP062Held()){
				SetData("VIP062DroppedAt",Engine.SimTime());
				print("[VBR062] DROP CONFIRMED id="+self+" t="+Engine.SimTime()+"\n");
			}
		}catch(e){print("[VBR062] DROP ERROR "+e+"\n");}
	}

	function VIP062Phys(phase)
	{
		try{
			local line="[VBR062] PHYS "+phase+" id="+self+" pos="+Object.Position(self)+" facing="+Object.Facing(self);
			foreach(p in ["PhysType","PhysState","PhysDims","PhysControl","PhysAttr","NonPhysCreature","Creature","CretPose","CretScale"]){
				try{line+=" "+p+"="+Property.Possessed(self,p)+"/"+Property.PossessedSimple(self,p);}catch(e){}
			}
			foreach(f in ["Radius 1","Radius 2","Offset 1","Offset 2","Size","Point vs Terrain","Point vs Not Special"]){
				try{line+=" "+f+"="+Property.Get(self,"PhysDims",f);}catch(e){}
			}
			try{line+=" nonphys="+Property.Get(self,"NonPhysCreature","")+" ptype="+Property.Get(self,"PhysType","Type")+" submodels="+Property.Get(self,"PhysType","# Submodels")+" ctrl="+Property.Get(self,"PhysControl","Controls Active")+" physpos="+Property.Get(self,"PhysState","Location");}catch(e){}
			try{line+=" creature="+Property.Get(self,"Creature");}catch(e){}
			try{line+=" active="+Physics.HasPhysics(self)+" valid="+Physics.ValidPos(self);}catch(e){}
			print(line+"\n");
		}catch(e){print("[VBR062] PHYS LOG ERROR "+e+"\n");}
	}
	function VIP062Capture()
	{
		foreach(f in ["Radius 1","Radius 2","Offset 1","Offset 2","Size","Point vs Terrain","Point vs Not Special"]){
			local k="VIP062Dim"+f;
			if(IsDataSet(k))ClearData(k);
			try{local v=Property.Get(self,"PhysDims",f);if(v!=null)SetData(k,v);}catch(e){}
		}
		foreach(k in ["VIP062NonPhys","VIP062NonPhysLocal"]){if(IsDataSet(k))ClearData(k);}
		try{
			SetData("VIP062NonPhysLocal",Property.PossessedSimple(self,"NonPhysCreature"));
			local v=Property.Get(self,"NonPhysCreature");if(v!=null)SetData("VIP062NonPhys",v);
		}catch(e){}
		foreach(f in ["Type","# Submodels","Special","Remove on Sleep"]){local k="VIP062Type"+f;if(IsDataSet(k))ClearData(k);try{local v=Property.Get(self,"PhysType",f);if(v!=null)SetData(k,v);}catch(e){}} VIP062Phys("INITIAL");
	}
	function VIP062RestorePhysics()
	{
		if(!IsDataSet("VIP062WasCarried"))return;
		VIP062Phys("PRE RESET");
		try{
			if(IsDataSet("VIP062NonPhysLocal")&&!GetData("VIP062NonPhysLocal")&&Property.PossessedSimple(self,"NonPhysCreature")){
				local r=Property.Remove(self,"NonPhysCreature");
				print("[VBR062] REMOVE NONPHYS id="+self+" ret="+r+"\n");
			}else if(IsDataSet("VIP062NonPhys")&&Property.Get(self,"NonPhysCreature")!=GetData("VIP062NonPhys")){
				local r=Property.Set(self,"NonPhysCreature","",GetData("VIP062NonPhys"));
				print("[VBR062] RESTORE NONPHYS id="+self+" ret="+r+"\n");
			}
		}catch(e){print("[VBR062] NONPHYS ERROR "+e+"\n");}
		foreach(f in ["Radius 1","Radius 2","Offset 1","Offset 2","Size","Point vs Terrain","Point vs Not Special"]){
			try{
				local k="VIP062Dim"+f;
				if(!IsDataSet(k))continue;
				local old=GetData(k),cur=Property.Get(self,"PhysDims",f);
				if(old.tostring()==cur.tostring())continue;
				local r=Property.Set(self,"PhysDims",f,old);
				print("[VBR062] RESTORE DIM id="+self+" field="+f+" from="+cur+" to="+old+" ret="+r+"\n");
			}catch(e){print("[VBR062] DIM ERROR "+f+" "+e+"\n");}
		}
		try{Physics.Activate(self);}catch(e){}
		VIP062Phys("POST RESET");
	}
	function OnContained()
	{
		if(!Object.HasMetaProperty(self,"M-KnockedOut")||!IsDataSet("VIP062Due"))return;
		try{
			if(VIP062Held()||message().event==3)SetData("VIP062WasCarried",1);
			if(message().event==2&&VIP062Held()&&IsDataSet("VIP062DropTried")&&Engine.SimTime()>=GetData("VIP062Due")){
				SetData("VIP062UrgentWake",true);
				print("[VBR062] RECAPTURE WAKE REQUEST id="+self+"\n");
				SetOneShotTimer("VIP062Recapture",0.01);
			}
			print("[VBR062] CONTAINED id="+self+" event="+message().event+" container="+message().container+" held="+VIP062Held()+"\n");
			VIP062Phys("CONTAINED");
		}catch(e){print("[VBR062] CONTAIN ERROR "+e+"\n");}
	}

	function VIP062RebindCreature()
	{
		if(!IsDataSet("VIP062WasCarried")||Object.HasMetaProperty(self,"M-KnockedOut")||VIP062Held())return;
		try{
			local t=Property.Get(self,"Creature","Type");
			print("[VBR062] REBIND START id="+self+" creatureType="+t+" physics="+Physics.HasPhysics(self)+"\n");
			// Force the creature property listener through a real nonphysical -> physical transition.
			local r=Property.Set(self,"NonPhysCreature","",true);
			print("[VBR062] NONPHYS ON id="+self+" ret="+r+" value="+Property.Get(self,"NonPhysCreature","")+" physics="+Physics.HasPhysics(self)+"\n");
			r=Property.Set(self,"NonPhysCreature","",false);
			print("[VBR062] NONPHYS OFF id="+self+" ret="+r+" value="+Property.Get(self,"NonPhysCreature","")+" physics="+Physics.HasPhysics(self)+"\n");
			if(t!=null){
				r=Property.Set(self,"Creature","Type",t);
				print("[VBR062] CREATURE REFRESH id="+self+" type="+t+" ret="+r+" physics="+Physics.HasPhysics(self)+"\n");
			}
			if(!Physics.HasPhysics(self)){
				try{
					Property.Add(self,"PhysType");
					foreach(f in ["Type","# Submodels","Special","Remove on Sleep"]){
						local k="VIP062Type"+f;
						if(IsDataSet(k))Property.Set(self,"PhysType",f,GetData(k));
					}
					Property.Add(self,"PhysDims");
					foreach(f in ["Radius 1","Radius 2","Offset 1","Offset 2","Size","Point vs Terrain","Point vs Not Special"]){
						local k="VIP062Dim"+f;
						if(IsDataSet(k))Property.Set(self,"PhysDims",f,GetData(k));
					}
					print("[VBR062] PHYS FALLBACK id="+self+" physics="+Physics.HasPhysics(self)+"\n");
				}catch(e){print("[VBR062] PHYS FALLBACK ERROR "+e+"\n");}
			}
			Physics.Activate(self);
			VIP062Phys("CREATURE REBOUND");
		}catch(e){print("[VBR062] REBIND ERROR "+e+"\n");}
	}

	function VIP062LocalSearchAlert()
	{
		try{
			local cap="AI_AlertCap",meta=Object.Named("M-AlertCapZero");
			if(IsDataSet("VIP062OwnedMin"))return;
			if(!Property.Possessed(self,cap)){
				// With no effective property, the native call creates a local value.
				AI.SetMinimumAlert(self,2);
				if(Property.PossessedSimple(self,cap)&&Property.Get(self,cap,"Min level")==2){
					SetData("VIP062OwnedMin",0);
					print("[VBR062] CAP LOCAL CREATE id="+self+" min=2 max="+Property.Get(self,cap,"Max level")+"\n");
				}
				return;
			}
			local min=Property.Get(self,cap,"Min level"),max=Property.Get(self,cap,"Max level"),relax=Property.Get(self,cap,"Min relax after peak");
			if(min!=0||(max!=0&&max!=3)){print("[VBR062] CAP SKIP id="+self+" min="+min+" max="+max+"\n");return;}
			if(max==0&&(!meta||!Object.HasMetaProperty(self,meta))){print("[VBR062] CAP SKIP id="+self+" unknown zero cap\n");return;}
			local donor=0;
			if(meta&&Object.HasMetaProperty(self,meta)&&Property.Possessed(meta,cap)&&Property.Get(meta,cap,"Min level")==min&&Property.Get(meta,cap,"Max level")==max&&Property.Get(meta,cap,"Min relax after peak")==relax)donor=meta;
			if(!donor){
				local arch=Object.Archetype(self);
				if(Property.Possessed(arch,cap)&&Property.Get(arch,cap,"Min level")==min&&Property.Get(arch,cap,"Max level")==max&&Property.Get(arch,cap,"Min relax after peak")==relax)donor=arch;
			}
			if(!Property.PossessedSimple(self,cap)){
				if(!donor){print("[VBR062] CAP SKIP id="+self+" no exact donor\n");return;}
				Property.CopyFrom(self,cap,donor);
			}
			if(!Property.PossessedSimple(self,cap)){print("[VBR062] CAP SKIP id="+self+" not local\n");return;}
			if(max==0){
				Property.Set(self,cap,"Max level",3);
				if(Property.Get(self,cap,"Max level")!=3)return;
				SetData("VIP062OwnedMax",0);
			}
			SetData("VIP062OwnedMin",min);
			Property.Set(self,cap,"Min level",2);
			local shared=donor?Property.Get(donor,cap,"Min level")+"/"+Property.Get(donor,cap,"Max level"):"none";
			print("[VBR062] CAP LOCAL SEARCH id="+self+" local="+Property.Get(self,cap,"Min level")+"/"+Property.Get(self,cap,"Max level")+" donor="+donor+" shared="+shared+"\n");
		}catch(e){print("[VBR062] CAP SEARCH ERROR id="+self+" "+e+"\n");}
	}
	function VIP062Displaced()
	{
		try{return IsDataSet("VIP062WasCarried")&&IsDataSet("VIP062BonkPos")&&(Object.Position(self)-GetData("VIP062BonkPos")).Length()>12.0;}catch(e){return false;}
	}
	function VIP062ReleaseSearchAlert()
	{
		try{
			local cap="AI_AlertCap";
			if(!IsDataSet("VIP062OwnedMin")&&!IsDataSet("VIP062OwnedMax"))return;
			if(Property.PossessedSimple(self,cap)){
				if(IsDataSet("VIP062OwnedMin")&&Property.Get(self,cap,"Min level")==2)Property.Set(self,cap,"Min level",GetData("VIP062OwnedMin"));
				// Restore a temporarily opened neutral cap only when no combat/high alert occurred.
				if(IsDataSet("VIP062OwnedMax")&&Property.Get(self,cap,"Max level")==3&&Property.Get(self,cap,"Min level")==0&&AI.GetAlertLevel(self)<3&&GetProperty("AI_Mode")!=4){
					if(VIP062Displaced())print("[VBR062] CAP KEEP REACTIVE id="+self+" displaced=true local=0/3 shared="+Property.Get(Object.Named("M-AlertCapZero"),cap,"Max level")+"\n");
					else Property.Set(self,cap,"Max level",GetData("VIP062OwnedMax"));
				}
				print("[VBR062] CAP LOCAL RELEASE id="+self+" local="+Property.Get(self,cap,"Min level")+"/"+Property.Get(self,cap,"Max level")+"\n");
			}
			foreach(k in ["VIP062OwnedMin","VIP062OwnedMax"]){if(IsDataSet(k))ClearData(k);}
		}catch(e){print("[VBR062] CAP RELEASE ERROR id="+self+" "+e+"\n");}
	}
	function VIP062ReturnRoutine()
	{
		local a=AI.GetAlertLevel(self),mode=GetProperty("AI_Mode"),aware=false,p=Object.Named("Player");
		try{if(p)aware=Link.AnyExist("AIAwareness",self,p);}catch(e){aware=true;}
		VIP062ReleaseSearchAlert();
		if(mode!=4&&!aware){
			try{AI.ClearGoals(self);AI.ClearAlertness(self);print("[VBR062] ROUTINE RESET id="+self+" previousAlert="+a+"\n");}catch(e){print("[VBR062] ROUTINE RESET ERROR "+e+"\n");}
		}else print("[VBR062] ROUTINE NATIVE DECAY id="+self+" alert="+a+" mode="+mode+" awareness="+aware+"\n");
		VIP062ClearSearch();
		if(VIP062Displaced()&&mode==3&&a<3){
			SetData("VIP062PaceAnchor",Object.Position(self));
			SetData("VIP062PaceDue",Engine.SimTime()+60000);
			SetData("VIP062PaceStep",0);
			print("[VBR062] PACE START id="+self+" anchor="+Object.Position(self)+"\n");
			SetOneShotTimer("VIP062Pace",1.5);
		}
		SetData("VIP062WatchUntil",Engine.SimTime()+65000);
		SetOneShotTimer("VIP062RoutineWatch",5.0);
	}

	function VIP062AlignCarried()
	{
		try{if(Property.Get(self,"Creature","Type")!=0)return;}catch(e){return;}
		if(!IsDataSet("VIP062WasCarried")||!IsDataSet("VIP062StandBaseZ"))return;
		try{
			local v=Object.Position(self),f=Object.Facing(self),rise=v.z-GetData("VIP062StandBaseZ");
			print("[VBR062] RISE id="+self+" actual="+rise+" valid="+Physics.ValidPos(self)+"\n");
			if(rise>=1.9)return;
			// Ground control showed a native rise of 2.54-2.65 world units.
			local dz=2.6-rise;
			if(dz<=0.0||dz>3.5)return;
			local target=vector(v.x,v.y,v.z+dz);
			local original=v;
			local result=Object.Teleport(self,target,vector(0,0,f.z));
			local valid=Physics.ValidPos(self);
			print("[VBR062] HEIGHT ALIGN id="+self+" delta="+dz+" ret="+result+" valid="+valid+" pos="+Object.Position(self)+"\n");
			if(!valid){
				Object.Teleport(self,original,f);
				print("[VBR062] HEIGHT ALIGN ROLLBACK id="+self+"\n");
			}else{
				try{Physics.SetVelocity(self,vector(0));Physics.Activate(self);}catch(e){}
			}
		}catch(e){print("[VBR062] HEIGHT ALIGN ERROR "+e+"\n");}
	}

	function VIP062NormalizeGround()
	{
		if(!IsDataSet("VIP062WasCarried"))return;
		VIP062Phys("BEFORE GROUND NORMALIZE");
		try{
			if(Property.PossessedSimple(self,"NonPhysCreature")&&IsDataSet("VIP062NonPhysLocal")&&!GetData("VIP062NonPhysLocal")){
				local r=Property.Remove(self,"NonPhysCreature");
				print("[VBR062] EARLY REMOVE NONPHYS id="+self+" ret="+r+"\n");
			}
			// Match an ordinary ground KO: retain corpse radii, restore the missing second offset.
			local k="VIP062DimOffset 2";
			if(IsDataSet(k)){
				local cur=Property.Get(self,"PhysDims","Offset 2");
				if(typeof cur=="instance"&&cur.Length()<0.05){
					local r=Property.Set(self,"PhysDims","Offset 2",GetData(k));
					print("[VBR062] EARLY OFFSET id="+self+" ret="+r+"\n");
				}
			}
			Physics.Activate(self);
		}catch(e){print("[VBR062] EARLY NORMALIZE ERROR "+e+"\n");}
		VIP062Phys("AFTER GROUND NORMALIZE");
	}
	function OnObjActResult()
	{
		try{
			if(message().actdata!="VBR062_NAV")return;
			print("[VBR062] NAV RESULT id="+self+" action="+message().action+" result="+message().result+" target="+message().target+" pos="+Object.Position(self)+"\n");
		}catch(e){print("[VBR062] NAV RESULT ERROR "+e+"\n");}
	}
	function VIP062ClearSearch()
	{
		foreach(k in ["VIP062NavPos","VIP062NavStuck","VIP062NavDir","VIP062PaceDue","VIP062PaceStep","VIP062PaceAnchor"]){if(IsDataSet(k))ClearData(k);}
		if(IsDataSet("VIP062Marker")){
			local m=GetData("VIP062Marker");
			if(Object.Exists(m))Object.Destroy(m);
			ClearData("VIP062Marker");
		}
	}
	function VIP062PaceStep()
	{
		try{
			if(!IsDataSet("VIP062PaceDue"))return;
			local active=GetProperty("HitPoints")>0&&!Object.HasMetaProperty(self,"M-KnockedOut")&&!IsDataSet("VIP062Due")&&GetProperty("AI_Mode")==3&&AI.GetAlertLevel(self)<3&&Engine.SimTime()<GetData("VIP062PaceDue");
			local pl=Object.Named("Player"),aw=pl?Link.GetOne("AIAwareness",self,pl):0,flags=aw?LinkTools.LinkGetData(aw,"Flags"):0;
			if(typeof flags=="integer"&&(flags&1)!=0)active=false;
			if(!active){print("[VBR062] PACE YIELD id="+self+" alert="+AI.GetAlertLevel(self)+" flags="+flags+"\n");VIP062ClearSearch();return;}
			local step=IsDataSet("VIP062PaceStep")?GetData("VIP062PaceStep"):0;
			local v=Object.Position(self),anchor=GetData("VIP062PaceAnchor"),f=Object.Facing(self),dest=null,hit=vector(0),marker=Object.Named("Marker");
			local dirs=[vector(3.0,0,0),vector(-3.0,0,0),vector(0,3.0,0),vector(0,-3.0,0),vector(1.5,0,0),vector(-1.5,0,0),vector(0,1.5,0),vector(0,-1.5,0)];
			// Alternate short targets around the new location, never return to the old patrol.
			for(local i=0;i<dirs.len();i++){
				local x=anchor+dirs[(step+i)%dirs.len()];
				if((x-v).Length()<0.7)continue;
				local clear=false;
				try{clear=Engine.PortalRaycast(v+vector(0,0,0.5),x+vector(0,0,0.5),hit);}catch(e){}
				if(clear){dest=x;break;}
			}
			local fallback=dest==null;
			if(fallback)dest=anchor+dirs[step%dirs.len()];
			SetData("VIP062PaceStep",step+1);
			if(IsDataSet("VIP062Marker")){local old=GetData("VIP062Marker");if(Object.Exists(old))Object.Destroy(old);ClearData("VIP062Marker");}
			if(marker){
				local m=Object.BeginCreate(marker);
				if(m){
					Object.Teleport(m,dest,f);Object.EndCreate(m);
					local valid=Object.IsPositionValid(m);
					if(valid){
						SetData("VIP062Marker",m);
						local r=AI.MakeGotoObjLoc(self,m,1,1,"VBR062_NAV");
						print("[VBR062] PACE MOVE id="+self+" step="+step+" fallback="+fallback+" dest="+dest+" ret="+r+" from="+v+"\n");
					}else{Object.Destroy(m);print("[VBR062] PACE REJECT id="+self+" dest="+dest+"\n");}
				}
			}
			// The pathfinder may reject a request; no NPC teleport or velocity forcing.
			SetOneShotTimer("VIP062PacePause",3.0);
		}catch(e){print("[VBR062] PACE ERROR id="+self+" "+e+"\n");VIP062ClearSearch();}
	}
	function VIP062PacePause()
	{
		if(!IsDataSet("VIP062PaceDue"))return;
		// Remove only our marker, never clear native combat/awareness goals.
		if(IsDataSet("VIP062Marker")){local m=GetData("VIP062Marker");if(Object.Exists(m))Object.Destroy(m);ClearData("VIP062Marker");}
		print("[VBR062] PACE PAUSE id="+self+" pos="+Object.Position(self)+" alert="+AI.GetAlertLevel(self)+"\n");
		SetOneShotTimer("VIP062Pace",1.5);
	}
	function VIP062SearchStep()
	{
		if(AI.GetAlertLevel(self)>=3)return;
		if(!IsDataSet("VIP062CalmDue")||Object.HasMetaProperty(self,"M-KnockedOut"))return;
		local left=GetData("VIP062CalmDue")-Engine.SimTime();
		if(left<2500)return;
		try{
			local a=Object.Named("Marker");
			if(!a)return;
			local v=Object.Position(self),f=Object.Facing(self),dest=null;
			local dirs=[vector(5.0,0,0),vector(0,4.0,0),vector(0,-4.0,0),vector(-4.0,0,0)];
			local stuck=0,rot=0;
			if(IsDataSet("VIP062WasCarried")&&IsDataSet("VIP062NavPos")){
				local delta=(v-GetData("VIP062NavPos")).Length();
				stuck=delta<0.25?(IsDataSet("VIP062NavStuck")?GetData("VIP062NavStuck")+1:1):0;
				rot=stuck>0?(IsDataSet("VIP062NavDir")?(GetData("VIP062NavDir")+1)%4:1):0;
				print("[VBR062] NAV CHECK id="+self+" moved="+delta+" stalled="+stuck+" nextDir="+rot+" valid="+Physics.ValidPos(self)+" pos="+v+"\n");
			}
			SetData("VIP062NavPos",v);SetData("VIP062NavStuck",stuck);SetData("VIP062NavDir",rot);
			// A nearby pre-KO position is a candidate only; no teleport or climbing.
			if(stuck>=2&&IsDataSet("VIP062BonkPos")){
				local home=GetData("VIP062BonkPos"),d=home-v,hit=vector(0);
				if(d.Length()>=1.0&&d.Length()<=8.0&&d.z>=-0.5&&d.z<=0.5&&Engine.PortalRaycast(v,home,hit)){
					dest=home;
					print("[VBR062] NAV LOCAL ANCHOR id="+self+" dest="+dest+"\n");
				}
			}
			for(local i=0;i<4&&dest==null;i++){
				local o=dirs[(i+rot)%4];
				local x=Object.ObjectToWorld(self,o),hit=vector(0);
				try{if(Engine.PortalRaycast(v,x,hit)){dest=x;break;}}catch(e){}
			}
			if(dest==null&&!IsDataSet("VIP062WasCarried")&&IsDataSet("VIP062BonkPos"))dest=GetData("VIP062BonkPos");
			if(dest==null){print("[VBR062] NAV NO LOCAL ROUTE id="+self+" pos="+v+"\n");if(IsDataSet("VIP062WasCarried"))SetOneShotTimer("VIP062Investigate",5.0);return;}
			if(!IsDataSet("VIP062Marker")){
				local m=Object.BeginCreate(a);
				if(!m)return;
				Object.Teleport(m,dest,f);
				Object.EndCreate(m);
				SetData("VIP062Marker",m);
			}else Object.Teleport(GetData("VIP062Marker"),dest,f);
			local r=AI.MakeGotoObjLoc(self,GetData("VIP062Marker"),1,2,"VBR062_NAV");
			print("[VBR062] INVESTIGATE MOVE id="+self+" dest="+dest+" ret="+r+"\n");
		}catch(e){print("[VBR062] INVESTIGATE ERROR "+e+"\n");}
		SetOneShotTimer("VIP062Investigate",5.0);
	}

	function VIP062SleepMeta()
	{
		foreach(n in ["M-Sleeping Servant","M-SleepingGuard"]){
			try{
				local m=Object.Named(n);
				if(m!=0&&Object.HasMetaProperty(self,m))return n;
			}catch(e){}
		}
		return "";
	}
	function VIP062SleepSample()
	{
		local m=VIP062SleepMeta();
		if(m!=""){
			if(!IsDataSet("VIP062SleepSeen"))print("[VBR062] SLEEP TRACK START id="+self+" meta="+m+"\n");
			SetData("VIP062SleepSeen",m);
			SetData("VIP062SleepSeenAt",Engine.SimTime());
			SetData("VIP062SleepPos",Object.Position(self));
			SetOneShotTimer("VIP062SleepPoll",0.1);
		}else if(IsDataSet("VIP062SleepSeen")){
			print("[VBR062] SLEEP TRACK LOST id="+self+" age="+(Engine.SimTime()-GetData("VIP062SleepSeenAt"))+" mode="+GetProperty("AI_Mode")+"\n");
		}
	}
	function VIP062HasAI()
	{
		try{
			if(self<=0||!Property.Possessed(self,"AI")||!Property.Possessed(self,"HitPoints"))return false;
			local b=GetProperty("AI","Behavior set");
			return typeof b=="string"&&b!=""&&b!="null";
		}catch(e){return false;}
	}
	function OnBeginScript()
	{
		if(!VIP062HasAI())return;
		try{print("[VBR062] CREATURE ATTACHED id="+self+" arch="+Object.GetName(Object.Archetype(self))+" type="+Property.Get(self,"Creature","Type")+" behavior="+GetProperty("AI","Behavior set")+"\n");}catch(e){}
		try{Hook.SubscribeHierarchy(self,self,false);}catch(e){}
		try{
			local gas=Object.Named("KOGas"),donor=Object.Named("GetsKOGassed");
			if(gas&&donor&&Object.InheritsFrom(self,donor)){
				local r=ActReact.SubscribeToStimulus(self,gas);
				print("[VBR062] GAS SUBSCRIBE id="+self+" ret="+r+"\n");
			}
		}catch(e){print("[VBR062] GAS SUBSCRIBE ERROR id="+self+" "+e+"\n");}
		try{
			local stim=Object.Named("Knockout");
			if(stim)print("[VBR062] BONK SUBSCRIBE id="+self+" ret="+ActReact.SubscribeToStimulus(self,stim)+"\n");
		}catch(e){print("[VBR062] BONK SUBSCRIBE ERROR id="+self+" "+e+"\n");}
		VIP062SleepSample();
	}
	function VIP062RecoverySeconds(impact,roll)
 {
  if(impact>=3&&impact<=6)return 30+((roll*60)/240.0).tointeger();
  return 180+((roll*240)/240.0).tointeger();
 }
 function VIP062ImpactType()
 {
  if(!IsDataSet("VIP062ImpactClass")||!IsDataSet("VIP062ImpactAt"))return 0;
  local age=Engine.SimTime()-GetData("VIP062ImpactAt");
  return age>=0&&age<=15000?GetData("VIP062ImpactClass"):0;
 }
 function VIP062ClearImpact()
 {
  foreach(k in ["VIP062ImpactClass","VIP062ImpactAt"]){if(IsDataSet(k))ClearData(k);}
 }
 function VIP062PermanentImpact(code)
 {
  SetData("VIP062PermanentKO",code==7?"native sandbag unclassified":"gravity");
  VIP062CancelRecovery(code==7?"preserve unclassified native sandbag KO":"confirmed gravity KO");
  print("[VBR062] PERMANENT IMPACT KO id="+self+" class="+code+" hp="+GetProperty("HitPoints")+"\n");
 }
 function OnVIPImpactKnockoutConfirmed()
 {
  try{
   local code=message().data3,src=message().data,now=Engine.SimTime(),age=now-message().data2;
   if(message().from!=self||!VIP062HasAI()||GetProperty("HitPoints")<=0||!Object.HasMetaProperty(self,"M-KnockedOut")||age<0||age>500||src<=0||code<1||code>7||IsDataSet("VIP062PermanentKO"))return;
   local bag=(code==2||code==5||code==7),arch=Object.Named(bag?"Sandbag":((code==1||code==3)?"Crate":(code==4?"Hammers":"rock")));
   if(!arch)return;
   if(Object.Exists(src)){if(!Object.InheritsFrom(src,arch))return;}else if(!bag)return;
   // Impact authenticates the bag during its native stimulus/collision even if it breaks.
   local old=VIP062ImpactType();
   if(old==1||old==2)return;
   if(code==7&&old>=3&&old<=6)return;
   SetData("VIP062ImpactClass",code);SetData("VIP062ImpactAt",now);
   print("[VBR062] IMPACT SOURCE id="+self+" class="+code+" source="+src+" KO="+Object.HasMetaProperty(self,"M-KnockedOut")+"\n");
   if(!Object.HasMetaProperty(self,"M-KnockedOut")||!IsDataSet("VIP062Due"))return;
   local recent=IsDataSet("VIP062KOConfirmedAt")?now-GetData("VIP062KOConfirmedAt"):-1;
   if(recent<0||recent>1000)return;
   if(code==1||code==2||code==7){VIP062PermanentImpact(code);return;}
   if(code>=3&&code<=6&&IsDataSet("VIP062RecoveryRoll")&&IsDataSet("VIP062RecoveryStarted")&&IsDataSet("VIP062RecoveryClass")&&GetData("VIP062RecoveryClass")==0){
    local roll=GetData("VIP062RecoveryRoll"),delay=VIP062RecoverySeconds(code,roll),shortDue=GetData("VIP062RecoveryStarted")+delay*1000;
    SetData("VIP062RecoveryClass",code);
    SetData("VIP062Due",shortDue);
    local seconds=(shortDue-now)/1000.0;
    SetOneShotTimer("VIP062Wake",seconds>0.05?seconds:0.05);
    SetOneShotTimer("VIP062Snore",seconds>8.05?seconds-8.0:0.05);
    SetOneShotTimer("VIP062Warn",seconds>5.05?seconds-5.0:0.05);
    print("[VBR062] RECOVERY RETIMED id="+self+" seconds="+delay+" remaining="+seconds+" class="+code+" roll="+roll+"\n");
   }
   VIP062ClearImpact();
  }catch(e){print("[VBR062] IMPACT SOURCE ERROR id="+self+" "+e+"\n");}
 }
 
	function OnKnockoutStimulus()
	{
		if(!VIP062HasAI())return;
		try{
			local hp=GetProperty("HitPoints"),ko=Object.HasMetaProperty(self,"M-KnockedOut"),mode=GetProperty("AI_Mode");
			print("[VBR062] BONK STIM id="+self+" intensity="+message().intensity+" KO="+ko+" mode="+mode+" hp="+hp+"\n");
			if(hp<=0||mode==5||IsDataSet("VIP062Due")||IsDataSet("VIP062PermanentKO"))return;
			// Native stimulus order differs across gamesys: T1Fixed after meta, FMs before meta.
			if(IsDataSet("VIP062BonkAt")||IsDataSet("VIP062BonkPending"))return;
			SetData("VIP062BonkPending",Engine.SimTime());
			VIP062BonkVerify();
			SetData("VIP062VoiceProbeAt",Engine.SimTime());
			VIP062VoiceProbe("stim");
			SetOneShotTimer("VIP062VoiceProbe50",0.05);
			SetOneShotTimer("VIP062VoiceProbe250",0.25);
			SetOneShotTimer("VIP062VoiceProbe1000",1.0);
		}catch(e){print("[VBR062] BONK DETECTOR ERROR id="+self+" "+e+"\n");}
	}
	function VIP062VoiceProbe(phase)
	{
		try{
			local v="?",idx="?",a=Object.Archetype(self),name="?",voiceArch=0,voiceIdx="?";
			try{v=Property.Get(self,"SpchVoice","");}catch(e){}
			try{if(Property.Possessed(self,"VoiceIdx"))idx=Property.Get(self,"VoiceIdx","");}catch(e){}
			try{name=Object.GetName(a);}catch(e){}
			try{if(typeof v=="string"&&v!=""){voiceArch=Object.Named(v);if(voiceArch&&Property.Possessed(voiceArch,"VoiceIdx"))voiceIdx=Property.Get(voiceArch,"VoiceIdx","");}}catch(e){}
			print("[VBR062] NATIVE VOICE PROBE id="+self+" phase="+phase+" arch="+name+" voice="+v+" npcVoiceIdx="+idx+" voiceObj="+voiceArch+" voiceIdx="+voiceIdx+"\n");
			if(phase=="stim"){
				try{
					foreach(k,val in getroottable()){
						if(typeof k=="string"&&(k.tolower().find("speech")!=null||k.tolower().find("voice")!=null||k.tolower().find("schema")!=null))print("[VBR062] ROOT SPEECH MEMBER "+k+" type="+(typeof val)+"\n");
					}
				}catch(e){print("[VBR062] ROOT INSPECT ERROR "+e+"\n");}
				foreach(service in ["AI","Sound"]){
					try{local x=getroottable()[service];foreach(k,val in x)print("[VBR062] SERVICE MEMBER "+service+"."+k+" type="+(typeof val)+"\n");}catch(e){print("[VBR062] SERVICE INSPECT "+service+" "+e+"\n");}
				}
			}
			local kind=LinkTools.LinkKindNamed("VoiceLink"),count=0;
			if(kind){
				foreach(l in Link.GetAll(kind,self,0)){
					if(phase=="stim"){
						foreach(field in ["","Voice","Voice Index","Index"]){
							try{local data=LinkTools.LinkGetData(l,field);print("[VBR062] VOICE LINK DATA id="+self+" field="+field+" type="+(typeof data)+" value="+data+"\n");}catch(e){print("[VBR062] VOICE LINK DATA UNAVAILABLE field="+field+" "+e+"\n");}
						}
					}
					local d=sLink();if(d.LinkGet(l)){count++;print("[VBR062] VOICE LINK OUT id="+self+" link="+l+" dest="+d.dest+" name="+Object.GetName(d.dest)+"\n");}
				}
				foreach(l in Link.GetAll(kind,0,self)){
					local d=sLink();if(d.LinkGet(l)){count++;print("[VBR062] VOICE LINK IN id="+self+" link="+l+" src="+d.source+" name="+Object.GetName(d.source)+"\n");}
				}
			}
			print("[VBR062] VOICE LINK COUNT id="+self+" phase="+phase+" count="+count+"\n");
		}catch(e){print("[VBR062] VOICE PROBE ERROR id="+self+" "+e+"\n");}
	}
	function OnSchemaDone()
	{
		try{if(IsDataSet("VIP062VoiceProbeAt")&&Engine.SimTime()-GetData("VIP062VoiceProbeAt")<=6000)print("[VBR062] NATIVE SCHEMA CALLBACK id="+self+" target="+message().targetObject+" name="+message().name+"\n");}catch(e){}
	}
	function OnSoundDone()
	{
		try{if(IsDataSet("VIP062DirectSampleAt")&&Engine.SimTime()-GetData("VIP062DirectSampleAt")<=6000)print("[VBR062] DIRECT SOUND CALLBACK id="+self+" target="+message().targetObject+" name="+message().name+"\n");}catch(e){print("[VBR062] SOUND CALLBACK ERROR id="+self+" "+e+"\n");}
	}
	function VIP062BonkVerify()
	{
		if(!IsDataSet("VIP062BonkPending"))return;
		local t=GetData("VIP062BonkPending"),age=Engine.SimTime()-t;
		if(!Object.Exists(self)||GetProperty("HitPoints")<=0||IsDataSet("VIP062PermanentKO")||IsDataSet("VIP062Due")||age<0||age>500){
			ClearData("VIP062BonkPending");
			print("[VBR062] BONK REJECTED id="+self+" age="+age+"\n");
			return;
		}
		if(Object.HasMetaProperty(self,"M-KnockedOut")){
			ClearData("VIP062BonkPending");
			SetData("VIP062BonkAt",t);
			SetOneShotTimer("VIP062BonkContinuity",0.1);
			print("[VBR062] BONK AUTHORIZED id="+self+" t="+t+" metaDelay="+age+"\n");
			return;
		}
		SetOneShotTimer("VIP062BonkVerify",0.05);
	}
	function OnTraitNotify()
	{
		try{
			if(message().obj!=self)return;
			foreach(n in ["M-Sleeping Servant","M-SleepingGuard"]){
				local m=Object.Named(n);
				if(m==0||message().donor!=m)continue;
				SetData("VIP062SleepSeen",n);
				SetData("VIP062SleepSeenAt",Engine.SimTime());
				print("[VBR062] SLEEP TRAIT id="+self+" meta="+n+" type="+message().type+" mode="+GetProperty("AI_Mode")+"\n");
				if(message().type.tointeger()==0)VIP062SleepSample();
				break;
			}
		}catch(e){}
	}
	function OnKOGasStimulus()
	{
		try{
			local hp=GetProperty("HitPoints"),ko=Object.HasMetaProperty(self,"M-KnockedOut"),mode=GetProperty("AI_Mode"),now=Engine.SimTime();
			local age=IsDataSet("VIP062KOConfirmedAt")?now-GetData("VIP062KOConfirmedAt"):-1;
			print("[VBR062] GAS STIM id="+self+" intensity="+message().intensity+" hp="+hp+" KO="+ko+" mode="+mode+" due="+IsDataSet("VIP062Due")+" koAge="+age+"\n");
			if(hp<=0)return;
			local donor=Object.Named("GetsKOGassed");
			if(!donor||!Object.InheritsFrom(self,donor)){print("[VBR062] GAS UNMATCHED id="+self+"\n");return;}
			// A gas stimulus alone never knocks anyone out. Only classify a fresh native KO.
			if(ko&&mode==5&&IsDataSet("VIP062Due")&&age>=0&&age<=250){
				SetData("VIP062PermanentKO","gas");VIP062CancelRecovery("native gas KO");
				print("[VBR062] PERMANENT GAS KO id="+self+" hp="+hp+" order=after\n");
				return;
			}
			if(IsDataSet("VIP062Due"))return;
			if(!ko&&mode!=5&&!IsDataSet("VIP062Candidate")){
				SetData("VIP062GasSeen",now);
				SetOneShotTimer("VIP062GasVerify",0.05);
			}else if(ko&&mode!=5&&IsDataSet("VIP062GasSeen")){
				VIP062GasVerify();
			}
		}catch(e){print("[VBR062] GAS DETECTOR ERROR id="+self+" "+e+"\n");}
	}
	function VIP062GasVerify()
	{
		if(!IsDataSet("VIP062GasSeen"))return;
		local age=Engine.SimTime()-GetData("VIP062GasSeen");
		if(GetProperty("HitPoints")<=0||age<0||age>250){
			ClearData("VIP062GasSeen");return;
		}
		if(Object.HasMetaProperty(self,"M-KnockedOut")){
			SetData("VIP062GasNativeAt",GetData("VIP062GasSeen"));SetData("VIP062PermanentKO","gas");
			ClearData("VIP062GasSeen");
			print("[VBR062] GAS NATIVE META CONFIRMED id="+self+" age="+age+" mode="+GetProperty("AI_Mode")+"\n");
			return;
		}
		SetOneShotTimer("VIP062GasVerify",0.05);
	}
	function OnAIModeChange()
	{
		try{
			if(IsDataSet("VIP062PermanentKO")){
				if(message().mode.tointeger()==5){
					print("[VBR062] PERMANENT KO PRESERVED id="+self+" reason="+GetData("VIP062PermanentKO")+" KO="+Object.HasMetaProperty(self,"M-KnockedOut")+"\n");
					VIP062CancelRecovery("persistent permanent KO");
					if(IsDataSet("VIP062GasSeen"))ClearData("VIP062GasSeen");
					if(IsDataSet("VIP062GasNativeAt"))ClearData("VIP062GasNativeAt");
					return;
				}
				// Do not clear on transient load-mode changes. Check actual native KO removal later.
				SetOneShotTimer("VIP062PermanentCheck",0.5);
				return;
			}
			if(message().mode.tointeger()!=5||message().previous_mode.tointeger()==5)return;
			if(IsDataSet("VIP062Due")||IsDataSet("VIP062Candidate"))return;
			if(GetProperty("HitPoints")<=0)return;
			if(IsDataSet("VIP062BonkPending"))VIP062BonkVerify();
			local bonkAge=IsDataSet("VIP062BonkAt")?Engine.SimTime()-GetData("VIP062BonkAt"):-1;
			if(bonkAge<0||bonkAge>15000){
				if(IsDataSet("VIP062BonkAt"))ClearData("VIP062BonkAt");
				print("[VBR062] NATIVE KO UNCHANGED id="+self+" reason=no fresh BONK age="+bonkAge+"\n");
				return;
			}
			local sleepMeta=VIP062SleepMeta();
			local sleepAge=-1;
			if(IsDataSet("VIP062SleepSeenAt"))sleepAge=Engine.SimTime()-GetData("VIP062SleepSeenAt");
			local sleepDist=-1.0,alert=AI.GetAlertLevel(self);
			if(IsDataSet("VIP062SleepPos"))sleepDist=(Object.Position(self)-GetData("VIP062SleepPos")).Length();
			// Native KO notification may arrive several seconds after the sleep donor disappears.
			if(sleepMeta==""&&sleepAge>=0&&sleepAge<=6000&&sleepDist>=0&&sleepDist<=4.5&&alert==0&&IsDataSet("VIP062SleepSeen"))sleepMeta=GetData("VIP062SleepSeen");
			print("[VBR062] SLEEP EVIDENCE id="+self+" age="+sleepAge+" distance="+sleepDist+" alert="+alert+" selected="+sleepMeta+"\n");
			print("[VBR062] SLEEP CACHE id="+self+" age="+sleepAge+" selected="+sleepMeta+"\n");
			if(IsDataSet("VIP062CandidateSleep"))ClearData("VIP062CandidateSleep");
			if(sleepMeta!="")SetData("VIP062CandidateSleep",sleepMeta);
			print("[VBR062] KO SLEEP CHECK id="+self+" previousMode="+message().previous_mode+" sleepMeta="+sleepMeta+"\n");
			SetData("VIP062Candidate",Engine.SimTime());
			print("[VBR062] MODE 5 candidate id="+self+" KO="+Object.HasMetaProperty(self,"M-KnockedOut")+" hp="+GetProperty("HitPoints")+"\n");
			VIP062ConfirmMeta();
		}catch(e){print("[VBR062] DETECTOR ERROR id="+self+" "+e+"\n");}
	}
	function VIP062ConfirmMeta()
	{
		if(!IsDataSet("VIP062Candidate"))return;if(IsDataSet("VIP062PermanentKO")){VIP062CancelRecovery("persistent permanent KO");return;}
		if(GetProperty("HitPoints")<=0){ClearData("VIP062Candidate");return;}
		if(Object.HasMetaProperty(self,"M-KnockedOut")&&GetProperty("AI_Mode")==5){
			ClearData("VIP062Candidate");
			local gasAge=IsDataSet("VIP062GasSeen")?Engine.SimTime()-GetData("VIP062GasSeen"):-1;
			local gasNativeAge=IsDataSet("VIP062GasNativeAt")?Engine.SimTime()-GetData("VIP062GasNativeAt"):-1;
			if(IsDataSet("VIP062GasNativeAt"))ClearData("VIP062GasNativeAt");
			print("[VBR062] GAS KO EVIDENCE id="+self+" rawAge="+gasAge+" nativeAge="+gasNativeAge+"\n");
			if(IsDataSet("VIP062GasSeen"))ClearData("VIP062GasSeen");
			SetData("VIP062KOConfirmedAt",Engine.SimTime());
			if((gasAge>=0&&gasAge<=250)||(gasNativeAge>=0&&gasNativeAge<=15000)){
				SetData("VIP062PermanentKO","gas");VIP062CancelRecovery("native gas KO");
				print("[VBR062] PERMANENT GAS KO id="+self+" hp="+GetProperty("HitPoints")+" order=before age="+gasAge+" nativeAge="+gasNativeAge+"\n");
				return;
			}
			local sleepMeta=IsDataSet("VIP062CandidateSleep")?GetData("VIP062CandidateSleep"):VIP062SleepMeta();
			if(IsDataSet("VIP062CandidateSleep"))ClearData("VIP062CandidateSleep");
			if(sleepMeta!=""){
				SetData("VIP062PermanentKO","sleep");VIP062CancelRecovery("sleeping NPC native KO");
				print("[VBR062] PERMANENT SLEEP KO id="+self+" meta="+sleepMeta+" hp="+GetProperty("HitPoints")+"\n");
				return;
			}
			local bonkAge=IsDataSet("VIP062BonkAt")?Engine.SimTime()-GetData("VIP062BonkAt"):-1;
			if(IsDataSet("VIP062BonkAt"))ClearData("VIP062BonkAt");
			if(bonkAge<0||bonkAge>15000){print("[VBR062] NATIVE KO UNCHANGED id="+self+" reason=BONK proof expired\n");return;}
			local impact=VIP062ImpactType();
   if(impact!=0){local gap=(Engine.SimTime()-GetData("VIP062ImpactAt"))-bonkAge;if(gap< -1000||gap>1000){VIP062ClearImpact();impact=0;}}
   if(impact==1||impact==2||impact==7){VIP062PermanentImpact(impact);return;}
   print("[VBR062] BONK RECOVERY CONFIRMED id="+self+" age="+bonkAge+" impact="+impact+"\n");
			VIP062StartRecovery();
			return;
		}
		if(Engine.SimTime()-GetData("VIP062Candidate")<750){
			SetOneShotTimer("VIP062MetaCheck",0.05);
		}else{
			ClearData("VIP062Candidate");
			if(IsDataSet("VIP062CandidateSleep"))ClearData("VIP062CandidateSleep");
			print("[VBR062] META KO REJECTED id="+self+"\n");
		}
	}

	
	function VIP062ClearPanic()
	{
		if(IsDataSet("VIP062FireMarker")){
			try{local o=GetData("VIP062FireMarker");if(Object.Exists(o))Object.Destroy(o);}catch(e){}
			ClearData("VIP062FireMarker");
		}
		foreach(k in ["VIP062PanicPos","VIP062PanicStep","VIP062FireOrigin","VIP062FireSource"]){if(IsDataSet(k))ClearData(k);}
	}
	function VIP062FirePanic()
	{
		if(GetProperty("HitPoints")<=0||Object.HasMetaProperty(self,"M-KnockedOut")||VIP062Held())return;
		try{
			local v=Object.Position(self),step=IsDataSet("VIP062PanicStep")?GetData("VIP062PanicStep"):0;
			local moved=IsDataSet("VIP062PanicPos")?(v-GetData("VIP062PanicPos")).Length():0.0;
			SetData("VIP062PanicPos",v);
			local away=vector(0),dest=null;
			if(IsDataSet("VIP062FireOrigin")){
				local d=v-GetData("VIP062FireOrigin");
				away=vector(d.x,d.y,0);
			}
			if(away.Length()>0.25){
				away=away*(1.0/away.Length());
				foreach(d in [away,vector(-away.y,away.x,0),vector(away.y,-away.x,0)]){
					foreach(len in [12.0,8.0,4.0]){
						local x=v+d*len,hit=vector(0);
						if(Engine.PortalRaycast(v,x,hit)){dest=x;break;}
					}
					if(dest!=null)break;
				}
			}
			if(dest==null|| (step>0&&moved<0.25)){
				dest=null;
				local dirs=[vector(1,0,0),vector(0,1,0),vector(0,-1,0),vector(-1,0,0)];
				for(local i=0;i<4;i++){
					local d=dirs[(i+step)%4];
					foreach(len in [12.0,8.0,4.0]){
						local x=Object.ObjectToWorld(self,d*len),hit=vector(0);
						if(Engine.PortalRaycast(v,x,hit)){dest=x;break;}
					}
					if(dest!=null)break;
				}
			}
			SetData("VIP062PanicStep",step+1);
			if(dest==null){print("[VBR062] FIRE PANIC NO ROUTE id="+self+" moved="+moved+"\n");return;}
			local o=0;
			if(IsDataSet("VIP062FireMarker"))o=GetData("VIP062FireMarker");
			if(!o||!Object.Exists(o)){o=Object.Create("Marker");if(!o)return;SetData("VIP062FireMarker",o);}
			Object.Teleport(o,dest,vector(0));
			local r=AI.MakeGotoObjLoc(self,o,2,2);
			print("[VBR062] FIRE PANIC RUN id="+self+" hp="+GetProperty("HitPoints")+" dest="+dest+" moved="+moved+" ret="+r+"\n");
		}catch(e){print("[VBR062] FIRE PANIC ERROR id="+self+" "+e+"\n");}
	}

	function VIP062CancelRecovery(reason)
	{
		if(IsDataSet("VIP062Due")||IsDataSet("VIP062Candidate"))
			print("[VBR062] RECOVERY CANCEL id="+self+" reason="+reason+" hp="+GetProperty("HitPoints")+" KO="+Object.HasMetaProperty(self,"M-KnockedOut")+"\n");
		foreach(k in ["VIP062BonkPending","VIP062BonkAt","VIP062Due","VIP062Candidate","VIP062CandidateSleep","VIP062CalmDue","VIP062WatchUntil","VIP062LastHurt","VIP062LastFire","VIP062FireWake","VIP062LastHP","VIP062LastAir","VIP062Hazard"]){
			if(IsDataSet(k))ClearData(k);
		}
		VIP062ClearImpact(); foreach(k in ["VIP062RecoveryRoll","VIP062RecoveryClass","VIP062RecoveryStarted"]){if(IsDataSet(k))ClearData(k);} VIP062ClearSearch(); VIP062ClearPanic();
	}
	function OnSlain()
	{
		print("[VBR062] NATIVE SLAIN id="+self+" hp="+GetProperty("HitPoints")+" due="+IsDataSet("VIP062Due")+"\n");
		if(IsDataSet("VIP062GasSeen"))ClearData("VIP062GasSeen");
		if(IsDataSet("VIP062GasNativeAt"))ClearData("VIP062GasNativeAt");VIP062CancelRecovery("native slain");
	}
	function OnDamage()
	{
		try{
			if(message().damage<=0)return;
			if(VIP062Displaced()&&!Object.HasMetaProperty(self,"M-KnockedOut")){
				print("[VBR062] DISPLACED DAMAGE id="+self+" amount="+message().damage+" culprit="+message().culprit+" alert="+AI.GetAlertLevel(self)+"\n");
				if(IsDataSet("VIP062PaceDue"))VIP062ClearSearch();
			}
			local fire=message().kind==Object.Named("FireStim");
			if(fire){
				SetData("VIP062LastFire",Engine.SimTime());
				try{
					local c=message().culprit;
					if(c>0&&c!=self&&c!=Object.Named("Player")&&Object.Exists(c)){
						local v=Object.Position(c);
						if((v-Object.Position(self)).Length()<30.0){SetData("VIP062FireOrigin",v);SetData("VIP062FireSource",c);}
					}
					if(!IsDataSet("VIP062FireOrigin"))SetData("VIP062FireOrigin",Object.Position(self));
					print("[VBR062] FIRE SOURCE id="+self+" culprit="+c+" origin="+GetData("VIP062FireOrigin")+"\n");
				}catch(e){}
				if(IsDataSet("VIP062Due")&&Object.HasMetaProperty(self,"M-KnockedOut")){
					SetData("VIP062LastHP",GetProperty("HitPoints"));
					print("[VBR062] KO FIRE DAMAGE id="+self+" hp="+GetProperty("HitPoints")+"\n");
				}else if(IsDataSet("VIP062FireWake")){
					print("[VBR062] AWAKE FIRE DAMAGE id="+self+" hp="+GetProperty("HitPoints")+"\n");
				}
				return;
			}
			if(!IsDataSet("VIP062Due")||!Object.HasMetaProperty(self,"M-KnockedOut"))return;
			SetData("VIP062LastHurt",Engine.SimTime());
			print("[VBR062] KO DAMAGE id="+self+" kind="+message().kind+" amount="+message().damage+" hp="+GetProperty("HitPoints")+"\n");
		}catch(e){print("[VBR062] DAMAGE OBSERVE ERROR "+e+"\n");}
	}
	function OnMediumTransition()
	{
		if(!IsDataSet("VIP062Due"))return;
		try{print("[VBR062] MEDIUM id="+self+" from="+message().nFromType+" to="+message().nToType+"\n");}catch(e){}
	}
	function VIP062HazardCheck()
	{
		local now=Engine.SimTime(),hp=GetProperty("HitPoints"),air=-1,maxAir=-1,reason="";
		if(hp<=0){VIP062CancelRecovery("HP depleted");return true;}
		if(IsDataSet("VIP062LastHP")&&hp<GetData("VIP062LastHP")){
			if(!IsDataSet("VIP062LastFire")||now-GetData("VIP062LastFire")>750)SetData("VIP062LastHurt",now);
			print("[VBR062] KO HP LOSS id="+self+" from="+GetData("VIP062LastHP")+" to="+hp+"\n");
		}
		SetData("VIP062LastHP",hp);
		try{
			if(Property.Possessed(self,"AirSupply")&&Property.Possessed(self,"BreathConfig")){
				air=Property.Get(self,"AirSupply","");
				maxAir=Property.Get(self,"BreathConfig","Max Air (ms)");
				if(maxAir>0&&air>=0&&air<maxAir)reason="air depleted or recovering";
			}
		}catch(e){}
		if(!IsDataSet("VIP062LastAir")||((GetData("VIP062LastAir")<maxAir)!=(air<maxAir))){
			print("[VBR062] AIR id="+self+" current="+air+" max="+maxAir+"\n");
		}
		SetData("VIP062LastAir",air);
		// Keep the validated water/other damage guard. Fire alone does not defer wake.
		local quiet=4000;
		try{local f=Property.Get(self,"BreathConfig","Drown Freq (ms)");if(f>0&&f+1000>quiet)quiet=f+1000;}catch(e){}
		if(IsDataSet("VIP062LastHurt")&&now-GetData("VIP062LastHurt")<quiet){
			if(reason=="")reason="recent ongoing damage";
		}
		if(reason!=""){
			if(!IsDataSet("VIP062Hazard")||GetData("VIP062Hazard")!=reason){
				SetData("VIP062Hazard",reason);
				print("[VBR062] WAKE BLOCKED id="+self+" reason="+reason+" hp="+hp+" air="+air+"/"+maxAir+"\n");
			}
			return true;
		}
		if(IsDataSet("VIP062Hazard")){
			ClearData("VIP062Hazard");
			print("[VBR062] HAZARD CLEARED id="+self+" hp="+hp+" air="+air+"/"+maxAir+"\n");
		}
		return false;
	}

	function VIP062StartRecovery()
	{
		local hp=GetProperty("HitPoints");
		if(typeof hp!="integer"||hp<=0||!Object.HasMetaProperty(self,"M-KnockedOut")||GetProperty("AI_Mode")!=5)return;
		// Preserve native senses; never call EnforceCalm for a nonlethal BONK.
		VIP062Log("KO META START"); VIP062ClearPanic();
		if(IsDataSet("VIP062Due")&&GetData("VIP062Due")>Engine.SimTime())return;
		if(IsDataSet("VIP062Behavior")){
			try{Property.Set(self,"AI","Behavior set",GetData("VIP062Behavior"));}catch(e){}
			ClearData("VIP062Behavior");
		}
		if(IsDataSet("VIP062CalmDue")){ClearData("VIP062CalmDue");try{VIP062ReleaseSearchAlert();}catch(e){}}
		foreach(k in ["VIP062DropTried","VIP062RepeatDropDue","VIP062UrgentWake","VIP062LastUrgentDrop","VIP062DroppedAt","VIP062StableSince","VIP062LastPos","VIP062WaitLogged"]){if(IsDataSet(k))ClearData(k);}
		foreach(k in ["VIP062WasCarried","VIP062ShiftTried","VIP062ShiftApplied","VIP062DropBaseZ","VIP062WatchUntil"]){if(IsDataSet(k))ClearData(k);} VIP062ClearSearch(); SetData("VIP062BonkPos",Object.Position(self)); VIP062Capture(); local impact=VIP062ImpactType(),roll=120;
  try{roll=Data.RandInt(0,240);}catch(e){print("[VBR062] RNG ERROR "+e+"\n");}
  local delay=VIP062RecoverySeconds(impact,roll);
  SetData("VIP062RecoveryRoll",roll);SetData("VIP062RecoveryClass",impact);SetData("VIP062RecoveryStarted",Engine.SimTime());
  VIP062ClearImpact();
		// VIP062_TIMER_MODE:PRODUCTION_RANDOM_TEST
		SetData("VIP062Due",GetData("VIP062RecoveryStarted")+delay*1000);
		print("[VBR062] RECOVERY SCHEDULE id="+self+" seconds="+delay+" impact="+impact+" roll="+roll+" voice="+VIP062Voice()+"\n");
		foreach(k in ["VIP062LastHurt","VIP062LastFire","VIP062FireWake","VIP062LastHP","VIP062LastAir","VIP062Hazard"]){if(IsDataSet(k))ClearData(k);} SetData("VIP062LastHP",hp); SetOneShotTimer("VIP062HazardWatch",0.5); SetOneShotTimer("VIP062Wake",delay.tofloat()); SetOneShotTimer("VIP062Snore",(delay-8).tofloat()); SetOneShotTimer("VIP062Warn",(delay-5).tofloat());
	}
	function OnTimer()
	{
		local n=message().name; if(n=="VIP062Pace"){VIP062PaceStep();return;}if(n=="VIP062PacePause"){VIP062PacePause();return;}
		if(n=="VIP062VoiceProbe50"||n=="VIP062VoiceProbe250"||n=="VIP062VoiceProbe1000"){VIP062VoiceProbe(n);return;}
		if(n=="VIP062BonkVerify"){VIP062BonkVerify();return;}
		if(n=="VIP062BonkContinuity"){
			if(!IsDataSet("VIP062BonkAt"))return;
			local age=Engine.SimTime()-GetData("VIP062BonkAt");
			if(!Object.Exists(self)||GetProperty("HitPoints")<=0||IsDataSet("VIP062PermanentKO")||!Object.HasMetaProperty(self,"M-KnockedOut")||age<0||age>15000){
				ClearData("VIP062BonkAt");
				print("[VBR062] BONK CONTINUITY END id="+self+" age="+age+"\n");return;
			}
			SetOneShotTimer("VIP062BonkContinuity",0.1);return;
		}
		if(n=="VIP062PermanentCheck"){
			if(IsDataSet("VIP062PermanentKO")&&Object.Exists(self)&&GetProperty("HitPoints")>0&&!Object.HasMetaProperty(self,"M-KnockedOut")&&GetProperty("AI_Mode")!=5){
				print("[VBR062] PERMANENT KO CLEARED BY ENGINE id="+self+" reason="+GetData("VIP062PermanentKO")+"\n");
				ClearData("VIP062PermanentKO");
			}
			return;
		}
		if(IsDataSet("VIP062PermanentKO")&&Object.HasMetaProperty(self,"M-KnockedOut")){
			if(IsDataSet("VIP062Due")||IsDataSet("VIP062Candidate"))VIP062CancelRecovery("persistent permanent KO");
			return;
		}
		if(n=="VIP062Recapture"){
			if(Object.Exists(self)&&GetProperty("HitPoints")>0&&Object.HasMetaProperty(self,"M-KnockedOut")&&IsDataSet("VIP062Due")&&IsDataSet("VIP062UrgentWake")&&VIP062Held())VIP062Escape();
			return;
		}
		if(n=="VIP062GasVerify"){if(Object.Exists(self))VIP062GasVerify();return;}if(n=="VIP062SleepPoll"){if(Object.Exists(self)&&GetProperty("HitPoints")>0&&!Object.HasMetaProperty(self,"M-KnockedOut"))VIP062SleepSample();return;}
		if(n!="VIP062Wake"&&n!="VIP062Rebuild"&&n!="VIP062Restore"&&n!="VIP062Search"&&n!="VIP062Calm"&&n!="VIP062Observe"&&n!="VIP062Snore"&&n!="VIP062Warn"&&n!="VIP062Investigate"&&n!="VIP062RoutineWatch"&&n!="VIP062RiseSample"&&n!="VIP062MetaCheck"&&n!="VIP062HazardWatch")return;
		if(!Object.Exists(self))return; if(GetProperty("HitPoints")<=0){VIP062CancelRecovery("HP depleted");return;}
		try{
			if(n=="VIP062HazardWatch"){if(!IsDataSet("VIP062Due"))return;if(!Object.HasMetaProperty(self,"M-KnockedOut")){VIP062CancelRecovery("KO removed by engine");return;}VIP062HazardCheck();if(IsDataSet("VIP062Due"))SetOneShotTimer("VIP062HazardWatch",0.5);}else if(n=="VIP062MetaCheck"){VIP062ConfirmMeta();}else if(n=="VIP062RiseSample"){if(!Object.HasMetaProperty(self,"M-KnockedOut")&&!IsDataSet("VIP062Due"))VIP062Phys("EARLY RISE 250MS");}else if(n=="VIP062RoutineWatch"){if(!IsDataSet("VIP062WatchUntil")||IsDataSet("VIP062Due")||Object.HasMetaProperty(self,"M-KnockedOut"))return; VIP062Log("ROUTINE WATCH"); VIP062Phys("ROUTINE WATCH"); if(Engine.SimTime()<GetData("VIP062WatchUntil"))SetOneShotTimer("VIP062RoutineWatch",10.0);else ClearData("VIP062WatchUntil");}else if(n=="VIP062Investigate"){VIP062SearchStep();}else if(n=="VIP062Warn"){if(!IsDataSet("VIP062Hazard")&&IsDataSet("VIP062Due")&&GetData("VIP062Due")-Engine.SimTime()<=5500&&GetData("VIP062Due")-Engine.SimTime()>0)VIP062Warn();}else if(n=="VIP062Snore"){ if(IsDataSet("VIP062Due")&&!IsDataSet("VIP062Hazard")&&Object.HasMetaProperty(self,"M-KnockedOut")&&GetProperty("AI_Mode")==5&&GetData("VIP062Due")-Engine.SimTime()<=8500&&GetData("VIP062Due")-Engine.SimTime()>0)VIP062Sound("t1asleep","snore probe"); }else if(n=="VIP062Wake"){
				if(!IsDataSet("VIP062Due"))return;
				local remaining=GetData("VIP062Due")-Engine.SimTime();
				if(remaining>0){SetOneShotTimer("VIP062Wake",remaining/1000.0+0.05);return;}
				if(!Object.HasMetaProperty(self,"M-KnockedOut")){ClearData("VIP062Due");return;}
				local p=Object.Named("Player");
				VIP062Escape();
				if(!IsDataSet("VIP062Due"))return; if(!VIP062Held()&&VIP062HazardCheck()){if(IsDataSet("VIP062Due"))SetOneShotTimer("VIP062Wake",0.5);return;}
				local stable=VIP062Settled();
				local grace=IsDataSet("VIP062UrgentWake")?0:(IsDataSet("VIP062DroppedAt")?3000-(Engine.SimTime()-GetData("VIP062DroppedAt")):0);
				if(!stable||grace>0){SetOneShotTimer("VIP062Wake",0.2);return;}
				if(IsDataSet("VIP062UrgentWake"))print("[VBR062] RECAPTURE WAKE SAFE id="+self+"\n"); print("[VBR062] SETTLED id="+self+" dropElapsed="+(IsDataSet("VIP062DroppedAt")?Engine.SimTime()-GetData("VIP062DroppedAt"):-1)+"\n");
				if(IsDataSet("VIP062StableSince"))ClearData("VIP062StableSince");
				if(IsDataSet("VIP062LastPos"))ClearData("VIP062LastPos");
				if(IsDataSet("VIP062LastFire")&&Engine.SimTime()-GetData("VIP062LastFire")<3000){SetData("VIP062FireWake",true); print("[VBR062] FIRE WAKE ALLOWED id="+self+" hp="+GetProperty("HitPoints")+"\n");} VIP062Phys("GROUND KO"); VIP062NormalizeGround(); SetData("VIP062StandBaseZ",Object.Position(self).z); VIP062Log("BEFORE WAKE");
				local b=GetProperty("AI","Behavior set");
				if(typeof b=="string")SetData("VIP062Behavior",b);
				Object.RemoveMetaProperty(self,"M-KnockedOut");
				if(Object.HasMetaProperty(self,"M-KnockedOut")){ClearData("VIP062Due");return;}
				Property.Set(self,"AI_Mode","",3);
				ClearData("VIP062Due");
				if(IsDataSet("VIP062UrgentWake"))ClearData("VIP062UrgentWake");
				if(IsDataSet("VIP062LastUrgentDrop"))ClearData("VIP062LastUrgentDrop");
				VIP062RebindCreature(); VIP062Phys("JUST STOOD"); VIP062Log("STAND");
				
				SetOneShotTimer("VIP062Rebuild",1.0); if(IsDataSet("VIP062WasCarried"))SetOneShotTimer("VIP062RiseSample",0.25);
			}else if(n=="VIP062Rebuild"){
				if(Object.HasMetaProperty(self,"M-KnockedOut")||IsDataSet("VIP062Due"))return;
				if(!IsDataSet("VIP062Behavior")){SetOneShotTimer("VIP062Search",0.5);return;}
				local b=GetData("VIP062Behavior");
				local alt=b=="Human with sword"?"Human with bow":(b=="Human with bow"?"Human with sword":(b=="Human unarmed"?"Default":(b=="Default"?"Human unarmed":(b=="Human with hammer"?"Human with sword":(b=="Human spellcaster"?"Human unarmed":null)))));
				if(alt==null&&typeof b=="string"&&b!=""&&b!="null"){
					// Preserve explicit mappings; unknown human behavior gets a neutral restart.
					alt="Default";
					print("[VBR062] GENERIC CREATURE REBUILD id="+self+" original="+b+" alternate="+alt+"\n");
				}
				if(alt!=null)Property.Set(self,"AI","Behavior set",alt);
				print("[VBR062] BEHAVIOR REBUILD id="+self+" original="+b+" alternate="+(alt==null?"none":alt)+"\n"); VIP062Log("BEHAVIOR SWITCH");
				SetOneShotTimer("VIP062Restore",0.35);
			}else if(n=="VIP062Restore"){
				if(Object.HasMetaProperty(self,"M-KnockedOut")||IsDataSet("VIP062Due"))return;
				if(IsDataSet("VIP062Behavior")){
					Property.Set(self,"AI","Behavior set",GetData("VIP062Behavior"));
					ClearData("VIP062Behavior");
				}
				Property.Set(self,"AI_Mode","",3);
				VIP062Phys("BRAIN RESTORED"); VIP062Log("BRAIN RESTORED");
				SetOneShotTimer("VIP062Search",0.1);
			}else if(n=="VIP062Search"){
				if(Object.HasMetaProperty(self,"M-KnockedOut")||IsDataSet("VIP062Due"))return;
				if(IsDataSet("VIP062FireWake")){if(IsDataSet("VIP062LastFire")&&Engine.SimTime()-GetData("VIP062LastFire")<3000){VIP062FirePanic();SetOneShotTimer("VIP062Search",2.0);return;}VIP062ClearPanic();ClearData("VIP062FireWake");print("[VBR062] FIRE PANIC END id="+self+"\n");} if(AI.GetAlertLevel(self)<3){VIP062LocalSearchAlert();} 
				if(IsDataSet("VIP062DropTried")){ClearData("VIP062DropTried"); print("[VBR062] ESCAPED id="+self+"\n");} VIP062Log("SEARCH");
				SetData("VIP062CalmDue",Engine.SimTime()+20000); VIP062SearchStep();
				SetOneShotTimer("VIP062Calm",20.0);
				SetOneShotTimer("VIP062Observe",5.0);
			}else if(n=="VIP062Calm"){
				if(Object.HasMetaProperty(self,"M-KnockedOut")||IsDataSet("VIP062Due")||!IsDataSet("VIP062CalmDue"))return;
				local rem=GetData("VIP062CalmDue")-Engine.SimTime();
				if(rem>0){SetOneShotTimer("VIP062Calm",rem/1000.0+0.05);return;}
				ClearData("VIP062CalmDue"); VIP062ReturnRoutine();
				VIP062Log("RELEASE");
				SetOneShotTimer("VIP062Observe",5.0);
			}else if(n=="VIP062Observe"){
				VIP062Phys("OBSERVE"); VIP062Log("OBSERVE");
			}
		}catch(e){print("[VBR062] TIMER ERROR id="+self+" "+e+"\n");}
	}


}
