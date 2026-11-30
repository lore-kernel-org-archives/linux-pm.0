Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027012;
	b=ekU/5+9NQzC1fBdfquhrtYEoxrYr6T162Y2fVJlH6BIr2UMq4CFd0HHdnB13WzaIBf5s
	 mdvmnfSlBjkchCdwm77qgatH4/tUYSKv958+XZVxe7OGlnIDuhcs8sw/WtfvtNQ2EMh5e
	 yhNADz1bRskfj20cMZsu/S7jkWseD4Izsh3nMwIeS9Zrv7m7GjV4VsWrCUoQ+eBq2+MUQ
	 oEzKnIHT87MGwPsYybsJ3D85roKoGsuY2L38FcDl7LOcy0ZeuWuX/2Q3zL4aiEMMNVsaO
	 b7hdyEzVFqJTHMNpLFYXRjvnphYrHoFN0IEtBsdE9dxeUwOEZqax0ZstuNOwf9SPoDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=;
	b=0ybKnD0DHcWphUGNbJ2tqk0UEkDVnxDluXGgHlHf22dn+kO1H7M8f8SH9bcUs/jpaq1Y
	 BTmFp6ibfiI3xqoBPlgX1c6FLPDUkzJi4iWWkbv7jjn5CCqdN7nyS0VzoGy64uT5Q1MIV
	 p4U/Keb1+gxwjATrNz2EB5b4h47pQRyq1c32txg2NQJNxAJQtisWF7C8wNzD6SBHX8SKd
	 uQJqMvYmMyrul7y+WSgWYCPz+B10X2lEaVc77uIJQ6gWMC8FLwde4kV+k0MYdF1NnIPPf
	 OsGhuypct8df9ZT4ZOqinhx0eWRcnepXnTyMoCvVuguDdvq32c/H0dvZZWpbjjbU+Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUFUtm8l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h51puMR1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36765606A330
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 08:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36765606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUFUtm8l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h51puMR1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GW7x1298950
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 08:23:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=; b=DUFUtm8lUnPDm3wJ
	yB1pJ53flkc2m6v1AUL5GoGIkPFIF6V7HdSyjtyo7aivHfYFLo6Zdf1sc7rwMr5/
	t4yzTrR6k++VouvCfgi0gaPn18uZ9ePrbuGFcRJpOkSV+6jjF0bu/1WGEj8jQTJ5
	vAqd0PplUXRM+oNaXWUqWI+fOmbkfVMbYigQxh1JSsgDPQVR/7eqWsK4yF819LCD
	KZ5QZWXUp7O6nA+MkxlHMuCUM8xh+rAbrxMmer9AUMy1Eb3i6kJK5sozRIII/I0C
	j/aUZj7LG8xeQo9lQxcobi9PULBIBaLbafVYeVmssWhWfV7dqQvjAe12viM3HvRu
	qHgk/Q==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7db0y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 08:23:30 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd4dafdcf3so4055493a12.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 00:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027009; x=1796631809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=;
        b=h51puMR1bym+dxgZe1md/CNFTL8gNinQ/4aV5Er9OeN7nSvZvnh3/QKbi2u4LoMACU
         s00SVGhxv9mkwuryDY3A7NChqhrXmXtgKBxHRqrPghx/msR5jpfZ3l7h4WqUIMwVLanC
         CAVHop6D9OxF7ihoV5pRFZ5tR7bimBwPxJ42gAPKQXItEo/ynYBSqeu0Yo40Ed2QKduo
         /30Gmm3u52CLN0NRcNay/2uPe6H3khMrDATn9dEQ/2jpwU3OI6D2BUSzEbrEeEYyJ1ln
         rfDO2TCOaF7Q7zUCDKj2zxVEYhAyPDjIVXYMs0vIIraLhHOdFt8HOVhEkKy6c0GzkAzr
         zktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027009; x=1796631809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1QE24q17l7ddvwJ4c14esYoVC5GNFKLbiMkUIAlZA0=;
        b=KP42xLVXp5zA5s7g075J7YCfgCftymU//DVam2Tr33fGJPhl+P83K/KLmAF9KlEkN4
         N+z/4dI1eaDntPfy642pAnBQElcjxmoLGeWq+0o9jbHlWJc/IGwO0lUsWotlUBVM29X0
         XL1pIqIHVNMTylxTqCmAJu0c2n6nr4kxujT7wAklvuz0GNPXqBta0FbcSnfpGT4x3yCs
         ke9wcJHiy68HkA5uzFqTHyj9Y0+VqfVbWE9RiJlO7fuJDFHhTimVvzDxN4tFRHwpqQtd
         lQZPMnLxZkvNJATehJlSSEzz6NZEiKhzsTOyV1z3+C/SZMdP37pPttr1KaTnyFvhH8nM
         nGZg==
