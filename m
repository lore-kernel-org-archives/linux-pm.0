Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506633;
	b=3Zb6VQrg9OI+owHut+SFe6LfSB8LKZWzeS0hLeDhU2mI361lAwG77zN08DDIHBgphY9p
	 UTU2TB1++k4C6p0aA0/v6TTTuUzoz3h8qCwg2S69+zTLxT6sQE7G7jcsR7VbVucXHLyuY
	 QQgXBrWAVS3ztUMUkVq5+7zY1OumCgRtu4kLjbah0y2NqF132wuMZx5TwFeXbKjbReMkf
	 F5gJtHXwEerewvRxbIeRxHeXvNXOv+a+tQlxrtTC4y6hlIDCzQabJ4VVhBuGp71/x2asw
	 6Iw44jMzuKDpr4G/93vZxC94TENeqyLUZU2r4KQD3Dr9plve9oMPDkyYq6raYc8SKsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
	b=Wd2bXvN2WB0lzRRf+J3BLokpkT4ZOqDVL6uZztVB64MQqSZBnZ96D3d5Hmf63a7B3SF3
	 oNTtpH5qlC6BRnUpIaBxNX4wp2pIs2rIyYrO1eJI8H1TWaPinySl5RwzA0N/SUJBVXE0Y
	 F1K5lZ3N5S0q4Y2TR9S3nFIs52qhb59uHMyTD7y4yTJHNKT9PhVtlRn3TOdGtEFthNlfN
	 SXCU4XP4OT05CM+LGpdVn21Mcr9bhVk2HhOEMNWIMJ+Z/HZAXhvpMgSZq0SrIc6mRMjqd
	 yEmbJbCw4WSx+F14LXtUWxsNX66Z8ixak8OHGZX36WguTj449+foEHt9OzvFOtyv43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bl1ruNbd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXrDCn58;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89293606A32C
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89293606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bl1ruNbd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SXrDCn58
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBBMer4056214
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:23:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=; b=Bl1ruNbdG0AnVrRu
	ydKkcl0oguvmedcw5OJ4U5SyBFodXkXfOkQSGut0xf5OKvTL9F6ghHJJ2LTqNnwV
	5Ly19qQzB2Dsg9jnLFp9DRga2uroczA9y1GsAO205sW07zCSY2CWk4SmoGRQLEaw
	nx8/+3X23j69uXBguDzJeAbdbCOYhVl8aZYOUxGXDYpadcQE5Z2N+2gomQD1hweG
	RBDVY2Pg2yDYMV2/OB+nbOn9ZoxHsblnCJZzzGoUttLof1j0rE513BNKUNIB09NQ
	ofX/bwI/O1g/ilrRsojeZXvlsz4x/BMMGjaGXURTI/q/H7NnZq35/dprfFHKzJ+D
	fU5/0A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8cj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:23:51 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so1286381cf.3
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506631; x=1798111431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
        b=SXrDCn58tO8pY+1FzBLINgOqA3Svoa0i+/cUHpUUfp1CMIqQ5AyH/pT2P9RnnpwkK2
         M1sauVdrPR38fsEWxCPC/T+/j1Cvn1jv2oqUwwrX7TPQC8KiMBg3EDCAvAK1gIw2ohof
         6V1WubthnFDyhsay9N/RAvluI/+ScScfqd+WsarIjgsIxLVTcFK1AcFO2t5NXalT6z5p
         m5q1Y4uKvJe3NxLFmAz5JW24ygQQ3pSfbDv+YBpSMQOV4Brp5gj4UUHuBQbpw7TZSxTW
         718Qq1bD+0gxNT7S3bKwkdJsRVGsOT7MxMeZJJ058cNrCf9TwfQhZbAcLqnPws29AWzG
         100Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506631; x=1798111431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/hyxRg596UVC0OhGnfihtIHtRvbc2B7xR5L59rDwpk=;
        b=kxu9gGTAU3C6oPmlzxrTMpWhHd+MrncPVkDiqC4u6HDvDcdbUUIg/WQ+tNsZwXs/jA
         DRufM59UaU1osBHq/TPoJTnaU2ltfLPAD0AMLxeayK2igftPgQUg0KWMLarLTn29vy6A
         TcqrCy9YkXN8Eih8L44JlQNQdZzWMmyqVV1/eVO4/HYr3WDBXLD/2BfthvshTaPwZW1r
         s6vEy+OnKVLER3K/lDP1h0nl1s+ue0PfJHUfRtfbuTc66WiuY6BmTXbQU6oSxFgib343
         0NaYZ1aKnak6CoFdzRKixlt2jBCj6wlpB0je/l1UZC3nHct7arRXMgF4Nob1qvnNe4ab
         kquQ==
