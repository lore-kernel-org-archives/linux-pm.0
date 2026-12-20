Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760410;
	b=v+p4s+f+9WztingvvYwvpiMWFMvUXAZSbFRaN2fSfHMbNpRA+9xXEmuYAQQhtgSrHcFX
	 6NEa4R65p1+uegDFOnjQJ1CC8fwQx2CeSDCwZNdB34hQBK9aB4jcaI/9wMf/XcazBEpdc
	 4AMkzM8lc2ITPOwAUpsNH8NpgFg6ts2NzM7yfN5R8drlv7jjQ4yT5i76B0RpIfvyGZ1iJ
	 pBF/w5nbv0VymT2jGdZyX9o9camvsRWwEb6IulU1c6/dnOwDQfulxQlsGMfIiBTIpSYeA
	 yF1Ge5mVIdzJxV7cXZkaG3Dr6LbbthR8Rti1j37uEYarPT8DN5b+eoYr8NpMHRqFmZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+/NMq4sZnROkj/k92VW90HNEraBc26rI6r7N2ezAo68=;
	b=UcOrGncFCoY0ViFIMJD3oeT/Z5FN1ZPEl0mum6YlUjfdn6skZkvEFfc6zKu4M0pwkc6R
	 RRD7AhAElbqKc8IKffe0Kg8CJ+dTIJ2kFl4yQ0veJTl0axcO5tur8ZIPkWdonqEZQ2oMe
	 w+iJsf6D/n+03QaYOQAk+sem3ncy9T/nwblKn5bibQ6XBvYIpWzygx+5QGDgFpn0MW/uP
	 nWyiFvBlqJRENT/Z0e/OgFzFo/CXIpzcltN7FROsGq6OiCAoXjhC/a9lkGPVvLj0suTKI
	 Ag7yVocr4uIAYvE5ozoLd/IdKZ9Zvxz6BkiriexzNwAnxkt+2XwEZLf3FWWKnekjPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WMwB+7Gd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eOxVx/WS";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1A3606A31A
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 09:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E1A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WMwB+7Gd;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOxVx/WS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9rR8s3246277
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 09:53:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+/NMq4sZnROkj/k92VW90HNEraBc26rI6r7N2ezAo68=; b=WMwB+7GdBE7s96FV
	z2GQQGjBdRmKhtCaEaqwdBuAlYC52FrvOCgqtzsOIyIFIkINhSiXdqMJl/bc9fY1
	DUYg0G0QU+IhznOhLCTE/wc122jQHX+BzZKbW702sCDZvjFtv745K7bsTggOpo8k
	XyeiZwUeQ9HkdfOR7NhIGYi4IVYTJT+eQwM6KpiMO/yfgGAvup9ZknXHKQuO8Y5+
	Vy+G2DEzplxZ+BfZ/3B3bJ22TmK3/bfnASqT5v/udvoIryVojQfsdryIX7Gt6m/r
	/wJ9XtnAoxvTVDCTIFP/8Sr1SnF2rJD8Emw2GZKNOY/VoO5oNXCsqoL67er+j382
	H96mwg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj542unk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 09:53:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so511786a91.3
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 01:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797760408; x=1798365208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/NMq4sZnROkj/k92VW90HNEraBc26rI6r7N2ezAo68=;
        b=eOxVx/WSRLvKf89Z4cEFbhuX6+fUA8I1qXzBm8ckVMFSLrTNVq2dvl0VH1FRNriEWp
         wl4+DOXWGsp34gzNnxJoGRSp91PMSS6sxB3sMrOjl/Bd/hKEwV/Qk5EH6FkHbFnWcuwy
         UpsFV9tcs6YuXciHvofQ1BehVfSgTKFz0Ndsl6ID6L21ctGdJ7sFhLxsFgTM7HV+xtLO
         x2IUq/l6iNWCD0BtyrwE9UQ57ScJ0QaDhCJGDHNQmP5KhzpvHkcwt1k9wGixldkkPDf9
         mPjgV3LPAuvEP1LZgYbY8X5QYX5LswAwhhTLGR8SL4xKVWyWyzBSA758PE45JatXRakE
         j9Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797760408; x=1798365208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/NMq4sZnROkj/k92VW90HNEraBc26rI6r7N2ezAo68=;
        b=cgTMuDZMh1eZ2Gl5AP1yDQc3ivCONciyaQqet9XkCeDiYSdGAw9nHTfccFzo5FH273
         YtW+bF0Pi0S59tpDNamidX0EzRXiQEuL7yCwaEeyfW/f7R+77QZYv/cJRpvpknjl6Uzl
         O/pPDIkExfRW1plNsqCqB70dfl/oNRlSYasYVyp9eAHwoUWq8xJrF7HAGNTOSLFU+VvL
         WOxaauWK+OYCr8T1K+soe4NIw6cglB2CJjegagbrxBWf2dAz8R5DnR+VUrbt15UtWHMQ
         8IFRBu4eFBaoGfL8KQw9tKBKNWsT0cvBbnpOGvsqJUdAxmCOyaNeZJovDaaySb9UblXz
         +j5w==
