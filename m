Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242551;
	b=fMK44OPaGes0Qooqm5BGW8eXmYPcKPfi60xygk+1Wch0NaSZTEh2BZmu+Ll1wwz1pgwU
	 iRf3owyn84miCd5YWOdVj7ADQUjhXCRtBrkXvAGOfT2BKHFNf5oQHE0dSZGQoHA57GSmA
	 x/hCFrMwcsli3dckI4dOpgKdzcHuumkJfeWH/7UA2gXUHbFKs5t07+tZWi91gavX71Xmg
	 EUDY4sgOiNAPFTK5U8WBrtzbZl3E1nFhWtsSKlTw48CkYi+cuDZJ3D3DPTfWVWVGzAaT3
	 SZ1+Lq5u7xpkxG5adQzYplmDDC6EhrOG7N7GYytoWEdgESBnhyLxacWXOlR19+FBmeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=;
	b=zx6P8yeBDRwNsN8vjiT61qMOHB8fWubginoWoLT8bXPc7v2mMsByfus3A9Xl7JnQHYhf
	 uhLmCnOxZb9QqW87sDsvGy6jhLC3J540Us90XmcTYFZ1x4PRNrAKdkTdv7YaK5dBfh7ch
	 jAPKA7h6KOYcUAyIiVK0DHl0A/TeiudA9/1oiaRKnt1IfANrjhNjmv2vUObYJcTbrQYKv
	 VsXo/tpR5eoM0zz/oBfbliOy3ByMNw7IQMLowuA0DEj0XItd4N4Dl8E8/Lh8HuO+9uf/W
	 oLZsU3YwSaC7rrFovZgOzgUgSKcvnIQw6CzjQbsctHTDn5U3nZ+7+Lm0a8X1fDVydeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXfXpVsO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nc9KITnY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338A9606A32F
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 10:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXfXpVsO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nc9KITnY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V39J559897
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 10:02:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=; b=SXfXpVsOwVDPQ/DW
	chabqXLyj9p5mE5ygs7kdVc9XPGOKZpvv9iZydHBbsmG1lB1nx50LVdA0QwwbmUD
	VjwJKk2R0aErc5UxIUsFO6zB4rTVZjK2Z4WCN2aQ5YATGMZRslLBSi68DWXSiR0D
	031PtOIx0jpfzMKL9Pgpp3YO06E4KCrorB0ysuQUh6yzeW84WJQ8FGjpblVsmBf/
	8x6OsMCtZV1X3+ZC7dquuvIICKtmSSklojayZfKK3cQsZVvYYLCwVMhTwPTP3VlH
	n906PwTGcT6mvklbbEk7iKLMocYVV4+Hd/UzZwrkeU6FR5aCXYA3HnbiZMPd7FTL
	eA8i1g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj35f5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 10:02:30 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so10990681cf.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 02:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242549; x=1797847349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=;
        b=Nc9KITnYYtYb5to83lf+bhm7L6Kvu8cIHaJ+mstioGaJXhtwJn19ZmDkq6AJm2EzIW
         LbN/DfZjRJuhwJAPIuQKDgBa1D1lfEaKR3E4E1exL6wxrXZrW9PWQwFoU0UdNBiTxXON
         lTKMclcqD/2t0MgCQgHiaDTkgVWOryqW/ko4u6RgHpjK8mhQM2QNVOtY5xF+Ked4FRl1
         cYoOZLNvdnv+YkpmxCWE4syLU++P5dxpOr3itwFtpzruM6BhBG9umuKcRTpA2rj7XBUU
         +cK2kg/Ql6854w/5nicPa7r6lki97p61nM2xUxvUQjSi4VLWNS4Qfu9SCMaRtTjzkGXq
         H96Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242549; x=1797847349;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQoZnFs5tsbZZOSnvn1MCR2iXuGj13EbM2oZPoRicds=;
        b=tWlIjfowEjVff7o0xBSye8X1SspCcs2I8mD7Sq5f+Z9JzkA4IIdaNIw5Mo6g/vmAQX
         DbMPd1/BBjWq4rTp/vgaFWxpYYpN1YC78mDmxUD1BnIEHOXafc1ufv+vsqyNWPxX9RQn
         oqTnpo8XtI+cOZ4s/3vePv+iF5aXSXXvNDwwY15nISQiSvTY5rIze/JODegpeqQc8Py7
         ulUp17DQne8yWMypbOeTSxx/ggAYTUYD8BhKbBfLAI3IYOnqGwp/SZE1dWnrbJ8xLCX7
         QyIutO53ifdjvlpl733hDtD4fKt1EU9EbXlLWcOPIBMhErU/XxTzfIKWrPuY7HVacwba
         rfEA==
X-Forwarded-Encrypted: i=1; AL+hErEyk4ikf4jGL9GkmAFz23vt3kwXtePNMk2mSP+8iPL4ZopibehuxETdQaxWAnObAF+wh0OadNuzXA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Jba2TwV4Rb1vwmIPN3dNqpOueT7ysdm4zJaF7MrYDRmY8Y35h
	T8Qkg/u6GszUlcfIv2JYIaJxP+R+SXb/5TNV/oInsVXx32PUJkdYb7/HJjpszGy7CevLW6dy13W
	bZBKaFLpa3luQJb7fm2/m++kUEZZlVP/Olcvk0lmrvoCxmGvMyFj8YlQMypMwag==
