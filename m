Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010067;
	b=SOhLoU2+nuLyMeGKHQ+UVnw7lPbJ7MCrq7Dlj7mBxsOwpwwVCm7wrU77ERJ2JaTV6MFL
	 iCvK5ZBuSVBmPU/BeG5CF/cKElf1CZck9PehPGsxbQKUY8+ss1CmhMQXEoEsE+HxkbNRD
	 r2HCAxiM0pNTvgwn5XE1FaLAOEUuFmc8Z7sdLxh0pAQY7wDkh2HyIqyvuYkstILnHJh6H
	 VuPdIWbrbEh6iwUWPjuIFEdLfvGVJPoEbelGYovOWWaosTOqj3BztVCFDI6oV6JL3USZF
	 YoUMUozVnUG7GxHAvghZQ7l0QPHR4LgWIaTLWGLHVwnrCAQywwgJg9xVO206ojCM5ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mKEod3NywjmA360GuG2TSBZsafPGFU1/lmvqUrmhPYE=;
	b=n+we+3PrWP1fEm8/AyBd4WJ8QmhI6OkvJ5LW156uLyfP1zRGcEBEoan/QuouWfPdgV4B
	 SqDae2uXEYpJE12BHPa0fx93hh99MW3oUMerWlwqF2eRx/9YUAQ0eC75DVoNK1URVzSCV
	 dCaYnLhcBUuHI5gJ4GaaioySXRL9FQLDj/JfnRXw4KMOuFQfbdw5Olr4e2WiTy1Rt9KUf
	 lDTXbrLUAprH1TZZol1e2Rf48gRs0ZZjMSbwhA0zvMnR0MxLJeEZa2Mcx0wE6dC7z9Bh8
	 djO09R9LOIS4WAt59IVJFDU7rq7InbLWpiRzbZhwZR4wluYKfATdd2j0Mb0U++U+FXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RpbG6+qx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gIqGlEyp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A60606A334
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 03:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A60606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RpbG6+qx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gIqGlEyp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kDNa726700
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 03:41:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mKEod3NywjmA360GuG2TSBZsafPGFU1/lmvqUrmhPYE=; b=RpbG6+qx5AQ0QNxc
	LSWLhzWmjENvBWoKuG+B8F5zYWYmVTrROToRjv3nSctj5VHHbBFkXDVfBMHmkZB1
	t0TGOCxxX+kb4B1mQ6ToIxhlXAg/MaJ20CMv8tHZyfyO0XSCM3bS4OZTQNXUyP84
	ygPBJ7D4DWMMNBHI7kgo/u7+5eHFmsLj0SAwFqc/z0pswJP6nGlvL5VPVPjH+yO+
	t0HAEnSJPPY5sLSri6S9CRjePIVBJejHllenK+WNaECVw7SSHISrlj0EefU6VXv3
	GvlxXgnFz+5ktHFe/fuLSwxtatJvuCDBSgMumF+pTFj6qeHYX33CaUvsL075W2iq
	9+pmnw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7cery-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 03:41:04 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a06750c74fso7283591b3a.0
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 19:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796010064; x=1796614864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mKEod3NywjmA360GuG2TSBZsafPGFU1/lmvqUrmhPYE=;
        b=gIqGlEyp7Hjwg1izU5YAaph0ke0QTIeig8yt87d6hK+/TW/w4Yn+ZlQVyJ7snF4QLz
         tXLbLlWRIUcNr/7j6ei6+rZY35RbJBoCXte/xdUX4oo4UPSQY2WC8yvTAJZNykEgNZXQ
         vkk8cteRkJcBEdFGdt97mTWw63Y545slnBuOIvKsaumh2TH4IGF19EZYhnb69DJBwosT
         OAjh6ZgUl4OGtRB1fcCxYcCQB1YRf7Twwtmesbtzvsn6w04+Uk4OtlPWmlkmoU0UdPUU
         r16r4ACRYA9HD5Ik3EzGJkDXPWA5GCTHdrJRO8zgOQALTFpR9pkOzESLngCMfHMNcswV
         kqDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010064; x=1796614864;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mKEod3NywjmA360GuG2TSBZsafPGFU1/lmvqUrmhPYE=;
        b=zfawtfcA1x2jyWNDvFuiMSo9itMd05PQWY6bTa5Trp0fkeXW8LOi8d5x48Ct7pIAkc
         eoi6FNoDuHYmgwrXgDYDe79rzcau9fX38Nlj6dwWcqtPIQYn6Kcozz8QqW8K80IpLoKC
         Ml0MDJPMBqVd/ekK2Z7ZT2yWvfSoOPXABwBm245j/fg6fb+/WeIqwIs3nxAMBCiS6v+k
         kDT0o8tZO6rIc4QWW6pPleHER0VdhVzyjbWpPdWreiJ5JmiX+HahXy079FYhZWNjhrfg
         oyP5gKfljYAoCj7ZcAWytJbfBK8C1WEuQ23MmZIFn3g8C1Mz0vHXTBxQFprb+G8U8y//
         V7Xw==
