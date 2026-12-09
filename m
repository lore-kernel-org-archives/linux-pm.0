Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790538;
	b=1vY9lvRMWGS9bH8cLY6Ovs//RNC3M0RHVCTsMEaoroQc8IeDGEH833NJHcT/6rFB+4X0
	 NvAHQXajHYtF7aDWI3JDI510cTv7M9B1+m7t1sQYp0U6OuAq64aClXmrWBMUROtIO8nFM
	 TASOtSMlsSe+T3dscnUJ8pWO/tA8sxLMb9KdvsiVPeDOd5e8Al5a+bQHFc4Os1uDinKxG
	 TfTTBiW5wWnVPNPJCLur8UklLbeuhi3dFsIqU5y5BZICmLtMReI44SIjPlsDRqrk/ZFW4
	 jHTa3bkUzU1MW6vQNCHgNB7QaJI7uARZdl6r58ykQWcwmmrbI1OCR+3BsI5Sh9N2F+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wgMXW3NxIFtVm6CXjdu6n6OSjxMLeaPoVbEVRjmqx2w=;
	b=lx8jkS+P+BpvuDgo1F4wCnuuT+p+oBaNqi2Ych9XJi4aZ0Js2RdzfsawAGl/uViui0uQ
	 DRK2CvjhegwiOgoWW5lgKVz88+3eBMuVYPpgBb4QAHbdodBaZM/yIhGe1pMvOXCUVPW3e
	 mvKyV99P36Huyb3j10gfnvDkEywz3cgnpq1Jow3RgVXnUgLHc6fUpsyD6KI9ctd/x7zzo
	 X0nyMrwRosuUfnsvHczf4P3WLt7hXmngWefkXaWa/2q+tKE6k+MA1Mf4ysH3wDmxZDQy1
	 dnLlgeIfFT6x6ztT5ADZQEEN73v6ELG+/qnQdkcE+fwcbS8ihLQadzBXKrLj+I2Lr9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnR+KBum;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TiPA8/SP";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4F2606A31D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 04:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C4F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bnR+KBum;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TiPA8/SP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KjvFM3868097
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 04:28:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wgMXW3NxIFtVm6CXjdu6n6OSjxMLeaPoVbEVRjmqx2w=; b=bnR+KBumCiuOXxyT
	+Z76yYVBBvMtpM2p1j6Eyw86VfROTZqwQt1LhNAHys2UJ/QqMC7XrQF0Nt/ZDhyA
	ptEOSF+g1Z1icJfDLrYo5MFWZa9UO3Ts6jVR+sS/2CqB9tllnLLPZf7wl9mjZykg
	LKjqRxl8xxjNx1k8oVYVbpcm/+jPjjwMR9M7ciQPlwEsg4ebvfePKndEiuTheoq4
	d/N3ydhEEdvFQINVkcFfbbwFWhKsNK9TRSjxsk/4c3qXAlmhxpkDnq4WQ8AASxAl
	L9Xb5RC6RWDGXU/b/QmB93oV5Vm5yRiNp1Xa3oAoa0l2YHTwjl+YcGd5FhYIOUU6
	6k/HLw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh19uby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 04:28:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso470915a91.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 20:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796790535; x=1797395335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wgMXW3NxIFtVm6CXjdu6n6OSjxMLeaPoVbEVRjmqx2w=;
        b=TiPA8/SPZqka5ZGiK7noNWlGWfQ6+VBfQtvL/bbDIiT1BkUB0wl846miWJ6K/gQKh9
         HhRhSuqMGszb85zOpQ3MHhcgFM6U2kwELtUV8pRWJBukByySI8Vy+YGYMmuOJvLA/FEi
         QrWIDrbxvq6fitD3p31lKoqJX1Dg/rG5fbszbx0jvrPpIFaxSYOuVlLRuK4l/OQO/bwC
         JRzjQIhV+Ilmu2BJKPIWygdv1J8Q0Ez1Z2O+A0a7Kae4VR8stU2FbnKuUGApWVsJsVsP
         ffADE/uePWexAljkQ98PJGKW/jWfHaT9qMxlRmSd4r/4kx4QEJmvWtbaTLYsnFjsml47
         Zp6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790535; x=1797395335;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgMXW3NxIFtVm6CXjdu6n6OSjxMLeaPoVbEVRjmqx2w=;
        b=tPzKW5vqCn0lpnVVIH7PIDr6miIYRZrStsg6DLNvC6vrPjCp5k2bEhIoEm7EIpnkPS
         +dEo3gDBPbkCl35RNPmHZ0iVXQm2HifgXUdLoocv+zhwgqABoAHZR4H3tp2TcO9So59p
         1qRY0VfDJoYntORQ3ztL2FJx7YQO7pjlziaC9BtWAYBIrmI65TUyB1Z5VWzNn+qz3gET
         bisD3XntKGs1/iUfQEvF+VZ0UMGR+mPMtb/VHKhCFDCmvSmdWf1+53Z4Fmdg8FPrOYL+
         5UIcgwXdnhPr9OtvLMIhTXphLWfRl8aESb4H0aQXHJcJcrBvWdzcq/66zRipXe9XN85k
         oBhw==
