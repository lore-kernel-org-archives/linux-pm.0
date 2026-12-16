Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421520;
	b=fSUO6eMrxzecoHx0fmiWdbRpdhcV2y1jD4Eby3CMlPQwnz3gGP0CVh54m0eOkmx2+o1r
	 e8aK+vOF2jP2w2h/hfTXmFibqYs19mcRYrhmed/kay6OXwbVr1/eBPH0pd2mV1piENO7Z
	 0DThhD8V8Kcu8r73d8seHC6x+PnMB8KuCiQ+CwSeb69hgAhd7bopA923mSWRT5J2zKe+7
	 clq75HyW15exF2R5J61nQGzrdgiU4JrtsJJmqwFP5SRfv9mRFdRjVDbEucNleUc8xa3rE
	 LtckMWcHenRF0ZjGf5v9b7b3Za0Y/UcSnVWyLPoSnR0AMzEvies6PBRe9nKTZHQYZwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421520;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
	b=XUIscVza9PLVrxggZlRwJd3zQSpPVgIz9seRtY1fwHYBnhVhUvAd7L8Vb2IoDc2XCMeW
	 G2AF5VQ/RBwl0pTaFOfZCtg67DOn7QCh40poZRsWxHtWHqi2wdTCShxCUcgEqMkOpU5Qx
	 8cYdDdf+w0Abj8/b/HIdf/TLYh3TznFW075TqTmhWlg/OFlMJzF73ZARVmODJ8RbOiINM
	 ZR19kuA9k7MRUftaBaa2TeaV1S0m50TVGf5N9NmQwOwljmu00K7cHURg7bMgBc9gI7o1M
	 eMNQ3M2SwNQ84SWMmXWGL1Y0m69MvT0nABOfJ94yAJ3sIYFVMwu3Xov0g/92TFaeo4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L6TFe5IE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yq+7tRDd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C490C606A324
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 11:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C490C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L6TFe5IE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yq+7tRDd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEK33506338
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 11:45:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=; b=L6TFe5IEip6I5gvA
	52kZQfD5C0wQr1Jc77ZhnGQj1T0PlWBp7p/R0IPdO59vY2tr1fR7b/Cs/n7RmF1Y
	Lfy0xyemWTDAKEF6T03k2+8tmu4yopNszrwzwQGts4mBM5YbjqrfglIUF6pitOQd
	065xx8nX1yuEPhNEOXs/8VfeLzaCnPHysn6S+6pkV6tBT1dncxFlC68QPXfxW3aL
	W1IMAHR6o+2BDL4mzYkMmZRt+ExZRZtvZTPAvjCeRMDj/7phugrrbosgdT+avhkf
	g4tceygFwA/ZohuR9PnnD40FHglUnnJP9gqfFdD9limhtPlkuGnzUzBxMAfJxNgv
	TuUxXQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7trv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 11:45:18 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so2561501cf.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 03:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421517; x=1798026317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
        b=Yq+7tRDdfzN/IO0+03KWjoc2QMWFh2ZE2EBA3d7R2/vVy7xbUTdnZY6mXoDXToHqiL
         LTTDS66b2Rt64d5Fk5YdcHXFliH+7F0v4uPcaNQ/XK3/r3CWlvGWLLhCMvTQL5niJBhv
         f6BWChR1fG7te4dYGPA/ckOZyS/6hy131avWULHLaVXT8cTOTVniJYL9bZaIBcKILs4T
         Jrl/ju+B/qDErLOMyCHXOpNvWRJ1b2kXU2IUGtn/PkQbdj8xxwlzfIgpuWQhsxsYc02R
         myhPSNA/Z3VFRTuXYMis2hqT7f6pCMTLUWPCro60UTnKTZE1CiS0auXGBztaDgmrMvyh
         c5hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421517; x=1798026317;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jn3nNobr7vvzO5fgLj3FxFOFDFZ3t5kmxArXb3kC/4U=;
        b=TKvEqbrEAXVyV23O2z4wYbP+G2dbnbHqIQfyTpt7ssRBroGS1law4GWVLXjNLUU2oz
         hF8peebsKaJa9ecd7dEJu9SEGNxW3IsoBlHvboxBvqOTWQ3sKZ4wexXXJqx0v+yI+uMb
         M5VqFwVNZq4mZz29r5RrVKLqAR8cFQQQU8t52M3U7L8E8L0wpj3iUicEByULdjVkFhSN
         69gdNKBkp9NyqOGy6MOYGMq7H6ez/gSGYgGY99H08nAPMeqvwslF6Gy3P6gVwmr7dERJ
         WAv5IBVyrleGXfj6B6nNJxWX7fWaW0XoGHpZ+UPvYRn98qV+LEN4ppHifUZ9Iyr0AqYG
         DYPA==
X-Forwarded-Encrypted: i=1; AL+hErFIJKHVGOi4srSxXPJqJUTtSxKkJvjvzz/jDefCfKG0EMLcK325xc+V1ppCdWZB8PbPMgcJpvw/uw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHltBR2jfrqNAf3e5guJK2osyuj2Rzg8irhMVSIHrHGBjpbu88j
	K+jEw1e1apJMiRpYnqdT5uDKs8HQQbEB8aWm7kWIVxpvB4+cCpyoJGK9CQ+79rQM+RC6K7Df0Wp
	YjdIt9wHE+RRTQCCobeGMp/r9raxPTzO5bHhR9PuHwT853RzS/wY4e0oaPGtCXg==
