Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191840;
	b=tGr76q4F2Hwc83UTTubIpr/lMS8Kfdg2YVON6Q8i5FD0drKIVyuithgIr4F+jH8M6Nb1
	 WjBVwyPxjTr2qxVfDoP8nKiHDtbv4LKWFvIbm/7stSGo9Ppe8NCk067BCfTFarjxT8Pu4
	 B9HxAOLZxyYalx1rBmaj8ILkRYIUnkT29UPpIL838SP2SilLPfdE88zHbHkbdaS81Cl8M
	 AOOiwoIH9YXCL/50RCGDY6eOYpyIR6xjEca9o0kHjC6XBUdD9mQ9bXlpzGRJslawxJp1C
	 jBkPYR43TfhhZDCbBxxoxcv8qj7i+dyjWQZEe3xmooYjjvgju7eqcOl07Kgqqg49G5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WlunsCbhRPXKLcdl4/c6/bBOUKAEbm9j1pTrf52fI38=;
	b=iOaxIQW+dJYN/lFHrDmSREEdhUqzbzidBDjgr/7KM61IedUg1wHnqX+p2gmGU8gbbm//
	 rQQk5yKM4Ia01LtPlm1C/esd+HDXhCUtSSJ56P7whGKV8LhW9IQIlu0g/oTF6UGllGaCz
	 vxWkw4GzO8iHaplRVnpc1OsKsCvEus+Uw+UOXK865mHJ39T3RiLrLUyh8U9seBUUs3bWA
	 RZSbVhBpFf12sb6HHraFVm3OtnYn/yrjsIALe0OrIg6mXm56aR4VhtDZfaBzwUPzdiIOL
	 /ofWc6hQAHasL1WST0qVcow2sdHmf4K9zj0N6Kxi32I/CpadO30JpQRkda8HT8hIUzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WEAu4W/z";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LlIsWtUm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B010F606A333
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 06:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B010F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEAu4W/z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LlIsWtUm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uLsS142255
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 06:10:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WlunsCbhRPXKLcdl4/c6/bBOUKAEbm9j1pTrf52fI38=; b=WEAu4W/zih0G8xPj
	QKgW916a3c6AFxBKjU0IHGtIJLd5K2o2v6d7tMaAAVKMxR8oEwWuXP5kAC64j3p6
	krm+AmDjrDYKFXYo9dJ38XJ6o+GBpttWoud7X3pLNO8crFuk9JlQAQAgiqUWeEJq
	OR7LWLfbRqo73xSOdIGFbmXW5YIi3zQnYsktUcttE8ozBWk6UaTTfPZuKBHbfbXM
	BKSGUtgjvbCo9oQAs4a0Ic/q5bJt8tM5QoZxuclKOczeAJPbZZi0ydN/88wmlBZW
	WOhn9tkfkEKxjNpR9xZNn1g7KqlKKJSxUXmQFkIfyU8ciNfVk6aIhMqjvSqQLXwP
	IZBSjQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm20xn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 06:10:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so9809112a91.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 22:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191837; x=1796796637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WlunsCbhRPXKLcdl4/c6/bBOUKAEbm9j1pTrf52fI38=;
        b=LlIsWtUmyyjfy8roYJa51vGZX3WYR1elFGlZLugv2SMc60wyhEnt9BhtOFg36E/smQ
         kC96mwbWwoxRgitegqKqELQb1+tMHKYs97Fu9WBTpicpoSmpiJhJDucn8jB7BBVUFUaG
         KyY2WsCRG7yTWllN5tDvSANt/Bqm5U5fQqaen46E4OcUjHxpPw9cxvNyiXCUYfRVbVJD
         Zp0p4Z3N7OUC7IfhAug7yuf77QlNiQBIu2JCzkNLISx5Gi5uJSl/l9oiZzcE5C5YdEZ6
         dbUsW0YWW/LPNtG1tjRc/PqKO9ijx8zaAgeFcvjINo29dxX/WBcED6W+l1AN5deb5/TT
         SzZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191837; x=1796796637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WlunsCbhRPXKLcdl4/c6/bBOUKAEbm9j1pTrf52fI38=;
        b=kGrkurn3W6vJfpCj0tGdqQ9gtUVYVg5GgFi0gEJuCAyxbQmwbLm1AiMEOfDxM1tRBZ
         tuejuuz684Jhsk4lAsu1XqTaNcH+UFctu9kwv0Fz8MfvgsW51FUmS0GWhqLZN8Cjek/e
         wWScl77TXqasXnDKSbez2dOyl53RQnFsY3G9OlV8jsiaUbPgNjrgKNftaok1EKC6rqoU
         i82k9n5+d7Q1g2nerTs62xvSAprY6opCaXpMAWDtkdYPcaZpCmBAPHy0k6e2wNUUEM9K
         V4/UBH0T6AbYxj98fIJZsOIGU3J7jBeYIjcabP4IvXpgxv7qt+6hyuF8db6xfziCitVi
         0xwA==