X-Forwarded-Encrypted: i=1; AL+hErGlsTbnwCxI9rEpH9dk58hm6z4bFEsuX2kvS5lCgAKQopCpfbPwMe0IsuiWzILwCr/od+AMdVzm7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHo+hUXg6TgoDUriifLaRqR/hb3ZjNs4dOGbtdnUfiQx8E6NzfO
	jify+AmuTQNfgh58G1+leVnAvCLQ4CjM6PVhWh0cjCoXMGqqO3fyXhDZ3hvUapM/6mPBKw81S5u
	D9poc8iqS/wyi+mea6Wm/wq3D+LAp6ZUdWVY6PLqCBluBXwuy7okqQRoM7aJ64Q==
X-Gm-Gg: AZFdTZe0fuAcwiLsIyA2qtV7+douwvJTYL7N2EDlU+VN3WgBO2jV0X4Kktj/a0m8b2+
	hZ65ZphWK4s09OSko2LAVCuDH1APaSgYWxMGuO0Lqz2BySWLSUsBPNJFV0U2SSqU/RdXu1hej4z
	dN5ez6OrBHhHO/mHgVRkACBLD+rNgg9Ub6g2cDlZluc5nvU+ZvdJbDyNJYJE+/FdUatHn2fHqIC
	k7TNhABqgkGmEVLrXrMbBSHIPfBXmIfp3pwH025s6p9/h1SB5maA7rsqMIytrw1n3TESFNFUcMi
	rs8IQmMo9HRLNzW0Un/fQHYgT3aMGDoBbibj3J+MkMbro0ruXkBQU25mmp2LB4iTpfFbV1Fhaux
	sV0ev+3AzmgAZs7u6mi4NJaevRYPqxjy5IBG2PlQYq80NvORAKnaXjUKz3jXm1wGcpIANjvB+5z
	HmdxAdXB5YXvnJ4VIqhhv9XeVZiJqr4Ywqbxmr43kwg+s=
X-Received: by 2002:a17:90b:224c:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b9b654292bmr2992287a91.9.1797760407831;
        Sun, 20 Dec 2026 01:53:27 -0800 (PST)
X-Received: by 2002:a17:90b:224c:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b9b654292bmr2992275a91.9.1797760407349;
        Sun, 20 Dec 2026 01:53:27 -0800 (PST)
Received: from [10.133.33.178] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a9a72c6dsm6835794a91.11.2026.12.20.01.53.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 01:53:26 -0800 (PST)
Message-ID: <8af1e47d-2576-4595-8a03-abdec564eeb4@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 17:53:22 +0800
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
Subject: Re: [PATCH] cpufreq: Assign separate lockdep classes to policy QoS
 notifiers
To: Konrad Dybcio <konradybcio@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Matthias Kaehlcke
 <mka@chromium.org>,
        Leonard Crestez <cdleonard@gmail.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261218-topic-cpufreq_devfreq_lockdep-v1-1-6cdb7864f2fd@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261218-topic-cpufreq_devfreq_lockdep-v1-1-6cdb7864f2fd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyOSBTYWx0ZWRfX/0VGFNNSpuuQ
 gQD9cTrgDBrvu3UwV41lmLl4T66xE75iIGKcXH5fjyIOmoRLiSEf19AulWFGedt3FL8IZ+gyN/J
 d/u7QoOGq9MIxUdepyzYknf07A+py1DzCXLtD5/acY0Jo4vRb1MB7LgWRrlYDyucxzrLFYolHAX
 Oc28DYIn7KQswwiWyqHN8ROtLifBO5OIbqMnERDDoXJgOi5zkllXckBsxX05ITWdgj5z4bA1mMp
 8D5K2f+5uMzInGz69+UmGq4Sl6sDuCXPdsgFpcmoFmm9nnpk0iH9TgK8uagqNw0CqXFb9awQPVC
 V4sSn+QiA3WExqWKWP47pDjYsQiT1pPJBtxGPi6ZitYMNKFDzXiReNP8eF3XTMB/nHYJQB7I9SD
 qD2EaCPRcPK8t4GwX7rllGjMQ3aVEelE7gA+2ldIc3VQ5NSQnnZA7KMzU184xTrjxIW+Hs5cQjv
 /IU9acD2hBvPQLttNyg==
