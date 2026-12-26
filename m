Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293535;
	b=NDpvoDOiV6hjZzBjtX9Bx1r8KZuTrSpBCJXEyE8vIHvLitVtolyCynRCXvNDodtQUfad
	 u/zv5QTQRqjeE+4vZGSms1wV4fdpE4uikYOzvBkaDHOfvPaPhax5bgS2RLQRPJM4Sj0/z
	 IZBkrSk266jAs+CJSLbbv0aywdkkHu4aMVyN+TuUZFP4QWoF8XSkthhc799UB3HsC/6w1
	 yEJUwI14SIbpOJuSs3mz6HZdsWfEClxQUjOLqyHbK2PLnlxZx20t65f7MmD0RK0aSZYVW
	 fiObA3rtwrf8SK7kh5zxRUmJm6qYjDUQ1rCMcd1b1B4mypmW2pwwSiKolm+coPqpQJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=;
	b=l1wf6LDyltosTcrPv1ExRD37vXU6IsrQ6A4/2X++d2IB78hdmIhX12MNQFx2Oz+tZpeb
	 RHvtGr9MJCoUm+cF2282UvUzoc0QS99wo1ztdnWMGTuIF6M0vs+zXtyzdDxeGX3DPmfsm
	 6iB0jhzu8OMudxH6dNSi+KjiShRswZUWC1k60GYKcgggHUItCmXO6wXSs0QyQKFNzfrve
	 9UFe+uGYQB+x3queRFgMSsXUCpFoO1G0AbgbG3tDLlqWCaZeyW3bJN9lnBraFcY5sHjax
	 oLfuMOGdoiR+0y4rQICOexnqEcV0NQM4vYLKsDbTRjDh0Ud27Rcn/gFaF3DsvqjQz2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nQ/cSHVZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqaftYwk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53FA606A31A
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 13:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQ/cSHVZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqaftYwk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD6H5s180070
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 13:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=; b=nQ/cSHVZRxwnea4f
	JYhUYtfHK7nDKWbQcEXkWFlTsNnbddoyOAV23C7MbYWmoeoaZ9Vdz/UM017sXmxA
	b49JLeKAlHaMoIMDfgwyOUcT2A2J9HEEaAIXVzMyWMkhNInCtqtburZnt03LHs5f
	z6UNdd0fGxX9i4RliT5mHrUwoZsnQszZ+DeTM2YIdJTx+zzsw2lu8WnIW5irh4E2
	7dRo0Oz5NnFrIbEVUr0zduppmmQaWha4rabFaivg9rjkzMeBeQ9CKkB29ZJoDd4l
	SuVCj5kahfwCH2PuVqMmPJ1RY9y3fA2XWRIwmQoBCfuE8L/IJt+JlaglQbPMHgOJ
	pT2Ndw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfgqdj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 13:58:54 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2aaf759e8so337277b3a.1
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 05:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798293533; x=1798898333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=;
        b=kqaftYwkT4Nre1IUODb50BP6PRvZreyzCiAPTJU3uduZLCSaa6IueyJLLmgx2LU3+j
         a2TbkysCGtI9kVOZXUW2oLDKu2brZS5lKok+Opl9PTW6C5aG4hAk6xZ5lq3HxFqt52LH
         8BTtvHvuJsa2VoDvYKUrNJknu7aHlwuww+liJSBGmyqnzUP9jEiFrTabKcEiyCwrFLDn
         m2ylQJCCGEtChgIlsF9F3y9Jpuz5fcA62v8Jtngwhe5L5ugfR7JLtnj3ZWdX3WWxhyOB
         TTa66g/K+hMlM+/msDS9j68WopnELYGRpjipMcr/mjWqqS/hr2UJO7NSRy6fkwj0Kfhx
         Gqig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293533; x=1798898333;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9mj2W4PhIIRAWuXexwoTT5S2RCsAMGJnrUfQ4EqYgE=;
        b=ZK6b6V8QCDCSctCgIsxv2C5BLFOxqyCebO5oZdMtbxXfyMNi8Nspl6Ga1yZ5z5lsJB
         WHQLALY/H/aYSnZXWPrnXQr92vj8a3U5hSCcLeZ3xqW26DXeLarXjhJUp7kpzeEvV5bw
         EoRHI7Q8SGxlen8IK65RJQZ/mPEnEgsC/oiX+XnJ3wuPFt1fTHECIj7j2KBtgst2jk2v
         Atk4w1AMUtgJwLULdMomdBIWQEFyxkb0rkZpMGQ+8yB7Y0Wk/dub7r1fZad7ouW1knzz
         BRtf8GUpFgKG8RKIzA8nodKv+uvQAPC0zy1Qbxz5EwMaUHGkreWrTk6g03KVjEGNgj6F
         SHBQ==