X-Gm-Message-State: AB4q+uFZgIB7GYVT2SKhOQ8BIg5IrAaSIu/cxKU5ZY/jtfnLfXIsjzzi
	QNDK2XabPbKf09hAYktBTK5gmeSZCdv3POTRqC0XsuEhG48COAZ5kTWuhmZOsc0m7ZU7DaMbN7S
	TqBD0INF5e6B51J09JRVHvcP4oEnqmFMFxKmaYUvGWuB6G7QX5sTGwT/wKcqNqQ==
X-Gm-Gg: AZFdTZerAhowhnqjyCK3aebzEzBLoS8YIbZ1b0QyA+BZQ16VW0o7ykSn2/Fl3WScRu+
	Z4fbBwwo72vsPaYf1BYAUkL9gLfnSgxrf4+czbnm8DsFTeUqhYP4bqwIZ3Fc05SPxPKm837+Yto
	5GX4/KoZnm6//vaHShNe9GpxXgGbEe1Oqgc4vOEq3SNC8eIUihj9CpOUm6QXoyNwKbEoEPpnGww
	51zglv/hQ1pNx+HnEPhbLd8fhCZG8R6lIoRpgpe4/Qi9a27e0joIe6yi+BxktWR3wphxxaDQhnV
	9s8sGDiF6O0pb4aKoURvBjEup+DkOV8JKRoacT1JfRJ+iKEHRa4vrSEIKUYydyPdV8PhcuFFyNJ
	+L67DO4NVp2+Ruzo8141qnR3QOAuEv+QmwJpV7PtULScPDh6pKyfMmqZeGzOCDPwH5kx2sZLsg8
	X+YFZBUv7N2LPQPJ7bcRYG8kz5FP3JLD/JtN7QXuyMNg==
X-Received: by 2002:a17:90b:380d:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b86f38687cmr1778596a91.5.1796790535191;
        Tue, 08 Dec 2026 20:28:55 -0800 (PST)
X-Received: by 2002:a17:90b:380d:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b86f38687cmr1778572a91.5.1796790534663;
        Tue, 08 Dec 2026 20:28:54 -0800 (PST)
Received: from [10.133.33.8] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884ccde03sm155493a91.15.2026.12.08.20.28.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:28:54 -0800 (PST)
Message-ID: <eb39f7ce-938e-481c-b9d7-c42644242b5a@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 12:28:47 +0800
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
Subject: Re: [PATCH v3 1/2] rust: rcpufreq_dt: Remove unused `CpumaskVar` from
 `CPUFreqDTDevice`
