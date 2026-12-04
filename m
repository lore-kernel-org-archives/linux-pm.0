Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374963;
	b=Xhpks2uDbz4DXCsW0qNIbQOQC158/WVdeuPJOqGfloqHAcbEYToK9UuiMwEIJr/T1BRn
	 zBHAAxLWWsokg9JjQVMngH8HuE7g2hZ5cVUqvbIVYaH/znR4gF/KlHN/C3QRvmkF1EnN8
	 ZqD50cljpFJdYi/4Rva32NyURFQK93Y0sC8NddlqvxJ/saOjciKuXvosXzNNY7/XWBEEK
	 DEhv23jN4lcavkpYDpJHgrZpddSIACzYOkmBhtF2/0+5PgTkFUKtWFnC8jqvaTCG4X5+H
	 /0mGZoGujrzBm8517ONHwIzFM0cx9kgvLS9Z3AhO/U0YI4SZHr4Im5wl8F+z7iV6JnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8lQ9Whe7xrfbkm+ZJW0W6f/qzif0KgMKcvfnK4GPquc=;
	b=avIBHXWip67EylddY+PRJTtw29H1KFYQPvdA6J8AUFfiVS4EUmKUMmfTXiE1yWkWjvRP
	 AQQaFBYpB2zB4Jllt5iMHGNX/i41yyab2GpDiCj2pYtd1YkZ6qc0sLUIQ/qSlelGvXDZY
	 1JtOZRJEiNx6PI8OoTPG9BwhnHkvP8q4kJK0QSml8MfSL94ib//r+wv990sMXy7PjVJH9
	 hvPo/zx7sI9D1NUmbkHtC3Zo2aboiBhLxNT86CgWGq2kClK81qGnNT2lsExekInY+qN3u
	 d4dzX5evX4LxFcAnQ9dWR2V6I8UCyGp2w9oNKvT+ZDxTEiqRaa2gvWxh5pDGHXS7uFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTlCkpc2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L5WGdoH6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D4B606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 09:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D4B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTlCkpc2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L5WGdoH6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GHnH053042
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 09:02:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8lQ9Whe7xrfbkm+ZJW0W6f/qzif0KgMKcvfnK4GPquc=; b=fTlCkpc2l2MPLqWh
	9YZ5IHjcdMKQirYeKHmo/swxCxMOzZcs93/q7b8XEJdxCVUqlL0lWbTYABkRtkEw
	t+098XoDr+edQUa6hAHd9IPuFtcxo5FzzlVE5is8u8Nq3rGa93H5pa/i9/T+5ABT
	dYg0mD0rlT3W6WP94JfP25L9pzMVwuxedxEPfS3goaIFamsGqBRNnPV4QVNs7TMs
	+3tcBqx1/tMdGhgaQQsqUF8rbNpqbC7JGgsGH9OJPIRpdEotvlbhodoNDBnLzNyq
	9ZlLzja4MSU71I/uDUMF0sz/ixWYdoBGQYT7kEtXQK9wABkSkm5fbGg1UsiIMC2e
	BTpamA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7prnmg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 09:02:41 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b69b8c6dd5so809080b3a.3
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 01:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796374961; x=1796979761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8lQ9Whe7xrfbkm+ZJW0W6f/qzif0KgMKcvfnK4GPquc=;
        b=L5WGdoH6LfDTB/u0m6K+Np7IkrrU+i7pVXSXu4/sNrPpAXkcrdLOTVAmuCGynVHcoF
         emFkGoHKo0aDh4kQLvJ1bqq+7xvEgAZZYpZsXH/7PZSlvoTkeCLpcl+6/mLFB2Um99kD
         lFvq82B2wmG+Uzh5WSKDpcRua4iDTxR8Cjj7mbfbqr5SwVVLQ0xIcUNBRoB76S3hM36c
         L6Tw+sY9PG0/KmQsYqzAWKMmge06ZhviRLk9Cmqhi7GEAnQXY02N+U3WYYDXOQRx2zi0
         3TdTyHSnl0nEVO9HsXN5obR2a7aR/pqRRAZdW5lfpVSKx7jUpWgvI67nrqD4wS+kQgOG
         8qWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374961; x=1796979761;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8lQ9Whe7xrfbkm+ZJW0W6f/qzif0KgMKcvfnK4GPquc=;
        b=be/bs5Z47Bnj9TTpiL5cKSbznPLkJLNyOWThu6krG9Ny01xyFfReIKWdtY7gSFHOew
         vZk9iZh7/YN+rXWDm2/0ZH/RqVhx0n+5ybaq1KLib9tr7EGRXV3XUjk0vvGhNWAMBEMr
         ZYfvwrlbhD6ktDUS8OtgJsTsgEKW/zlLelP8dhmLdAcy72exu2YX2eABornaVb1YH6vc
         ZA1nDE+GxLSguDV6k39/aIYZROPUJNu6mLVpVvjEf730k1Wj7PmDnlv06r69WVP1y7TB
         qyJqcxM3+T9hsWOjWAWW0ZlkQmPPttw/5Y4Pt6en9jSWCKjnZg+A1Z7ZglxwJL4n25Hm
         qeLg==