X-Forwarded-Encrypted: i=1; AL+hErEEV3inuFl4InadcTqVab5nEL9bweIcXNLFaSurLBJhScLOP28s8O0Lm2TjnhXPTvew7R2xWwXRpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqLeUAMea3jnubzCMFHTUcE+jwAyrKUqAXRH/vAXuCt7Uk0E+G
	AWXZgbNwS/BXjlEfypvvijyPys43XTIxmPExIwUseVQjFhsxiPQVTYkD6IqztnVwSY9J+NzYm/i
	iTNyku3L4z1Dy8gliqNcb8P+QMM3Kg16oXqAvZAxaYS9Dh4hpV79zxtrklr8T2w==
X-Gm-Gg: AZFdTZfwDpWgwsLEHu+j2UCUEzOVeYnwmjNtWwYbL5aFMVekRyZjVpHNZwuroM2Ke0P
	D1qX8+mxbCBb6g2RVZYNkifI4qRpNn9Tw/VehC/2JNRozc+nN5O/XIHYo/edZ+b84zhpeuHM87i
	lnKLc1r9w8gcIX7ep8aM7X4H1xNJT99bqBLnT/+FwbR6ZOzdOy3keW5t1pYoxP+I66E0jnqTgSS
	o4K83AW4PZr5EZrPToxPPjOhHYLELyEuTxbQbYk1EXeXQkzKU4v+C0NY278s0ky7lwhazUrayhC
	XfmPAqNroQ8qwqrIqZeZyHmTMoVW5/0dDwSU6QpNDPzyr8Su8KHA1z2eZGl1QEYQUiujoublrhy
	0ZBpUIKFa9DeEKali0dbxJ4iaEy4lqYM/3oh/nmEyl46APU0ZvVMh/FGIFiDg5DHv8DbH0b0afw
	xr1Uk2K8XIA8+kG3RPOMoxCrsJU4/qB8oBrgESFdeE
X-Received: by 2002:a05:6a00:349a:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f274e06bdemr10986642b3a.36.1798293533298;
        Sat, 26 Dec 2026 05:58:53 -0800 (PST)
X-Received: by 2002:a05:6a00:349a:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f274e06bdemr10986614b3a.36.1798293532702;
        Sat, 26 Dec 2026 05:58:52 -0800 (PST)
Received: from [10.133.33.5] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm16882126b3a.38.2026.12.26.05.58.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 05:58:52 -0800 (PST)
Message-ID: <2e7f8842-bb65-4d2e-b636-81f0a243f3ef@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 21:58:45 +0800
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
Subject: Re: [PATCH v6 3/3] cpufreq: Refresh pressure after CPU capacity
 normalization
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
 <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
 <691adfc7-8ef2-43a3-bdd5-faae826f6aa6@arm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <691adfc7-8ef2-43a3-bdd5-faae826f6aa6@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX4jGqPfBk5m4x
 KkRrSSD5IpSESZ57wnFDaXx6L6nPTB7aA5FZFVhMofF7Kxj1BRvWJKxc6zYWPBgMQNC0dyY6Nmt
 +C5hV56nSpbQ8zTqVdaSB3qv3gvUMjzCpEuyIjg3iXJlIhghv/Mz+r1G1XclLSZtJEg3N05Wh2g
 LModyuSrRfOD6DpDjEc60FA2szccWysrFFAOkrLKubnakWgfoz6n8hLERNMfu0N5k6+9Q13HMqH
 HddrKzu+Cr6sMR3DXopnXb+kq/j0mTCTkIgAb4s4gG9FlNBQA/mQnzC4q07Wz3iYB1eUDZHKlNB
 PoS7xP5c+pb/vxj5hNlxxozalKZJv6Mw3qxefi/GdQ+vAaSW+HldvOcU+dH4FxBwJ5oRvDMFQpZ
 mCTAVCGoSNwF13XaIN+TrUtW7kyZjB9Q9OgEwfGCWudfkNF45dysL2QkhAN9fg0QvIoIyORU9sS
 /wxSuwBhXHMUD8kyysw==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b2fc81e cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=S2wFCqsRhvfug851AXUA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: lf9Svi4L2nTRA46ZLJ__mCT2T0wgaAVC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX8ZxK6GEUDXaw
 JszoNeQ3h9bq3PKxN0kcci/QwBeRk57gbsy7AGW2/sHWDom6NVJhBrCQdchPtr7KYt2gqTdjbni
 ezjxdMpxUYTCcJk26Y8sPiOiUwRcTqQ=