X-Gm-Gg: AZFdTZcIgj3ETdPIxZQzBrJbgTYV2H4BMKyIcEHmZ7BplrfzZB7Xa7nrjizlH+5ZyQR
	7pbsm+2SL9jyGnWBxDf43Og9fAb23tNgWlV0KYnkCvb7imgyRuKfNykZ4vVU9I9nlzGho1xMU7i
	KVdOU5iRMI85GBIDmIoOzHiQz53BXlceS+kw6JVfV2sLjCA//8E6M7XjJYhTKMaKIdVtpPloljH
	pKLoOQVdpbVvijoeWaj/uXoj8B5flZOqCNt1GMayp0qN/cfDmCgVNs2uxytrBgWsYul0pGXvwHh
	Mlc39BSUyHxigZGLBYuZ+Ih5jcscha7fwY9rEfaRhVgPoe63K4sMtwfNIoeaNO2bQZbTHainISk
	TQfrFzyG10qKkg4D3VjOZ9vC089RcbD4M+m58WRfkR1JBQJVQ7QDrm/CuXaT+BVzpiAIWdFVH7K
	/Fus1cVw==
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr44547561cf.1.1797421517021;
        Wed, 16 Dec 2026 03:45:17 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5603dcf1f8amr44547241cf.1.1797421516497;
        Wed, 16 Dec 2026 03:45:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm1655590a12.20.2026.12.16.03.45.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:45:15 -0800 (PST)
Message-ID: <78cc439d-f264-4c12-842a-ee415e246e53@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:45:12 +0100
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
Subject: Re: [PATCH v2 06/10] media: qcom: cam-icc: add the SC7280 data
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204075339.4077387-7-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX7nrdkQyJXLDt
 +fTIauzK8YlgZGThF5IW2ue7xjKhe2ujqPLDMYsKxsESXdNZnhfXVGzVfWpYzCsA6UcG2KGfz+s
 9h3bG0n/ZgBpN1HjpRlmWf4suOAEwC7hppaLcTi/N3GFFqPD8QvwvVc8ov4bzTqt3WxzqkkW5su
 uwxXIeM1Ul76+eIQTsNEZOUchLkKh8PoHWGzBlH5bVbb0jMC2kzDFKB6mGmEFAuYD6N9J+HmOJP
 kQnD2sMsH9c5a28h0uMCerUIpmedXhkJRjJQfw5gWyGfyS2/MM1gh0kUV+Uz0Yui+YLYd5W0lHT
 1lnkKt0fKuyr8K3Ds0v2kz3cuLe1IYpKyBWzjjwgYYVZmTYrfDvDoYDmxtVCD+8Di7ldATLxExT
 yBRNzb0iG3bvtgf+nFPFk1aFGhZp5Mivc1s0eTtDjIlxywX4k69PN6ItL65IWy7Xps0q+PAxrII
 XzEb9s6bmn9iPnGgDjw==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2279ce cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=avqripbPL9JD1tTPbDYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX+nbOw/6XCi1G
 WLfQJkZ0sZUPhZdPvngtkO7fcn5DL4C1TidoBzknhtLUW/5Xnedh5WaxN998wFaqspRTJXG3BV3
 zfqsYW0mt3k50jWRdFKgd5RviXi3XnM=
X-Proofpoint-ORIG-GUID: 6jyOqI6DqmPfScB47g_ZBWuLxixCjsua
X-Proofpoint-GUID: 6jyOqI6DqmPfScB47g_ZBWuLxixCjsua
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/4/26 8:53 AM, Atanas Filipov wrote:
> Add the SC7280 camera NoC nodes, CX rail, static QoS settings and
> error interrupt sources. The port list, the rail levels and the QoS
> values are taken from the downstream camera driver of this SoC.
> 
> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> ---

[...]

> +++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
> @@ -0,0 +1,134 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bits.h>
> +#include <linux/pm_domain.h>
> +
> +#include <dt-bindings/interconnect/qcom,sc7280-cam-icc.h>
> +
> +#include "qcom-cam-icc-core.h"
> +
> +#define SC7280_NRT_NIU_2		0x2600
> +#define SC7280_NRT_NIU_1		0x2a00
> +#define SC7280_NRT_NIU_0		0x2e00
> +#define SC7280_IFE_NIU_2		0x3600
> +#define SC7280_IFE_NIU_0		0x3a00
> +#define SC7280_CDM_NIU			0x4200
> +#define SC7280_IFE_NIU_0_QOSGEN		0x4700
> +#define SC7280_IFE_NIU_2_QOSGEN		0x4800
> +#define SC7280_ERL			0x4f00
> +#define SC7280_IFE_NIU_1_QOSGEN		0x5180
> +#define SC7280_IFE_NIU_1		0x5400

These are file-private, so perhaps REG_xx instead of SC7280_xx

[...]
> +static const struct qcom_cam_icc_sbm sc7280_sbm = {
> +	.enable_reg = 0x2240,

Downstream documents them: SBM_FAULTINEN0_LOW

> +	.status_reg = 0x2248,

SBM_FAULTINSTATUS0_LOW

> +	.clear_reg = 0x2280,

SBM_FLAGOUTCLR0_LOW


> +	.clear_val = 0x2,

= BIT(1), please

Konrad
