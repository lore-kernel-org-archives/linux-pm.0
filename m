Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043963;
	b=XIS7IrbH21FfqK+Xfa8tDEPprqU1tvxA+WEFdoNpISeDLyeiPnwVCpKC2nD2ce2vY//5
	 ALFMgwTzIUcVrS8SQtnm3WkFEtJasMeWTIywncGf6CEuZAw1ibROK9BxueLjG1GgAxszg
	 z05+idJ28eEoPvupldUwRXwpRgw+WnDIaZHfdWfMZSNri7bPo7Lugy3Iin427C+6oyCXu
	 lKjfV3gZ74TDUZFX/q73DnjrMwRwNqWALRApjiCxpQs2VehFQhk521IPAc4nmuTUVwpgX
	 B/evKk5IzZTMgbDlYLnSajpCU0gxOFNoGuubp90hOkc7xWTef8sTGpGVIvr2ltLzuSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lByULrwmCc1lqK5rLuB50tyT1vc/GNhHxrFuokKV6pU=;
	b=GNS8g3aix4s4ylkhQOBxdcIyDgOS2xrKKsZaVbkecQ42n2PkOuJb5Ee9m1JUtBSZG1AV
	 g7dkPTQcOD+syfCZR7g0aHT1fvMvGWgJpVNBAlQePbqqGRXepM8s94Tr5QRpEubagJ03K
	 5rYgviG+MO1PNYriyWdkCKZh2av3gET5cq0Kr466aRJ4tUOwQ3NWG+I1JGi5VYJyi/1cg
	 clIC5k0HZsLgcm15LMSL1WIgVTFWGmh+LFOYrdPh9u5uRsQCL6ivhrfptdxUjARh5S16F
	 SewwPHs3GtugCqqOgL9UPYnFvY+iCjvXBDimAnfQyoU823P45CsoSMWUlr/oZvSaFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOAWlGL8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt6u9BT6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D620B606A33A
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D620B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fOAWlGL8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt6u9BT6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3bKm1431330
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:06:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lByULrwmCc1lqK5rLuB50tyT1vc/GNhHxrFuokKV6pU=; b=fOAWlGL8JBuCz6Dw
	gPcNeiQQtCN058TmEdKTH8oKGZ2b+sPyylOLn+RYB23lcQ/IM5pg5kfYHM7wBzza
	0g9AqSQn+CtIlzV1mNQlPeqdgnpG2O/y6UaymUnEMr6Pd1AJKjyzd7IzGHLO4cdZ
	sHtHZnr7dy8vJhtj1MJffa+bcNuIJDFpr6lNbVl9Ni9X8GBbqpgcAuV33UmWvogP
	gERZnSLQuUupHGDcDIobPn5ytOgDLViSKMm6ajoL7Wsrkh6dAtnPxWeeQpGzUgih
	3fBLdBFkgUuirqH6iCPYYK/rlATWAM2RrVArQ3ze371w38/Pj9luxFrVvUHyWNsI
	ieAoZw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drp3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:06:00 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so920201a91.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043960; x=1796648760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lByULrwmCc1lqK5rLuB50tyT1vc/GNhHxrFuokKV6pU=;
        b=Xt6u9BT6A+OoATHx2uj+LEaxjNmK8CCBKQ8k2LmiSciQd65Rv29DymRTQzC20owlto
         yjLIpouTl5egEAOyZ4QBUHNXQL5Wi+8E/0tpTjpNKDxlZ1ecYxgo26+XzgONozPOtirp
         EUBHmI2kzsLM/XsT+L2c/tcFiJXjDM1s2FSaJlGjZffM/XW1j26f2ymS/bPFW4U28fZp
         UgjOLjjd5j14CuEovTbsKLwQM0I4wTpEDUQnaH7h09DhIckOl+JZc5qRijX3PeKhB2Zm
         zBIViiHP29N29JO0IhlxZLL7ScaziHWzC/bVysaLnQpp+4pI3PDiYFKnyj4bNpV6m2qO
         avmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043960; x=1796648760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lByULrwmCc1lqK5rLuB50tyT1vc/GNhHxrFuokKV6pU=;
        b=uVpaIC18cO9aQLShprsfKRKyN+pE8ItiLyOxX1I53AEvevAzXppAZSAGNV0huvXjsx
         pdq8gaWlCbJ40At6QdWH5jAtYQOlXRDhbNA0yowPNsOIrom4Ry38/kWr71gGcggJJQQF
         vJCLaYM0HlNgViVscMQBc3Mwvm2k7FwfGv0xwduikVRrF+X1+M1tBWjA0NR7XcPM3It9
         y0iGAKeWmQrw+ZBBLb5Lw9jVoY5JTZaDNZnrEC5POrdvnqXVaS7jACQjQBCsXivvgii5
         aSxXtR2d7YCmUmYDd5VAVwmZ3PAjQmiIes3o38dE7sU5XdPSb8WCfzpcWgeuvSK+OGym
         F19g==
