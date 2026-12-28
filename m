Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439950;
	b=fKF+UytynewYIMb5Dbvh/K/KQHvYXHhae3DRCCO9Rym8aobyDl7vH/jYGJ85EqaArdyZ
	 k65VH/Ro3uv3Lzz1jwO73EfObUS5E1F7utNfjxV3vfZcropbkAVCDnFMFJ+FQ0DQg3ZLV
	 aXfWxPjA/vqhKmQIxBLfZadx7MnQTG4KPdqGzM/KozfANbKFw5rk5pDQsRKTmZhKcx1C5
	 rpRYGcXF+z1kJy3ebgUWNFKJkaIFi6/GbebiRhNZnwpbOLJSGvg6GCn8aOk6HzOxPYovx
	 5QTVpfspq9p+vGJIhu4A/oIGcZ6G55znNmCSRVLIX1v7boXqG7byN/Kb3shjwYOxb3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pyq+7XpS7LxcMRByFTV8DSLoZMK9b/SsGrngEIFqysE=;
	b=4XlIozmJVcrNVVGDc6L5seXKDGQq4c8wKO7FmlL5yx2Vtz+/eV6Rj3198zkyO7H20oDP
	 EbRl5MgmaU5meVTGAgv5IQJxU3kxVj6sldhNI4717HMAngkeVFpGevqXl2Yp/95HbTvaE
	 dDg+SPbUS1z4fKoGL7e9CFEazqZZK8lLbeqHJhoyUH6VRb3OhKCDxiJDBGTtTF+jGa5xj
	 Pq0abJz4UE2lhcg2LJ1hpb/DFIbCKXU1SsoOOtmlMCtuzSpB5vxkS5hPkppSpmiD/UPHH
	 khYTQVSfcX/fxyB1EvLparF13tWoFGN4vxiip1P7YUtLd13sMPSZjzdDh4f4DIJ1TYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+pDgu27;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MsZ/rRYw";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3529606A68B
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3529606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+pDgu27;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MsZ/rRYw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pjAu1010760
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:39:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pyq+7XpS7LxcMRByFTV8DSLo
	ZMK9b/SsGrngEIFqysE=; b=V+pDgu27cjtWUeYHeUC3NnHU2ajeDMu0ok/WrhRW
	WC6vf+9Ndbe+KbGz49Ci3TELmICM4RdoNSQoSQbNQBfWuZF/qo7jcybrYPAshLuh
	1NsPPZarBAnkroRYjph56YkXZspU9UckO/AFwPJ65nbpVlZBEH4PQc8QohW7zidK
	baSxaCpFd5ZyEJ+sDk2qgzGK3dLjcZj+OKTycK03lYvcRUdPd/x7/QQwE6YQGWXY
	7HW2b6/xMFQj+Nx20qkmKbFbg1jWFCSu1q7ed7PSbmB7hyeHLlPr5ZYOZpd2R2ko
	j2wVlDeNLkUD9hcrkHQMhJxEEHfxFdwiXfGR0nj5tPGg6A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9v3yv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:39:07 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so4084022b3a.0
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 22:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798439947; x=1799044747; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pyq+7XpS7LxcMRByFTV8DSLoZMK9b/SsGrngEIFqysE=;
        b=MsZ/rRYwWXeLL1EeSRo56tBxAPZmS84NefP3xywhHuYjQgGK17RNWxpBIr1s1HcURB
         dCXWoAcUMSrho7Jr2qygPbBIcqz1dOfHqKWOKKTjxzh89JXOaHCGLDC0Ogvu2AqPz0/0
         waArLldlXoQY+ik5khd010ckVhMNu5QDICkmK/GTeLO6g8INkyqUq2m/aHFBf9/WKMnN
         qA/vDvOXYwguKNve4NErpGAAgt9BlqqI4W2L3DRU9lRe4KTvLBQQ55REdq5K/SYUA3rU
         kmLTbvLyo/yn6hhT2Q3dlpTo92fhdE/Y488g9KBKH6aJW3lA/Gf/4kyRcIWfbVCyxCZu
         kp5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439947; x=1799044747;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pyq+7XpS7LxcMRByFTV8DSLoZMK9b/SsGrngEIFqysE=;
        b=lPaPbl20g5756DCXyk7OnjBjpbJsmkcDO3i/NTcGgIm6hpLToDqSTuS+hE4VzrpX3J
         FmcZXTvbOhE0SUDGgQp/l/xRCwCwd72mzFnRG2uwhVRxZjgVtBkDbwBXal+d252n7UNe
         pf3S7WsewjVRwhcPGZ+5EFlxloII/Anvu1NjvCtdD5cYAfTUdTkg8UWHNjNNZ4bT8+QG
         4kyAy/NEZBRjBSvR7MWAo/s1fMf1s0RmgX4HiBioGcJeBjcx1RRS03vGh0W6ka0TS94b
         FjGO2toL9IUa43oiIjVVajXE3UKYgaleZaZJx5Cy2hA2VJeVDCrHXVxKWlwC5P6QjtqS
         OSSg==
