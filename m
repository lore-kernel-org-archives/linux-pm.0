Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596684;
	b=ovmsfUQ/pQKt5gRTFf7I0/UYa6ezZ/824wnqAbkjRUNdcc0oZ3iQ5W7YUy7RBoNe24Us
	 XUUcoSykSHwi9Vpo9tlfAdpe6qiwpWv4kbW951kqU3O0BMj5eVMv8Gby7UAAHTQzR4Ft/
	 QOi5qsf9NojcEZTm7vXRNm1wAtzNRgY0m0L88dpQhnkwLXrRxsdF9+KkwfWEArOXwTo12
	 jHTgN65iDfGQvWv3mOr/vD+GrwLBkeYBkQjwRyVrGG9IxeZtHqBobT3c6meSAZoT8M+Un
	 n9iiCC4hIheReViiSr0pjBF+wpN2SNUKJM4OlYBgVpqkC1YB6W7/iyd0NgVBldYcTag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=;
	b=Jo0xnf7i/+JG/i0sGDfrZLghon7qB8yisefKaHtECkvJPp4YTGYgI27zmnXKFG4LfATd
	 9cvnQeaLekQiavTOaoz6fd65/tZeZugcAsc6BE2MAAf4ArbQdx8RTZlY4Q+FVbiJXSsYH
	 BkMv9zs7rR9SGc84RXVddce5hIetLoM9/DmmCuwrfg2AB3BGmyPTEgJq9RWyp3tGAMw1p
	 iJeTRTPY6BhFHAJQhLgzC9p3ZI1/pgXLogA9NZ7lSjyQELm8d+uyO/5cB01ph2II2p3gm
	 kvdrgpa5xumdD4UvblrgzPlvhLJbCByzxk747BP8WPWvVP/2F2QGTKPqVdQqUlavytg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvGPVVO1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPWUjv38;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF29606A32F
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF29606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvGPVVO1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPWUjv38
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkmZ3727345
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:24:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=; b=SvGPVVO1F5d9+zrT
	HZBQJntyv/Pp+AA+8qpuXWsi0jR2D/TgoFsDmRGiTC33i6lUOxPSazGykP+d6X5f
	Fi37p1CDoQhsGL88Z3bJXDeK+lwC2cBonyDsjv1svbWdd/tMCDDUQWtWjEfMuctu
	/wMLpo6MDPXZ/ZVUHEWh9WNjTqCPguMvXa86mabmP4yGPqHxAMbAX+xcfu7llZIv
	mkHZeGy5tcofeYkk9kgE8NG5eDxNT10kYyRm0b5c8Boiu86L2vCWWh0yKEn4s4MA
	YUYMzC8Tdt1qGHsWJ9t7y33NZzc9H25om4vlREHFvQFnkSvFU+A3eCKz7i36+vrI
	bhMNqQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9e1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:24:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so451051485a.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596682; x=1798201482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=;
        b=XPWUjv38iELgzJgjwFEFkA1YjQwX1FrVOR4shBsRnYB4yFagS6ZbTKd4nK0eFVBi11
         ZCIRT9P0JqtFdZjLdJamgX5sxPLczmKiEcllte1fKjnS+z6NzwmdmI2M54Ibl8LyVHnR
         N2/0H97rsY2JK0bP0KhykFFBhGM7yiWiXEgJS+MKNVb4tyAeVzeJkcwUyuXCVBKKl2KN
         0iIX5SR66C58DpOZHM/H5/CWNQeLMXip5NvX2Zp/JinvNTbmkv8HvQR7WB5nUc6ZhzDf
         DbJZcwYsUVyzjS41SRDspq1ZssU7DHs6UkxHNeZ/P82VTf/sntP3tzxNcXTfRFQDuWze
         R8Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596682; x=1798201482;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=trUV/UoPBRLogPeWoIED7fuinJeodv9CMIwT1Sjb7Os=;
        b=ZzS954Jtgan6zBus+8QxJQTJHofQ2HGJIHon9/6QZR4iPq8FkV/sSJcGhEm/rYroIc
         2RrTW8gVe5kO2EFiHDTQpk0G7nlBLB6YjkWzB7acVQBn5rARrKzVJbGWPpFxmxt92pz2
         fXK70j7dls24HkCvLFZSPwxm1mekZ4SKlCA/YojGmDAiTAkwqW5vSc2aea25hmoBvlzV
         xGDfNrhgTIJQG6yc9aocrLYijxGxpICxgvDKEasks49ASPKP00AXABqI8wwlo0+6h1qR
         3wUPjBSne65Z2CYgZYctL0AXj+ZqYkSjRCkFBQFy06m+nvd2Q6RtMV5q5zNbgUnX4N8z
         BeiA==
X-Forwarded-Encrypted: i=1; AL+hErFzXztym4w89l03FIFSIqSSkVp9Eq2XafW015UgnPrOEPGAy+hLHFMGkwIKPpYJL833iAoXCr8vZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZsDklnWTEFFb1TdRJr83YlRAGDL5pTRRWt+o79bLMrvzwG7Ka
	RVBqxoCKAB4PHGGtzs+ke0gDysnFV4tq+ze/YSV9hIAPnrcq3edFRMukJA41KTyb/I3WiLV/Mwl
	Nm8BfGOIC1lqnUPB7Hij7rxTBffvZfArVuGAVRlqGtUfpT5MgHxBHV2ZpYt5BPA==