X-Forwarded-Encrypted: i=1; AL+hErE1+eb1RTj7bfND4re7bTy59QXIJIBKdnLfrXHmjXQXcIBQsykK6qbrDhE5GZ+stUYB3A0+zLC9HQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE16wLVFhk4uX/40u6TXmlpFMxiAn+yrfGu61MiKFeigW2zle5H
	NJpi15e5u/HNqz6dULeOv/u8y8M71DQ2uhRswilw5B/1pHgHsC0bYnGR2VMT43G+pXehf3sqdOP
	FL1wu5dqOg8gRaGt8lq+OlUJcGH2X7Nk/LsDVF+A13YadL0iSQBJ7J/zweZRiWQ==
X-Gm-Gg: AZFdTZcTeliIZalBF/z6C3w+6qOtJ+lGTvzOGcxsDVj9FrC17lm3YJFPGfmWC1voGnC
	WAxKDqSpXWPXcEPYsntavd7zGLmelrFAWqCczwWoXboCwvSlQK3NPC7cegZEJhY9Em3wPqzxZhr
	2gzr641sBNbgkAe2TTA6/aSLvNg7CPctQJQw74DI5QeJUoRrXEhNNGgCDvuQjx5yd5MVh0NQbvU
	BGkaX3kpq1goQiGTjvTEOBktZZWMKieBuG75qpzly1YIMp0bSFJo47RPkak8mXxaytdvxqKj3wJ
	b+ObI6Ox4fOiUpx92MUqlvEjXwR63DnKbxOOKaQuoG5utrU2vZZtObJilFkXp00o3Cmsa9Lvrur
	JDZCVKj12QvBStVbeEzU52tgyZP19GPWa2NW35gnvi7Q3mZXOnSsrlMw/y4uCZ22Fwtgdy04Bqc
	Ms5qDy6w==
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr23299941cf.2.1797506630758;
        Thu, 17 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr23299571cf.2.1797506630292;
        Thu, 17 Dec 2026 03:23:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm35311966b.58.2026.12.17.03.23.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:23:49 -0800 (PST)
Message-ID: <2a26e789-b26a-499a-9eb2-fa8018e50514@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:23:47 +0100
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
Subject: Re: [PATCH v2 4/6] interconnect: qcom: add MSM8998 interconnect
 provider
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23c647 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=to9PWu2TfOAR31G0D60A:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: Dd_7BFRQdOG_wsy55nXZTYAGM8Gv9Wx_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXz85hPZEZzsFq
 /1qJczKiXwYL6U32sTfOpeO0h+A2MmkcpVmxu3DAF2WY1d6ynN2mip6mQ4sdDmr+IocPH7TsW74
 hFozVDbzDcxr33DXX6QI5y/2csG22Yk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXxyV3egWWTede
 KpC2iodOVDPVGfut5VVnFSe+dEqh6S0A/Heab3VyxVG9tpRb9ekzoEMM+PHeXJ1IfNagao31DX7
 RlXPlmAWVtlUFlr4C0y/ePcRAjwbe+RxRIMy0ftfhafaMBQFyMTDNoZ6Xg7iK3JkBxPdWT2ehpX
 sPwRe7AfPbl6umgNshEIPne1v/nLdvqpAhuIaeaANJe+nau9rEj3O43jL9yF14mqdmNtqh4tB3Y
 1AeF46XLztOYrReiQjOtEE38a7jT3vwsrtg9s5PP4RII5H3pBCfy3S/lmzKJdblWGtjPn2r8N+R
 sXdBzve3QAM++xV/E/ujmv1BjGuHMaGcXgmXiH2797iR32o6nCe2kDwGQDwfYzb/h4pZSsyuqOb
 vBdr4sLyuonQp+0sQLOEnI8DtBMCtiHELvGIj53tJJbl/8ex+nv8JFcYvFz7+JsIIqEImdj44BG
 r8jA1ag96jvRYCwd2RA==
X-Proofpoint-GUID: Dd_7BFRQdOG_wsy55nXZTYAGM8Gv9Wx_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> From: Konrad Dybcio <konrad.dybcio@linaro.org>
> 
> Add the complete MSM8998 SMD RPM interconnect topology, including all NoC
> providers, global graph IDs, local onecell binding IDs, QoS configuration,
> and RPM clock resources.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> [db: add the vendor bandwidth coefficients and the CPU route to PCIe]
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

LLM shows some grumpiness regarding regmap_config.max_register

Konrad