X-Gm-Message-State: APuU4Z98ZvcJFWo7ES7wEZ5uvqL3qQAjFoObMwVdlhYkIdmhiI9L+DLy
	pBv0Yvf04RzcgzA0i5dqZKLkME1BVf/Dbvpell4HMYBVfO6Vf1MvB/fBfiscQs/BSRw1on1uWpn
	AQ41fChgiQ0z41WGoUiFQI4OmNR40i8jPWbv6RYMOwzOHJfDNw3ZabL1q/KHLvrPLb1mQXaqt
X-Gm-Gg: AZFdTZeTHCRT0xqSuSX4JTduY3v/BDc0aYQoxwrtUXx8e7rbZC+ZuPZTW46PwA5lPWX
	exi69avfFN/YAOpKIS1UxcnAvnJ2aIZ4jSyl0I1ddYvbArVMn4Jn3OAq341meysp9vIlA9f62+b
	1GKLB2a3+o42cWUltaJKNkqOWd42lLH7HLh4tQSQO8eT+sqLaEjN+r0tuBi8cl8sgCbL8F/vLvL
	U1rj5Q4FGUTe1oCXdAmHSMVHph4V/EjqncQaMGJYUgThX09zVJwuIOQY1rqT9uUE6XmsBx96JdZ
	xpWqortaw92ygQpKQiYj/um7uASAA/ffpS3Cv43Zdo72fEdJ94rDYKnIOUuZHIl9eAVDyObOL4R
	wD2JzQ3ut1T60SU7O3MfBzAacoqxpcks+9V0B0v1v3858mU/NL9OOpf1FGT9bcYBiG4MUKOhz2y
	0a5sLBKuUUO/d55QfSEQwAd+E7uhn3JCrFlSOIecLswNUn
X-Received: by 2002:a05:6a20:6a0e:b0:3de:b120:bba0 with SMTP id adf61e73a8af0-4014d4579acmr38280470637.36.1796027008957;
        Mon, 30 Nov 2026 00:23:28 -0800 (PST)
X-Received: by 2002:a05:6a20:6a0e:b0:3de:b120:bba0 with SMTP id adf61e73a8af0-4014d4579acmr38280448637.36.1796027008468;
        Mon, 30 Nov 2026 00:23:28 -0800 (PST)
Received: from [10.133.33.226] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm16640183a12.24.2026.11.30.00.23.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:23:28 -0800 (PST)
Message-ID: <e3b35f70-bfee-4308-8794-6f23a1a2f460@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:23:24 +0800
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
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: avoid dangling policy->freq_table
 on init error