X-Forwarded-Encrypted: i=1; AL+hErH4g3yj7tMhkIQ12VH27IijcZpyn1ILxyijChrBf+/7o5155jcpfeLxZ7P5fi/Ar5C/x7AjByLVzQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+BVai/wQsARseyFlUFRH0QAED3D222TmASwuehi2+yt3btVeUC
	v+yamoUXhAjOfXcFZ97E80x74yrMKvoTgn8A9BRmwGeqs1mP89Ny2mrt1+64yGUh7YF6CWp4PGz
	oQCpMUGiM334GhO9us/zdxnS/9VnLLTDhpCmp12rN6A/UIPVSoHccIdzetUKdaA==
X-Gm-Gg: AZFdTZdoTKLK6M4Y9x2nDlc/Aima2y7ZwMQv3/ZLfw5+ZMoEefMxCARR1+BZXEAbIb8
	zk3wWj8UuQ0hRAumQD5UAJ4ExVqXOvVTXDl841DnSLF4jOmIyd4TzC+scRjYbXJxn3Yh+enXTjU
	Sh/F8VXzq4rNrcXaosSfSzWJF/zNI+7Uc62xiurEUcGOgq4VwtdyiOW/OvmwjsayYxB6jrLrTYp
	VxDkaphpuJxzocRy9SPMFNYGAUzVtJxzMDJFduGUNQMujhCF+zAhhpKckw/YXy8DtHjKLC33pfQ
	FOMSuA+Wyo7Wucfn5lPbJO18xtSXQnC6zY5g1lrcCEfCGZy2xq5BfgPVNz2J1mvbsB0Pasl7hS9
	xKOBHU4FSGbE59dicjoQWgEXFLDy5LtjA7P/bQ6HdT93+iq6O2WDv8/a8d/y90oXDtM/56acWwC
	R9mkdP44J7TPFajWXD56EwmGO8sabxb6IM1WIrr0U/9aJD
X-Received: by 2002:a05:6a00:4299:b0:89e:9560:fc7a with SMTP id d2e1a72fcca58-8c87c38b456mr27619711b3a.29.1796010063988;
        Sun, 29 Nov 2026 19:41:03 -0800 (PST)
X-Received: by 2002:a05:6a00:4299:b0:89e:9560:fc7a with SMTP id d2e1a72fcca58-8c87c38b456mr27619684b3a.29.1796010063484;
        Sun, 29 Nov 2026 19:41:03 -0800 (PST)
Received: from [10.133.33.226] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm16908488b3a.17.2026.11.29.19.41.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 19:41:03 -0800 (PST)
Message-ID: <4e89e29a-ac24-488d-bad8-782c12ffdf1c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:40:59 +0800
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
Subject: Re: [PATCH v2] rust: cpufreq: mark Policy::data() as unsafe
To: Bilal Hashim <AeeSec@126.com>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
        linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261128140253.1927-1-AeeSec@126.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261128140253.1927-1-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 5vCiW1fxIkklI1jNsb574AAwwhOKXCtF
