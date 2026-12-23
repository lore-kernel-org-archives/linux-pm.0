Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033526;
	b=qvV15+dU+4bl5Q9L264Gjg3E+iukD0NkBA3lWErUGgyidn7FOKS+fl/xaEP32ezYnS2j
	 mfaMboIWaNZJtg34dObh2gplfa3FpSa/bIFf1H3Fi71RLL2xaC2GYvI6t9823KnYjHM7D
	 Rnvcd8SeksNIGI7Q93oFexzBP4S6MsW9CQhqUE0qeVXYQc7Q19GktoMoqderP+EqjnEYx
	 UyBIeJzQ0WJdl2x49C7pOdtcZFnJUGOELxMiRlvgrSF97512ZnXvtbEy28FcCF0/zbDLJ
	 fSWuGgU2JgVuBiSj4qf/Lk0Ag1CrpXi8/FOcP0/qXWgaRgG4wvptWnK8a8NbiYibxpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033526;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IdnjCEizzAHqmoRFQeX6dXhoh2NuUXs1PG/4URagVAY=;
	b=hykEUhA/vRDSFeVwGMqGIOGisyHJIRp79VNVdYj9QIvtL8a+FK0o6PSOGwG9hHyjtGpS
	 i1zYVtKmQMmgkEApK7x5RdmvmCO86QYJ3GpgIaQVEkRB/OCQq75hkBtMnnp1J1TRA8OKh
	 DlLu4e8YiW2Cda88VMcBbpvyFHituMXzmGfhCjoqdAz0is+aF/d/DM8l5Ti7PAbrlWbJZ
	 n35LSngqx8K8JcGXNsaWwn1n1UX0aXKilbfRjJKd2FVSisS4CxmGAxdu8Qi8bzoJBqKZk
	 xv+IG0UGWmZQiKhY/bZC+XtDF5PerUv/S6WheLhJQ7cF6Gfw5HwuKk9qUdGDYpWqLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEbMWjGo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGEUxSDJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A1D606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 13:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A1D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEbMWjGo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGEUxSDJ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaNnK2511268
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 13:45:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IdnjCEizzAHqmoRFQeX6dXhoh2NuUXs1PG/4URagVAY=; b=LEbMWjGoyAAFkgXw
	4K7MfovKsA/SE2Gu0tUojkzeHdSFdWMg+yycPSUzGeWP7nzwHL/qCva1uL3HB/i8
	wiEwz1Xy4fNE5ky48es6Ux2eqLeX1ua7dmIzL75vDPqO7Z/ArcV9e4olGO6cdiuK
	KJ5hbwz/0UsFfCG1GWYt7XuLYhgrfYwukaOko/ejkBSUAf66dGhw1iilJR7somgW
	2YTuFHEjcuMv/fwFg+d5y3QrAf5Rs6s3lQxMxr+b6wF/eRcOtMMRkj5VkZZrZ7hw
	N89dU+M4bGAF10oI+ALN2T5pp3YDwGhVtEYcjotsKij63i3KeVwSb6unpm6uwdsb
	oG+s1Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgb6mw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 13:45:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1695455a91.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 05:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798033524; x=1798638324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdnjCEizzAHqmoRFQeX6dXhoh2NuUXs1PG/4URagVAY=;
        b=aGEUxSDJ0Bumn2NEGit7d8BXTvt4FUPoVRuh2ViIJcgDFs6efJ6ohNxAic3D5sFlb7
         0w/2gNEWsHNiwLG5mW7ztYiC934WAGVogmBK0DKnDbntbNz3AYiUwkGgRHpLsLsXPYZd
         wl3fuXplDQwjakEgCsSf/ECi/bAn0P60+wU51IFdRmOhmTkfvjmxMVJB6q8RJl24CvS1
         0t9IHd/3rZAQUxpA+Lh0JLGxs3LasYiPE/qHF4b1Z5o6NDvKgQfXqyuGlAsxAEnz8751
         e+fJXcDyB7cvjPKVI9mgiPcGQ4UvqK7DmCei3+pGUmbmpEpCiQtvhniu0rt3Y40N2V/s
         sFpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033524; x=1798638324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdnjCEizzAHqmoRFQeX6dXhoh2NuUXs1PG/4URagVAY=;
        b=JtCSkjzb6/aHMnWQsOSq2FMSrkf0MalTLkukcmpv0eWRab38pkNTBe5bYxVIIGBcpD
         vrOxywc3KG8n7DwodP9nOlaaKqd35mFaXTQPSjVnU1XwmOfqZzAB5IL/a7H2p5zAxejf
         71MWSPxVLx3k6Pg7MpoW4GS+bbWAk/7j1SS+hVNGTNCyY8UVH6/6WIWdbsLeLrtoEh46
         afcRA/LlDiDY+uJvsasm9y81iCgguPRIprLJTr+PGBtMtjHPgi753/G+oZ0diiZ5qSRh
         FRHFgmDKEd2tuKzkB1wSLVzo7gZQIvz3LN+8lkvnmFGJQyk24bOR9nD3D5X6q/GVW9iT
         76mQ==
