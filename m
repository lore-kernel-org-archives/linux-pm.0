Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292179;
	b=mY20K+oeCOfrhxl1R8CMfWKJV1amd92J8GV63t/5bV9dXiYPpv0C+CUZ/unVNue0sqL2
	 iEfwL5WMTkXcZgZO9Imb9fCJ2InDyzsUVnIr1zV0C1kdZPYz8cT9MHRL3gvLz2MvSJZZn
	 JmWrc12FjYVFL2/qmDjdBxs/ChQkqmpEtNZSYhJMUoO8ibiHcj+D/6kkpxOwAVsVBPKJ1
	 TRYmnBpRyYORD6MuVVEpGe2oExL+Vw5IOsfykugEYup0Z3l9FeytqC8TR5PgTbw8da9tV
	 rn/b9AvpQYDNMsA9N9ebN/mBtai8BzkF/aOzYbxgOVzTsqkg1llpiITe/Eble7I6ewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=;
	b=jSYZeYhnvCNHxVwFbpx1JVUhl8y6Be8mejB8NAbRiF+2aIoKM2bHsQEYTbnUPV5AJc0U
	 HnUfVKlXATcQEYxFVfSJNdTHvb1cPrxAs4mtitbB2BqZ1jHQDnDZ7AhcvQWR6EmFvi0kN
	 M20qgUqip+ozw2RIjFpskZqXLA5AXDVzxNH62D0Vbm2aMVHIVxEqaUiQ2bIv/pYbXRfY1
	 aQAXxiAjFLI0R7kKvuJzT2bKdxT7mknLpb1xVN1dEycf5P+BvEt4c7vJhWpFepWQBJBSX
	 8rglc5v8axaUqV1FU68btuN1Lfe+rzyfbMTrBGo+/5StShHfioOkEVI2fEPtVExVErQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo20ZicU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Es0YPL9U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4747606A31F
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 13:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4747606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo20ZicU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Es0YPL9U
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD6m8X3406826
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 13:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=; b=Lo20ZicUOe5FqcfH
	Pjf8z8/FRyyqGWnBAkEd53c/umS5JfIHQPLbV3CQDuFteHlmwjQnjnOUx+eMcKJ1
	34tStNM5K9TVlnl1jsc42nmyZmcDGKe8ufnhZIu8Pa8CjeNCkyag67JL30r5ckoe
	XHxs2ud4654BXuBtiU0N2MOmZQiDEhHHbOuHyzPgyRkNMk7vm7GH04eukYs9ziB3
	C3bIMTFk/IIoLSu46S+Ddmr1MZ1D5OxJii7E7tmWD1n33L43xyZjEEU5uzM+4PmK
	RHM9dxTDo9RGe/r6f6FlqhQO0G0XtCfLfh1EO/L1INm/UCMlPy9BupAOlEHX0M0r
	9mfYRw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns0rrq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 13:36:17 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso4469717b3a.3
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 05:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798292177; x=1798896977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=;
        b=Es0YPL9UZ7NXIDJ7ROxs+iQLkj5eEOceXk1iz4irxc5n4NF0lycdo1o6Px8I28tc0m
         +pM0zRL2KaKTYl+Z9ml+uWZpAffFQXxJ9TqNZ1ZqhLTNEZf7ToS3bSG6GnES3rm+klU7
         leia3KiAP6yjl4t+EgYUY4PyUBgqOVVztDU8JYJ75JGzgg7bV9XLMEN9WmtZenqT/9Pp
         I0AQWiCxxLgLKE3P2faSRvLv8mga1kMQ374yqBldTrMLX9FxbQw5O47a02mD05GzIeXj
         beEyzEyuQQh5Xq2rfiF/AK/5+hY2fc032iFPEpuJl+ZgPEN6r1/K66rty0LNM8swaPrJ
         dWsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292177; x=1798896977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06+A+0lG1U8aReaExZv6+g3dQjGTYejb+4VFVxKBqxM=;
        b=nxtfSe/PdqfZBdCpSLvJ1BuxWnfmtmznju8vDg94MJPFJFk0IpFELUmicQbJaSvjKr
         qPixnz9qVptOLDjRndY6/53VyY9yzdeod7/Pbr4snwG4ICQIPKlA22n6s4Wa15WSoC3h
         nZ5Fm+l7CWQbqbvssoNBqLBRKOeXvuUvd0K8C2tTKnGAm1/+F92nE0Ai45eM+INkCYp9
         7mwTKkfmtrZN97+zyh3tPxcvYaxL5X8oJUjcsWcMMe3DALCMaZM3i1KGguflBEgjs3IR
         /0R/G0SyIFAtt4/9Cax0swu4ckvLS+hWOLXc+smZ+2jxyXQ4jBPeROipRue++Mkm0sCu
         vybg==