X-Gm-Gg: AZFdTZecRvnpQRwsTJ7OAe74sHbew/c0rzUZjPjauOTJaBWKfNk34TM+vb1UWQ8StFy
	IueAYM8EQGKcIJ+cuVwy5BnGaEz8zUAHNIcFs+iq8m2Bpnjx2De+i/veZeptJ7AgcRD5lpM0+5p
	qYPutbd97osyg7jwPI7Y+LSqm0B8TZLVF6Fz7q12Pj5SNreLBnxsmT1Ubm+FtGfCzb76vbpeQPN
	gtaJOa1c+qmumoA3yuuOhX74WCYCvcquH8CJU7JRNPE3I3U7dgKTyzC8LIr/jGExkXm0U8mAobN
	d8fA3TYxtaEMr0n1Pq/4fR5nX3wZTHyeyEKAMLU4R9wNodbJyyzjVJNer8e+RygrFrKsb/Dcv7I
	pPzwiXq5GQrYLwLn0aRB9EMRilhBufn5wJNKaKX+m1ey3sRY3nmaQUVFBowbmqYH9ZfeHq5l3tz
	1qEa2b34bSUiAw1Tk=
X-Received: by 2002:a05:620a:2416:20b0:94e:49e3:9fdb with SMTP id af79cd13be357-94f12d9690emr722108685a.64.1797596682086;
        Fri, 18 Dec 2026 04:24:42 -0800 (PST)
X-Received: by 2002:a05:620a:2416:20b0:94e:49e3:9fdb with SMTP id af79cd13be357-94f12d9690emr722105685a.64.1797596681642;
        Fri, 18 Dec 2026 04:24:41 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2642938a12.23.2026.12.18.04.24.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:24:39 -0800 (PST)
Message-ID: <4d4bae3f-11f6-467a-b79a-17422a24cb7a@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:24:37 +0200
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, djakov@kernel.org,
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
 <78cc439d-f264-4c12-842a-ee415e246e53@oss.qualcomm.com>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <78cc439d-f264-4c12-842a-ee415e246e53@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX/JSGt2D8WGiP
 XmEhXhe9u4f6slmOAVxOBPEKdFe99yHyMrqPeoFQrTat+IewMmR3rVe8mM7R1mqLbXBNI0Nu7pO
 WKOMfXml5guuiPbBSUIuxjE6NespYDdkKh6Q/8ZUWunnFGqd/du/1bBNlwuKbLIS/lXCdWjsSY1
 zBXKu9dwetBG5MgFomDWlirykgEwH5RI+AZtcMiEMDosCZLq1bkP6G2Y8APUP/WGt6iUSYvERUR
 AZyHJmpqyQLYSwBk1+7kOQPz1KrxqUgqxsQm9AV4idBrX/xrwIzXY3msLtdZdVB8JUatJjp1gmf
 ZSwuPn6+g0rnBzrUtfUA7YAvxQpTpNSDqmgyVrbDWHuXjBrEG2rPMsr+znK+pcaHGlhGkL0V0Rp
 ruCpqpTQJw2kU9eB0x2rr2d6+b6JDk3UFi77kZRT/j/7tBE4QaxgTbsKhg+R0bkY5UmtM4tRdGx
 T4Pz5dEmcN51Q22RiOQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25260b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=wwLmev_nf4uLRGVrK8cA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: -3G-gOzhO0Wdf9wS-EkDdvJRmupGCrtI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX+2ARemgg4ttz
 Ajehnidj3Uhdh6bGXlpG4UGqVMpcCIWgKYhtt8lEPb2Wm17eLQEaNziWJJylgrshs6BkIIAlrhA
 4DzRRSFo7yyuOTh1MzYZ+VjpOtUJvh0=
X-Proofpoint-GUID: -3G-gOzhO0Wdf9wS-EkDdvJRmupGCrtI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180049

On 12/16/2026 1:45 PM, Konrad Dybcio wrote:
> On 12/4/26 8:53 AM, Atanas Filipov wrote:
>> Add the SC7280 camera NoC nodes, CX rail, static QoS settings and
>> error interrupt sources. The port list, the rail levels and the QoS
>> values are taken from the downstream camera driver of this SoC.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> +++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
>> @@ -0,0 +1,134 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + */
>> +
>> +#include <linux/array_size.h>
>> +#include <linux/bits.h>
>> +#include <linux/pm_domain.h>
>> +
>> +#include <dt-bindings/interconnect/qcom,sc7280-cam-icc.h>
>> +
>> +#include "qcom-cam-icc-core.h"
>> +
>> +#define SC7280_NRT_NIU_2		0x2600
>> +#define SC7280_NRT_NIU_1		0x2a00
>> +#define SC7280_NRT_NIU_0		0x2e00
>> +#define SC7280_IFE_NIU_2		0x3600
>> +#define SC7280_IFE_NIU_0		0x3a00
>> +#define SC7280_CDM_NIU			0x4200
>> +#define SC7280_IFE_NIU_0_QOSGEN		0x4700
>> +#define SC7280_IFE_NIU_2_QOSGEN		0x4800
>> +#define SC7280_ERL			0x4f00
>> +#define SC7280_IFE_NIU_1_QOSGEN		0x5180
>> +#define SC7280_IFE_NIU_1		0x5400
> 
> These are file-private, so perhaps REG_xx instead of SC7280_xx
> 
> [...]
>> +static const struct qcom_cam_icc_sbm sc7280_sbm = {
>> +	.enable_reg = 0x2240,
> 
> Downstream documents them: SBM_FAULTINEN0_LOW
> 
>> +	.status_reg = 0x2248,
> 
> SBM_FAULTINSTATUS0_LOW
> 
>> +	.clear_reg = 0x2280,
> 
> SBM_FLAGOUTCLR0_LOW
> 
> 
>> +	.clear_val = 0x2,
> 
> = BIT(1), please
> 
> Konrad

Thanks, all good points. v3 will use REG_xx, the SBM register names
from downstream and BIT(1).

Thanks,
Atanas
