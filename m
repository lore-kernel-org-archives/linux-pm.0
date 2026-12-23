Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035911;
	b=dj2c0FEj/ihQ4MJaEPkwQIYHgHQOAxw78s/aTTKiVeCrFVLfydPCsFb08Z/pOFkkoRJi
	 VCD4+lnLcXMOK3kUO91ueebp0UcuAHaA4fpJb04nlVNeEJwzo0R8rDE7RJHLRWwaY5eL9
	 skHerb8CizPEDFeGAV5qOPk3AEACTwwaGKeb/Qnedcm4tQU3QhAIqDjkCXOuzCNBVOosr
	 pEYSnTmW8Yx6SiN0eVNBoxqJlJPcWFo4t/Y2gWwHAKso9N6mKUFYnZVRwpJpbL5uUCM+c
	 unjYL9JkWxVU22hxVhzfVby7L+iJ87ROr8vVpojRhthz303sjmrQ9/8khH/Sjd3ncdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2pbub/Rhk2cMGY0k6MhPFfmfP8sUtqP8UaUvZVeC/JE=;
	b=UXg4JQVLe/U6AU2gbWHFkkfkU+ZXPQUgK4UmX/zQtZC5oBBlzOrPjoK2A+LgIHBecu9a
	 kPY4LDCHJ5gr7mTiqRMAqr0YrWZv22E0Kh0hm8JSIMFwcm+svs2gqu764SqZwqAJUZ7dk
	 yv0djxeUeZNRl5UNqjMKVLvI6jNbnd/U+eL2NCwkHARQ7CQIBuFjCzdvWwx7t/jcvOM3a
	 RatbX2zK7Bnfo/uAlqBZTrSE+PPgZjVjtrRUUUMf8m6cDdf6py+JlT+XtUhuomBnFCjLf
	 5dILvkjV545UeLipln6B7chJYrHhzm10Bk83DpKu1Mqf4zjti0qshiKkY3VFngJJFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BeX0wV/h";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9D8h3nQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB41606A333
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 14:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB41606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BeX0wV/h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9D8h3nQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaaCH3452493
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 14:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2pbub/Rhk2cMGY0k6MhPFfmfP8sUtqP8UaUvZVeC/JE=; b=BeX0wV/hj3lp50Xg
	r626ovKbrVAYPd61uDaHrwpvNQUH3bBfREHEcdNTRf64KEN5YU1pZu1zldBCrmrM
	QywMDsTRjZTnR03uc73b8vXvSQ9+Pq/4dIIZVYtcKOnG95v/NFUj1PCXL0qbHr1H
	aFkz8D1gog4jxAXnWB9XfG7KKGlzYYuCHfoI3YLXd513C2Y4hWxr0AlH3Cz1+jNs
	gnXQR5qNNZpzPWiGzPLe7cHxXItSi874Y9TqSJCZNZMyE5bXIzw6YHDWyDSci/TV
	WmW9tatEkXWF0TIYrcB/PaLoLjpSzWWpNngM3yQVUu9GGSbKPHNOCYdojLy4kBmd
	poDAYA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5t5fm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 14:25:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so801911a91.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 06:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798035909; x=1798640709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pbub/Rhk2cMGY0k6MhPFfmfP8sUtqP8UaUvZVeC/JE=;
        b=Q9D8h3nQM0fpxcwIr48cSQ0prfIREUB/GC1MUwfeoyPkywSXY24YKhv5yFoJtclv32
         iQteTMHYgj1w9rAZXipcaqvf2N2jj0+y2uCZPHU22uAh3L34chuoj6gUYDm3pM4icV75
         6v/5EJbpQi8BUat2GfaxlRgJKHquSNAIHvlk3yhwwbOxkK4U5vC5zSFQb4wV0wlZbUxk
         qjNjic/tMn6dp1XSxTJs2wZK7TMhHQatEAWN9p83hkJ8VsjIrKzZBDUQzhqUTt32e1j4
         4IIffDu5bamAcKMxJuKKncaH9p7jzcNSXqsB9yosc3CNEJRDkBfvyJBKfX3wy3ZUNIZM
         /VlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035909; x=1798640709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pbub/Rhk2cMGY0k6MhPFfmfP8sUtqP8UaUvZVeC/JE=;
        b=wNXX+CKiAW85x7aIGkHlwplIu+YduccapNasUlfbOu2v/T8qWwiN7YBURgIN5v/2OI
         WtV3wigB776l0cR1UdxmrzM6GtL8RtsSyfcf59xGUvwc1ugve8izXrWvXt29hoj78n1p
         2P6zk7Pvh7E5fQME1Yr6BVB62ZYBUVNZVf41vNamSUCg9cgzLkynR8rALIpfxCqd30EH
         1ndBYpgAjUc2W4FZb416Fof0gs+YvK1nrWwAnSCad4KkGSFNr3NtE0RHtqdd+Ph0wEGp
         qeqr2Of4cSj/LZY++39NfCQlocNL0aAHV3Abc0guv9sbng9SqtN8W4I7c49Hu5HyNZ+K
         YPQA==