X-Gm-Message-State: APuU4Z+dwByrBxknZdmMMdbJSBMr1wULBuHorZKd4s5t7KIKznXZIvsB
	G5uSGv/8dTmXI539GqbOUTLqYhh9twijWLTa5PZhEiPK9oMPJqrY11OsCeDVrYjz73JNmSYkm3P
	z7Ylik9xFB0G/62aUsiU1xB5RsT99hNzvzUA8aXSzaC0YL03Ppc0LgR9Ru8/iCv4X6+gaGA==
X-Gm-Gg: AZFdTZcvMSAqJD05pIW41k/CVIPmmfx0fowph5Y9LTmwTUnAqUmryfoYeE6JaNYJsjv
	4dCP3jiRk4ONipbAoqDi5IipU/obgjBpb3eQEcqc/mp41FBBe0Jko5shSfXLRcMTcj9OUYVWmF1
	dTMhjEVfPDRlFEuxDT9fwqd1f1ctpO68BkpKCM83DJeE47whOEyxDUk0/bKsI9VFW9Gt2l15Gs6
	7tcOvy68tJMOIJyRQlAvAvyrw3k+DtRLnwM0/TWQcZtRVuickUIwAXQO2aMi558PnKyofg7EOl+
	/gXlc8gdWIZIFzHe+DmtvtYw4BjzBtUF3y7WoIyNB39f7v9RHnTsWowireFy8OtASrePjz+xy5m
	gfdhJNqFE55T4Zz0JtkfIDdgCG4w1SlNTdq1VFvkF52Lol5hjCq+fYvzk+8rJ3Y4DjH/HASRHJg
	CWmuLFKhZDhc4gDdt/qmnATS5FL7fIBekcaiONITjGm9bF
X-Received: by 2002:a17:90b:3148:b0:3b4:9a2:9a45 with SMTP id 98e67ed59e1d1-3b41c92eb40mr42998909a91.45.1796191837030;
        Tue, 01 Dec 2026 22:10:37 -0800 (PST)
X-Received: by 2002:a17:90b:3148:b0:3b4:9a2:9a45 with SMTP id 98e67ed59e1d1-3b41c92eb40mr42998892a91.45.1796191836543;
        Tue, 01 Dec 2026 22:10:36 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm1603737a91.15.2026.12.01.22.10.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 22:10:36 -0800 (PST)
Message-ID: <25793eb0-8693-4357-9e27-e57d8560edaa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 14:10:32 +0800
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
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: implement software boost support
To: Poil Zero <poilandgginchi@gmail.com>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <CAGdLfDcMMwScX1wxirX_nyk2aR7NU1AqZ2XrG-5Xb_hcbc8EdA@mail.gmail.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <CAGdLfDcMMwScX1wxirX_nyk2aR7NU1AqZ2XrG-5Xb_hcbc8EdA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX0fQaoVsgqEyl
 lmXemfY7MZrOxOF2+gyZSi1Gj+IZRHu0lSpWaytR2gqmi2j42tNXuTLrcjnPdhcld2UxwDHljen
 O9cmfksXN9nbmNdHNhz7ArA9sZUmDJk=