X-Proofpoint-ORIG-GUID: B7DSq2hVm6oZHVGfKhmBlvd9gB46s2hb
X-Proofpoint-GUID: B7DSq2hVm6oZHVGfKhmBlvd9gB46s2hb
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b27a598 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=tq5ZGkRf7l6JC2YT4MsA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyOSBTYWx0ZWRfX33zmloPi3l7E
 BdNlDTSD5FPe+HMSElyatUVHVVMwhny4K4FLUpM0aMU/3vIJtWQsfyKg6EjAj9mLx2PvSZK+S9/
 FWm/gSQLMcWfCv7xNC0s6YZ+PLdeayQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200029

Hi Konrad,
Thanks for fixing the issue.

On 12/18/2026 7:00 PM, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> freq_constraints_init() initializes both min_freq_notifiers and
> max_freq_notifiers via BLOCKING_INIT_NOTIFIER_HEAD(), which assigns the
> same static lockdep key to the rwsem of every struct freq_constraints
> instance.
> 
> As a result, lockdep conflates cpufreq's policy->constraints notifier
> rwsems (acquired under subsys_interface_register()'s subsys mutex during
> cpufreq_online()) with dev_pm_qos's qos->freq notifier rwsems used by
> devfreq devices (acquired around devfreq->lock in qos_notifier_call()).
> When a devfreq driver such as UFS also acquires locks under
> devfreq->lock that tie into cpu_hotplug_lock (e.g. &shost->scan_mutex ->
> &set->tag_list_lock -> blk_mq_cpuhp_lock -> cpu_hotplug_lock), lockdep
> reports a false-positive circular locking dependency:
> 
>    &devfreq->lock --> subsys mutex --> &(c->notifiers)->rwsem
> 
> Assign dedicated lock_class_key instances to
> policy->constraints.min_freq_notifiers.rwsem and
> policy->constraints.max_freq_notifiers.rwsem in cpufreq_policy_alloc()
> so that cpufreq policy QoS notifiers are tracked independently from
> dev_pm_qos frequency notifiers.
> 
> Fixes: 36a8015f89e4 ("PM / QoS: Restore DEV_PM_QOS_MIN/MAX_FREQUENCY")
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

It would be better to give each freq_constraints_init() call site its
own lockdep keys, e.g. via a macro wrapper like init_rwsem(). This would
avoid poking into PM QoS internals here and cover future users too.


This change itself looks correct.

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>


> ---
> This did indeed trigger a warn on a Qualcomm SC8280XP CRD device where
> UFS and GPU use devfreq.
> ---
>   drivers/cpufreq/cpufreq.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..3242a75f7983 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -21,6 +21,7 @@
>   #include <linux/device.h>
>   #include <linux/init.h>
>   #include <linux/kernel_stat.h>
> +#include <linux/lockdep.h>
>   #include <linux/module.h>
>   #include <linux/mutex.h>
>   #include <linux/pm_qos.h>
> @@ -1247,6 +1248,8 @@ static void cpufreq_policy_put_kobj(struct cpufreq_policy *policy)
>   
>   static struct cpufreq_policy *cpufreq_policy_alloc(unsigned int cpu)
>   {
> +	static struct lock_class_key min_freq_notifiers_key;
> +	static struct lock_class_key max_freq_notifiers_key;
>   	struct cpufreq_policy *policy;
>   	struct device *dev = get_cpu_device(cpu);
>   	int ret;
> @@ -1284,6 +1287,10 @@ static struct cpufreq_policy *cpufreq_policy_alloc(unsigned int cpu)
>   	}
>   
>   	freq_constraints_init(&policy->constraints);
> +	lockdep_set_class(&policy->constraints.min_freq_notifiers.rwsem,
> +			  &min_freq_notifiers_key);
> +	lockdep_set_class(&policy->constraints.max_freq_notifiers.rwsem,
> +			  &max_freq_notifiers_key);
>   
>   	policy->nb_min.notifier_call = cpufreq_notifier_min;
>   	policy->nb_max.notifier_call = cpufreq_notifier_max;
> 
> ---
> base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
> change-id: 20261218-topic-cpufreq_devfreq_lockdep-acb6d270d2d8
> 
> Best regards,
> --
> Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 


-- 
Thx and BRs,
Zhongqiu Han
