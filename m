Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254131;
	b=aHFv7G/X8EXfrcO15mH7TM6ocNRKHV0eogNnCAXvDSLtCJsrSVoNzgKyYxloiMrxCVMw
	 ewe5cIESd8wfjY49Kuw+uj63W3PeW1NF2VAunBk8hw7qMcclIYoa7iCJ7ejwdUqeIqeHy
	 Ny28n99Kfa2i+wlV2DT7/mcxCJ0do8fJ/kA2ciaIz/JCNPtXa8YTF0BEo0jFQR0PMmiHr
	 H8lfGMS8GLV6saO5JjFzvb1+bHqtTrA1a9L7psiYDeOizR9O50hcwK0m9ziebGOTWGpWg
	 vsC4QLLYK1GfC6c5yeWtH9NGXiVIb4wQuCGZKVYCmWLSyiiEaRAcHLm708+id3FeA1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8XsN8q6s5yNFGmBWKSw7rZoXsQp4WqNV+vaUp8D2id0=;
	b=m3vB/qTO6uGksdZa5AFXmmbYCDpjwz5Nfn/hM0+SwHpVgGUlflg4f014eF5jUE3no4wA
	 3IP8ew44ldqBVWTb9GhnedKB0a66rkIfe6oObbodJDYv52AkzL8p6+8B4qwn3P/up6B3d
	 9YQFoCpnleh/ARsx/5eill37m8kL3AsVSSDYglAUB3FTB6WiL8tRlY9gSarnEbpV5PAYI
	 yYKKdDIJDtORw8+nxTab4qojvWACR7QrShk8+6fToGQCKvvCOwxmPQvIS3iILCT/W7zV8
	 dW0KW5nfnVQik702PYXDYQ1Y5EOUWKqHCSFiq4z6Eoxu8+pffnBRdovfKhPxUj8Qk4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="m/4NEr5J";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuA80z1k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE54E606A329
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE54E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m/4NEr5J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuA80z1k
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJ481995007
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:15:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8XsN8q6s5yNFGmBWKSw7rZoXsQp4WqNV+vaUp8D2id0=; b=m/4NEr5JwrmBXGRc
	hXzVubV3targiTouhp9jZHehd22JGeuAIKzGraQx6gITUJSjB6d36wr6Esq1GVPS
	yR+aeO9lDqVRh4fBVChGkOUxfO/VsdtI7tQF3Yj0cNEeGkjp/6LcaVk8FMMDWEzN
	8TUCTg+sMU+STO64rLHXQpTxCFsC3x+tl2Y2kpuUZmorTnvGGzDh8WZK+1kN8Wda
	mxVjsw1a5pDaYMtLnwNoz2kLAux+opF9MVkG5FZ9b1SlJP6wLJla84hjGh/65f5n
	zLJo8Mkz8H3AAII0FEsbKiwcSrG7auw+p0HR4dZpweia/9DTvfZt2zCvNkm94mf3
	DODF8w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw14fq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:15:29 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040c6e0ceso30500045ad.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 05:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254129; x=1797858929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XsN8q6s5yNFGmBWKSw7rZoXsQp4WqNV+vaUp8D2id0=;
        b=DuA80z1kzzPLeV58kgs7UjH52IVI9TT78IQksrYlJFfexxvnVx1JS2Jb38ZiqCpILM
         a7cPCLLl3HY0CnOQjDt2fu8LNvDL8tCGuhYfvGTMQ/CdUn8sm0yJXKGXCd091T7+ur/m
         auqxqdzZFTaR3vgmp9XQBuwYCTazwb2HNDBHlEO9STmtEOCiCQcHw/r1erFI0Jn+cLgY
         srllXSQp8WdI/9JJVFFfqWgmS0cIrVtcbr5irva7KlLQDYX33OR2s8ozuNNFd55YSiia
         jUjlnQx3vHMCZpOcg5tzNV9PffW6TFYYV9buU7F7VlZmNxDDLE3iQVKm2Z2yV+pr5ioN
         iGPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254129; x=1797858929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8XsN8q6s5yNFGmBWKSw7rZoXsQp4WqNV+vaUp8D2id0=;
        b=EthqREJ+XhaUwWavMQeADv7tG7o8U0eX1P+fxWyFB9Y6QBOIKOjZLsfgLAr2JvMmlJ
         KnzzsgBn8iNCx0PM0zDTqT0iOTB0ljvxEw8l76XFwF3UDDMKwY5Vwn2UODJdExySEALb
         5/MDHXpEfW91S+O7+3X8zaY6IqKTbnsA8N3+0ga46u9BCG1w5O0PAYns0hLDw+hw/uS/
         YJYTqAb2zZvqf+r9lLGRKv/JrxbQJcAHeQTTv5zDkXK3IdarlkYc+I/cJKX/iZ5oVI3I
         +VB+jFAeJULIqMsroeu2wrxS8f6r6XckB4x2nJjvc3Jw49iolHt/Nq0AyLzdfReDfd73
         3ziQ==
