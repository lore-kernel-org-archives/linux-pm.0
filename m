Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852333;
	b=Pic9fH08PaIvQ1QmyXjJjB6ADjsuRHBbqHmYgwabpdCwCv1+942P9vgl6E1zG4BUSS0m
	 gbF4f4IDsD8lxEwpLBKFqauS62vD/YmiUMbvBtrQvjUVE8RgKBaNQqRN+CSnaGQfi/4e/
	 cr6lUQ+0gO6L/i3Bsccx60T24t7v6OTJI/5EzRv7WkH05NS38AeRdNu5NOpOlU4wYu+kq
	 s6IIDNoZaPb+GKJhiZc9OsMEBKxfpQy7OuKE4QHdWCBdbiDyYTRMd8iVmNGc0ai1ui1Gf
	 P6pvUq7N0v5Cbv7p6YiG1fqDIA07Q1ab2ZL/98FhxGMJJgNaZomxaNMIPNB3fjOOleg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PJzntIYQfWeotI0wt5vyL4kGTsVYXFug0IRdMe8gBpQ=;
	b=fh1aurri/2S2Q6si5wg0HlFqNIfOSFlo0DXcByA1allLnDvQD5DjKzbCCd2/IXhlp+uF
	 nLVlmL5dRvcddwgRJDpxTjXxSAXaZGmo7xMMKS2CQZqnl92fWvAHTFb97yhS3r8cBxj00
	 eudHQ3v44zSMmjz9BnhOh7M5Szmk1j/DbTFJipWPTggcqaeyDW0R2u0pTZypIDvoCPb78
	 o0H63IObHbWssiYG/Y8Om7ORmVyK3vAGv49FALC6MKGmeTKYeu8zuymlgOKco5RyeH41+
	 DMYSQFhTn1J3q867VJrHPErfBf0cTUCdYoZoslcyC1Ly7pMFe9jDaLCQpVxG+28Zh5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kkkgdu2s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="iqHtZ3Z/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1610606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 11:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1610606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kkkgdu2s;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqHtZ3Z/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9niip3016012
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 11:25:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PJzntIYQfWeotI0wt5vyL4kGTsVYXFug0IRdMe8gBpQ=; b=kkkgdu2spbLVmmBr
	prCPj3H/DdwQLDqEiWsFvVMQ4acEnR2q8stSk1JQ9Qgdr3hN1ZCF9baWE+0LdIFs
	LISNWfF/Wi2pJYll0dSklSFFSpYDzLx9AvbYLb9rUsTX3lHpyCmhhuuVMtCKAuQh
	UEEP2uSUv6u1kd0Zo97LUOnVT4lExYpcvXArFKKlk1uwnV6GGkVQkKP+1WmVoNKF
	eb09AHdNCcIsTLXN8O7e3fok1zmRnWBmmtIGqdP/kkzw+CoiMcMwUhRCMvrRRKP1
	vNeDwNERaX2R34IpPCmbce0VizdRBD7tcRui/5ODwNVFjRGv0pSJlbOg3gWVcA7s
	+kj3Ww==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1890fu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 11:25:31 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1a5506329so246095ad.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 03:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797852331; x=1798457131; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJzntIYQfWeotI0wt5vyL4kGTsVYXFug0IRdMe8gBpQ=;
        b=iqHtZ3Z/850lDYQN3NZTBTJBgtLaqxhGQ1oPnrUAzOReN1qK2hHPoPdNKHuxR7tQFl
         cteCeBxvY7VURCTrBqHeVrHwHE4L5jBgNDsOclUtHdlk6Tfx6Xbz2jsuKH10/17/lin5
         T7ZL2YgtKiowBgztRub9SVRrrCi5fRjFmksCti6SwA2Fjn5dv2I14XPIDu2qCCe75onI
         zQ6XOCDObuXH5Ws5otz58A9vQ8nBo3I4RNg+FhjBP4qFA6+Qnud2zTt8Jq/54Gy9q9eZ
         G5pbdZcY0G5fE975T8FDXGcTWzLZRYUKj5ORHhqAfuw0/PubWqik68OZ3C1G1rhva1Hq
         f6Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852331; x=1798457131;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PJzntIYQfWeotI0wt5vyL4kGTsVYXFug0IRdMe8gBpQ=;
        b=hmmD5jESmag9eTE6IVeYjZk18X+8FkuCt4mJK9P1Z+lnvESoTeQ1M1GmCGDw8BNDKw
         kFXym+bIlw+nPKzMIsUyqW/diNmn6eYGq5dp2eklJpx/ggXdGgj9KY9u8sw7fsxJU74b
         rPqlmXaN+GbrHmzW7FPTF+UE2ayy6i3tGVmNyPT2Qg/dUu9Xw/0h+AWSXChrEZNyfeyd
         JSck0Ab+xfQdoxWvvIezXnfKplXoOMQmDvSfKsN3CBiZvyr18l66t+i0I0Ye6PKS/TyP
         hBTJX2sY84nWvieA6wQTOeL87yt4lm2wiVPoDTNku43pts+h1ONFSjB8YVQ48NpOy86K
         tbSQ==
