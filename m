Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103963;
	b=n2Ztgw0w0Anxedy6/3THIuywvKzHCPSKtyps4a3cmn3ev8+fpeOwQN+sgonRxfY+dw4U
	 xqROB1U/DPoQysCdUVOK5jcQGzW00DWD/FgKSt+Q064QednlYQlrF9kJIfnrMYng7PwaF
	 2Dg4TCV5p83pTOzRJ/fiFzIHeDlfSxGR9OkKI4CORV4lvNm4n47JOt1pQYiIO15MP0wxw
	 bNZu9lVbmjR6tbZNXkPUdkU9Hlpt+Dtv9hn6qQ1jB92W5JoinFnAof1SrN18lSkdKz2O5
	 0WM+zyifFzffcKIb8cWguZGoz3qCOFPLSHTPV8jLYIgpEur0pNKK07WxwsOZwji0gMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MKnq9we5tzYLZ/8jAB5T74iQsrvDDh4hb050EiPrDNw=;
	b=C2Ohb2/1UnL6HsZlIoHzFGrD9rM+wcYljG88rJ8hdQzAfpvtGSv/cyMUq0aWR+UvzBtz
	 lJrhkllPINyeACNbL0m0SItOP3EDwcJtZz4gxk3G7iTqAxM/+JIYIpetQgfCgPD9nEfAv
	 4qhQ9+3Up1Kyj//HXYmfHt7wkBFg3FV25NbNYL+Aj8VaRPfF6Vhh2g3CNYc0xj88bBTQM
	 eKsaBfqxmRI71zv4p52tSguPnuXrAnp5XVL54s9lBcs7jD33DuQ9kqFFfG8Yv2rLsM3ZY
	 7/0aaggU6SM46RDXDwv8HrVtRgx7P6izln6Bkr7uq4imfbHbXmFcgpPJPwdoyfujIOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FQYr9r78;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A//tlNaL";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F884606A327
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 05:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F884606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FQYr9r78;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A//tlNaL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LS291946698
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 05:46:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MKnq9we5tzYLZ/8jAB5T74iQsrvDDh4hb050EiPrDNw=; b=FQYr9r78B7zFeHE/
	GKtYt3//u/Wt14E0c6AQGkiKs6XgQZilGed6057Bwv/ZSoFqLg+dN16y4lWaOvZr
	iA8mId6wqd1V7LPBrCxDovGpdEtvenRThszcpny8EtIU9/fV801fQWKfopv+4GgJ
	ZwC5Ueu3xwlOk1q/v/jDKymW0tT+oU5pBI/tc+0EP/+XIQ65dhZc4kBJjkFRSRKx
	wxSZgk6gTp19CMFGNjIOcQs+X/rUCnNRJWmFzuYJ3EbrWHKEHD0IUXGUJF9PUgqd
	uODd96L07GG/S+yiTpMkcXsxu9QrMV9kr8tg4CZ+bpII1JGvl0QCakDovrJqSsGU
	i2Khfw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtp9b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:46:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so15352315a91.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 21:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796103961; x=1796708761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKnq9we5tzYLZ/8jAB5T74iQsrvDDh4hb050EiPrDNw=;
        b=A//tlNaL6JORXGsr34syRXEX4BirmsskXShFqRRA0XMc++NVLO7KuE03LhGapn8uG8
         MXiJPIXjcobOD7b2tsods5NsE4OKkVqGGouFolN7s6i0B18D3hDV22eVqtLE1t7Qoy4/
         s1ET2QunNyxQGa89SzGWoCGUWCo5Hbcpxh0GonpD46xem0fuleinkuWwqGlU9o/UWv0V
         teBRfeNrVIu5CSTuX/RsMlzdtaY9QEWIhWfsJH3z/kQf2ft7iANTMnBMw0iliSZJTSx4
         O/5EBSd0THRgnN3Ewu8oPb/nM8cdzXYDWFyr8RCCvSwrqErB7H2d7bflmOz8F8Ev/FDx
         GxuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103961; x=1796708761;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKnq9we5tzYLZ/8jAB5T74iQsrvDDh4hb050EiPrDNw=;
        b=1LUo/gKOFHK4qYmM/A6ZhZQbSzW8McgvrZbckVQe+rpyYtHgtkIjhA1g3aVC5zpYZ0
         m+jqYXWXK3d0BPbA9vzMXiCP2OWbJNWFD75/HLq6+ptdlMriNAIflAClfgluZK0016JZ
         5OrtJcfzpNz9yz++VUm3UzcY8rfNddCzIo1GmsueOIA3W4/Y9T94YRLdUSvQQ5VlhS4k
         uVQEpQtup6/e7n7aY32W7iFd83WvEK2MvUt9BlAaputHMQk2KujHh2/oRQbB4l0dmh0i
         9rcwPyU7VJN8Lx+NNKnWeuVAb37ACEtbpZx5zQFhhVkXdBhxuZUz7yxx2vSc16VqIwws
         oFRA==
X-Forwarded-Encrypted: i=1; AL+hErG1/0AP/aTi4hpMFUfmZ4hKUr2r6pU86zvVcr/JCgkdQMldDI/sYbFIsF4Y+sxlUKaMBT3QixrexA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+PAqTCAnWR8I8Z5oS7+SMZBe8wSix2P0Ri5WY19A4cDwmQlM76
	/0jXCE7h9wRSvdW2z9IobU6UD1niefLfW45uegY9YfYPBWo6X7eT4YYmLrtGclFFaNsbTOfHNxA
	JLoAGQnnrQBLaECnuWTDDTie97ZyDfbq5EwtgZpGhEoAgCZaPvkeI2GC8BVWJIg==