X-Gm-Message-State: AB4q+uFSrWCKpjNvRot0y1YjfwPIgsJwSSjkHqsk6z35yplV9U53kCgw
	XgzX0vySIIp5/N6p9JJbcs3ySTOqBvWx5nq562GJ6tfX2CkfzmruhX9Ux5OQgvl3fJwhTC98rJY
	iP3ViqEilWGpsAc0+xK1MvkQsEMrGc9qBdlWHuowx/GdzGvGOJ9BHj8sMKC4V0g==
X-Gm-Gg: AZFdTZcG9mf/M2u7sIqfDW1CzPgv59wEYz3iyK16sM4DKs5WKmTk5VIfvkwLdTorOdk
	pAjCLCuBMSEX3HwDzzwx3xZYPe9Ud9o7XK6QqCjOp+/vNOfsVZHIOnvKAAQDLn4dgpV82rbU3DV
	yR8VzWrmCboWByXLRNYlTpMjsEcV35pwM4fER2h9ZIAff3WKOUiS3QmWQY8OFO0tI6d8Z9ATUSI
	jG+2f5r2tGbySISPiX6X4Xu5wOEzzlfrUkER9p1eNiuNXNsTMfUJqsfstVAW9baAYKZPwlXHEc7
	YWGDI6TbOG+bUo6Lgsy3LonGGDsIzP3SRrRzTLvrdCEVR3ggSOk3u/1BA6uhRt2Bpv/4Nww9lg7
	bgln+T2T//nPheCQS5qfXewCo2026k56BI6ynKaQzFB0OQa8bfalbMz9Z31pf1AwagyU5wTj1mR
	NGumUfyTmiYwHVoVrbOQhlMlPpqtHr7+jQPHhZGD50+vpxLPtcmbukcg==
X-Received: by 2002:a17:90b:4b03:b0:3b9:ba40:2815 with SMTP id 98e67ed59e1d1-3bbbb7c6cfemr5144636a91.53.1798035908696;
        Wed, 23 Dec 2026 06:25:08 -0800 (PST)
X-Received: by 2002:a17:90b:4b03:b0:3b9:ba40:2815 with SMTP id 98e67ed59e1d1-3bbbb7c6cfemr5144600a91.53.1798035907983;
        Wed, 23 Dec 2026 06:25:07 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm18277961a91.1.2026.12.23.06.25.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 06:25:07 -0800 (PST)
Message-ID: <fc56cee6-63ab-498b-a586-5188bc856419@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 22:25:03 +0800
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
Subject: Re: [PATCH v2] cpufreq: rcpufreq_dt: Propagate supply allocation
 failures
To: peder.bergan@gmail.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261221-perf-rcpufreq-static-supply-v2-1-7af1cc2ae89c@gmail.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261221-perf-rcpufreq-static-supply-v2-1-7af1cc2ae89c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1NSBTYWx0ZWRfX6UfI07noWk6l
 HcuQHfTLbGheVBlpGq/Pcn/M7VxOufeo8KVb1QrQ9kA6bL20D5tuuGGBihROzoK6GxCIzMxQ1Ch
 3w4Hy8EcxJcYJx+xeBhOOV7yEgrv+IDl3YIrJX6tjFsBp+tSkzixxFwk+2d3tH1qdI+hutSh/h4
 3neIN5uxEVi+qFHayUGdEp9Kuc3KA7MzRmwbL8mkhvPuyWMtVGcCwwnPtY9lhcVx8u4j52sLg2D
 IJ0N/+PchJmnLSMUdX6cliB49DJ92vUHNyy2V8/GbgBSxhtOiBw90Xw1Q4r5UeAou+rAgp80xO/
 dzJoTAPS/aGZXzJRU6IJbbe+Sc0kp+eQTCwIYwTEdKkrnvn5eLhuQ7tPzl57L7na7VXg/nSNHWz
 vJzwuDiIo2D7dRa+3kGcsfTnd/9/3UQl7bPTsIxbLgICL6MoD1DJqZP9bfMTGu9bz81uZs5pKlK
 4QWeXdnVMIz0bwqea2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1NSBTYWx0ZWRfXyufUAVH7oBq+
 GLJgAF33fgc43tpIlFfoyS3jrv0NzQEELTbFd5Icb9xrzOWBPg9rNAMRYA85vZv3kr0wMb9GAKd
 D+v4RSBRCzULOdQwTCakzzI+LlpIQ1g=