X-Forwarded-Encrypted: i=1; AL+hErE4EOuJsGLsWrqkcXYF1ecA4Uf+oqx3dZFbDrIElKW76vDHBrrjp9iJX4bhfgn8zZbiyEGBQRJ1Yg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/nPRqWW7jy0kJr/NdinvTR1apPY7hGgcWbWZ6J1cq+Zc3r0Bg8
	kOt7crIp7qF7gDRI7eqNtu2jzfmVX+L3WQ/Lpj74j/W6epLRAS5QgNDacI1K1p6q9zlwW69aT6b
	pgwbsz2PDC3pmn0SvfKSpsCp4KBDFSLG0Jsarfx3EBFWQ1Y1NB4JjMWFJFzxiMw==
X-Gm-Gg: AZFdTZcIei+Kt9RQW7YbNXWr2iEbxqjOuk2Y8NvebSKhlTt/jD5sqOuKsGgmQnVg8WA
	/l00AqIRPeiqqH/L+6IDbocJZ/6kD9XAhGKiTrINYJZBEYtZlVlFK+HbjpoXDCiaLHsyuztQH1p
	QutQfxfIaJm7zqQTKEJkE3KXpsyBGtN4mclzJ38BehdtataebbDX9Az4e18xECtLL+K+9jNKiXB
	jfLF1T4IIv/r0BLFAoV3DBDipsBqSWbXQvZ8jgxExg8Yjh7zFFt9oiKswn6nygOLA6MlvOA6CxH
	BX+uAtikhGiLQ+Mzx0s0pcXAVNIzlEFKZPZxE7BNmZQ1915mIgRKQE5WAD0cDQWsqVdyAf9TyEN
	cEbSmhbt8Y+nibTel+i/tGaClxFmhlDS6YvBgp7UlisZWD111aD0mGfhIbqAx//iwisbUMlELQw
	gXFqoMEA8mXKPaLKufwYpRq4nNzOhuwyw1ChjTQriPbg==
X-Received: by 2002:a05:6a00:3cc8:b0:898:22b4:c8b8 with SMTP id d2e1a72fcca58-8de2a0a322emr1358364b3a.3.1796374960768;
        Fri, 04 Dec 2026 01:02:40 -0800 (PST)
X-Received: by 2002:a05:6a00:3cc8:b0:898:22b4:c8b8 with SMTP id d2e1a72fcca58-8de2a0a322emr1358340b3a.3.1796374960193;
        Fri, 04 Dec 2026 01:02:40 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1083306b3a.48.2026.12.04.01.02.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 01:02:39 -0800 (PST)
Message-ID: <68bcbadc-bade-4d7f-b7b6-abd801c00677@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 17:02:35 +0800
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
Subject: Re: [PATCH v2] cpufreq: Allow a terminator after a full-length driver
 name
To: Anggara Putra <anggaraputra87.ap@gmail.com>, linux-pm@vger.kernel.org
Cc: rafael@kernel.org, viresh.kumar@linaro.org,
        linux-hardening@vger.kernel.org,
        Zhongqiu Han
 <zhongqiu.han@oss.qualcomm.com>,
        Andrew Lunn <andrew@lunn.ch>, gregory.clement@bootlin.com,
        sebastian.hesselbarth@gmail.com
References: <CALo22m3zGuEk3++3g4JNrvH8OcGB0C+j1PLBmKPgqEM4TsnVhA@mail.gmail.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <CALo22m3zGuEk3++3g4JNrvH8OcGB0C+j1PLBmKPgqEM4TsnVhA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX0gpCuepgKBIf
 d6QP6EgqantxYPAPVsYvRGMSn/yQNGehzVXSqHYbT1zTJGf3N7J4n+Nol93NxIAP4te1AVAAkM9
 uWcDV4wGP/nQx6fHBSi9SjEzUHghSv5r2WPLp30JC3AOFJe0UUU3cZGR01YJn9VxpDDJoGTnR4u
 g/86tssScz8j+qwPmWx3fTT9tsGD6Mqp5N2DR4W0LRI/e31fAxtfzaJn5r70+J7lp66qP2DUZEb
 ZV2kdjacJJsag9UQ9MppwPjIikwcyLGMFQVxHAxK9P23AIh4k4lH8Iq9a9QgCnkJzE8vkXg9cUy
 6d2ZW9Jxd2iEIHQiq4550cazLqxNvCu/umnvPmmk7G9K1w6MUTcuYkMbczmey874B01TDncPu7G
 tAIBkFk35nfX1SkbUMZEq8DM8LpEP+Z0OV/6sYI6bCDw4F3zRHblVoCLCyS8KvLfC5M8eeT9Ncg
 DJzMk3WSyaWbM6DmaJQ==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b1281b1 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=pGLkceISAAAA:8 a=XJyBG94cM_d8TyVUqCsA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzNSBTYWx0ZWRfX8aFOXGKf26m0
 W9SiSJSIJaqJ7B4Hmxfqsio/uaMEPWYAbRiKLe6ihnKk9gLn53d+7zZX25StlFSqU7bPhn05o5l
 9N4QkW1on7r0+G5dEEyFJNNRneGUkrw=