X-Proofpoint-ORIG-GUID: s5uviI2-kHNkI3eBThOStyGHWGnLtL1A
X-Proofpoint-GUID: s5uviI2-kHNkI3eBThOStyGHWGnLtL1A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX4Hh8XkQfHh7R
 AFAv2VGD2dza689gOeEaM5MgKIFRWuxcsIzGxMKSAF7dAt4xdSuppi/e2ttlIYQhUe6W+khOZhK
 XgEbYAD0NhP7ITKcHD9GsLSSkokV2IOeQN5/Mvet59tkxnIWabLXU6FmFJURgU50jY6NBbkTl7K
 cI1EYrlXvIKPgpdn3cyHqt7qSVkYwzu1n3wDsjeIA/vUgsRUEOQR3D20wWRmt28+sh+RNXCJqfb
 rSHNh9cuITY3qpSLs19U4xtRBZKRol+5yNUOlrBpfd1j/rE7jNv34ZciV/dBMgZtRbFVf8Duod+
 USyhT5sr/A9/d9o/NvLoB3GAmhZH6NMmApsSne/fku9qXssHqdU5LlBnz7F+r+iZlXCNs1RE/TO
 btRNrFPLSa9WdnpnNW/SEzoQXGVh/zEPFS/0gmipKGe/2pkXUgUqR/Xas5akGHVGN8REiNEfL0K
 ie29c8OVtQ30jVJgyyg==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fb65e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=nmFGIUET8FzaKE_AuNAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

On 12/2/2026 11:51 AM, Poil Zero wrote:
> rcpufreq_dt advertises boost support but its set_boost() callback returns
> success without updating the policy limits. As a result, enabling boost
> can leave boost frequencies outside the policy's usable range.
> 
> Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
> updates the frequency limits and QoS request. Start with driver-level
> boost disabled, as cpufreq-dt does.


The checkpatch.pl reports the following error:

ERROR: patch seems to be corrupt (line wrapped?)
#30: FILE: drivers/cpufreq/rcpufreq_dt.rs:62:
cpufreq::flags::IS_COOLING_DEV;

total: 1 errors, 0 warnings, 54 lines checked

Did you use git send-email or b4 send to send this patch?


> 
> Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
> ---
>   drivers/cpufreq/rcpufreq_dt.rs |  8 +++++---
>   rust/kernel/cpufreq.rs         | 15 ++++++++++++++-
>   2 files changed, 19 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 2b1f18b..e0e1814 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -60,7 +60,9 @@ impl opp::ConfigOps for CPUFreqDTDriver {}
>   impl cpufreq::Driver for CPUFreqDTDriver {
>       const NAME: &'static CStr = c"cpufreq-dt";
>       const FLAGS: u16 = cpufreq::flags::NEED_INITIAL_FREQ_CHECK |
> cpufreq::flags::IS_COOLING_DEV;
> -    const BOOST_ENABLED: bool = true;
> +    // Keep the initial driver level boost state disabled and let the
> userspace enable it if
> +    // required, like the C driver does.
> +    const BOOST_ENABLED: bool = false;
> 
>       type PData = Arc<CPUFreqDTDevice>;
> 
> @@ -190,8 +192,8 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>           policy.generic_get()
>       }
> 
> -    fn set_boost(_policy: &mut cpufreq::Policy, _state: i32) -> Result {
> -        Ok(())
> +    fn set_boost(policy: &mut cpufreq::Policy, state: i32) -> Result {
> +        policy.set_boost_sw(state)
>       }
> 
>       fn register_em(policy: &mut cpufreq::Policy) {
> diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
> index f316711..ad01387 100644
> --- a/rust/kernel/cpufreq.rs
> +++ b/rust/kernel/cpufreq.rs
> @@ -544,6 +544,16 @@ impl Policy {
>           Ok(unsafe { bindings::cpufreq_generic_get(u32::from(self.cpu())) })
>       }
> 
> +    /// Provides a wrapper to the generic software boost routine.
> +    ///
> +    /// This recomputes the policy's `cpuinfo` limits from its
> frequency table, taking the
> +    /// current driver and per-policy boost state into account.
> +    #[inline]
> +    pub fn set_boost_sw(&mut self, state: i32) -> Result {
> +        // SAFETY: By the type invariant, the pointer stored in
> `self` is valid.
> +        to_result(unsafe {
> bindings::cpufreq_boost_set_sw(self.as_mut_ref(), state) })
> +    }
> +
>       /// Provides a wrapper to the register with energy model using
> the OPP core.
>       #[cfg(CONFIG_PM_OPP)]
>       #[inline]
> @@ -741,7 +751,10 @@ pub trait Driver {
>       /// Driver's flags.
>       const FLAGS: u16;
> 
> -    /// Boost support.
> +    /// Initial state of the driver level boost support.
> +    ///
> +    /// This maps to `cpufreq_driver.boost_enabled`. Boost support
> itself is advertised to the
> +    /// core by implementing [`Driver::set_boost`].
>       const BOOST_ENABLED: bool;
> 
>       /// Policy specific data.


-- 
Thx and BRs,
Zhongqiu Han