X-Gm-Message-State: AB4q+uEyNQQ/G66tyDMeRPpVBao2gwUNMTO+ZDGmtMo0+KGLcJQ5nGlh
	heg8Sc2E/Zvwladb68syQloO7kPS6hRfTk2V4KZ0MdROWKYm+NNtNLWrKprlIjZ69zbI2XKkWZ9
	x/3fOvJ+gkz6iIO85He3lkAtzq4FCxQie1BvH5t+/HKmeM/q9G0tLH0FLEwxciw==
X-Gm-Gg: AZFdTZcmdlEUNj6sf5wMestH4MkWlNbtYRu6m6b2Tm6Ul/Mw+fVqfNg6nU2OSR8XE3N
	K6kgE1ACJqtgGt8KgoB9ddVkn9DC8r6YOv7qGVtMaH7Pbz8tprjkl+CgQcF3797CADAIgSmE5/o
	DpTlhTiSzmQYI6Bzc8nQBztzf0ABjh/yxfEqAdQ8xQVYNE9fDNXYCAhb0ok1L0CtAKLvU24F1lQ
	pIhDnPSHue2Xab719zbfQjiVh4tvtrpsa7Gmpz9puXCUZP9pOFd77MZXNMEqiHymUaUu9y6rQ/i
	uDoM89++r7dhyQOtTgQ+rG3jRhKAHYoyT9g2ynvCwxoIIIB76w2pxqjjVfE8wNAnYByd/1a2ILo
	2PBI9+UvLMwP2dPimTVvk/86nXmPhO87hoELsc4i5iGKglWTzyHN2slOxHSgKuIo2HHaZ9NRQXw
	MtG9ZyaXLeuNwOf7Fo9c1owucjez/WGarMbTIo0rshRj0=
X-Received: by 2002:a17:902:f606:b0:2f1:8fcd:80eb with SMTP id d9443c01a7336-2f49f3890afmr52544225ad.8.1797254128959;
        Mon, 14 Dec 2026 05:15:28 -0800 (PST)
X-Received: by 2002:a17:902:f606:b0:2f1:8fcd:80eb with SMTP id d9443c01a7336-2f49f3890afmr52543885ad.8.1797254128411;
        Mon, 14 Dec 2026 05:15:28 -0800 (PST)
