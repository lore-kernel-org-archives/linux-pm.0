Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503261;
	b=RwjZHYzRwqEWvx1HazGNmDhM2aPaklHOqgG/lfalOJF/tBYWEdXlsRg4bHOwtp73p/dy
	 X8NYRSLyrGy+fpPmEWWG+Cfpl5oKVkb2MIxy2r1BqI+5CyACfDW9AiHg4DZ4nBoW56tWw
	 eE/4/DSEAvoiCkpLz+d5YXmlySj0zkr3zXXZODav32ecXmhpa6h/OIM+UWFNj0qBJLiNE
	 r0Ba4Y7YE8vRjEBF1KRCYEF6szMKU9AfOFhosspj3t24cjYZE+Oa2gG5p6/l8ebV6MFgj
	 tqVJMhstaXu6hRvIAzijVfaY1RcGXvhatL13e1dPMeVfDTuNsscTOHldcty0duJmU0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503261;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yC7KnyMTyp/DlexfPcmgAhhAE4zmt4KM2WAeuHDq0pg=;
	b=MjIpvmFumg88VJ6YF38j6ef3esAq9HQEbPOj8rnaoyDVCKFDpx59l/quW+bN+uaDwFjF
	 k6X9zyPP4t+a8EfGOeW3K0/Jc3TgSXrQkCuxKpRv5EZz60T4cCZm0lUBJHka+t2KdCuK0
	 UXMMoxyu125PFfNKyRToRdJcciOHY/dWTxsk1ZxfB3iDNK3ggkTfD8a7atryCBYMftCxp
	 TM1Xw6We776uXY8cwU9MZkkOheBo66MKmeeOIeggFQE0CiBmX9XSb3FJF4m333iS8CLOV
	 0cWkVT3Sxl6l9CHSW07NAqZ12F3VOuJCK/Yzw8qsclImo9i++6kKX8pWXAi6uQZD7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.170
Received: from out28-170.mail.aliyun.com (out28-170.mail.aliyun.com [115.124.28.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DD9606A329;
	Thu, 17 Dec 2026 10:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DD9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07474092|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.465984-0.00100634-0.533009;FP=11803882243016481886|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=27;RT=27;SR=0;TI=SMTPD_---.kQ9FIcn_1797503248;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kQ9FIcn_1797503248 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 18:27:29 +0800
Message-ID: <7bba667d-6323-4488-ab18-966b35a0f2a9@open-hieco.net>
Date: Thu, 17 Dec 2026 18:27:28 +0800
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
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting
 CPU
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org,
 linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com,
 arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev,
 qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com,
 sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-8-vincent.guittot@linaro.org>
 <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
 <CAKfTPtCwCzeqzBiH+Z_i2LMV=Nh9UA7i1TM6eNp01gSwXEONNQ@mail.gmail.com>
Content-Language: en-US
From: Li kunyu <likunyu@open-hieco.net>
In-Reply-To: <CAKfTPtCwCzeqzBiH+Z_i2LMV=Nh9UA7i1TM6eNp01gSwXEONNQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/2026 5:56 PM, Vincent Guittot wrote:
> On Thu, 17 Dec 2026 at 09:22, Li kunyu <likunyu@open-hieco.net> wrote:
>>
>> Hi Vincent,
>>
>> On 12/11/2026 10:11 PM, Vincent Guittot wrote:
>>> @@ -9096,14 +9119,14 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
>>>
>>>       for_each_cpu_wrap(cpu, cpus, target + 1) {
>>>               if (has_idle_core) {
>>> -                     i = select_idle_core(p, cpu, cpus, &idle_cpu);
>>> +                     i = select_idle_core(p, cpu, cpus, &idle_cpu, &slice_cpu);
>>>                       if ((unsigned int)i < nr_cpumask_bits)
>>>                               return i;
>>>
>>>               } else {
>>>                       if (--nr <= 0)
>>> -                             return -1;
>>> -                     idle_cpu = __select_idle_cpu(cpu, p);
>>> +                             goto abort_idle_cpu;
>>> +                     idle_cpu = __select_idle_cpu(cpu, p, &slice_cpu);
>>>                       if ((unsigned int)idle_cpu < nr_cpumask_bits)
>>>                               break;
>>>               }
>>> @@ -9112,6 +9135,10 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
>>>       if (has_idle_core)
>>>               set_idle_cores(target, false);
>>>
>>> +abort_idle_cpu:
>>
>> I'd like to share my view. When we cannot select an idle CPU, we could try using
>> idle CPUs in the nohz mask of the LLC scheduling domain. The code is as follows:
> 
> Accessing nohz.idle_cpus_mask is cureently costly (in particular on
> large/numa system) that's why we don't update it at each and every
> exit idle and why we don't use it here. Some proposals have tried to
> split it per Numa node/LLC to reduce the overhead of accessing it. If
> it were cheap, we would use it instead of looping through all CPUs in
> the domain.

Thank you for your reply. Next, I will check whether any patches have been
proposed to split nohz.idle_cpus_mask by LLC scheduling domain. If feasible, I
will implement this part in a follow-up patch.

> Your proposal below add one more for_each loop which we don't want
> 
>>
>> +#ifdef CONFIG_NO_HZ_COMMON
>> +       if (idle_cpu == -1) {
>> +               int nohz_idle_cpu = 0;
>> +               struct sched_domain *sd = highest_flag_domain(target, SD_SHARE_LLC);
>> +               struct cpumask *nohz_cpumask;
>> +               if (sd)
>> +                       nohz_cpumask = sched_domain_span(sd);
>> +               else
>> +                       nohz_cpumask = nohz.idle_cpus_mask;
>> +
>> +               /* Look for idle CPUs within the LLC sched domain. */
>> +               for_each_cpu_and(nohz_idle_cpu, nohz.idle_cpus_mask, nohz_cpumask) {
>> +                       if (!available_idle_cpu(nohz_idle_cpu))
>> +                               continue;
>> +
>> +                       if (!cpumask_test_cpu(nohz_idle_cpu, p->cpus_ptr))
>> +                               continue;
>> +
>> +                       idle_cpu = nohz_idle_cpu;
>> +                       break;
>> +               }
>> +       }
>> +#endif /* CONFIG_NO_HZ_COMMON */
>>
>> As mentioned above, if the code performs one final idle CPU lookup in
>> select_idle_cpu when NOHZ is supported, do you think this final attempt is
>> necessary?
>>
>>> +     if (idle_cpu == -1 && !choose_sched_slice_rq(cpu_rq(target), p) && slice_cpu != -1)
>>> +             *best = slice_cpu;
>>> +
>>>       return idle_cpu;
>>>  }
>>>
>>
>> --
>> thanks,
>> kunyu
>>

-- 
thanks,
kunyu