X-Proofpoint-GUID: kVb74k-Ig37f-N5bLs4tiO9IIVjpkKK1
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2bd9c5 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8
 a=dDmT1q1d5qm934SGNzQA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: kVb74k-Ig37f-N5bLs4tiO9IIVjpkKK1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230055

On 12/21/2026 3:41 PM, Peder Bergan via B4 Relay wrote:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> find_supply_names() returns None both when the device tree has no
> supply property and when an allocation fails. As a result, init()
> can skip regulator configuration even when a supply is present.
> On CPU0, an allocation failure can also cause the driver to fall
> back to "cpu" despite the presence of "cpu0-supply".
> 
> Look up the supply using static property names and return a borrowed
> name, as cpufreq-dt does. Prefer "cpu0-supply" on CPU0 and only try
> "cpu-supply" there if the legacy property is absent.
> 
> Allocate the CString and its vector in init() so that either failure
> returns -ENOMEM. This also avoids allocating temporary property names.
> 
> Fixes: 06149d8f2216 ("cpufreq: Add Rust-based cpufreq-dt driver")
> Reported-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> Closes: https://lore.kernel.org/r/ae31bf4e-72a2-4503-a444-0b6152c75c9d@oss.qualcomm.com
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

(With nit inline)

> ---
> OpenAI Codex assisted with coding and testing.
> ---
> Changes in v2:
> - Select the supply without allocating, as suggested by Zhongqiu Han.
> - Return -ENOMEM from init() if allocating the name or vector fails.
> - Add Fixes, Reported-by and Closes tags.
> - Link to v1: https://patch.msgid.link/20261219-perf-rcpufreq-static-supply-v1-1-99d375ddec04@gmail.com
> ---
>   drivers/cpufreq/rcpufreq_dt.rs | 31 +++++++++++++------------------
>   1 file changed, 13 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 656bc960f5418f..e18c176f60bb13 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -22,23 +22,16 @@
>       sync::Arc,
>   };
>   
> -/// Finds exact supply name from the OF node.
> -fn find_supply_name_exact(dev: &Device, name: &str) -> Option<CString> {
> -    let prop_name = CString::try_from_fmt(fmt!("{name}-supply")).ok()?;
> -    dev.fwnode()?
> -        .property_present(&prop_name)
> -        .then(|| CString::try_from_fmt(fmt!("{name}")).ok())
> -        .flatten()
> -}
> +/// Finds the CPU supply name in the device tree.
> +fn find_supply_name(dev: &Device, cpu: cpu::CpuId) -> Option<&'static CStr> {
> +    let node = dev.fwnode()?;
>   
> -/// Finds supply name for the CPU from DT.
> -fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
> -    // Try "cpu0" for older DTs, fallback to "cpu".
> -    (cpu.as_u32() == 0)
> -        .then(|| find_supply_name_exact(dev, "cpu0"))
> -        .flatten()
> -        .or_else(|| find_supply_name_exact(dev, "cpu"))
> -        .and_then(|name| kernel::kvec![name].ok())
> +    // Older device trees use "cpu0-supply" for CPU0.
> +    if cpu.as_u32() == 0 && node.property_present(c"cpu0-supply") {
> +        return Some(c"cpu0");
> +    }
> +
> +    node.property_present(c"cpu-supply").then_some(c"cpu")
>   }
>   
>   /// Represents the cpufreq dt device.
> @@ -75,8 +68,10 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
>   
>           mask.set(cpu);
>   
> -        let token = find_supply_names(dev, cpu)
> -            .map(|names| {
> +        let token = find_supply_name(dev, cpu)
> +            .map(|name| {
> +                let names = kernel::kvec![CString::try_from(name)?]?;

Nit: maybe it would be better to split it into two lines.

> +
>                   opp::Config::<Self>::new()
>                       .set_regulator_names(names)?
>                       .set(dev)
> 
> ---
> base-commit: 579ff0cb0937741c6cc2202f0bd5372ec4389865
> change-id: 20261219-perf-rcpufreq-static-supply-67ba1c735fc4
> 
> Best regards,
> --
> Peder Bergan <peder.bergan@gmail.com>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
