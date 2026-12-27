class LegitBackstab extends SqRootScript
{
	function EnforceCalm()
	{
		SetProperty("AI_AwareCap","Discharge time 1",0);
		SetProperty("AI_AwareCap","Discharge time 2",0);
		SetProperty("AI_AwareCap","Discharge time 3",0);
		
		SetProperty("AI_Vision",0);
		SetProperty("AI_Hearing",0);
		
		SetProperty("AI_InfOtr",false);
		
		SetProperty("AI_AlertCap","Max level",2);
		
		if(Object.Exists("M-KnockedOut"))
		{
			if(Property.Possessed("M-KnockedOut","AI_BcstSet"))
				Property.CopyFrom(self,"AI_BcstSet","M-KnockedOut");
		}
	}

	function OnKnockoutStimulus() {}
	function OnDamage()
	{
		local hp = GetProperty("HitPoints");
		local cur_alert = GetProperty("AI_Alertness","Level");
		
		//"These creeps aren't gonna blow up my cover. But only if I can kill them without them noticing me."
		if(hp <= 0 && cur_alert <= 1)
			EnforceCalm();
	}
}