X-Gm-Message-State: AB4q+uH1rL38UZA89wqqujrnc7iPMFXKrPyxB9Jn1HwsDTpkU0++OWNR
	iWOA6NakfJUY/oWNJFkOl4EYVZ7wA/swIedOELu0TktLGEW1m+HaaTxGoAu1ZY/7UpR3sZrI3OB
	x+Gon6kV6Rv6x1te8A4JL7dGKU3YNI0xkSTDVXXeRw3WeATY6VpDLMTBZ/z3rJw==
X-Gm-Gg: AZFdTZefYqSdfJUiozQ0pOU0UtW154A/SGvmklqW8nvbqCNPmIwbFyfjZwVVPT4be13
	reJgOzmw6QEL/WGiYw8m0YeUabm4KL8ke1SG3mBMW3ANY3VfwWbp8cfHHhykHGYrlEiioLe+dkr
	MUpyU82hVDYE5lnocQ0FpOhKWqg8BLSiVMRUN6KxJRdPD/KE0zlUl6xxxtMZzo2bUGxRgSyXhXm
	1PXRswIuvefBN6DQ4ZNvAy8LbIEcZpfoV72gRH7j8nR5e5unux7Us6poHlpu7Cjn6s00J9McRwI
	EicUteUGUambs6trbsg2PG3bO4qfWlwOhoWhcogziAgT2wsLo0YdkRs2B1oPDw/8G9eeIk7kqp0
	Sc7G0W7nOqFFjtvrr5m6YvKG08aYt2lDfcaNBGMyU3MQp1lC9Z384GdO3OzCibK0GK3+klxmUHa
	4JeEABXSO5a4GqQUxycAggSSBxfO4bTWK04Vsf7KMHCLM=
X-Received: by 2002:a17:902:cf06:b0:2e9:484d:693 with SMTP id d9443c01a7336-2f580757909mr46800695ad.5.1797852330984;
        Mon, 21 Dec 2026 03:25:30 -0800 (PST)
X-Received: by 2002:a17:902:cf06:b0:2e9:484d:693 with SMTP id d9443c01a7336-2f580757909mr46800545ad.5.1797852330485;
        Mon, 21 Dec 2026 03:25:30 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74e12be35sm11644485ad.68.2026.12.21.03.25.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:25:30 -0800 (PST)
Message-ID: <1c98066a-2603-4736-98c9-622de48e3889@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 19:25:27 +0800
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
Subject: Re: [PATCH v2] cpufreq: Restore cpuinfo when set_boost fails
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, rafael@kernel.org,
        viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261221063353.2460905-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261221063353.2460905-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XMbcAdvSwxU2fxxkTdeDPylcof_vyfyn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXzt5sh1oXxws6
 bf8OOoVB1I3Ab1TByk5HfX/feApBQAfedtF1JyP66hL7fkBGJw+2W8pA5EDrGxgcJp9Lz8xIqHU
 JpXD/w0G5+ZTiFql3h0R+763KtHw668=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b290cab cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=SRrdq9N9AAAA:8 a=KKAkSRfTAAAA:8 a=5rVmnVKZjsOWdGLSa0wA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: XMbcAdvSwxU2fxxkTdeDPylcof_vyfyn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXwzgPTcpetWh6
 jgF7rNJJD/C5vr+9xICbQTQyxMcdweuH88rgSWIGos6NKuY9fWMuFrsYweudjCl0dmHPca4CiFF
 VCv4jfb4TpT1znzYKMlO/S0+AIBnNYmtXEZDIzbotMCG55iMHWe1SKMmCsu13Lkm14jAJ2TjjKA
 iaKBV5TnazrhhAVtm/9upOC7V+KYzkGaUcQnuOCC3mDnBO2h5EXobdKygKcP5OllDpmqPuPz4j8
 bJpmPgwHLo6HmOmsUQntuTRLuD+S4T44s8nuB5NxQRlTvH+c+3kgNmAM10Z9KnsHKizkRJvw7Fy
 ZHUNcoolA7jNGAkie5Oey9sauZNsjjjkYrX118d7Il04spiW/jmbQTcrl1HaIakuXYoI8kdhEkc
 3gGaAj+CurkIPNVA3hOuctWd2erXJrpLxllr809L/PMaa2WJnSv02IIAgBqLT9Vj1iVQgyRpyNP
 U4CSlU9qG02aqckykmw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029