X-Gm-Message-State: AB4q+uHGsQEUmWPTFYlvNeSO/P6BIsvjbo/3R49s1bcRpUQSExYLkJfJ
	xqxxkHU0yjVNeVCoggTB2rUAfPJS2FILjpAFbwGgfT8Mg5zgR6hIJLszU6Aw4SrOJ4tEWSofM4m
	S436Qo3u38WUp9TQu8N2EepbMDU1Z8xMco/JPMPcaAUR9yowSmIICcotX9vwzSA==
X-Gm-Gg: AZFdTZenT8pdoQTqfSXjgrypKpVsVHmq69WaR5rk8IGdjg+oH/1Hf+gwXtw+46cJYlw
	OoGapfQ0H/BqzSENYFk1w/o4CaD+xvMrWV56PZ0N6I1zjFN9VePf3TQRUTZGrpDUupxe9i0vY5A
	vSBkP3zac5RYstNOCRFFL1L1ijgK70m6/aJDFUbPsiuwGyhGe07IzJbYIzIVKC8YUbRs6PtliSZ
	Ww4AOTcsF5Z1RqKgLWrSRrvLNNPKqyFxHlTyCcDA6CTDdp0h5VzuZq5lUeAfCff62sBJphaL7Nj
	xjHaYXMZoyADcTmBJRd1uX+zs/oolyWmp9pYXK6EoibCYUqKuDI7pTc2Y21TyNDrdU242Z9SAAH
	E4GvUw+4EOwceQej2JfeFPEf0sPjec3ZkTHLHomwmspF7SXbvEZB4ZhakFa3GdCAuapLWN4DzpP
	4La//YtlM94VMiFONFkcVAlR6jKOmLTdEuhR6GZPky1yZEyywgIMsb45A=
X-Received: by 2002:a17:90b:4f8d:b0:3bb:fd48:eff4 with SMTP id 98e67ed59e1d1-3bbfd48f10bmr202087a91.43.1798033524162;
        Wed, 23 Dec 2026 05:45:24 -0800 (PST)
X-Received: by 2002:a17:90b:4f8d:b0:3bb:fd48:eff4 with SMTP id 98e67ed59e1d1-3bbfd48f10bmr202073a91.43.1798033523591;
        Wed, 23 Dec 2026 05:45:23 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm6200671a91.11.2026.12.23.05.45.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:45:23 -0800 (PST)
Message-ID: <8801cd08-23fe-419f-a704-fab8674d6ff9@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 21:45:19 +0800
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
Subject: Re: [PATCH v4] cpufreq: Harden boost state rollback
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, rafael@kernel.org,
        viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261222145052.2474667-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261222145052.2474667-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: dupOiV-lf3uzwJjQTOV7E2KdoUKQ5eD0
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2bd075 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=SRrdq9N9AAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=W_QaTkQPlPrTWDMjxYYA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: dupOiV-lf3uzwJjQTOV7E2KdoUKQ5eD0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX8pGgjTafdcGi
 Np6SYzC6GatZ477dTRcJWJfIFaj7Kv8TS7vC4NgInd+IC9HP50Mh8KVcpccUVvEeBI8GayTF1I5
 0FdS/QyiyqU1+xtNC8tSaaR1+O11xws=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX+gQhgbETEo1k
 AzvK+yKzLZW2QE2th10Mcq8EfNIZTM535KKzIKxlw0DHRI8O3WxbbU8l9Ux4RRF22s1mhNidO7C
 cjzoAXMyIlDmk/8FKNPGXU7BL26TSgTpZdDq8v2kA0kY8444xL/t4CbUfGUd/PqYhbHG8DYrM+v
 93O6Z6qwaMQLaaRguTnRUT3fbPsqFbeGhseca4/Y1KM+Ymasy15eu70hKY3wnstTqG9ZoMZtaTI
 y/T/ZCCNkRAnaPdquMFr31et+qAgDmENQLswCAWRrp3p9zjUUZ0hCyeAoy8fHDLTGG1HBubDoPo
 TmKqfBzDnqHQFWXuDknh6wFXeijUCokF+L4e9rRF9CNlpD0wh7ayU/jF7Uxl3EaN92nMRAgVDct
 DeJ5S2iNisWRaqg3G2T5l9hzWGnDvdYxnic1fDKzQ2EBGDQ1evq+lDLRYzLDCAn5WbJfs6QioLa
 nNbIlLT5xOSyCdbCd8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230052