X-Proofpoint-GUID: 5vCiW1fxIkklI1jNsb574AAwwhOKXCtF
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0cf050 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gnbuhwpKAAAA:8 a=aqzBIk_FKxqTBtLDkqwA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxNCBTYWx0ZWRfX+9indFMX+4pN
 5BfS8UQox6nJhdq9OpoPyzkr1S9bOApiDBxjvs5FTRMApheFxkM1jhtbJEn5O2a7xjoTAnaJbb6
 WZaxPTuaOSE1Sg51/WyQOyUpyW2O8YU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxNCBTYWx0ZWRfXyJl6NUYWZbwn
 ccdcu/YUJevHgrx7YHSkCeV9k0R1E7wBfhwKcaYjVTsIxilBhP88Zmu6HRUbaNE153e2WWZdRhs
 8CDAO17aI0aiVCriLf9oLIkberkI1uOuDARfh9SSoy6Z5os3TaQT3BvNXJNTINKnxkk9WNJw/2E
 1zUG8xkE71uDHzsZs3x+oJfvHvRJRsjIaPRQMnFx7xX9WT0Bszqyk8n3I4DPiqA+v4bMSN1giE9
 6iRrEYTPRcjaglm4ld9NYyJiVia4pAbxfh0oBDTTWsgvItZOPNirnMHC3LDUwfIOTSBk7dSdJlA
 tMmxFJCyJnH/f+tzMiJKGwkTgK+zsYsSsF4hv/A7/9cHpjjt6fvHEeQRaUVx3Q+3zBdys0O4S9y
 ta3iU/rOg8CjQgEh+ZWnXu6LbkLW2lotEWkMVVW5klqNn+oFhse/aoRqul+kY4yZ2UgDlrFoAnM
 q9wKfpLr4ivaJOtRaKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300014

On 11/28/2026 10:02 PM, Bilal Hashim wrote:
> Policy::data<T: ForeignOwnable>(&mut self) is currently a safe public
> method that casts the untyped C pointer `policy->driver_data` via
> `T::borrow(...)` for any caller-chosen type `T`.
> 
> Because `Policy` is not parameterized by `Driver::PData` and performs no
> runtime type verification, any safe Rust caller with `&mut Policy` can
> invoke `policy.data::<WrongType>()` and reinterpret `driver_data` as an
> arbitrary `ForeignOwnable` type, causing type confusion and undefined
> behavior in safe Rust.
> 
> Mark Policy::data() as `unsafe`, document the safety precondition that
> `T` must match the exact `ForeignOwnable` type previously stored in the
> policy's `driver_data`, and update the in-tree caller in
> drivers/cpufreq/rcpufreq_dt.rs.
> 
> Fixes: 6ebdd7c93177 ("rust: cpufreq: Extend abstractions for policy and driver ops")
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
> Changes in v2:
> - Update caller in drivers/cpufreq/rcpufreq_dt.rs to wrap
>    policy.data::<Self::PData>() in an unsafe block with a SAFETY comment.
> - Add Fixes: tag.
> ---
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -178,7 +178,9 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>       }

The patch does not apply:

$ git apply 0001-...patch
error: corrupt patch at line 43

The first hunk header is wrong:

@@ -178,7 +178,9 @@ impl cpufreq::Driver for CPUFreqDTDriver {

This hunk removes one line and adds two, so the new side has 7 - 1 + 2 =
8 lines, not 9.


>   
>       fn target_index(policy: &mut cpufreq::Policy, index: cpufreq::TableIndex) -> Result {
> -        let Some(data) = policy.data::<Self::PData>() else {
> +        // SAFETY: `policy`'s private data was initialized with `Self::PData` in `Self::init()`.
> +        let Some(data) = (unsafe { policy.data::<Self::PData>() }) else {
>               return Err(ENOENT);
>           };
>   
> --- a/rust/kernel/cpufreq.rs
> +++ b/rust/kernel/cpufreq.rs
> @@ -648,9 +648,15 @@ impl Policy {
>       /// Returns the [`Policy`]'s private data.
> -    pub fn data<T: ForeignOwnable>(&mut self) -> Option<<T>::Borrowed<'_>> {
> +    ///
> +    /// # Safety
> +    ///
> +    /// The caller must ensure that `T` is the exact [`ForeignOwnable`] type previously stored in
> +    /// this [`Policy`]'s `driver_data`.
> +    pub unsafe fn data<T: ForeignOwnable>(&mut self) -> Option<<T>::Borrowed<'_>> {
>           if self.as_ref().driver_data.is_null() {
>               None
>           } else {
> -            // SAFETY: The data is earlier set from [`set_data`].
> +            // SAFETY: The caller guarantees that `T` matches the type previously stored via
> +            // [`set_data`].
>               Some(unsafe { T::borrow(self.as_ref().driver_data.cast()) })
>           }
>       }
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