Received: from [10.133.33.45] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b65fsm44395635ad.20.2026.12.14.05.15.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:15:27 -0800 (PST)
Message-ID: <700860be-6dea-4339-b6a1-7e1e55ceeb26@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 21:15:24 +0800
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
Subject: Re: [PATCH v2 0/3] opp: Add multi-clock support for cpufreq-dt
To: chuan.liu@amlogic.com, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mlBqYRuuhxEs15ZtNqFAgnG0mUhcCEqn
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1febf1 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=BY5PBP3jAAAA:8 a=rBTWCQOYySf-_O2N5hkA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-ORIG-GUID: mlBqYRuuhxEs15ZtNqFAgnG0mUhcCEqn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX2q65NqTwdsrh
 WcFqoBmrOC3Dpy72kvKtY8DNw6koB2Z4k5myl7Z1U8ASoqNkREPu2FAJih2/Ey0VBt4/3umUHdk
 vWp+DV5ZNnRaIU8aTESa+8wrBpb2S5+edD4mOgLeCgsmKCAiTC7tl1a0IN/E04s546isNSSM+tU
 XDuS/DVWa85VXRsz+A6KA47c/h4MpWXp7yQFUpiVpEzyu99cjfOOUagh2Nvdq7+17DI0qy8Hyab
 OUbgHibFRQbMBS2YIwqkDS9dbqGCzBg6+nokJJ+wdkRbkr3xT9OIE3SYrwgcFQpCsO08X5Gf6rQ
 ptrryLbLPqL8dhVP1PeyhCkked57wVvuAkz/CZBD6KWRKpG7TcnD8VuXWDC86N21BGOgGkrG13C
 eS9UlxqsGkc/evGNkj8OkeT8YRvMeiNFBwE8LUbkH/jEAD1KNXVpKaW/BZcOMO2mjDHjamwhNtn
 cjcps3fByVTY8EYqD9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX/TTj+5UfmvZv
 e2JftHY+g3vlDrLFDztDj9u43z/VO2fdBicyyioDxBd7DpIIL6WOsARtBehjlzWNEe4Y9DHUCgG
 LApkxFIg0CZ8NXxy7sH+kIUg5FeTYlA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
> This series adds multi-clock OPP support to cpufreq-dt by using the
> first clock in the OPP table as the primary clock for frequency-based
> OPP lookup.
> 
> Although the OPP core already provides indexed lookup APIs for
> multi-clock tables, the existing cpufreq-dt Energy Model registration
> path still calls dev_pm_opp_find_freq_ceil(), which rejects multi-clock
> tables through assert_single_clk(). This series replaces that assertion
> with assert_clk_index() so that this lookup can use the primary clock as
> well. Without this change, multi-clock OPP tables would still fail
> during Energy Model registration:
> 
> cpufreq_register_em_with_opp()
>    -> dev_pm_opp_of_register_em()
>      -> dev_pm_opp_calc_power()
>        -> dev_pm_opp_find_freq_ceil()
>          -> assert_single_clk()
> 
> The changes are intentionally kept narrow, leaving other single-clock
> restrictions unchanged.
> 
> The single-clock and multi-clock tests pass based on cpufreq-dt:
>    - Amlogic C3 (1 cluster, 1 clock)
>    - Amlogic A9 (2 clusters, 2 clocks)
> 
> The corresponding test patches are available here [1].
> 
> [1] https://github.com/chuan-aml/linux/commit/61a0f014f33ca73ec77737c13891f5f451b870ba

Is the Amlogic platform code that sets up the multi-clock table going
to be posted as well? Otherwise this path seems to have no in-tree
user yet.

> 
> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
> ---
> Changes in v2:
> - Keep opp_table->clk unset for multi-clock OPP tables.
> - Use the primary clock (index 0) for OPP lookup and current OPP
>    detection.
> - Replace single-clock assertions with assert_clk_index() where needed.
> - Add dev_pm_opp_get_clk_count() to distinguish single-clock and
>    multi-clock OPP tables.
> - Extend cpufreq-dt to use dev_pm_opp_set_opp() for multi-clock OPPs.
> - Preserve the existing single-clock OPP handling.
> - Add testing on Amlogic C3 (single-clock) and A9 (multi-clock)
>    platforms.
> - Link to v1: https://lore.kernel.org/r/20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com
> 
> ---
> Chuan Liu (3):
>        opp: Use the first clock for multi-clock frequency lookup
>        opp: Add dev_pm_opp_get_clk_count() to get the OPP clock count
>        cpufreq: dt: Support multi-clock OPP tables
> 
>   drivers/cpufreq/cpufreq-dt.c | 27 +++++++++++++++++++++++++--
>   drivers/opp/core.c           | 37 ++++++++++++++++++++++++++++++++++---
>   drivers/opp/opp.h            |  3 ++-
>   include/linux/pm_opp.h       |  6 ++++++
>   4 files changed, 67 insertions(+), 6 deletions(-)
> ---
> base-commit: e237d3ab5ea30ff98c8ca66457863454ec60e4a8
> change-id: 20261130-opp_core-1011347b946d
> 
> Best regards,


-- 
Thx and BRs,
Zhongqiu Han