X-Forwarded-Encrypted: i=1; AL+hErEvK1IliPpDsfwbum7g7E9SW1bTd9yak7PL8BqMlWxUd4D7e7iMsCzlROWmRx+ms0hNJfFipjlo8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFaZtkTU4sWD/nCce2Xto0M7a8eqZvQdODP69DlEKjTWuehxSp9
	+FaieFK4eXEM4OlkFa3nGLQfXAnkXqlsfZKUP3/bb0PSrmiDjs8QNgpQkMg1hjdDO8EW6kloscc
	aK4/3dW25o2gvW8+XTWyElirjHoB1UNIw3XK7gRu40iXmDPMpNlzx+fe59/cJxg==
X-Gm-Gg: AZFdTZeIF+7K1ATn2XQ4/f89HpZDw4FyVshrggsL4cy8wZRLzDL6EkBtNQwQblVM1qF
	Lu05vmCxn8wkKHzJWhR1lrS6YKDk/ho4itep9cE8/KnwZ0YhxOlCv4pfZhsIn1Vwnlj5UBrxFcU
	LtMqLzPYQaGHg25BtjFcoY+Bnr3I8JmmxRWC8tUCns+RE9eZg197hYDKpcIBpovZKe3Upu630EK
	m/jb2Loj6m407/o4RmZvQ5tmKifENHvFaBWeUbykfNpZDhJFnaBk0iiMN/aX+2aW/1eVhtLSPyA
	Ytria/8czXHNZlyI/aB5jlEHxm3g39A2msFxrBkqKaCHliiNurCymVIelzblSje5DGapMYwdaQS
	ZmUZj0pq3mh5Xam70TWxvJVOG3o6+VSlLzwAtm6K5zitFvk+V5eSnIj96YA5wRXCVkrxjDoN82H
	9gdkYZ85CDQ2K25mNjKMZ5OAgiEBw/+mOcUKS9flcF
X-Received: by 2002:a05:6a00:4481:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8f274d739ddmr10752257b3a.32.1798292176565;
        Sat, 26 Dec 2026 05:36:16 -0800 (PST)
X-Received: by 2002:a05:6a00:4481:b0:874:705d:f63e with SMTP id d2e1a72fcca58-8f274d739ddmr10752218b3a.32.1798292175746;
        Sat, 26 Dec 2026 05:36:15 -0800 (PST)
Received: from [10.133.33.5] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16514500b3a.53.2026.12.26.05.36.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 05:36:15 -0800 (PST)
Message-ID: <9d389bdd-73d3-4091-9765-59e75f4557be@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 21:36:08 +0800
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/3] arch_topology: seed capacity_freq_ref with highest
 available frequency
To: Christian Loehle <christian.loehle@arm.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com>
 <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <43d7bd03-2c17-4f8e-b9c5-1b39a90451a4@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfX8UNRP33zS4kU
 nBHbN4a9TXgyZREWwjQOjphWpt4X8KGxF5VqGfUi8sCmKKrg0os7NZuYVT9Tjl/FtnnbZuQYtdQ
 9DLZ2Khk375p/cq9LPU3O4Lo20qqaTc=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b2fc2d1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=lb8xluMMaiPwykRkg34A:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: -U0BNOnMmTHzaitnT8ynDOTU7XO8x5Dl
X-Proofpoint-ORIG-GUID: -U0BNOnMmTHzaitnT8ynDOTU7XO8x5Dl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NCBTYWx0ZWRfX1AGjRJ06Teuj
 hdvd3MmHTFVdMLtJWWeF9UxqA6ZbWyAMF+8uGWHRl4+fynsL2d/B5xzHnEte9NOyTpaw72rJjcV
 QB3auihUvVGRcRoxdm9905RRRm+THLS4rzP3MgTLkO90CABN187TSI/VLlcViIePxwOlC2/vucc
 wrm8hDmSKm96wgEMp7biy9x49nOrwme3eQoW3p+X66bPhhm4jkkN8cjQGHDnN7s+hVauJOjR+EP
 +RkY+mxcBItqj1CXKhonBdAceH6y4GL98A7xp9mPce+lONwfLl2j6I762zSJ16GLUNxsGdkAfO6
 nwL1qivVmf4Jby53X+t4tgNFhK/2p8DN4SXHpjMfbN2YG2vooLKe2wMtO2ur7aYlKhp6dXRUMfY
 H0MWpo8MNVTDpxgop4C83GSnPylt3phNV1X7nmHMBPyH6v2hXt2fLpKmrW9IFzTqNgfqlh8fokt
 hKr3/q4QKpIcnstQfNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260054