On 12/22/2026 10:50 PM, Jiangtian Feng wrote:
> A ->set_boost() callback can refresh policy->cpuinfo through
> cpufreq_boost_set_sw() before reporting an error. Save the complete cpuinfo
> before invoking the callback and restore it together with the local boost
> flag if the callback fails. Also restore cpuinfo if updating boost_freq_req
> fails after a successful callback, and report a failed reverse callback
> without replacing the original QoS error.
> 
> No current in-tree driver has been identified that leaves cpuinfo modified
> when ->set_boost() fails, and normal live policies do not provide a known
> reachable boost_freq_req update failure. Treat both paths as defensive
> state-consistency hardening for the callback contract, not as fixes for a
> demonstrated driver or platform failure.
> 
> Qoder, an AI coding assistant, helped analyze the state transition and
> prepare this hardening.
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> Link: https://lore.kernel.org/linux-pm/20261221150115.3387424-1-jiangtianfeng@linux.alibaba.com/

This points to v3. Links to previous versions belong in the changelog
below "---" (where you already have it), not in the trailers. Please
drop this line.

> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

With that addressed:
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
> Changes since v3:
> - Use %u for policy->cpu in the reverse-callback error log.
> - Move Validation and the complete version history into patch notes.
> 
> Changes in v3:
> - Reframe both paths as defensive hardening with no identified in-tree trigger.
> - Explain the synthetic fake-driver fault injection and drop the Fixes tag.
> - Rename the subject and update only the commit message; code is unchanged.
> Link: https://lore.kernel.org/linux-pm/20261221150115.3387424-1-jiangtianfeng@linux.alibaba.com/
> 
> Changes in v2:
> - Initialize saved_cpuinfo at its declaration without changing either rollback path.
> - Retain Viresh's Acked-by and link to v1.
> Link: https://lore.kernel.org/linux-pm/20261221063353.2460905-1-jiangtianfeng@linux.alibaba.com/
> 
> Changes in v1:
> - Save and restore complete cpuinfo on set_boost and QoS failures.
> - Report a failed reverse callback without replacing the original QoS error.
> Link: https://lore.kernel.org/linux-pm/20261218144808.2655706-1-jiangtianfeng@linux.alibaba.com/
> 
> Validation:
> - v1 ARM64 W=1 object and complete Image builds passed.
> - The v1 isolated KVM fake-driver A/B exercised the unfixed and fixed core.
>    The fake callback invoked the real cpufreq_boost_set_sw() and then returned
>    an injected error after the frequency-table refresh. This synthetic fault
>    injection reproduced stale cpuinfo.max on the unfixed base and verified
>    restoration of the local flag and cpuinfo min/max with the fix. Successful
>    policies and global state from the partial-enable series were preserved.
>    It does not demonstrate a current in-tree driver or platform hitting the path.
> - v2 only initialized saved_cpuinfo at its declaration and did not repeat A/B.
> - v3 changed only the commit message and did not repeat A/B.
> - v4 changes only the format specifier and patch presentation, and does not
>    repeat A/B.
> - QoS-failure injection, reverse-callback failure, concurrency and real
>    hardware validation were not run.
> 
>   drivers/cpufreq/cpufreq.c | 11 ++++++++++-
>   1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..f5b1d6a84132 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
>   
>   static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>   {
> +	struct cpufreq_cpuinfo saved_cpuinfo = policy->cpuinfo;
>   	int ret;
>   
>   	lockdep_assert_held_write(&policy->rwsem);
> @@ -593,13 +594,21 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>   	ret = cpufreq_driver->set_boost(policy, enable);
>   	if (ret) {
>   		policy->boost_enabled = !policy->boost_enabled;
> +		policy->cpuinfo = saved_cpuinfo;
>   		return ret;
>   	}
>   
>   	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
>   	if (ret < 0) {
> +		int restore_ret;
> +
>   		policy->boost_enabled = !policy->boost_enabled;
> -		cpufreq_driver->set_boost(policy, policy->boost_enabled);
> +		restore_ret = cpufreq_driver->set_boost(policy,
> +						       policy->boost_enabled);
> +		if (restore_ret)
> +			pr_err("%s: Failed to restore BOOST for CPU%u after QoS error: %d\n",
> +			       __func__, policy->cpu, restore_ret);
> +		policy->cpuinfo = saved_cpuinfo;
>   		return ret;
>   	}
>   
> 
> base-commit: daf3a6de9acc6b1a219992d432a93eb5a74e0053


-- 
Thx and BRs,
Zhongqiu Han