X-Proofpoint-ORIG-GUID: lf9Svi4L2nTRA46ZLJ__mCT2T0wgaAVC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260055

On 12/24/2026 8:23 PM, Christian Loehle wrote:
> On 12/24/26 09:03, Ananthu C V wrote:
>> On DT systems, CPU capacities are normalized again once all cpufreq
>> policies have supplied their frequency references. Policies initialized
>> before this final normalization have already computed their cpufreq
>> pressure using the previous CPU capacities. Normalizing the capacities
>> does not refresh that pressure, so the scheduler can continue to see a
>> capacity reduction calculated with stale values until policy limits are
>> updated.
>>
>> This matters when a policy's maximum frequency is below its frequency
>> reference, for example when the reference includes boost frequencies but
>> boost is disabled. The resulting nonzero pressure depends on the CPU
>> capacity and must be recomputed after normalization.
>>
>> Update cpufreq pressure for all active CPUs after CPU capacity
>> normalization so that it reflects the final normalized capacities.
>>
>> Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
>> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
>> ---
>>   drivers/base/arch_topology.c |  7 +++++++
>>   drivers/cpufreq/cpufreq.c    | 24 ++++++++++++++++++++++++
>>   include/linux/cpufreq.h      |  1 +
>>   3 files changed, 32 insertions(+)
>>
>> diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
>> index dd5bd1b73c43..d88f00943ebd 100644
>> --- a/drivers/base/arch_topology.c
>> +++ b/drivers/base/arch_topology.c
>> @@ -456,6 +456,13 @@ static void parsing_done_workfn(struct work_struct *work)
>>   	cpufreq_unregister_notifier(&init_cpu_capacity_notifier,
>>   					 CPUFREQ_POLICY_NOTIFIER);
>>   	free_cpumask_var(cpus_to_visit);
>> +
>> +	/*
>> +	 * The cpufreq pressure of all policies but the last one has been
>> +	 * computed before topology_normalize_cpu_scale(), so update it now
>> +	 * that cpu_scale is final.
>> +	 */
>> +	cpufreq_refresh_pressure_all();
>>   }
>>   
>>   #else
>> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
>> index 994888e16708..fd565b7b8fef 100644
>> --- a/drivers/cpufreq/cpufreq.c
>> +++ b/drivers/cpufreq/cpufreq.c
>> @@ -2673,6 +2673,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
>>   		WRITE_ONCE(per_cpu(cpufreq_pressure, cpu), pressure);
>>   }
>>   
>> +/**
>> + * cpufreq_refresh_pressure_all() - Recompute cpufreq pressure for all active policies.
>> + *
>> + * To be called when arch_scale_cpu_capacity() has changed while the limits of
>> + * the policies have not.
>> + */
>> +void cpufreq_refresh_pressure_all(void)
>> +{
>> +	unsigned int cpu;
>> +
>> +	for_each_possible_cpu(cpu) {
>> +		struct cpufreq_policy *policy __free(put_cpufreq_policy) =
>> +			cpufreq_cpu_get(cpu);
>> +
>> +		if (!policy)
>> +			continue;
>> +
>> +		guard(cpufreq_policy_write)(policy);
>> +
>> +		if (!policy_is_inactive(policy))
>> +			cpufreq_update_pressure(policy);
> 
> Nit:
> Doing this more than once for the same policy is redundant, right?

Hi Ananthu,

This refreshes a shared policy once per CPU. The "cpu != policy->cpu"
skip I suggested in the v3 sketch [1] avoids that. Could you consider
it?

Also, it might be worth holding cpus_read_lock() around the loop, like
cpufreq_boost_trigger_state() does. Otherwise it seems hotplug could
move policy->cpu behind the loop and that policy would be missed.

[1] 
https://lore.kernel.org/all/fbd7fe35-5e14-4589-a072-909e49a92e76@oss.qualcomm.com/

> 
>> +	}
>> +}
>> +
>>   /**
>>    * cpufreq_set_policy - Modify cpufreq policy parameters.
>>    * @policy: Policy object to modify.
>> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
>> index 67629bcab646..62b446daaa3d 100644
>> --- a/include/linux/cpufreq.h
>> +++ b/include/linux/cpufreq.h
>> @@ -254,6 +254,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
>>   void refresh_frequency_limits(struct cpufreq_policy *policy);
>>   void cpufreq_update_policy(unsigned int cpu);
>>   void cpufreq_update_limits(unsigned int cpu);
>> +void cpufreq_refresh_pressure_all(void);
>>   bool have_governor_per_policy(void);
>>   bool cpufreq_supports_freq_invariance(void);
>>   struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);
>>
> 
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>


-- 
Thx and BRs,
Zhongqiu Han
