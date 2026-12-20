Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771277;
	b=rFYqERgHHxYe128IyLDwyfIPHT6+bg8GbbSe5ws9TaQbEull3vCEw6zhOA50YSU6KPrg
	 S53GYbQUS04DUteEILZq2uIvkv5m7fEUZ2/ynfGX5EZ4LZH9ZJxHGcuwb2RAyIfywIKwB
	 QyceZbyBpWNQjeujUJXjuOUmJ3cSdSuvNgXdAdeQPUKGlNMzuIjHgDxFy0+ve++ronOPk
	 wgpKNP8JckDarfhjTYO8JieUGfJAJjE1vjmFeKr7O01l/Q7iEIlOrEc1SEV3qzolnseX/
	 9I+3aTFz91y6PCkoX1B1sUnBDJkdtl68XBo3rYp/AWPOMhGnCRwjpnWiBhMMDdu36qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=;
	b=LbCx/qbDNaGyW6ZqB2ah7hHE8zXwjXpqSgbr8vn6cJ35nO5l5HHwisYCnZntyM93gU5u
	 E/XvDIacJDRUVZler3j26ifIsHNiLutwpgX8loEXs2Btn7bdoSATWXVlxyPOJvSS2js/X
	 ngaTA/rXvPdKh3CbM+asmqhA5OrR74eyjLdTMkMw2eyUgtx62t6aIx3xSJFLZq1xUd+b4
	 99lBinWLtVbiUene7Cr1ox/VD4vMqWG1pomZF8t4cQd0CGLK4kGwG1/9KQJb5gvesSQKO
	 3CKhnc9TprVdx4mxDRDLuakQmmthgZ/+/4T1bJtMD5XKhYUL8j5bgU/1vatLqZ3lftA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlqJ65oU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8gXea4C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94250606A334
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 12:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94250606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UlqJ65oU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8gXea4C
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pA714180305
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 12:54:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=; b=UlqJ65oUqLexLeqB
	rKMpPqV7Js9ERFUNE8WLaFg4aRHa4DaLGbCOEesAZo8NpavXNSsBwJxpnU2LRs14
	lWXczJyea/lGnjtIG5Crg54DMgh0aZIxTgwq8i+48t9w7zu1GN9jt9Hf74gm0w7D
	tfv9SdUx+Entvk6Fm41D29aLfsKibCVhTDPfIu1Qa8N7jd90FQ8nvbVAdcV91912
	UGlyOMNO+6CiUY0rWhuhM+9LmfTH6jkEbUUehQLRLgNz7zEpxiksCawsCnSPLw/L
	Bq37Bs242dKo+YGGnYAKU36P4yF8dM84KbRRT+Rx6+gE1ogSp9ugKFyyd4hH3Xo+
	V/Udjg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k7dp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 12:54:35 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b958aea9f9so2053066a91.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 04:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797771274; x=1798376074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=;
        b=S8gXea4CKT43/TXG4BZMd4GYjEUua7T59gBHL9fuPH9q1jNuejTX/Th8Zp3wRyy273
         8NStYb5UE/+I4DMvUACUtskf7BzojI13vBAbH39Ms7BWRzEnQPEFqJXpQUAu6+K153F0
         cO4qa8Efdgv7Trg3JmyI5piA1SH20aS7PQ4x11fCAApfUhUW6FNx4D50E6oe3MxrAQsT
         hBk+fiACptBFfN0VUUE4+2spePg+n4wc+TaOoGSjbTO/YAyGDPHSuI9MvPviTR/Po4Rw
         JsXUSntU5DYuLyxytl3vEP/IVF9MbnxqICoMlNjT1AHPlaS/ICH05caAcV5EqayBy9xr
         +G7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771274; x=1798376074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j+/Q7AKSsqSf7sXE0iRgj8evTv+0qcmmfUrd4Hf9l40=;
        b=xHommithqJcXa58fQZ2mdXoMGZOH5nYee+hucRYvySL2rUnqXj3HM6a65aAB6p1aRh
         XnChBLO/MQD/OJ5dHUIEnlSzJ8K/W6L6F6JD/GObvDeE0d/BSQkFPabGUqvIxojKBIvy
         hyfuKtwAmE0UJ3WLvCzrGboo4QaXROpqtFr8GOuZ0O/LR+F7kotR7Y+TY3krAwyHJ1mD
         7WfOS4J7+Dl7mRECQSKFGFnS2Zo47B415p5hjXXCBTHwBN2EKpDzmNEVhR53NRIrWmHR
         y5VRQtnVWjxIEKQ3NShKq9dNDZH0detAPFwMGa/eEyA6DoZVJJ/YiYeawMTEGxI4JpD5
         A8hg==
X-Gm-Message-State: AB4q+uFbS+BkKdyB6Rt56v3Ir+CKnF5i0D/t0dNGwvz1Cdpx65OJemKU
	J9zyHpn2afgQk9iZyiARzGSoyrIVgFjebUkw+mUk5FdgUV23mvt0R938GBa3RdXtUhPVTHWsaXr
	3x/qSEvEpheZXPB65GyX92EhhSAitViXOpCrJQWEX31b610bzHNzmSUxDZtyTtg==