X-Gm-Gg: AZFdTZcEzVURNWlknPMDpWIHKe3A2hhn1ZGb3auzPPAswFevinnwicpLJGFKjxxw0Ee
	6oMmloj7RxLkDEO24wogYKqbYLN3+cTrwY513qPkuL3BDMpK8kysNLb1XSNCfoMkGHrOfM8tfJ5
	E3TBEikrwEnHWZBICVJI+ILKZnJb9yBgKyMLuMEmS+wCp5YY+I8CqX0TSHn8ZGbgSWjtQ2QK9Hw
	mlGet+TJhZpaGf7s2dBvGHzoEasEWVzsr8Bn6fQcYxks1Jg2I2qcg9ulioki0hLw6Gc9IWumExl
	yztQkUPWB7l/DMcpnDZIKzVSOwdiTwHgjweok+7WLb7oRgkdT9lRiwPildb4YbfDI9/gc2HJdP9
	6uAHQPLKjeUurOWAYdt8dtTWyLHtRmX/FTWE37iUtLnxMEvhXbP6YgmOW9gLw4RfsJBncFrg=
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id d75a77b69052e-55f142af1d3mr87634641cf.2.1797242549398;
        Mon, 14 Dec 2026 02:02:29 -0800 (PST)
X-Received: by 2002:ac8:5399:0:b0:55f:142a:f097 with SMTP id d75a77b69052e-55f142af1d3mr87633911cf.2.1797242548792;
        Mon, 14 Dec 2026 02:02:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fe33bsm160346966b.74.2026.12.14.02.02.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:02:26 -0800 (PST)
Message-ID: <20269823-5068-4004-991c-91e4a5474229@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:02:25 +0100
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
Subject: Re: [PATCH 2/2] interconnect: qcom: Add Camano interconnect provider
 driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
 <20261214-camano-icc-v1-2-c033a3a011a0@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-icc-v1-2-c033a3a011a0@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: roLz3xZmAjLCBbmQ18od02uDVoC7OknT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX8ajw0CWqFAOV
 Rw7PQdfEzpq3vxU2G2MZZm61irkff1PGgYlXnPAOs0Dm4bOYlTYuZXpvqedXKoGqy5hIdgjVSo1
 tbawwMJ++gmlfPR+vSr0N0IgFUTGlcRd9BQtI0DRiLN4/zpcHZlSoHQEnwyZn0paSOd0aJTgByB
 vHmGGKBduOtcn+HrdCH3Y9D6I1oeeIJL0oimzcul0hc/PS7zmV4T1J1M9kG+PCPGZgchK8JN4nS
 QTCoUWXs9j3dyk5zPGLjRuuXanxMt11fqHbTSs87yaI1E5NZBb0DX2d3xLK+svL5jsvBqgyQnx6
 /1VM/W+C8V7lHou3GFJPj2DoNCLVQCQLjFVRncJfY0p6a4o/kbNEtOdpYV6oXsyJJ+fFq+pVkMi
 YLkogZpqousSbMhg79w2i4jm66WNKL7E7T4aXv7RddSFyL3RA9ZHFOTZ6weTHO4RDIJ3/p0AvYw
 KaU8/wgk/aCj/N6aAGg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1fbeb6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gN-umZZ3Gd26RqN6yI4A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX/gQLpF1Awzw6
 qNlCKorbBRBiV+Bh23MbYGeguYxJp09bTkUvfOISaLiy7Pp8KO4JnCLWgCcpr+Y/x5Rz53IISge
 ai+eLlTbRRVLPRgqh1Ya8Psd2xashZw=
X-Proofpoint-ORIG-GUID: roLz3xZmAjLCBbmQ18od02uDVoC7OknT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140039

On 12/14/26 8:46 AM, Aditya Choudhury wrote:
> Add driver for the Qualcomm interconnect buses found in Camano based
> platforms. The topology consists of several NoCs that are controlled by
> a remote processor that collects the aggregated bandwidth for each
> master-slave pairs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

[...]

> +static struct qcom_icc_node qhm_qup1;
> +static struct qcom_icc_node xm_sdc1;
> +static struct qcom_icc_node xm_ufs_mem;
> +static struct qcom_icc_node xm_usb3_0;
> +static struct qcom_icc_node qns_a1noc_snoc;
> +static struct qcom_icc_node qhm_qdss_bam;
> +static struct qcom_icc_node qhm_qspi;
> +static struct qcom_icc_node qhm_qup0;
> +static struct qcom_icc_node qnm_cnoc_datapath;

You don't need all these forward-declarations. Check some of the
recent drivers in the same directory.

[...]


> +static const struct qcom_icc_desc camano_system_noc = {
> +	.config = &camano_system_noc_regmap_config,
> +	.nodes = system_noc_nodes,
> +	.num_nodes = ARRAY_SIZE(system_noc_nodes),
> +	.bcms = system_noc_bcms,
> +	.num_bcms = ARRAY_SIZE(system_noc_bcms),
> +};
> +
> +static const struct of_device_id qnoc_of_match[] = {
> +	{ .compatible = "qcom,camano-aggre1-noc",
> +	  .data = &camano_aggre1_noc},

Please unwrap these lines and keep a space before the '}' char

AI findings:
- Missing .qos_requires_clocks = true
- max_register off by one (the value is inclusive)
- qhs_sdc1 is not bound to any BCM - please recheck the downstream
  driver

Konrad