To: Priya Bala Govindasamy <pgovind2@uci.edu>, rafael@kernel.org,
        viresh.kumar@linaro.org, ojeda@kernel.org, boqun@kernel.org,
        gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
        a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
        dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org,
        acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com, sboyd@kernel.org
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, ardalan@uci.edu,
        zhiyunq@cs.ucr.edu, dzueck@uci.edu,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261208233328.213037-1-pgovind2@uci.edu>
 <20261208233328.213037-2-pgovind2@uci.edu>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261208233328.213037-2-pgovind2@uci.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: TYeG-b_T5r0pPYlaaF2ze8VdDnTqT97A
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18d908 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VvkyaSL2VutvUyaFQUUA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNCBTYWx0ZWRfX/9xTcZPweQot
 DTJx/4mnxZCDOJabpXTe5m1Dp4qBwA5ZuQ1ajPAhvXKYUhc0TTesGvjNNz38nqd0rp/lQdNGYOc
 KaPz8MtKLYln0iPiifBLtL5qjXhxrG5t939gB34+5GEUQFRdrIcJgBeA5QkIJxA57pvixbPqcbF
 pxxErPwhPOATuMMjXpPCqB8Z6ZuIyEUMBwpZgB5Q8eRNMOWbuxUvHb/qYVl3cY4UyXz8jEiySH5
 KLcr1zayhf6A7nfP0BzIr6cjXpgD9sfWOpFq3sIOLYTEft70yzycdwIwEKlkLkU5SI0Q2ziTed+
 LoE0YWoY/SGgLUFiWxFEACQN73lHyzePdApxKGPBNtA1aTCdGEPzT3v2PKv44WOrGLb//vl7wOg
 P7rdnWNA48AxAwsGh4erZly6k61UODf9iXEQQ/KJN4pGgypbca5PSR5NwcdEwTtud+JEUEQBTg3
 gyneWbzcIXk7vtZFA2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNCBTYWx0ZWRfX3Qj/jaT51Wi7
 TXJxafeYpvwQFSt9zEl2fQ6q5iERcCi8uuEy3rw7bpcowh9nbgMsBtERg7fREJ+WiQrh5+6HBe2
 TMrynOjG/RmIENuvhME9OgSgCnF6t6I=
X-Proofpoint-GUID: TYeG-b_T5r0pPYlaaF2ze8VdDnTqT97A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090014

On 12/9/2026 7:33 AM, Priya Bala Govindasamy wrote:
> `_mask` is never read after `init()` and does not need to be stored
> in `CPUFreqDTDevice`. `CpumaskVar` does not implement `Sync` (or `Send`
> with `CONFIG_CPUMASK_OFFSTACK`). Removing it is necessary to allow
> `CPUFreqDTDevice` to implement `Send + Sync`.
> 
> Reported-by: Dylan Zueck <dzueck@uci.edu>
> Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>
> ---
>   drivers/cpufreq/rcpufreq_dt.rs | 4 ----
>   1 file changed, 4 deletions(-)
> 
> diff --git a/drivers/cpufreq/rcpufreq_dt.rs b/drivers/cpufreq/rcpufreq_dt.rs
> index 2b1f18b7a1e7..69b1ad66f5ac 100644
> --- a/drivers/cpufreq/rcpufreq_dt.rs
> +++ b/drivers/cpufreq/rcpufreq_dt.rs
> @@ -45,7 +45,6 @@ fn find_supply_names(dev: &Device, cpu: cpu::CpuId) -> Option<KVec<CString>> {
>   struct CPUFreqDTDevice {
>       opp_table: opp::Table,
>       freq_table: opp::FreqTable,
> -    _mask: CpumaskVar,
>       _token: Option<opp::ConfigToken>,
>       _clk: Clk,
>   }
> @@ -140,13 +139,10 @@ fn init(policy: &mut cpufreq::Policy) -> Result<Self::PData> {
>           // SAFETY: The returned `clk` is not dropped while it is getting used by the C code.
>           let clk = unsafe { policy.set_clk(dev, None)? };
>   
> -        mask.copy(policy.cpus());

mask.copy(policy.cpus()) copies mask into policy->cpus, just like
cpumask_copy(policy->cpus, priv->cpus) in cpufreq-dt.c.
Is there a reason to remove this copy?


> -
>           Ok(Arc::new(
>               CPUFreqDTDevice {
>                   opp_table,
>                   freq_table,
> -                _mask: mask,
>                   _token: token,
>                   _clk: clk,
>               },


-- 
Thx and BRs,
Zhongqiu Han