X-Gm-Gg: AZFdTZfg1qbpWfwQuisq4uEXzAJqgrK4XsTV35GeSWqb/GEWeoHeI8ONDhhvuBFCcYy
	BRzuaIlPxQdb/a96u3oJdoeZ5C2VtbGXtvTYedAaLRONdiPW1c1ggkLRyhSZvJU5NtoDRuH1yKy
	8R4/wg3xS9kremSYX1zh3h5xfYEgbktjHssFdWBjJAv/sFRKHPRG21ikt9YMVTvbZDBgKg6C27x
	fNRm9wWLwNX8qqBaZ0x/SIKfRwwqgErN3i+u+zl7bt3M8d2pCP9jgmm8D9D5q8ekGKGc6FrmEp4
	KOp9izMaYExvO4ok9mcdE48fSPozGrA58niO3PB7fs5y7Cbl9P5hMZCvJfsbg71bhVmy7bBxznA
	Ns1nxX0c/G/dSRTCpL23Am/t1xoPHc+GiTe0nzwsv6pTFomj08Lymj8FufOaQ+FToVLiftgfJRm
	8w6pYMldECxGCaqNzpPX9dnmTsBn7lZW3vvisa0nz/81wF
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr35827968a91.13.1796103960698;
        Mon, 30 Nov 2026 21:46:00 -0800 (PST)
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b41c8d9275mr35827942a91.13.1796103960160;
        Mon, 30 Nov 2026 21:46:00 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578dca0sm59121401a91.2.2026.11.30.21.45.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:45:59 -0800 (PST)
Message-ID: <be8af4cd-3617-40ad-beb9-1e9fa538fdc4@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:45:55 +0800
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
Subject: Re: [PATCH v3] rust: cpufreq: mark Policy::data() as unsafe
To: Bilal Hashim <AeeSec@126.com>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
        linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <179601931477.53916.8421457569118687551@126.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <179601931477.53916.8421457569118687551@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e5f19 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gnbuhwpKAAAA:8 a=EUspDBNiAAAA:8 a=ZLrEuAr-wMdrsATRgLgA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-GUID: cwUBRzoLSW8Kw8J4E02WODc_2Udnzze5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMiBTYWx0ZWRfX4CL0VIEtsNqZ
 hWTdoE6yEkddVgvt3k4abCnb/C1YeZbw914iVCJElwzPO2APqsUXZwW87bVNYfKPKnfUdvxo+Dq
 aJ/l8FL7szzPPpWkwm1UBkdhBvFS5Vg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMiBTYWx0ZWRfX/KuHkKcG7e0g
 uAXi50eXnbmbI9c3CMRPCdD2nIA/WpHUUS85AS7yT7fkp1k2fvySg54PxzuxWYpY0y54C3BPkzy
 au1Sl7SX+zNaisDGNhWKtC7hwyh8J0sQD9gsfdtJxK6hHxWKV6n1GVGbBRek4JYuG8f1t8Kfs+y
 FIz5gaaeQ7cUISr7qB0jYR8C/j7stMliTGe2KqHo4tmEKrExGQtyw5YZ+EvFW0WjkKAllWPEcEt
 b4o0whyNF0/SRWGyRxQFHOrXoPsyxrnoD5Jlnp7RuQaEtp9QCY54UjZu3uVhfJDgj1PthyV8NUR
 wNn8C+1gccGGAfSKExROCluIwWpeH524kMk+DyL1kHasIZs4La6qTKeUBI+uotX4D42i3qm54Po
 GUr4NPU+5eo12gxg/EINx6C67nJ/xxOYFRlbbSlEcVt2Q+WZtqugKcYIjzpqTIHWF5PNTpc2szc
 5LwbMBo+FRDE+7KxYlQ==
X-Proofpoint-ORIG-GUID: cwUBRzoLSW8Kw8J4E02WODc_2Udnzze5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010022

On 11/30/2026 2:15 PM, Bilal Hashim wrote:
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

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
> Changes in v3:
> - Regenerate patch with git diff to fix corrupted hunk line counts in v2
>    (thanks to Zhongqiu Han for pointing this out).
> 
> Changes in v2:
> - Update caller in drivers/cpufreq/rcpufreq_dt.rs to wrap
>    policy.data::<Self::PData>() in an unsafe block with a SAFETY comment.
> - Add Fixes: tag.
> ---
>   drivers/cpufreq/rcpufreq_dt.rs |  3 ++-
>   rust/kernel/cpufreq.rs         | 10 ++++++++--
>   2 files changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 2b1f18b..32d8ce8 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -178,7 +178,8 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>       }
>   
>       fn target_index(policy: &mut cpufreq::Policy, index: cpufreq::TableIndex) -> Result {
> -        let Some(data) = policy.data::<Self::PData>() else {
> +        // SAFETY: `policy`'s private data was initialized with `Self::PData` in `Self::init()`.
> +        let Some(data) = (unsafe { policy.data::<Self::PData>() }) else {
>               return Err(ENOENT);
>           };
>   
> diff --git a/rust/kernel/cpufreq.rs b/rust/kernel/cpufreq.rs
> index f316711..e6b13d5 100644
> --- a/rust/kernel/cpufreq.rs
> +++ b/rust/kernel/cpufreq.rs
> @@ -646,11 +646,17 @@ impl Policy {
>       }
>   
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


-- 
Thx and BRs,
Zhongqiu Han