X-Proofpoint-ORIG-GUID: d9Wo9ReAdhPv9T2NaDPRbKJCfrj5H-t8
X-Proofpoint-GUID: d9Wo9ReAdhPv9T2NaDPRbKJCfrj5H-t8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040035

On 12/4/2026 11:47 AM, Anggara Putra wrote:
> "kirkwood-cpufreq" fills all 16 bytes of the driver name. The
> scaling_driver attribute formats it with %s, and its 17-byte
> output limit leaves room for only 16 characters and the NUL.
> 
> Reserve a byte for the driver's name terminator and use sysfs_emit()
> to fit the complete name and newline. Governor names keep their
> existing size.
> 
> OpenAI Codex assisted with the patch, commit message, and local tests
> using the public KSPP compiler diagnostics.
> 
> Fixes: 2a4bd9f0db24 ("cpufreq: kirkwood: Add a cpufreq driver for
> Marvell Kirkwood SoCs")
> Link: https://github.com/KSPP/linux/issues/374
> Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>

1.This breaks CONFIG_RUST=y builds:

error[E0308]: mismatched types
    --> ../rust/kernel/cpufreq.rs:940:15
     |
940 |         name: Self::copy_name(T::NAME),
     |               ^^^^^^^^^^^^^^^^^^^^^^^^ expected an array with a 
size of 17, found one with a size of 16

error: aborting due to 1 previous error


2.It may be better to fix this in the driver rather than in the core.

Commit 4b972f0b04ea ("cpufreq / core: Fix printing of governor and
driver name") already describes the length:

"Arrays for governer and driver name are of size CPUFREQ_NAME_LEN or 16.
i.e. 15 bytes for name and 1 for trailing '\0'."

And dc559aabe2d4 ("cpuidle: mvebu: Fix the name of the states") fixed
the same issue in cpuidle by shortening the driver's state names.

Renaming kirkwood_cpufreq_driver.name to e.g. "kirkwood" would be
enough, but it changes the scaling_driver value seen by userspace
(though the core change also alters it, by adding the missing newline).
Andrew, Gregory (Cc'ed): would that be acceptable for kirkwood users?


> ---
> v2: Restore the tabs and context spaces lost in the first posting.
> 
> The Kirkwood driver and CPUfreq core built for ARM. In the rebuilt
> driver object, the 17-byte name field contains "kirkwood-cpufreq"
> followed by its terminating NUL.
> The scaling_driver attribute was not read on Kirkwood hardware.
> 
>   drivers/cpufreq/cpufreq.c | 2 +-
>   include/linux/cpufreq.h   | 4 +---
>   2 files changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 4332cb1..a6885e1 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -841,7 +841,7 @@
>    */
>   static ssize_t show_scaling_driver(struct cpufreq_policy *policy, char *buf)
>   {
> -	return scnprintf(buf, CPUFREQ_NAME_PLEN, "%s\n", cpufreq_driver->name);
> +	return sysfs_emit(buf, "%s\n", cpufreq_driver->name);
>   }
> 
>   /*
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa4..0f6c0f5 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -31,8 +31,6 @@
>   #define CPUFREQ_DEFAULT_TRANSITION_LATENCY_NS	NSEC_PER_MSEC
> 
>   #define CPUFREQ_NAME_LEN		16
> -/* Print length for names. Extra 1 space for accommodating '\n' in prints */
> -#define CPUFREQ_NAME_PLEN		(CPUFREQ_NAME_LEN + 1)
> 
>   struct cpufreq_governor;
> 
> @@ -353,7 +351,7 @@ __ATTR(_name, 0644, show_##_name, store_##_name)
> 
> 
>   struct cpufreq_driver {
> -	char		name[CPUFREQ_NAME_LEN];
> +	char		name[CPUFREQ_NAME_LEN + 1];
>   	u16		flags;
>   	void		*driver_data;
> 


-- 
Thx and BRs,
Zhongqiu Han