On 12/21/2026 2:33 PM, Jiangtian Feng wrote:
> cpufreq_boost_set_sw() rescans the policy frequency table and updates
> cpuinfo. If the driver callback fails after changing that state,
> policy_set_boost() restores only boost_enabled and leaves the modified
> cpuinfo frequency range behind.
> 
> Save the complete cpuinfo before invoking the callback and restore it on
> failure. Also restore it when the subsequent QoS update fails, and report a
> failed reverse driver callback without replacing the original QoS error.
> This keeps the local flag and the frequency range consistent with the state
> before the failed operation; it does not guarantee recovery of arbitrary
> driver-private hardware state.

I also agree with this hardening direction. Just a few comments on the
changelog so that it matches the current in-tree behaviour.

> 
> Qoder, an AI coding assistant, helped analyze the state transition and
> prepare this fix.
> 
> Validation: v1 ARM64 W=1 object and complete Image builds passed. An
> isolated KVM fake-driver A/B on thermal/linux-next reproduced the stale
> cpuinfo max on the unfixed base and restored the local flag and cpuinfo
> min/max with the fix, while preserving the successful policies and global
> state from the partial-enable series. v2 only initializes saved_cpuinfo at
> its declaration and does not repeat that A/B. QoS-failure injection,
> reverse-callback failure, concurrency and real hardware validation were not
> run.

AFAIK, there is no in-tree driver that leaves cpuinfo stale when
->set_boost() fails:
   - cppc, acpi-cpufreq: always return 0.
   - cpufreq_boost_set_sw(): -ENXIO happens before anything is touched.
     -EINVAL only happens for an all-boost table with boost disabled,
     but such a table already fails validation at policy creation.
   - amd-pstate: -EOPNOTSUPP is gated by the policy->boost_supported
     check in the core, and the req[1] update can only fail if req[1]
     is inactive, which can't happen for a live policy.

So no driver/platform hits this now, right?  Could you share how the
test case was designed?


> 
> Link: https://lore.kernel.org/linux-pm/20261218144808.2655706-1-jiangtianfeng@linux.alibaba.com/
> Fixes: 218a06a79d9a ("cpufreq: Support per-policy performance boost")
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

The missing cpuinfo restore predates 218a06a79d9a. It goes back to
6f19efc0a1ca ("cpufreq: Add boost frequency support in core"), and the
QoS rollback path was added later by 6e39ba4e5a82 ("cpufreq: Add
boost_freq_req QoS request"). If no driver hits this, should we drop
the Fixes tag?

> ---
> Changes since v1:
> - Initialize saved_cpuinfo at its declaration as suggested by Viresh.
> - Carry Viresh's Acked-by.
> 
>   drivers/cpufreq/cpufreq.c | 11 ++++++++++-
>   1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..ac6d37b65a05 100644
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
> +			pr_err("%s: Failed to restore BOOST for CPU%d after QoS error: %d\n",
> +			       __func__, policy->cpu, restore_ret);
> +		policy->cpuinfo = saved_cpuinfo;
>   		return ret;
>   	}

Regarding the boost_freq_req update failure:
freq_qos_update_request() only fails for an inactive request (with a
WARN) or an invalid value. The request is always added when
boost_supported is set, so this path isn't reachable either. It would be
good to mention in the changelog that both paths are defensive only.

>   
> 
> base-commit: daf3a6de9acc6b1a219992d432a93eb5a74e0053


-- 
Thx and BRs,
Zhongqiu Han