X-Forwarded-Encrypted: i=1; AL+hErGbUltsdNrcg5b5Zb19uzmLIF1JS4zzKevNZaWjzaXzkjH6c71xCVLeOFrS9HiJNrY+j1WdLQsIzw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRWdZrtXh1DSmndUjrIycBPNYwj9HZH7vkAmax/wfg5t/E7j5q
	JkQYDfRHSVOYRo4SnZJU16kiRAfsz95Rca/kivAuv3d4GJ0U8juzJ8s2cLEWyLl3uNc7ZxVx3FP
	jaXHquLC9l+0Rdas0BkDFl2vp68KVLrVgD8YhIYs5L998eI7YPGWa4oUSi/r1Qw==
X-Gm-Gg: AZFdTZcQE+v4+E5IPQ2GRYC+rfecs3cOPbYx0PfYlxXq/6SYSRCUEwSfugCbknCow22
	D9BHolxrWgwgqQy9L3QrhM/VuNC6K9qCpXGeedPkqmBfdsPAqiwknFr04Vz6/E947UPEEowr0Tk
	kqoFFJiuxJG9hlRNGn1JfWXlDslYwjNj5cPGR0EVEDDNkkeXCS0zJOzEmpOl556re6LWW2J9S0J
	1uMuKTeJE2Epi0NNDRLnC2NL7dKSMKsEFlnM/FagljfcKA9UbVcfZfuutsImRPkYfbj9CWwgCKJ
	trZ2IFGOGqIADe9Nxz4RZqzszAAd2ASMTRTpU6FoEosDYPMeCa2+u7ihASaBoltsJIt/1YWD02d
	D/WGvgDXmXW9Fq1H4ddtCZK0PrF6Ij7sCXmgSfdrlGaSSU8vYabWyQ5ax/QCDNUTBMKMlbtdbaa
	59Ty9CVvYl4KuX9gz+3KuKG6aofcS6DILyaSXzcmx1i/2P0Hs8Fx3wdcV8zfyLX+47RpuiO+BBI
	w==
X-Received: by 2002:a17:902:f651:b0:2f5:3bfb:320 with SMTP id d9443c01a7336-2f772339366mr147446815ad.41.1798439946532;
        Sun, 27 Dec 2026 22:39:06 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2f5:3bfb:320 with SMTP id d9443c01a7336-2f772339366mr147446645ad.41.1798439946064;
        Sun, 27 Dec 2026 22:39:06 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7fcc0bb6esm35212975ad.4.2026.12.27.22.39.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:39:05 -0800 (PST)
Date: Mon, 28 Dec 2026 12:08:58 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Christian Loehle <christian.loehle@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v6 2/3] arch_topology: seed capacity_freq_ref with
 highest available frequency
Message-ID: <azIEAr81fGR_UYdZ@hu-anancv-blr.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com>
 <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b32040b cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=y51DmutGtJDRH6Z8kE4A:9
 a=CjuIK1q_8ugA:10 a=IoOABgeZipijB_acs4fv:22 a=cvBusfyB2V15izCimMoJ:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: f-yuaF4ZJYuohTJ9sn1uDnYTuf0HLkHp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfX9U2A2KAFiTNt
 Lpn3T/q5gNCsXnyo5Q5TH+ptlHdWrp7YDYBjHt2ezy+n/p6Aqz2DKmJmuegoir0X2XgQRRv1jYM
 4S7nqEY2Ak5DYyciy74FMQXHZlc3IKK6wipThHOa2ORjXpK8wR/oFifHS7VF1EqJO6SF2vy7e5h
 7bntVOMrXMIhZhs8ChziOY2jXwxklgnFzBgNs35zbqWCLtNeruOMyWMlRTadphA1XTEjsQVBYQ3
 SOPgDwbUiib190KhMfAWM+zCdzEZaifWW+nFWltAjhzBKPh5kjhMyNDKZ6aFWfhpz0AdKIwtC6M
 OzRIR0BUWj+6aZiDEf1YwYqHp8lbJHxgqBLN/Hytu1osrpti7xN94I5n8ygJcoineA6CIaNW+fw
 0ztZOzolaeOQGmOfIzfSEmh4oTrQkfiVh9ej5+FDF82lpDHalrWQbAi8mnLPI7DnTK/prIZd0Mn
 YrjDjFl9+usf16e5W/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNSBTYWx0ZWRfX9sD5ZCgKxgAw
 QGLPGayyzVRyX2rga7U1uAIW3Vd60jYYi8DW2CQHuNHniz1x0ETQVK+8bHYa+/UAUene+H0Lnk2
 nVHlxbsp8lXLG2+fGK6BRA7jbg9Jc/A=
X-Proofpoint-GUID: f-yuaF4ZJYuohTJ9sn1uDnYTuf0HLkHp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280025

Hi Christian,