On 12/24/2026 8:20 PM, Christian Loehle wrote:
> On 12/24/26 09:03, Ananthu C V wrote:
>> capacity_freq_ref, the per-CPU frequency-invariance reference used by
>> schedutil, is seeded from policy->cpuinfo.max_freq at policy creation.
>> If boost isn't enabled yet at boot, max_freq reflects only the
>> non-boost ceiling, so capacity_freq_ref never learns about boost
>> frequencies for the policy's lifetime. Enabling boost later raises
>> policy->max, but capacity_freq_ref stays stale, leaving schedutil
>> unable to scale utilization or target a frequency above the non-boost
>> maximum.
>>
>> Seed capacity_freq_ref with the highest available frequency regardless
>> of whether boost is enabled. Runtime enforcement, still handled by
>> policy->max, is unaffected.
> 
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
> 
> Documentation/devicetree/bindings/cpu/cpu-capacity.txt
> already implies what this patch is doing
> "At boot time, the maximum frequency available to the cpu is then used to calculate the capacity value internally used by the kernel."
> Although arguably even that could be clarified now.
> 
>>
>> Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
>> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
>> ---
>>   drivers/base/arch_topology.c |  3 ++-
>>   include/linux/cpufreq.h      | 14 ++++++++++++++
>>   2 files changed, 16 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
>> index e51fc9f5e976..dd5bd1b73c43 100644
>> --- a/drivers/base/arch_topology.c
>> +++ b/drivers/base/arch_topology.c
>> @@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
>>   	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
>>   
>>   	for_each_cpu(cpu, policy->related_cpus) {
>> -		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
>> +		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
> 
> nit: I don't see why this needs to be in the for_each_cpu()?
> 
>> +						      cpufreq_frequency_table_max(policy));
>>   		freq_inv_set_max_ratio(cpu,
>>   				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
>>   	}
>> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
>> index 17beab6eac69..67629bcab646 100644
>> --- a/include/linux/cpufreq.h
>> +++ b/include/linux/cpufreq.h
>> @@ -1113,6 +1113,20 @@ static inline int cpufreq_frequency_table_target(struct cpufreq_policy *policy,
>>   	return idx;
>>   }
>>   
>> +static inline unsigned int cpufreq_frequency_table_max(struct cpufreq_policy *policy)
>> +{
>> +	struct cpufreq_frequency_table *pos;
>> +	unsigned int max_freq = 0;
>> +
>> +	if (!policy->freq_table)
>> +		return 0;
>> +
>> +	cpufreq_for_each_valid_entry(pos, policy->freq_table)
>> +		max_freq = max(max_freq, pos->frequency);
>> +
>> +	return max_freq;
>> +}
>> +
>>   static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy *policy)
>>   {
>>   	struct cpufreq_frequency_table *pos;
>>
> 
> Another nit, given this is the big behaviour change, I would've swapped it with 3/3.

+1. Besides the big behaviour change, there is also a bisect reason to
swap them: this patch is what makes the stale pressure Dietmar reported
on Juno (102 instead of 79 [1]) visible, and 3/3 fixes it, so with 3/3
first no commit in the series should be left with the stale value.

[1] 
https://lore.kernel.org/all/2f7f671e-eace-4a6b-8a0b-20151f81d34d@arm.com/



> Arguably we could also add:
> Fixes: b3edde44e5d4 ("cpufreq/schedutil: Use a fixed reference frequency")
> 
> Most of my comments are nits, the actual change is the right direction FWIW,
> so even if we will add the rest later on:
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> Tested-by: Christian Loehle <christian.loehle@arm.com>
> 
> There's also an almost philosophical question about what to do with PELT values
> (at least they will decay soon) from a 'previous scale' but also UCLAMP values (which may refer
> to the 'old scale' indefinitely now).
> Let's leave that for another time/patch though.


-- 
Thx and BRs,
Zhongqiu Han