To: Bilal Hashim <AeeSec@126.com>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261127124018.972-1-AeeSec@126.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261127124018.972-1-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: RtzWfdepIduoiqOwd-HCWKoDvllkvkWC
X-Proofpoint-GUID: RtzWfdepIduoiqOwd-HCWKoDvllkvkWC
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d3282 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gnbuhwpKAAAA:8 a=9PHvzMhqFhntmdE_RmMA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXwd60wFiGXHiu
 HqN41NHnLpuqLRSrzC8YQkmTP+6KvHrKKrH3MOvmPtjIO+YzNe5BdC+z8IHBH5DPwBE/a/32C2+
 2fQNUUZfEXThSnra1jGjT2iUX4C3Qjw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX0alwEhDX6WhV
 0Kh0HAe9GFyEaf+AHkFBuJ/IY49BZzvNtKHqVT0qjqr+UfSLie7/5OfVYpR/E6tIOCCD+wBxX7q
 97gz7NKOil4pyWcn/ZPNga9XVm4WZWk+YWjK4r4n/KllIihJCE0/PijvLEcDGsJ0pYRl4foWDfE
 hT7NO0uqLIewl4bNU9GHZTH8W2QmeoFln98oFXG6CAA0b93/XIYJ8GTX6C5F2M92CGmGnXAAqwI
 NTofjUibjeSDF/S/snxnhho8U31rXOAwNfSIZVw6U4N3qCtU/fdrxaSmwWWRvIxLrtLdnIr3nb/
 d8K/4aG8FQ/EMox5tHpHb1nYRiukXVPScIm4/zrcMf4JFDyrJ+Zk4hc+myLejUuPgSUEbvx2+4s
 /9OYXTSOFH5+R4JuFTCeMHHviMO7zH/ZyXNLjCOVatz22rQSulJLo0agKA68w94x4AKy+1+HxJ3
 XwIX2ZBVH8W07ffYP7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/27/2026 8:40 PM, Bilal Hashim wrote:
> In CPUFreqDTDriver::init(), policy.set_freq_table(&freq_table) stores a
> raw pointer to `freq_table` inside `policy->freq_table` before
> policy.set_clk() and Arc::new() are called.
> 
> If either policy.set_clk() or Arc::new() fails, Rust drops `freq_table`
> (freeing it via dev_pm_opp_free_cpufreq_table()), while the C cpufreq
> core's `out_clear_policy:` error path in cpufreq_online() only clears
> `policy->cpus` and does not reset `policy->freq_table`. When a policy is
> reused on subsequent CPU online attempts, `policy->freq_table` retains a

This should not be a real issue: a policy whose ->init() fails is freed
by cpufreq_online() right away and is never reused, so nothing
dereferences the stale policy->freq_table.

If kept as a cleanup, please reword the commit message, drop the "reused
policy" claim, and consider handling policy->clk in a similar way.


> dangling pointer to freed memory.
> 
> Allocate the `Arc<CPUFreqDTDevice>` before installing `freq_table` into
> `policy` so that `policy->freq_table` is only set once `init()` cannot
> fail.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -134,15 +134,13 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>               .set_transition_latency_ns(transition_latency);
>   
>           let freq_table = opp_table.cpufreq_table()?;
> -        // SAFETY: The `freq_table` is not dropped while it is getting used by the C code.
> -        unsafe { policy.set_freq_table(&freq_table) };
>   
>           // SAFETY: The returned `clk` is not dropped while it is getting used by the C code.
>           let clk = unsafe { policy.set_clk(dev, None)? };
>   
>           mask.copy(policy.cpus());
>   
> -        Ok(Arc::new(
> +        let data = Arc::new(
>               CPUFreqDTDevice {
>                   opp_table,
>                   freq_table,
> @@ -151,7 +149,12 @@ impl cpufreq::Driver for CPUFreqDTDriver {
>                   _clk: clk,
>               },
>               GFP_KERNEL,
> -        )?)
> +        )?;
> +
> +        // SAFETY: `data` owns `freq_table` and will not be dropped while in use by the C code.
> +        unsafe { policy.set_freq_table(&data.freq_table) };
> +
> +        Ok(data)
>       }
>   
>       fn exit(_policy: &mut cpufreq::Policy, _data: Option<Self::PData>) -> Result {
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