On Thu, Dec 24, 2026 at 12:20:45PM +0000, Christian Loehle wrote:
> On 12/24/26 09:03, Ananthu C V wrote:
> > capacity_freq_ref, the per-CPU frequency-invariance reference used by
> > schedutil, is seeded from policy->cpuinfo.max_freq at policy creation.
> > If boost isn't enabled yet at boot, max_freq reflects only the
> > non-boost ceiling, so capacity_freq_ref never learns about boost
> > frequencies for the policy's lifetime. Enabling boost later raises
> > policy->max, but capacity_freq_ref stays stale, leaving schedutil
> > unable to scale utilization or target a frequency above the non-boost
> > maximum.
> > 
> > Seed capacity_freq_ref with the highest available frequency regardless
> > of whether boost is enabled. Runtime enforcement, still handled by
> > policy->max, is unaffected.
> 
> I think this deserves a small addition to
> Documentation/scheduler/sched-capacity.rst
> 
> This also changes the original CPU capacities on systems where
> the relative boost headroom differs between clusters, even if
> boost is never enabled (as discussed).)
> 
> Maybe something like
> "The reference frequency includes boost frequencies present in the
> frequency table, regardless of whether boost is enabled at boot.
> This ensures that CPU capacity, frequency invariance and schedutil
> use a consistent reference across changes to the boost state."
> 
> When boost is disabled, the resulting reduction in available CPU
> capacity is accounted for through cpufreq pressure. The original
> CPU capacity remains unchanged."

That's a reasonable suggestion, let's see what the scheduler maintainers
think of it. Any comments, Vincent?

> Documentation/devicetree/bindings/cpu/cpu-capacity.txt
> already implies what this patch is doing
> "At boot time, the maximum frequency available to the cpu is then used to calculate the capacity value internally used by the kernel."
> Although arguably even that could be clarified now.

I am a bit split on this one. Technically, the description says everything
correctly, as we are now trying to use the actual max freq to calculate
everything. But then again, if that frequency is "available" is the question
there. I suppose the current description is not wrong, as you alreay said,
so maybe let's leave it for the time being.

> > Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> > ---
> >  drivers/base/arch_topology.c |  3 ++-
> >  include/linux/cpufreq.h      | 14 ++++++++++++++
> >  2 files changed, 16 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
> > index e51fc9f5e976..dd5bd1b73c43 100644
> > --- a/drivers/base/arch_topology.c
> > +++ b/drivers/base/arch_topology.c
> > @@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
> >  	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
> >  
> >  	for_each_cpu(cpu, policy->related_cpus) {
> > -		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
> > +		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
> 
> nit: I don't see why this needs to be in the for_each_cpu()?

Thanks for nitpicking here xD I actually calculated the max seperately and
used here first, and then dropped it thinking "maybe I shouln't just convolute
this area" (it adds like 2-3 lines). What I didn't think of when dropping it
was, what was supposed to calculate the max once and use it now calclates it
for every cpu! So yes, thanks for bringing it to my attention again.

> > +						      cpufreq_frequency_table_max(policy));
> >  		freq_inv_set_max_ratio(cpu,
> >  				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
> >  	}
> > diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> > index 17beab6eac69..67629bcab646 100644
> > --- a/include/linux/cpufreq.h
> > +++ b/include/linux/cpufreq.h
> > @@ -1113,6 +1113,20 @@ static inline int cpufreq_frequency_table_target(struct cpufreq_policy *policy,
> >  	return idx;
> >  }
> >  
> > +static inline unsigned int cpufreq_frequency_table_max(struct cpufreq_policy *policy)
> > +{
> > +	struct cpufreq_frequency_table *pos;
> > +	unsigned int max_freq = 0;
> > +
> > +	if (!policy->freq_table)
> > +		return 0;
> > +
> > +	cpufreq_for_each_valid_entry(pos, policy->freq_table)
> > +		max_freq = max(max_freq, pos->frequency);
> > +
> > +	return max_freq;
> > +}
> > +
> >  static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy *policy)
> >  {
> >  	struct cpufreq_frequency_table *pos;
> > 
> 
> Another nit, given this is the big behaviour change, I would've swapped it with 3/3.
> Arguably we could also add:
> Fixes: b3edde44e5d4 ("cpufreq/schedutil: Use a fixed reference frequency")

I don't really think we should add a fixes, but I do agree with swapping it with
3/3. I was thinking the same and the reason is what Zhongqiu has mentioned in
the thread. This one will bring up the stale pressure problem, so ordering wise
it is better to never bring up that issue at all.

> Most of my comments are nits, the actual change is the right direction FWIW,
> so even if we will add the rest later on:
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> Tested-by: Christian Loehle <christian.loehle@arm.com>

Thanks, I'll keep them for the next revision then :)

> There's also an almost philosophical question about what to do with PELT values
> (at least they will decay soon) from a 'previous scale' but also UCLAMP values (which may refer
> to the 'old scale' indefinitely now).
> Let's leave that for another time/patch though.

Best,
Ananthu
