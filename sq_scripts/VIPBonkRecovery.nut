print("[VBR054] native BONK gated recovery loaded (public beta v0.1.0; 180-420s recovery)\n");
class VIPBonkRecovery extends SqRootScript
{
	function VIP054Log(phase)
	{
		local a="?";try{a=AI.GetAlertLevel(self);}catch(e){}
		local aw="?";try{local k=LinkTools.LinkKindNamed("AIAwareness"),p=Object.Named("Player");if(k&&p){aw="0";foreach(l in Link.GetAll(k,self,p))aw="1";}}catch(e){}
		print("[VBR054] "+phase+" id="+self+" KO="+Object.HasMetaProperty(self,"M-KnockedOut")+" hp="+GetProperty("HitPoints")+" mode="+GetProperty("AI_Mode")+" vision="+GetProperty("AI_Vision")+" hearing="+GetProperty("AI_Hearing")+" behavior="+GetProperty("AI","Behavior set")+" alert="+a+" awareness="+aw+"\n");
	}
	function VIP054Voice()
	{
		try{local x=Property.Get(self,"SpchVoice","");if(typeof x=="string")return x.tolower();}catch(e){}
		return "";
	}
	function VIP054VoiceSample(phase)
	{
		local v=VIP054Voice(),concept=phase=="escape"?"comhithigh":"comhitlow";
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
			["vactor2:comhitlow"] = ["op2hlo_1","op2hlo_2","op2hlo_3"],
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
			["vpatron2:comhitlow"] = ["op2hlo_1","op2hlo_2","op2hlo_3"],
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
			print("[VBR054] SAMPLE SELECT id="+self+" voice="+v+" variant="+chosen+" concept="+concept+" sample="+sample+" exact="+(v==chosen)+"\n");
			return sample;
		}
		print("[VBR054] SAMPLE UNRESOLVED id="+self+" voice="+v+" concept="+concept+"\n");
		return "";
	}
	function VIP054PlaySample(phase)
	{
		try{
			if(GetProperty("HitPoints")<=0)return;
			local sample=VIP054VoiceSample(phase);
			if(sample=="")return;
			local held=VIP054Held(),p=Object.Named("Player"),target=held?p:self;
			local human=Object.Named("Human"),nonhuman=human&&!Object.InheritsFrom(self,human);
			local pos=Object.Position(target),dist=-1.0,ok=false,route="object";
			if(p)dist=(Object.Position(p)-pos).Length();
			SetData("VIP054DirectSampleAt",Engine.SimTime());
			if(nonhuman&&!held){
				route="location";
				ok=Sound.PlayAtLocation(self,sample,pos);
				if(!ok){route="object fallback";ok=Sound.PlayAtObject(self,sample,target);}
			}else ok=Sound.PlayAtObject(self,sample,target);
			print("[VBR054] DIRECT SAMPLE id="+self+" phase="+phase+" sample="+sample+" target="+target+" held="+held+" route="+route+" pos="+pos+" distance="+dist+" ret="+ok+"\n");
		}catch(e){print("[VBR054] DIRECT SAMPLE ERROR id="+self+" "+e+"\n");}
	}
	function VIP054Sound(schema,phase)
	{
		// No generic snore.
	}
	function VIP054Settled()
	{
		local p=Object.Named("Player"),held=2147483647,linked=false,physical=false;
		try{if(p)held=Container.IsHeld(p,self);}catch(e){return false;}
		try{linked=Link.AnyExist("Contains",0,self)||Link.AnyExist("DetailAttachement",self,0);}catch(e){}
		try{physical=Physics.HasPhysics(self);}catch(e){}
		local now=Engine.SimTime();
		if(held!=2147483647||linked||!physical||GetProperty("AI_Mode")!=5){
			if(IsDataSet("VIP054StableSince"))ClearData("VIP054StableSince");
			if(IsDataSet("VIP054LastPos"))ClearData("VIP054LastPos");
			if(!IsDataSet("VIP054WaitLogged")){SetData("VIP054WaitLogged",1);print("[VBR054] WAIT HELD/PHYS id="+self+" held="+held+" link="+linked+" physics="+physical+"\n");}
			return false;
		}
		if(IsDataSet("VIP054WaitLogged")){ClearData("VIP054WaitLogged");print("[VBR054] DROPPED id="+self+"\n");}
		local v=Object.Position(self);
		if(!IsDataSet("VIP054LastPos")){
			SetData("VIP054LastPos",v);SetData("VIP054StableSince",now);return false;
		}
		local old=GetData("VIP054LastPos");
		if((v-old).Length()>0.15){
			SetData("VIP054LastPos",v);SetData("VIP054StableSince",now);return false;
		}
		if(!IsDataSet("VIP054StableSince")){SetData("VIP054StableSince",now);return false;}
		local settle=1800;
		if(IsDataSet("VIP054UrgentWake")){
			try{
				local vel=vector(0);
				local r=Physics.GetVelocity(self,vel);
				if(r==0&&Physics.ValidPos(self)&&vel.Length()<0.15)settle=400;
			}catch(e){}
		}
		if(now-GetData("VIP054StableSince")<settle)return false;
		return true;
	}

	function VIP054Held()
	{
		local p=Object.Named("Player");
		if(!p)return false;
		return Container.IsHeld(p,self)!=2147483647;
	}
	function VIP054Warn()
	{
		if(!Object.HasMetaProperty(self,"M-KnockedOut")||!IsDataSet("VIP054Due"))return;
		VIP054PlaySample("warn");
	}
	function VIP054Escape()
	{
		if(!VIP054Held()){
			if(IsDataSet("VIP054RepeatDropDue"))ClearData("VIP054RepeatDropDue");
			if(IsDataSet("VIP054DropTried")&&!IsDataSet("VIP054DroppedAt")){
				SetData("VIP054DroppedAt",Engine.SimTime());
				print("[VBR054] DROP CONFIRMED id="+self+" t="+Engine.SimTime()+"\n");
			}
			return;
		}
		if(IsDataSet("VIP054DroppedAt"))ClearData("VIP054DroppedAt");
		if(IsDataSet("VIP054LastPos"))ClearData("VIP054LastPos");
		if(IsDataSet("VIP054StableSince"))ClearData("VIP054StableSince");
		if(IsDataSet("VIP054DropTried")){
			SetData("VIP054UrgentWake",true);
			if(IsDataSet("VIP054LastUrgentDrop")&&Engine.SimTime()-GetData("VIP054LastUrgentDrop")<200)return;
			SetData("VIP054LastUrgentDrop",Engine.SimTime());
			print("[VBR054] RECAPTURE IMMEDIATE DROP id="+self+"\n");
		}
		SetData("VIP054DropTried",1); SetData("VIP054WasCarried",1);
		local p=Object.Named("Player");
		try{
			VIP054PlaySample("escape");
		}catch(e){print("[VBR054] SHOUT ERROR "+e+"\n");}
		try{
			local r=Debug.Command("drop_item");
			print("[VBR054] NATIVE DROP id="+self+" ret="+r+" held="+VIP054Held()+"\n");
			if(!VIP054Held()){
				SetData("VIP054DroppedAt",Engine.SimTime());
				print("[VBR054] DROP CONFIRMED id="+self+" t="+Engine.SimTime()+"\n");
			}
		}catch(e){print("[VBR054] DROP ERROR "+e+"\n");}
	}

	function VIP054Phys(phase)
	{
		try{
			local line="[VBR054] PHYS "+phase+" id="+self+" pos="+Object.Position(self)+" facing="+Object.Facing(self);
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
		}catch(e){print("[VBR054] PHYS LOG ERROR "+e+"\n");}
	}
	function VIP054Capture()
	{
		foreach(f in ["Radius 1","Radius 2","Offset 1","Offset 2","Size","Point vs Terrain","Point vs Not Special"]){
			local k="VIP054Dim"+f;
			if(IsDataSet(k))ClearData(k);
			try{local v=Property.Get(self,"PhysDims",f);if(v!=null)SetData(k,v);}catch(e){}
		}
		foreach(k in ["VIP054NonPhys","VIP054NonPhysLocal"]){if(IsDataSet(k))ClearData(k);}
		try{
			SetData("VIP054NonPhysLocal",Property.PossessedSimple(self,"NonPhysCreature"));
			local v=Property.Get(self,"NonPhysCreature");if(v!=null)SetData("VIP054NonPhys",v);
		}catch(e){}
		foreach(f in ["Type","# Submodels","Special","Remove on Sleep"]){local k="VIP054Type"+f;if(IsDataSet(k))ClearData(k);try{local v=Property.Get(self,"PhysType",f);if(v!=null)SetData(k,v);}catch(e){}} VIP054Phys("INITIAL");
	}
	function VIP054RestorePhysics()
	{
		if(!IsDataSet("VIP054WasCarried"))return;
		VIP054Phys("PRE RESET");
		try{
			if(IsDataSet("VIP054NonPhysLocal")&&!GetData("VIP054NonPhysLocal")&&Property.PossessedSimple(self,"NonPhysCreature")){
				local r=Property.Remove(self,"NonPhysCreature");
				print("[VBR054] REMOVE NONPHYS id="+self+" ret="+r+"\n");
			}else if(IsDataSet("VIP054NonPhys")&&Property.Get(self,"NonPhysCreature")!=GetData("VIP054NonPhys")){
				local r=Property.Set(self,"NonPhysCreature","",GetData("VIP054NonPhys"));
				print("[VBR054] RESTORE NONPHYS id="+self+" ret="+r+"\n");
			}
		}catch(e){print("[VBR054] NONPHYS ERROR "+e+"\n");}
		foreach(f in ["Radius 1","Radius 2","Offset 1","Offset 2","Size","Point vs Terrain","Point vs Not Special"]){
			try{
				local k="VIP054Dim"+f;
				if(!IsDataSet(k))continue;
				local old=GetData(k),cur=Property.Get(self,"PhysDims",f);
				if(old.tostring()==cur.tostring())continue;
				local r=Property.Set(self,"PhysDims",f,old);
				print("[VBR054] RESTORE DIM id="+self+" field="+f+" from="+cur+" to="+old+" ret="+r+"\n");
			}catch(e){print("[VBR054] DIM ERROR "+f+" "+e+"\n");}
		}
		try{Physics.Activate(self);}catch(e){}
		VIP054Phys("POST RESET");
	}
	function OnContained()
	{
		if(!Object.HasMetaProperty(self,"M-KnockedOut")||!IsDataSet("VIP054Due"))return;
		try{
			if(VIP054Held()||message().event==3)SetData("VIP054WasCarried",1);
			if(message().event==2&&VIP054Held()&&IsDataSet("VIP054DropTried")&&Engine.SimTime()>=GetData("VIP054Due")){
				SetData("VIP054UrgentWake",true);
				print("[VBR054] RECAPTURE WAKE REQUEST id="+self+"\n");
				SetOneShotTimer("VIP054Recapture",0.01);
			}
			print("[VBR054] CONTAINED id="+self+" event="+message().event+" container="+message().container+" held="+VIP054Held()+"\n");
			VIP054Phys("CONTAINED");
		}catch(e){print("[VBR054] CONTAIN ERROR "+e+"\n");}
	}

	function VIP054RebindCreature()
	{
		if(!IsDataSet("VIP054WasCarried")||Object.HasMetaProperty(self,"M-KnockedOut")||VIP054Held())return;
		try{
			local t=Property.Get(self,"Creature","Type");
			print("[VBR054] REBIND START id="+self+" creatureType="+t+" physics="+Physics.HasPhysics(self)+"\n");
			// Force the creature property listener through a real nonphysical -> physical transition.
			local r=Property.Set(self,"NonPhysCreature","",true);
			print("[VBR054] NONPHYS ON id="+self+" ret="+r+" value="+Property.Get(self,"NonPhysCreature","")+" physics="+Physics.HasPhysics(self)+"\n");
			r=Property.Set(self,"NonPhysCreature","",false);
			print("[VBR054] NONPHYS OFF id="+self+" ret="+r+" value="+Property.Get(self,"NonPhysCreature","")+" physics="+Physics.HasPhysics(self)+"\n");
			if(t!=null){
				r=Property.Set(self,"Creature","Type",t);
				print("[VBR054] CREATURE REFRESH id="+self+" type="+t+" ret="+r+" physics="+Physics.HasPhysics(self)+"\n");
			}
			if(!Physics.HasPhysics(self)){
				try{
					Property.Add(self,"PhysType");
					foreach(f in ["Type","# Submodels","Special","Remove on Sleep"]){
						local k="VIP054Type"+f;
						if(IsDataSet(k))Property.Set(self,"PhysType",f,GetData(k));
					}
					Property.Add(self,"PhysDims");
					foreach(f in ["Radius 1","Radius 2","Offset 1","Offset 2","Size","Point vs Terrain","Point vs Not Special"]){
						local k="VIP054Dim"+f;
						if(IsDataSet(k))Property.Set(self,"PhysDims",f,GetData(k));
					}
					print("[VBR054] PHYS FALLBACK id="+self+" physics="+Physics.HasPhysics(self)+"\n");
				}catch(e){print("[VBR054] PHYS FALLBACK ERROR "+e+"\n");}
			}
			Physics.Activate(self);
			VIP054Phys("CREATURE REBOUND");
		}catch(e){print("[VBR054] REBIND ERROR "+e+"\n");}
	}

	function VIP054ReturnRoutine()
	{
		local a=AI.GetAlertLevel(self),mode=GetProperty("AI_Mode"),aware=false,p=Object.Named("Player");
		try{if(p)aware=Link.AnyExist("AIAwareness",self,p);}catch(e){aware=true;}
		AI.SetMinimumAlert(self,0);
		if(mode!=4&&!aware){
			try{AI.ClearGoals(self);AI.ClearAlertness(self);print("[VBR054] ROUTINE RESET id="+self+" previousAlert="+a+"\n");}catch(e){print("[VBR054] ROUTINE RESET ERROR "+e+"\n");}
		}else print("[VBR054] ROUTINE NATIVE DECAY id="+self+" alert="+a+" mode="+mode+" awareness="+aware+"\n");
		VIP054ClearSearch();
		SetData("VIP054WatchUntil",Engine.SimTime()+65000);
		SetOneShotTimer("VIP054RoutineWatch",5.0);
	}

	function VIP054AlignCarried()
	{
		try{if(Property.Get(self,"Creature","Type")!=0)return;}catch(e){return;}
		if(!IsDataSet("VIP054WasCarried")||!IsDataSet("VIP054StandBaseZ"))return;
		try{
			local v=Object.Position(self),f=Object.Facing(self),rise=v.z-GetData("VIP054StandBaseZ");
			print("[VBR054] RISE id="+self+" actual="+rise+" valid="+Physics.ValidPos(self)+"\n");
			if(rise>=1.9)return;
			// Ground control showed a native rise of 2.54-2.65 world units.
			local dz=2.6-rise;
			if(dz<=0.0||dz>3.5)return;
			local target=vector(v.x,v.y,v.z+dz);
			local original=v;
			local result=Object.Teleport(self,target,vector(0,0,f.z));
			local valid=Physics.ValidPos(self);
			print("[VBR054] HEIGHT ALIGN id="+self+" delta="+dz+" ret="+result+" valid="+valid+" pos="+Object.Position(self)+"\n");
			if(!valid){
				Object.Teleport(self,original,f);
				print("[VBR054] HEIGHT ALIGN ROLLBACK id="+self+"\n");
			}else{
				try{Physics.SetVelocity(self,vector(0));Physics.Activate(self);}catch(e){}
			}
		}catch(e){print("[VBR054] HEIGHT ALIGN ERROR "+e+"\n");}
	}

	function VIP054NormalizeGround()
	{
		if(!IsDataSet("VIP054WasCarried"))return;
		VIP054Phys("BEFORE GROUND NORMALIZE");
		try{
			if(Property.PossessedSimple(self,"NonPhysCreature")&&IsDataSet("VIP054NonPhysLocal")&&!GetData("VIP054NonPhysLocal")){
				local r=Property.Remove(self,"NonPhysCreature");
				print("[VBR054] EARLY REMOVE NONPHYS id="+self+" ret="+r+"\n");
			}
			// Match an ordinary ground KO: retain corpse radii, restore the missing second offset.
			local k="VIP054DimOffset 2";
			if(IsDataSet(k)){
				local cur=Property.Get(self,"PhysDims","Offset 2");
				if(typeof cur=="instance"&&cur.Length()<0.05){
					local r=Property.Set(self,"PhysDims","Offset 2",GetData(k));
					print("[VBR054] EARLY OFFSET id="+self+" ret="+r+"\n");
				}
			}
			Physics.Activate(self);
		}catch(e){print("[VBR054] EARLY NORMALIZE ERROR "+e+"\n");}
		VIP054Phys("AFTER GROUND NORMALIZE");
	}
	function OnObjActResult()
	{
		try{
			if(message().actdata!="VBR054_NAV")return;
			print("[VBR054] NAV RESULT id="+self+" action="+message().action+" result="+message().result+" target="+message().target+" pos="+Object.Position(self)+"\n");
		}catch(e){print("[VBR054] NAV RESULT ERROR "+e+"\n");}
	}
	function VIP054ClearSearch()
	{
		foreach(k in ["VIP054NavPos","VIP054NavStuck","VIP054NavDir"]){if(IsDataSet(k))ClearData(k);}
		if(IsDataSet("VIP054Marker")){
			local m=GetData("VIP054Marker");
			if(Object.Exists(m))Object.Destroy(m);
			ClearData("VIP054Marker");
		}
	}
	function VIP054SearchStep()
	{
		if(AI.GetAlertLevel(self)>=3)return;
		if(!IsDataSet("VIP054CalmDue")||Object.HasMetaProperty(self,"M-KnockedOut"))return;
		local left=GetData("VIP054CalmDue")-Engine.SimTime();
		if(left<2500)return;
		try{
			local a=Object.Named("Marker");
			if(!a)return;
			local v=Object.Position(self),f=Object.Facing(self),dest=null;
			local dirs=[vector(5.0,0,0),vector(0,4.0,0),vector(0,-4.0,0),vector(-4.0,0,0)];
			local stuck=0,rot=0;
			if(IsDataSet("VIP054WasCarried")&&IsDataSet("VIP054NavPos")){
				local delta=(v-GetData("VIP054NavPos")).Length();
				stuck=delta<0.25?(IsDataSet("VIP054NavStuck")?GetData("VIP054NavStuck")+1:1):0;
				rot=stuck>0?(IsDataSet("VIP054NavDir")?(GetData("VIP054NavDir")+1)%4:1):0;
				print("[VBR054] NAV CHECK id="+self+" moved="+delta+" stalled="+stuck+" nextDir="+rot+" valid="+Physics.ValidPos(self)+" pos="+v+"\n");
			}
			SetData("VIP054NavPos",v);SetData("VIP054NavStuck",stuck);SetData("VIP054NavDir",rot);
			// A nearby pre-KO position is a candidate only; no teleport or climbing.
			if(stuck>=2&&IsDataSet("VIP054BonkPos")){
				local home=GetData("VIP054BonkPos"),d=home-v,hit=vector(0);
				if(d.Length()>=1.0&&d.Length()<=8.0&&d.z>=-0.5&&d.z<=0.5&&Engine.PortalRaycast(v,home,hit)){
					dest=home;
					print("[VBR054] NAV LOCAL ANCHOR id="+self+" dest="+dest+"\n");
				}
			}
			for(local i=0;i<4&&dest==null;i++){
				local o=dirs[(i+rot)%4];
				local x=Object.ObjectToWorld(self,o),hit=vector(0);
				try{if(Engine.PortalRaycast(v,x,hit)){dest=x;break;}}catch(e){}
			}
			if(dest==null&&!IsDataSet("VIP054WasCarried")&&IsDataSet("VIP054BonkPos"))dest=GetData("VIP054BonkPos");
			if(dest==null){print("[VBR054] NAV NO LOCAL ROUTE id="+self+" pos="+v+"\n");if(IsDataSet("VIP054WasCarried"))SetOneShotTimer("VIP054Investigate",5.0);return;}
			if(!IsDataSet("VIP054Marker")){
				local m=Object.BeginCreate(a);
				if(!m)return;
				Object.Teleport(m,dest,f);
				Object.EndCreate(m);
				SetData("VIP054Marker",m);
			}else Object.Teleport(GetData("VIP054Marker"),dest,f);
			local r=AI.MakeGotoObjLoc(self,GetData("VIP054Marker"),1,2,"VBR054_NAV");
			print("[VBR054] INVESTIGATE MOVE id="+self+" dest="+dest+" ret="+r+"\n");
		}catch(e){print("[VBR054] INVESTIGATE ERROR "+e+"\n");}
		SetOneShotTimer("VIP054Investigate",5.0);
	}

	function VIP054SleepMeta()
	{
		foreach(n in ["M-Sleeping Servant","M-SleepingGuard"]){
			try{
				local m=Object.Named(n);
				if(m!=0&&Object.HasMetaProperty(self,m))return n;
			}catch(e){}
		}
		return "";
	}
	function VIP054SleepSample()
	{
		local m=VIP054SleepMeta();
		if(m!=""){
			if(!IsDataSet("VIP054SleepSeen"))print("[VBR054] SLEEP TRACK START id="+self+" meta="+m+"\n");
			SetData("VIP054SleepSeen",m);
			SetData("VIP054SleepSeenAt",Engine.SimTime());
			SetData("VIP054SleepPos",Object.Position(self));
			SetOneShotTimer("VIP054SleepPoll",0.1);
		}else if(IsDataSet("VIP054SleepSeen")){
			print("[VBR054] SLEEP TRACK LOST id="+self+" age="+(Engine.SimTime()-GetData("VIP054SleepSeenAt"))+" mode="+GetProperty("AI_Mode")+"\n");
		}
	}
	function VIP054HasAI()
	{
		try{
			if(self<=0||!Property.Possessed(self,"AI")||!Property.Possessed(self,"HitPoints"))return false;
			local b=GetProperty("AI","Behavior set");
			return typeof b=="string"&&b!=""&&b!="null";
		}catch(e){return false;}
	}
	function OnBeginScript()
	{
		if(!VIP054HasAI())return;
		try{print("[VBR054] CREATURE ATTACHED id="+self+" arch="+Object.GetName(Object.Archetype(self))+" type="+Property.Get(self,"Creature","Type")+" behavior="+GetProperty("AI","Behavior set")+"\n");}catch(e){}
		try{Hook.SubscribeHierarchy(self,self,false);}catch(e){}
		try{
			local gas=Object.Named("KOGas"),donor=Object.Named("GetsKOGassed");
			if(gas&&donor&&Object.InheritsFrom(self,donor)){
				local r=ActReact.SubscribeToStimulus(self,gas);
				print("[VBR054] GAS SUBSCRIBE id="+self+" ret="+r+"\n");
			}
		}catch(e){print("[VBR054] GAS SUBSCRIBE ERROR id="+self+" "+e+"\n");}
		try{
			local stim=Object.Named("Knockout");
			if(stim)print("[VBR054] BONK SUBSCRIBE id="+self+" ret="+ActReact.SubscribeToStimulus(self,stim)+"\n");
		}catch(e){print("[VBR054] BONK SUBSCRIBE ERROR id="+self+" "+e+"\n");}
		VIP054SleepSample();
	}
	function OnKnockoutStimulus()
	{
		if(!VIP054HasAI())return;
		try{
			local hp=GetProperty("HitPoints"),ko=Object.HasMetaProperty(self,"M-KnockedOut"),mode=GetProperty("AI_Mode");
			print("[VBR054] BONK STIM id="+self+" intensity="+message().intensity+" KO="+ko+" mode="+mode+" hp="+hp+"\n");
			if(hp<=0||mode==5||IsDataSet("VIP054Due")||IsDataSet("VIP054PermanentKO"))return;
			// Native stimulus order differs across gamesys: T1Fixed after meta, FMs before meta.
			if(IsDataSet("VIP054BonkAt")||IsDataSet("VIP054BonkPending"))return;
			SetData("VIP054BonkPending",Engine.SimTime());
			VIP054BonkVerify();
			SetData("VIP054VoiceProbeAt",Engine.SimTime());
			VIP054VoiceProbe("stim");
			SetOneShotTimer("VIP054VoiceProbe50",0.05);
			SetOneShotTimer("VIP054VoiceProbe250",0.25);
			SetOneShotTimer("VIP054VoiceProbe1000",1.0);
		}catch(e){print("[VBR054] BONK DETECTOR ERROR id="+self+" "+e+"\n");}
	}
	function VIP054VoiceProbe(phase)
	{
		try{
			local v="?",idx="?",a=Object.Archetype(self),name="?",voiceArch=0,voiceIdx="?";
			try{v=Property.Get(self,"SpchVoice","");}catch(e){}
			try{if(Property.Possessed(self,"VoiceIdx"))idx=Property.Get(self,"VoiceIdx","");}catch(e){}
			try{name=Object.GetName(a);}catch(e){}
			try{if(typeof v=="string"&&v!=""){voiceArch=Object.Named(v);if(voiceArch&&Property.Possessed(voiceArch,"VoiceIdx"))voiceIdx=Property.Get(voiceArch,"VoiceIdx","");}}catch(e){}
			print("[VBR054] NATIVE VOICE PROBE id="+self+" phase="+phase+" arch="+name+" voice="+v+" npcVoiceIdx="+idx+" voiceObj="+voiceArch+" voiceIdx="+voiceIdx+"\n");
			if(phase=="stim"){
				try{
					foreach(k,val in getroottable()){
						if(typeof k=="string"&&(k.tolower().find("speech")!=null||k.tolower().find("voice")!=null||k.tolower().find("schema")!=null))print("[VBR054] ROOT SPEECH MEMBER "+k+" type="+(typeof val)+"\n");
					}
				}catch(e){print("[VBR054] ROOT INSPECT ERROR "+e+"\n");}
				foreach(service in ["AI","Sound"]){
					try{local x=getroottable()[service];foreach(k,val in x)print("[VBR054] SERVICE MEMBER "+service+"."+k+" type="+(typeof val)+"\n");}catch(e){print("[VBR054] SERVICE INSPECT "+service+" "+e+"\n");}
				}
			}
			local kind=LinkTools.LinkKindNamed("VoiceLink"),count=0;
			if(kind){
				foreach(l in Link.GetAll(kind,self,0)){
					if(phase=="stim"){
						foreach(field in ["","Voice","Voice Index","Index"]){
							try{local data=LinkTools.LinkGetData(l,field);print("[VBR054] VOICE LINK DATA id="+self+" field="+field+" type="+(typeof data)+" value="+data+"\n");}catch(e){print("[VBR054] VOICE LINK DATA UNAVAILABLE field="+field+" "+e+"\n");}
						}
					}
					local d=sLink();if(d.LinkGet(l)){count++;print("[VBR054] VOICE LINK OUT id="+self+" link="+l+" dest="+d.dest+" name="+Object.GetName(d.dest)+"\n");}
				}
				foreach(l in Link.GetAll(kind,0,self)){
					local d=sLink();if(d.LinkGet(l)){count++;print("[VBR054] VOICE LINK IN id="+self+" link="+l+" src="+d.source+" name="+Object.GetName(d.source)+"\n");}
				}
			}
			print("[VBR054] VOICE LINK COUNT id="+self+" phase="+phase+" count="+count+"\n");
		}catch(e){print("[VBR054] VOICE PROBE ERROR id="+self+" "+e+"\n");}
	}
	function OnSchemaDone()
	{
		try{if(IsDataSet("VIP054VoiceProbeAt")&&Engine.SimTime()-GetData("VIP054VoiceProbeAt")<=6000)print("[VBR054] NATIVE SCHEMA CALLBACK id="+self+" target="+message().targetObject+" name="+message().name+"\n");}catch(e){}
	}
	function OnSoundDone()
	{
		try{if(IsDataSet("VIP054DirectSampleAt")&&Engine.SimTime()-GetData("VIP054DirectSampleAt")<=6000)print("[VBR054] DIRECT SOUND CALLBACK id="+self+" target="+message().targetObject+" name="+message().name+"\n");}catch(e){print("[VBR054] SOUND CALLBACK ERROR id="+self+" "+e+"\n");}
	}
	function VIP054BonkVerify()
	{
		if(!IsDataSet("VIP054BonkPending"))return;
		local t=GetData("VIP054BonkPending"),age=Engine.SimTime()-t;
		if(!Object.Exists(self)||GetProperty("HitPoints")<=0||IsDataSet("VIP054PermanentKO")||IsDataSet("VIP054Due")||age<0||age>500){
			ClearData("VIP054BonkPending");
			print("[VBR054] BONK REJECTED id="+self+" age="+age+"\n");
			return;
		}
		if(Object.HasMetaProperty(self,"M-KnockedOut")){
			ClearData("VIP054BonkPending");
			SetData("VIP054BonkAt",t);
			SetOneShotTimer("VIP054BonkContinuity",0.1);
			print("[VBR054] BONK AUTHORIZED id="+self+" t="+t+" metaDelay="+age+"\n");
			return;
		}
		SetOneShotTimer("VIP054BonkVerify",0.05);
	}
	function OnTraitNotify()
	{
		try{
			if(message().obj!=self)return;
			foreach(n in ["M-Sleeping Servant","M-SleepingGuard"]){
				local m=Object.Named(n);
				if(m==0||message().donor!=m)continue;
				SetData("VIP054SleepSeen",n);
				SetData("VIP054SleepSeenAt",Engine.SimTime());
				print("[VBR054] SLEEP TRAIT id="+self+" meta="+n+" type="+message().type+" mode="+GetProperty("AI_Mode")+"\n");
				if(message().type.tointeger()==0)VIP054SleepSample();
				break;
			}
		}catch(e){}
	}
	function OnKOGasStimulus()
	{
		try{
			local hp=GetProperty("HitPoints"),ko=Object.HasMetaProperty(self,"M-KnockedOut"),mode=GetProperty("AI_Mode"),now=Engine.SimTime();
			local age=IsDataSet("VIP054KOConfirmedAt")?now-GetData("VIP054KOConfirmedAt"):-1;
			print("[VBR054] GAS STIM id="+self+" intensity="+message().intensity+" hp="+hp+" KO="+ko+" mode="+mode+" due="+IsDataSet("VIP054Due")+" koAge="+age+"\n");
			if(hp<=0)return;
			local donor=Object.Named("GetsKOGassed");
			if(!donor||!Object.InheritsFrom(self,donor)){print("[VBR054] GAS UNMATCHED id="+self+"\n");return;}
			// A gas stimulus alone never knocks anyone out. Only classify a fresh native KO.
			if(ko&&mode==5&&IsDataSet("VIP054Due")&&age>=0&&age<=250){
				SetData("VIP054PermanentKO","gas");VIP054CancelRecovery("native gas KO");
				print("[VBR054] PERMANENT GAS KO id="+self+" hp="+hp+" order=after\n");
				return;
			}
			if(IsDataSet("VIP054Due"))return;
			if(!ko&&mode!=5&&!IsDataSet("VIP054Candidate")){
				SetData("VIP054GasSeen",now);
				SetOneShotTimer("VIP054GasVerify",0.05);
			}else if(ko&&mode!=5&&IsDataSet("VIP054GasSeen")){
				VIP054GasVerify();
			}
		}catch(e){print("[VBR054] GAS DETECTOR ERROR id="+self+" "+e+"\n");}
	}
	function VIP054GasVerify()
	{
		if(!IsDataSet("VIP054GasSeen"))return;
		local age=Engine.SimTime()-GetData("VIP054GasSeen");
		if(GetProperty("HitPoints")<=0||age<0||age>250){
			ClearData("VIP054GasSeen");return;
		}
		if(Object.HasMetaProperty(self,"M-KnockedOut")){
			SetData("VIP054GasNativeAt",GetData("VIP054GasSeen"));SetData("VIP054PermanentKO","gas");
			ClearData("VIP054GasSeen");
			print("[VBR054] GAS NATIVE META CONFIRMED id="+self+" age="+age+" mode="+GetProperty("AI_Mode")+"\n");
			return;
		}
		SetOneShotTimer("VIP054GasVerify",0.05);
	}
	function OnAIModeChange()
	{
		try{
			if(IsDataSet("VIP054PermanentKO")){
				if(message().mode.tointeger()==5){
					print("[VBR054] PERMANENT KO PRESERVED id="+self+" reason="+GetData("VIP054PermanentKO")+" KO="+Object.HasMetaProperty(self,"M-KnockedOut")+"\n");
					VIP054CancelRecovery("persistent permanent KO");
					if(IsDataSet("VIP054GasSeen"))ClearData("VIP054GasSeen");
					if(IsDataSet("VIP054GasNativeAt"))ClearData("VIP054GasNativeAt");
					return;
				}
				// Do not clear on transient load-mode changes. Check actual native KO removal later.
				SetOneShotTimer("VIP054PermanentCheck",0.5);
				return;
			}
			if(message().mode.tointeger()!=5||message().previous_mode.tointeger()==5)return;
			if(IsDataSet("VIP054Due")||IsDataSet("VIP054Candidate"))return;
			if(GetProperty("HitPoints")<=0)return;
			if(IsDataSet("VIP054BonkPending"))VIP054BonkVerify();
			local bonkAge=IsDataSet("VIP054BonkAt")?Engine.SimTime()-GetData("VIP054BonkAt"):-1;
			if(bonkAge<0||bonkAge>15000){
				if(IsDataSet("VIP054BonkAt"))ClearData("VIP054BonkAt");
				print("[VBR054] NATIVE KO UNCHANGED id="+self+" reason=no fresh BONK age="+bonkAge+"\n");
				return;
			}
			local sleepMeta=VIP054SleepMeta();
			local sleepAge=-1;
			if(IsDataSet("VIP054SleepSeenAt"))sleepAge=Engine.SimTime()-GetData("VIP054SleepSeenAt");
			local sleepDist=-1.0,alert=AI.GetAlertLevel(self);
			if(IsDataSet("VIP054SleepPos"))sleepDist=(Object.Position(self)-GetData("VIP054SleepPos")).Length();
			// Native KO notification may arrive several seconds after the sleep donor disappears.
			if(sleepMeta==""&&sleepAge>=0&&sleepAge<=6000&&sleepDist>=0&&sleepDist<=4.5&&alert==0&&IsDataSet("VIP054SleepSeen"))sleepMeta=GetData("VIP054SleepSeen");
			print("[VBR054] SLEEP EVIDENCE id="+self+" age="+sleepAge+" distance="+sleepDist+" alert="+alert+" selected="+sleepMeta+"\n");
			print("[VBR054] SLEEP CACHE id="+self+" age="+sleepAge+" selected="+sleepMeta+"\n");
			if(IsDataSet("VIP054CandidateSleep"))ClearData("VIP054CandidateSleep");
			if(sleepMeta!="")SetData("VIP054CandidateSleep",sleepMeta);
			print("[VBR054] KO SLEEP CHECK id="+self+" previousMode="+message().previous_mode+" sleepMeta="+sleepMeta+"\n");
			SetData("VIP054Candidate",Engine.SimTime());
			print("[VBR054] MODE 5 candidate id="+self+" KO="+Object.HasMetaProperty(self,"M-KnockedOut")+" hp="+GetProperty("HitPoints")+"\n");
			VIP054ConfirmMeta();
		}catch(e){print("[VBR054] DETECTOR ERROR id="+self+" "+e+"\n");}
	}
	function VIP054ConfirmMeta()
	{
		if(!IsDataSet("VIP054Candidate"))return;if(IsDataSet("VIP054PermanentKO")){VIP054CancelRecovery("persistent permanent KO");return;}
		if(GetProperty("HitPoints")<=0){ClearData("VIP054Candidate");return;}
		if(Object.HasMetaProperty(self,"M-KnockedOut")&&GetProperty("AI_Mode")==5){
			ClearData("VIP054Candidate");
			local gasAge=IsDataSet("VIP054GasSeen")?Engine.SimTime()-GetData("VIP054GasSeen"):-1;
			local gasNativeAge=IsDataSet("VIP054GasNativeAt")?Engine.SimTime()-GetData("VIP054GasNativeAt"):-1;
			if(IsDataSet("VIP054GasNativeAt"))ClearData("VIP054GasNativeAt");
			print("[VBR054] GAS KO EVIDENCE id="+self+" rawAge="+gasAge+" nativeAge="+gasNativeAge+"\n");
			if(IsDataSet("VIP054GasSeen"))ClearData("VIP054GasSeen");
			SetData("VIP054KOConfirmedAt",Engine.SimTime());
			if((gasAge>=0&&gasAge<=250)||(gasNativeAge>=0&&gasNativeAge<=15000)){
				SetData("VIP054PermanentKO","gas");VIP054CancelRecovery("native gas KO");
				print("[VBR054] PERMANENT GAS KO id="+self+" hp="+GetProperty("HitPoints")+" order=before age="+gasAge+" nativeAge="+gasNativeAge+"\n");
				return;
			}
			local sleepMeta=IsDataSet("VIP054CandidateSleep")?GetData("VIP054CandidateSleep"):VIP054SleepMeta();
			if(IsDataSet("VIP054CandidateSleep"))ClearData("VIP054CandidateSleep");
			if(sleepMeta!=""){
				SetData("VIP054PermanentKO","sleep");VIP054CancelRecovery("sleeping NPC native KO");
				print("[VBR054] PERMANENT SLEEP KO id="+self+" meta="+sleepMeta+" hp="+GetProperty("HitPoints")+"\n");
				return;
			}
			local bonkAge=IsDataSet("VIP054BonkAt")?Engine.SimTime()-GetData("VIP054BonkAt"):-1;
			if(IsDataSet("VIP054BonkAt"))ClearData("VIP054BonkAt");
			if(bonkAge<0||bonkAge>15000){print("[VBR054] NATIVE KO UNCHANGED id="+self+" reason=BONK proof expired\n");return;}
			print("[VBR054] BONK RECOVERY CONFIRMED id="+self+" age="+bonkAge+"\n");
			VIP054StartRecovery();
			return;
		}
		if(Engine.SimTime()-GetData("VIP054Candidate")<750){
			SetOneShotTimer("VIP054MetaCheck",0.05);
		}else{
			ClearData("VIP054Candidate");
			if(IsDataSet("VIP054CandidateSleep"))ClearData("VIP054CandidateSleep");
			print("[VBR054] META KO REJECTED id="+self+"\n");
		}
	}

	
	function VIP054ClearPanic()
	{
		if(IsDataSet("VIP054FireMarker")){
			try{local o=GetData("VIP054FireMarker");if(Object.Exists(o))Object.Destroy(o);}catch(e){}
			ClearData("VIP054FireMarker");
		}
		foreach(k in ["VIP054PanicPos","VIP054PanicStep","VIP054FireOrigin","VIP054FireSource"]){if(IsDataSet(k))ClearData(k);}
	}
	function VIP054FirePanic()
	{
		if(GetProperty("HitPoints")<=0||Object.HasMetaProperty(self,"M-KnockedOut")||VIP054Held())return;
		try{
			local v=Object.Position(self),step=IsDataSet("VIP054PanicStep")?GetData("VIP054PanicStep"):0;
			local moved=IsDataSet("VIP054PanicPos")?(v-GetData("VIP054PanicPos")).Length():0.0;
			SetData("VIP054PanicPos",v);
			local away=vector(0),dest=null;
			if(IsDataSet("VIP054FireOrigin")){
				local d=v-GetData("VIP054FireOrigin");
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
			SetData("VIP054PanicStep",step+1);
			if(dest==null){print("[VBR054] FIRE PANIC NO ROUTE id="+self+" moved="+moved+"\n");return;}
			local o=0;
			if(IsDataSet("VIP054FireMarker"))o=GetData("VIP054FireMarker");
			if(!o||!Object.Exists(o)){o=Object.Create("Marker");if(!o)return;SetData("VIP054FireMarker",o);}
			Object.Teleport(o,dest,vector(0));
			local r=AI.MakeGotoObjLoc(self,o,2,2);
			print("[VBR054] FIRE PANIC RUN id="+self+" hp="+GetProperty("HitPoints")+" dest="+dest+" moved="+moved+" ret="+r+"\n");
		}catch(e){print("[VBR054] FIRE PANIC ERROR id="+self+" "+e+"\n");}
	}

	function VIP054CancelRecovery(reason)
	{
		if(IsDataSet("VIP054Due")||IsDataSet("VIP054Candidate"))
			print("[VBR054] RECOVERY CANCEL id="+self+" reason="+reason+" hp="+GetProperty("HitPoints")+" KO="+Object.HasMetaProperty(self,"M-KnockedOut")+"\n");
		foreach(k in ["VIP054BonkPending","VIP054BonkAt","VIP054Due","VIP054Candidate","VIP054CandidateSleep","VIP054CalmDue","VIP054WatchUntil","VIP054LastHurt","VIP054LastFire","VIP054FireWake","VIP054LastHP","VIP054LastAir","VIP054Hazard"]){
			if(IsDataSet(k))ClearData(k);
		}
		VIP054ClearSearch(); VIP054ClearPanic();
	}
	function OnSlain()
	{
		print("[VBR054] NATIVE SLAIN id="+self+" hp="+GetProperty("HitPoints")+" due="+IsDataSet("VIP054Due")+"\n");
		if(IsDataSet("VIP054GasSeen"))ClearData("VIP054GasSeen");
		if(IsDataSet("VIP054GasNativeAt"))ClearData("VIP054GasNativeAt");VIP054CancelRecovery("native slain");
	}
	function OnDamage()
	{
		try{
			if(message().damage<=0)return;
			local fire=message().kind==Object.Named("FireStim");
			if(fire){
				SetData("VIP054LastFire",Engine.SimTime());
				try{
					local c=message().culprit;
					if(c>0&&c!=self&&c!=Object.Named("Player")&&Object.Exists(c)){
						local v=Object.Position(c);
						if((v-Object.Position(self)).Length()<30.0){SetData("VIP054FireOrigin",v);SetData("VIP054FireSource",c);}
					}
					if(!IsDataSet("VIP054FireOrigin"))SetData("VIP054FireOrigin",Object.Position(self));
					print("[VBR054] FIRE SOURCE id="+self+" culprit="+c+" origin="+GetData("VIP054FireOrigin")+"\n");
				}catch(e){}
				if(IsDataSet("VIP054Due")&&Object.HasMetaProperty(self,"M-KnockedOut")){
					SetData("VIP054LastHP",GetProperty("HitPoints"));
					print("[VBR054] KO FIRE DAMAGE id="+self+" hp="+GetProperty("HitPoints")+"\n");
				}else if(IsDataSet("VIP054FireWake")){
					print("[VBR054] AWAKE FIRE DAMAGE id="+self+" hp="+GetProperty("HitPoints")+"\n");
				}
				return;
			}
			if(!IsDataSet("VIP054Due")||!Object.HasMetaProperty(self,"M-KnockedOut"))return;
			SetData("VIP054LastHurt",Engine.SimTime());
			print("[VBR054] KO DAMAGE id="+self+" kind="+message().kind+" amount="+message().damage+" hp="+GetProperty("HitPoints")+"\n");
		}catch(e){print("[VBR054] DAMAGE OBSERVE ERROR "+e+"\n");}
	}
	function OnMediumTransition()
	{
		if(!IsDataSet("VIP054Due"))return;
		try{print("[VBR054] MEDIUM id="+self+" from="+message().nFromType+" to="+message().nToType+"\n");}catch(e){}
	}
	function VIP054HazardCheck()
	{
		local now=Engine.SimTime(),hp=GetProperty("HitPoints"),air=-1,maxAir=-1,reason="";
		if(hp<=0){VIP054CancelRecovery("HP depleted");return true;}
		if(IsDataSet("VIP054LastHP")&&hp<GetData("VIP054LastHP")){
			if(!IsDataSet("VIP054LastFire")||now-GetData("VIP054LastFire")>750)SetData("VIP054LastHurt",now);
			print("[VBR054] KO HP LOSS id="+self+" from="+GetData("VIP054LastHP")+" to="+hp+"\n");
		}
		SetData("VIP054LastHP",hp);
		try{
			if(Property.Possessed(self,"AirSupply")&&Property.Possessed(self,"BreathConfig")){
				air=Property.Get(self,"AirSupply","");
				maxAir=Property.Get(self,"BreathConfig","Max Air (ms)");
				if(maxAir>0&&air>=0&&air<maxAir)reason="air depleted or recovering";
			}
		}catch(e){}
		if(!IsDataSet("VIP054LastAir")||((GetData("VIP054LastAir")<maxAir)!=(air<maxAir))){
			print("[VBR054] AIR id="+self+" current="+air+" max="+maxAir+"\n");
		}
		SetData("VIP054LastAir",air);
		// Keep the validated water/other damage guard. Fire alone does not defer wake.
		local quiet=4000;
		try{local f=Property.Get(self,"BreathConfig","Drown Freq (ms)");if(f>0&&f+1000>quiet)quiet=f+1000;}catch(e){}
		if(IsDataSet("VIP054LastHurt")&&now-GetData("VIP054LastHurt")<quiet){
			if(reason=="")reason="recent ongoing damage";
		}
		if(reason!=""){
			if(!IsDataSet("VIP054Hazard")||GetData("VIP054Hazard")!=reason){
				SetData("VIP054Hazard",reason);
				print("[VBR054] WAKE BLOCKED id="+self+" reason="+reason+" hp="+hp+" air="+air+"/"+maxAir+"\n");
			}
			return true;
		}
		if(IsDataSet("VIP054Hazard")){
			ClearData("VIP054Hazard");
			print("[VBR054] HAZARD CLEARED id="+self+" hp="+hp+" air="+air+"/"+maxAir+"\n");
		}
		return false;
	}

	function VIP054StartRecovery()
	{
		local hp=GetProperty("HitPoints");
		if(typeof hp!="integer"||hp<=0||!Object.HasMetaProperty(self,"M-KnockedOut")||GetProperty("AI_Mode")!=5)return;
		// Preserve native senses; never call EnforceCalm for a nonlethal BONK.
		VIP054Log("KO META START"); VIP054ClearPanic();
		if(IsDataSet("VIP054Due")&&GetData("VIP054Due")>Engine.SimTime())return;
		if(IsDataSet("VIP054Behavior")){
			try{Property.Set(self,"AI","Behavior set",GetData("VIP054Behavior"));}catch(e){}
			ClearData("VIP054Behavior");
		}
		if(IsDataSet("VIP054CalmDue")){ClearData("VIP054CalmDue");try{AI.SetMinimumAlert(self,0);}catch(e){}}
		foreach(k in ["VIP054DropTried","VIP054RepeatDropDue","VIP054UrgentWake","VIP054LastUrgentDrop","VIP054DroppedAt","VIP054StableSince","VIP054LastPos","VIP054WaitLogged"]){if(IsDataSet(k))ClearData(k);}
		foreach(k in ["VIP054WasCarried","VIP054ShiftTried","VIP054ShiftApplied","VIP054DropBaseZ","VIP054WatchUntil"]){if(IsDataSet(k))ClearData(k);} VIP054ClearSearch(); SetData("VIP054BonkPos",Object.Position(self)); VIP054Capture(); local delay=300;try{delay=Data.RandInt(180,420);}catch(e){print("[VBR054] RNG ERROR "+e+"\n");}
		// VIP054_TIMER_MODE:PRODUCTION
		SetData("VIP054Due",Engine.SimTime()+delay*1000);
		print("[VBR054] RECOVERY SCHEDULE id="+self+" seconds="+delay+" voice="+VIP054Voice()+"\n");
		foreach(k in ["VIP054LastHurt","VIP054LastFire","VIP054FireWake","VIP054LastHP","VIP054LastAir","VIP054Hazard"]){if(IsDataSet(k))ClearData(k);} SetData("VIP054LastHP",hp); SetOneShotTimer("VIP054HazardWatch",0.5); SetOneShotTimer("VIP054Wake",delay.tofloat()); SetOneShotTimer("VIP054Snore",(delay-8).tofloat()); SetOneShotTimer("VIP054Warn",(delay-5).tofloat());
	}
	function OnTimer()
	{
		local n=message().name;
		if(n=="VIP054VoiceProbe50"||n=="VIP054VoiceProbe250"||n=="VIP054VoiceProbe1000"){VIP054VoiceProbe(n);return;}
		if(n=="VIP054BonkVerify"){VIP054BonkVerify();return;}
		if(n=="VIP054BonkContinuity"){
			if(!IsDataSet("VIP054BonkAt"))return;
			local age=Engine.SimTime()-GetData("VIP054BonkAt");
			if(!Object.Exists(self)||GetProperty("HitPoints")<=0||IsDataSet("VIP054PermanentKO")||!Object.HasMetaProperty(self,"M-KnockedOut")||age<0||age>15000){
				ClearData("VIP054BonkAt");
				print("[VBR054] BONK CONTINUITY END id="+self+" age="+age+"\n");return;
			}
			SetOneShotTimer("VIP054BonkContinuity",0.1);return;
		}
		if(n=="VIP054PermanentCheck"){
			if(IsDataSet("VIP054PermanentKO")&&Object.Exists(self)&&GetProperty("HitPoints")>0&&!Object.HasMetaProperty(self,"M-KnockedOut")&&GetProperty("AI_Mode")!=5){
				print("[VBR054] PERMANENT KO CLEARED BY ENGINE id="+self+" reason="+GetData("VIP054PermanentKO")+"\n");
				ClearData("VIP054PermanentKO");
			}
			return;
		}
		if(IsDataSet("VIP054PermanentKO")&&Object.HasMetaProperty(self,"M-KnockedOut")){
			if(IsDataSet("VIP054Due")||IsDataSet("VIP054Candidate"))VIP054CancelRecovery("persistent permanent KO");
			return;
		}
		if(n=="VIP054Recapture"){
			if(Object.Exists(self)&&GetProperty("HitPoints")>0&&Object.HasMetaProperty(self,"M-KnockedOut")&&IsDataSet("VIP054Due")&&IsDataSet("VIP054UrgentWake")&&VIP054Held())VIP054Escape();
			return;
		}
		if(n=="VIP054GasVerify"){if(Object.Exists(self))VIP054GasVerify();return;}if(n=="VIP054SleepPoll"){if(Object.Exists(self)&&GetProperty("HitPoints")>0&&!Object.HasMetaProperty(self,"M-KnockedOut"))VIP054SleepSample();return;}
		if(n!="VIP054Wake"&&n!="VIP054Rebuild"&&n!="VIP054Restore"&&n!="VIP054Search"&&n!="VIP054Calm"&&n!="VIP054Observe"&&n!="VIP054Snore"&&n!="VIP054Warn"&&n!="VIP054Investigate"&&n!="VIP054RoutineWatch"&&n!="VIP054RiseSample"&&n!="VIP054MetaCheck"&&n!="VIP054HazardWatch")return;
		if(!Object.Exists(self))return; if(GetProperty("HitPoints")<=0){VIP054CancelRecovery("HP depleted");return;}
		try{
			if(n=="VIP054HazardWatch"){if(!IsDataSet("VIP054Due"))return;if(!Object.HasMetaProperty(self,"M-KnockedOut")){VIP054CancelRecovery("KO removed by engine");return;}VIP054HazardCheck();if(IsDataSet("VIP054Due"))SetOneShotTimer("VIP054HazardWatch",0.5);}else if(n=="VIP054MetaCheck"){VIP054ConfirmMeta();}else if(n=="VIP054RiseSample"){if(!Object.HasMetaProperty(self,"M-KnockedOut")&&!IsDataSet("VIP054Due"))VIP054Phys("EARLY RISE 250MS");}else if(n=="VIP054RoutineWatch"){if(!IsDataSet("VIP054WatchUntil")||IsDataSet("VIP054Due")||Object.HasMetaProperty(self,"M-KnockedOut"))return; VIP054Log("ROUTINE WATCH"); VIP054Phys("ROUTINE WATCH"); if(Engine.SimTime()<GetData("VIP054WatchUntil"))SetOneShotTimer("VIP054RoutineWatch",10.0);else ClearData("VIP054WatchUntil");}else if(n=="VIP054Investigate"){VIP054SearchStep();}else if(n=="VIP054Warn"){if(!IsDataSet("VIP054Hazard"))VIP054Warn();}else if(n=="VIP054Snore"){ if(IsDataSet("VIP054Due")&&!IsDataSet("VIP054Hazard")&&Object.HasMetaProperty(self,"M-KnockedOut")&&GetProperty("AI_Mode")==5)VIP054Sound("t1asleep","snore probe"); }else if(n=="VIP054Wake"){
				if(!IsDataSet("VIP054Due"))return;
				local remaining=GetData("VIP054Due")-Engine.SimTime();
				if(remaining>0){SetOneShotTimer("VIP054Wake",remaining/1000.0+0.05);return;}
				if(!Object.HasMetaProperty(self,"M-KnockedOut")){ClearData("VIP054Due");return;}
				local p=Object.Named("Player");
				VIP054Escape();
				if(!IsDataSet("VIP054Due"))return; if(!VIP054Held()&&VIP054HazardCheck()){if(IsDataSet("VIP054Due"))SetOneShotTimer("VIP054Wake",0.5);return;}
				local stable=VIP054Settled();
				local grace=IsDataSet("VIP054UrgentWake")?0:(IsDataSet("VIP054DroppedAt")?3000-(Engine.SimTime()-GetData("VIP054DroppedAt")):0);
				if(!stable||grace>0){SetOneShotTimer("VIP054Wake",0.2);return;}
				if(IsDataSet("VIP054UrgentWake"))print("[VBR054] RECAPTURE WAKE SAFE id="+self+"\n"); print("[VBR054] SETTLED id="+self+" dropElapsed="+(IsDataSet("VIP054DroppedAt")?Engine.SimTime()-GetData("VIP054DroppedAt"):-1)+"\n");
				if(IsDataSet("VIP054StableSince"))ClearData("VIP054StableSince");
				if(IsDataSet("VIP054LastPos"))ClearData("VIP054LastPos");
				if(IsDataSet("VIP054LastFire")&&Engine.SimTime()-GetData("VIP054LastFire")<3000){SetData("VIP054FireWake",true); print("[VBR054] FIRE WAKE ALLOWED id="+self+" hp="+GetProperty("HitPoints")+"\n");} VIP054Phys("GROUND KO"); VIP054NormalizeGround(); SetData("VIP054StandBaseZ",Object.Position(self).z); VIP054Log("BEFORE WAKE");
				local b=GetProperty("AI","Behavior set");
				if(typeof b=="string")SetData("VIP054Behavior",b);
				Object.RemoveMetaProperty(self,"M-KnockedOut");
				if(Object.HasMetaProperty(self,"M-KnockedOut")){ClearData("VIP054Due");return;}
				Property.Set(self,"AI_Mode","",3);
				ClearData("VIP054Due");
				if(IsDataSet("VIP054UrgentWake"))ClearData("VIP054UrgentWake");
				if(IsDataSet("VIP054LastUrgentDrop"))ClearData("VIP054LastUrgentDrop");
				VIP054RebindCreature(); VIP054Phys("JUST STOOD"); VIP054Log("STAND");
				
				SetOneShotTimer("VIP054Rebuild",1.0); if(IsDataSet("VIP054WasCarried"))SetOneShotTimer("VIP054RiseSample",0.25);
			}else if(n=="VIP054Rebuild"){
				if(Object.HasMetaProperty(self,"M-KnockedOut")||IsDataSet("VIP054Due"))return;
				if(!IsDataSet("VIP054Behavior")){SetOneShotTimer("VIP054Search",0.5);return;}
				local b=GetData("VIP054Behavior");
				local alt=b=="Human with sword"?"Human with bow":(b=="Human with bow"?"Human with sword":(b=="Human unarmed"?"Default":(b=="Default"?"Human unarmed":(b=="Human with hammer"?"Human with sword":(b=="Human spellcaster"?"Human unarmed":null)))));
				if(alt==null&&typeof b=="string"&&b!=""&&b!="null"){
					// Preserve explicit mappings; unknown human behavior gets a neutral restart.
					alt="Default";
					print("[VBR054] GENERIC CREATURE REBUILD id="+self+" original="+b+" alternate="+alt+"\n");
				}
				if(alt!=null)Property.Set(self,"AI","Behavior set",alt);
				print("[VBR054] BEHAVIOR REBUILD id="+self+" original="+b+" alternate="+(alt==null?"none":alt)+"\n"); VIP054Log("BEHAVIOR SWITCH");
				SetOneShotTimer("VIP054Restore",0.35);
			}else if(n=="VIP054Restore"){
				if(Object.HasMetaProperty(self,"M-KnockedOut")||IsDataSet("VIP054Due"))return;
				if(IsDataSet("VIP054Behavior")){
					Property.Set(self,"AI","Behavior set",GetData("VIP054Behavior"));
					ClearData("VIP054Behavior");
				}
				Property.Set(self,"AI_Mode","",3);
				VIP054Phys("BRAIN RESTORED"); VIP054Log("BRAIN RESTORED");
				SetOneShotTimer("VIP054Search",0.1);
			}else if(n=="VIP054Search"){
				if(Object.HasMetaProperty(self,"M-KnockedOut")||IsDataSet("VIP054Due"))return;
				if(IsDataSet("VIP054FireWake")){if(IsDataSet("VIP054LastFire")&&Engine.SimTime()-GetData("VIP054LastFire")<3000){VIP054FirePanic();SetOneShotTimer("VIP054Search",2.0);return;}VIP054ClearPanic();ClearData("VIP054FireWake");print("[VBR054] FIRE PANIC END id="+self+"\n");} if(AI.GetAlertLevel(self)<3){AI.SetMinimumAlert(self,0);AI.SetMinimumAlert(self,2);} 
				if(IsDataSet("VIP054DropTried")){ClearData("VIP054DropTried"); print("[VBR054] ESCAPED id="+self+"\n");} VIP054Log("SEARCH");
				SetData("VIP054CalmDue",Engine.SimTime()+20000); VIP054SearchStep();
				SetOneShotTimer("VIP054Calm",20.0);
				SetOneShotTimer("VIP054Observe",5.0);
			}else if(n=="VIP054Calm"){
				if(Object.HasMetaProperty(self,"M-KnockedOut")||IsDataSet("VIP054Due")||!IsDataSet("VIP054CalmDue"))return;
				local rem=GetData("VIP054CalmDue")-Engine.SimTime();
				if(rem>0){SetOneShotTimer("VIP054Calm",rem/1000.0+0.05);return;}
				ClearData("VIP054CalmDue"); VIP054ReturnRoutine();
				VIP054Log("RELEASE");
				SetOneShotTimer("VIP054Observe",5.0);
			}else if(n=="VIP054Observe"){
				VIP054Phys("OBSERVE"); VIP054Log("OBSERVE");
			}
		}catch(e){print("[VBR054] TIMER ERROR id="+self+" "+e+"\n");}
	}


}