X-Gm-Message-State: APuU4Z+BrXFbJOuEgDqrjVrPmVxMvvpYRAfI39RfWuLIFee/7sDFDVnZ
	RJ8O1KsjS0+ZTOFFi3w0Z0rzlo2PetKgG2WaiwgJuoNVOm+uWkPTH3mY8QhOzYaj9HkgH+56K9l
	l2yH3s4K3vDJiTnCx3jy9KL0xnkaxKUloH6f38meyB6CXcDV9qAns35ehLTNukA==
X-Gm-Gg: AZFdTZd95t42z3qHjmipkHpdOluBtDlkihR6DNPtixlOSoxuwMx8a8ro8Awm+niDbkS
	4hrflw79DAKqlA8xUYUKZ2JX9Mew47n/xO6+woTfR3/p0WIrzg37QeQurcDBt/zvvega159U4hL
	3LlHqdVALVz/qcgM9SoYyh5pA0qinb3KDO/ywEvFnygA1RzRK31KRUQyVcNuG2oRs2NePLT3V8P
	29kOF3QgJ471p8AgzbUU2Rr5gdNpyNMyG1D4J1UaPv45HpK0zV7OkKX/x6RRxDOo6dJuoV7WMkI
	MvBtzbhAk/e2gAdlWEY3MEYNFs1Qja1WdYbefUf8h92+q/Nt1A6tgpSoOg65eQZ31cC0/FrL2ZD
	p3+R+11TUlizQjWPHGsRZeAwkjXcP9LpdEieYtmeNP98jzNpCbTyAOErIFwIpZ8OKPz1TC0cpRu
	7qG4UQiW36n51HpBXhGppMD5T08hrt+kIMCL/nPoZVrzko3w==
X-Received: by 2002:a17:90a:e7d0:b0:3a7:3474:b1ee with SMTP id 98e67ed59e1d1-3b41cb3276cmr33284583a91.60.1796043960148;
        Mon, 30 Nov 2026 05:06:00 -0800 (PST)
X-Received: by 2002:a17:90a:e7d0:b0:3a7:3474:b1ee with SMTP id 98e67ed59e1d1-3b41cb3276cmr33284522a91.60.1796043959342;
        Mon, 30 Nov 2026 05:05:59 -0800 (PST)
Received: from [10.133.33.226] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm17881276a12.19.2026.11.30.05.05.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:05:58 -0800 (PST)
Message-ID: <8c1cd0c9-b854-4516-9915-8d3498d49e47@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 21:05:54 +0800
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
Subject: Re: [PATCH] rust: opp: clean up OF OPP table on error paths
To: Bilal Hashim <AeeSec@126.com>, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
        Miguel Ojeda <ojeda@kernel.org>
Cc: linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261127121129.1150-1-AeeSec@126.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261127121129.1150-1-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _1GYjy6Z7ENXcjFSU8-mJ9EeFGDW3-02
X-Proofpoint-GUID: _1GYjy6Z7ENXcjFSU8-mJ9EeFGDW3-02
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX9HKTLnR2fX4q
 fslM+HuQS5KKGF4qBN/XP6XXrRPglSDGSS9kbdqMJ6kVc0ZuefIopPybJuso5gqAOzYhOFVJX5L
 mAU7ceMKCV4hafkYjXRMUy7zUC9G2F6T9DKan9f8cvLWI3JJ9G9O768npP2rCQvAJXDzPMFofIN
 lyuthXIaAY8L4jKrUKRi/UQ3URvbfNX9QRAXO0kzSzAkkmi153D+i+3XacUWYXFnZWeYfikm+cZ
 Qo5uftjzpLuABFDqO/yOPdMw5MYH1kEuQXCAeTpiSlzthbYaneNDeVKh4lTp59NO3g7srtfKILg
 AUOk/jT/m4Cc4H4Hz5PeGWEWC5MNuZsJJUXGiFo8uEQomSkPM+X4Fur44tdlyS6qL1F9+9zX8bA
 6/GDdxX+KWdYb6cqiKZbOV/Ezw0RA7hAZVcTqwoI2TX+17oraSXRt4j78T61ZX1CcKiNtkIuyTa
 CYwAdqh5xKmi43zz2lw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX3spCyUjmEIEW
 1cq3RTt9N+lGtmQJmwdVcFEybAEQJbZD7TBFPqTI/1dmwQ+yXJWv+91e73vQVFNZEou+xIr1nXE
 1AJFGzvhf7/q7VgkTsz848kCuIF7TEs=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d74b9 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gnbuhwpKAAAA:8 a=MokDgb9BjlEwHILOOzwA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On 11/27/2026 8:11 PM, Bilal Hashim wrote:
> In Table::from_of(), if Self::from_dev(dev) fails after
> dev_pm_opp_of_add_table_indexed() has succeeded, the newly added C-side
> OF OPP table is leaked because Table is never constructed and Drop does
> not run.
> 
> Similarly, in Table::from_of_cpumask(), if either Self::from_dev(dev) or
> CpumaskVar::try_clone(cpumask) fails after
> dev_pm_opp_of_cpumask_add_table() succeeds, the C-side cpumask OPP table
> is leaked.
> 
> Fix both paths by rolling back dev_pm_opp_of_remove_table() /
> dev_pm_opp_of_cpumask_remove_table() when Self::from_dev(dev) fails, and
> by cloning the cpumask before calling dev_pm_opp_of_cpumask_add_table().
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
> --- a/rust/kernel/opp.rs
> +++ b/rust/kernel/opp.rs
> @@ -667,7 +667,14 @@ impl Table {
>           to_result(unsafe { bindings::dev_pm_opp_of_add_table_indexed(dev.as_raw(), index) })?;
>   
>           // Get the newly created [`Table`].
> -        let mut table = Self::from_dev(dev)?;
> +        let mut table = match Self::from_dev(dev) {
> +            Ok(table) => table,
> +            Err(e) => {
> +                // SAFETY: `dev` is valid and we just added the OF OPP table above.
> +                unsafe { bindings::dev_pm_opp_of_remove_table(dev.as_raw()) };
> +                return Err(e);
> +            }
> +        };

This rollback is unreachable/ a no-op. Once
dev_pm_opp_of_add_table_indexed() succeeds, dev is already on the
table's dev_list. dev_list entries are only removed in
_opp_table_kref_release(), so from_dev() cannot fail here.

Even if it did fail, dev_pm_opp_of_remove_table(dev) would repeat the
same _find_opp_table(dev) lookup. It would get -ENODEV and return
without doing anything.

Please drop this hunk.

>           table.of = true;
>   
>           Ok(table)
> @@ -689,14 +696,23 @@ impl Table {
>       pub fn from_of_cpumask(dev: &Device, cpumask: &mut Cpumask) -> Result<Self> {
> +        let cpus = CpumaskVar::try_clone(cpumask)?;
> +
>           // SAFETY: The cpumask is valid and the returned pointer will be owned by the [`Table`]
>           // instance.
>           //
>           // INVARIANT: The reference-count is incremented by the C code and is decremented when
>           // [`Table`] goes out of scope.
>           to_result(unsafe { bindings::dev_pm_opp_of_cpumask_add_table(cpumask.as_raw()) })?;
>   
>           // Fetch the newly created table.
> -        let mut table = Self::from_dev(dev)?;
> -        table.cpus = Some(CpumaskVar::try_clone(cpumask)?);
> +        let mut table = match Self::from_dev(dev) {
> +            Ok(table) => table,
> +            Err(e) => {
> +                // SAFETY: The cpumask is valid and we just added the OF OPP table above.
> +                unsafe { bindings::dev_pm_opp_of_cpumask_remove_table(cpumask.as_raw()) };

This is only reached if dev is not one of the CPUs in cpumask. The only
in-tree user, rcpufreq_dt, derives dev and the mask from the same policy
CPU, so from_dev() cannot fail there, for the same reason as in
from_of() above.

Should we consider dropping it as well?


> +                return Err(e);
> +            }
> +        };
> +        table.cpus = Some(cpus);
>   
>           Ok(table)
>       }
> 

Please keep only the clone change, update the commit message
accordingly, and add a Fixes: tag.


> 


-- 
Thx and BRs,
Zhongqiu Han