X-Gm-Gg: AZFdTZdmrdvQmIwEq2uVzLmrqHs4gAL/vkzSe/qMFx8SouT+SjqZ8g9dIG90bawe1Wn
	aRng6QBB0KRa7mHovOP/NGZVqN1YXJqpCy3Jwb4uLf8HF++sH9aAYHeaXAzVAAjRsH/3yMtHXdZ
	bbVpcycmcZQb2Nd+qcn16UGJCFhkHy+D+WPXsCdB+wkVdKAF6wWoYFqhlvSBWZmV8cFjtspb2NV
	YAwWfm3zOZ2Ac7TDU/IXIa2R106E8MpC7knO2IoTCzxJaZVBfkeV+0bLx/MvddBzpRqL0VqiE0x
	A3yqs7mQUabJM7iP8+tcKc7rBrE1ZvZBtEzte2h8A62ImjtsSmgJxxrRXe7aGgexVYlyJweTCjT
	RBJlVsmX5lYGbwjfzkK593m9IMcTSCGRnyvOFoNhMt/yP+zLVyJ08LeyhzI9zv2Dxzvp/CM4BYB
	vlT/8c/9lfrOrhZmOBlJ55Dq0lygbauiab+aGAnPrAFGjMwUwr6xYhwGQ=
X-Received: by 2002:a17:90b:2b4f:b0:3bb:7853:57e7 with SMTP id 98e67ed59e1d1-3bb785367dfmr517847a91.9.1797771273972;
        Sun, 20 Dec 2026 04:54:33 -0800 (PST)
X-Received: by 2002:a17:90b:2b4f:b0:3bb:7853:57e7 with SMTP id 98e67ed59e1d1-3bb785367dfmr517839a91.9.1797771273469;
        Sun, 20 Dec 2026 04:54:33 -0800 (PST)
Received: from [10.133.33.178] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm7741949a91.16.2026.12.20.04.54.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 04:54:32 -0800 (PST)
Message-ID: <ae31bf4e-72a2-4503-a444-0b6152c75c9d@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 20:54:29 +0800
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
Subject: Re: [PATCH] cpufreq: rcpufreq_dt: Use static property names for
 supply lookup
To: peder.bergan@gmail.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261219-perf-rcpufreq-static-supply-v1-1-99d375ddec04@gmail.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261219-perf-rcpufreq-static-supply-v1-1-99d375ddec04@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzOCBTYWx0ZWRfX8m0Ao4IBmPo4
 jxOERGZmXeWzX4rAaIfLsp6CamzBnZuu2PcMoES8xJAI3hTRx3/MQMeEzuyXevA+8hgemwsWkhx
 LqsIIS4/vYZmhLnR02zgpOtM6kv+BIYi3YmLVUXeCvsbGCPsc2KGezfAbeqFXtYPu35JkgzZRPr
 e86pYoG/+q9b6c29KkWwWanOMvYEIPm9xxleKEXZJLYTLjbGlAFZnVnFfqb0SsJPyhP+pfD/bz2
 KdPWQUS9uTf4MDKEVnu7d/ancMa4CBDmAjn6dXuswCUldWVRTHYdNrPieW/y7WLfPBwqnJGZx/6
 oWxrawU8LQFPe5ZAJGTHTs/lz0GmZp7LC/e4tllPJgv2WzcmXHHXk0kakAElE/3qlf29SxuYMrx
 QJuLfUyDDxdgxih76NPbgQlheyblZLZ4qHYpAk1YO/c9JiPL1Edq83XN8e/7Pgij9ofK3onmfzS
 E48csqNmyG3DIr09iuw==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27d00b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=ZCu-70qlRdXlGlnStJkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: VfE-AEmdQacImPn5B7j3qzPOQNPaMGYN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzOCBTYWx0ZWRfXy9zSyWwnnZfy
 U/KoqjAOfPZN+E0eB1i8DUTQj8IUHA1HDcQ2cSnTXqNNm/2srIbzlLfP+Q05IhzeRriqEYRaQLs
 wyqqDk9vVjoanrnHeJuTBrnUlT/lXJw=
X-Proofpoint-ORIG-GUID: VfE-AEmdQacImPn5B7j3qzPOQNPaMGYN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200038

On 12/19/2026 4:29 PM, Peder Bergan via B4 Relay wrote:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> The driver only looks for "cpu0-supply" and "cpu-supply". Formatting
> each property name into a CString requires a temporary allocation
> even when the property is absent. CPU0 can try both names during
> policy initialization.
> 
> Pass C string literals directly to property_present() and copy the
> matching supply name into the CString required by the OPP API.
> Keep the copy inside each lookup so that a failed "cpu0" allocation
> still falls back to "cpu".

This keeps turning ENOMEM into "no supply", so init() can silently
continue without a regulator (since 06149d8f2216). With literal names,
how about selecting one without allocating, as cpufreq-dt.c does, and
propagating allocation errors from init()? That would make it a fix.


> 
> This saves one temporary allocation per property checked, up to two
> during CPU0 policy initialization. Copying the matching name also
> avoids formatting it and scanning it for embedded NUL bytes.
> 
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
> OpenAI Codex assisted with coding and testing.
> ---
>   drivers/cpufreq/rcpufreq_dt.rs | 22 +++++++++++-----------
>   1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 656bc960f5418f..7a0df179cefcd8 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -22,22 +22,22 @@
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
> -
>   /// Finds supply name for the CPU from DT.
>   fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
> +    let node = dev.fwnode()?;
> +    let find = |prop: &CStr, name: &CStr| {
> +        if node.property_present(prop) {
> +            CString::try_from(name).ok()
> +        } else {
> +            None
> +        }
> +    };
> +
>       // Try "cpu0" for older DTs, fallback to "cpu".
>       (cpu.as_u32() == 0)
> -        .then(|| find_supply_name_exact(dev, "cpu0"))
> +        .then(|| find(c"cpu0-supply", c"cpu0"))
>           .flatten()
> -        .or_else(|| find_supply_name_exact(dev, "cpu"))
> +        .or_else(|| find(c"cpu-supply", c"cpu"))
>           .and_then(|name| kernel::kvec![name].ok())
>   }
>   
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
> 


-- 
Thx and BRs,
Zhongqiu Han
