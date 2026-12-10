Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930099;
	b=bKQc86A+I9LsfXA3tRQ8sAJmaHUQZpObFmUF6W/PPLcYvQ9KDM3c3SgBpw08wyOa7F+q
	 b4ro0h7CkXc2GDcR671cShdlFaX4k/jIbd/mYadcW6XryEeEufNzeVLm0J4tCkrKB23NF
	 NHib0AzEqb+gpDBJ8rnkm+spa150fLLNr53Awo30w+fgNjpeqpy5zyDCiLsr5jVxKtezX
	 rMNbtAnKEBlIqTAYYcgv2mwi6Y5kTh4hmvpRRITWizAtWjBuX1V9ECSAnabMSdgtgkqbf
	 lPe82p1OgxjaVVf163GX1RvK6BIYPpL9rLu/pxvxGoEsKaMQwonB6mz+nREKHVm/m4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930099;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dKn+F4urycQzJLOBZMh1BSAwdnOWQC7xDtdM1Q5O3OU=;
	b=p55F5Fzs4Vm8Hutwz73/WsMUrMzBGFug4nQ53NyLSFEb/4tUDzNhXl5itiL9614lOlRf
	 HJHB1cEfaZnFiNsSTSrQVV3CSzCoFciBescjvgoG85NxJxHULCgbAUtAzRzbsXSfjRY+F
	 xFDOLDsoMG6za0LDbK4r4iQC0UWkWBA4no77TDLBxzjJoW2sACzhSQA3k1QTPZNDa7wHo
	 Zk7A6UiLvchdOedHGMR0TP5rGQFhyPHVm0681ynp+cXDx+gs1g2RtVftvX7FMdqFiq1Yw
	 xHSXEdEuCOtc0zT4NRPVHoPyd28lkUXTsLjsSRTmZpAOC2rPnKDdv1e2qbaSOllDZKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e+sK9GLS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PHwHWE5r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7D5606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 19:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7D5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e+sK9GLS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PHwHWE5r
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvKRw1930534
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 19:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dKn+F4urycQzJLOBZMh1BSAwdnOWQC7xDtdM1Q5O3OU=; b=e+sK9GLS6dHb3qH8
	Z5TTpaOYw+e8Lzanw9sO7C7zUd+qQ8xJnRqYnfVVTDG+JVRjLYR17MzzWshuqOyd
	JbN6qQJzaEJp6zlKDrxjnsGOyOrKwX8ja8FNCh5vNCiK8N+DaifwqiLKk6+Pf5SF
	iyf00g89wX8+Vm3c3erbUcXAeGlcGq4pjKIwgchISKfEv0t4v4z34LPGCLb+W5dD
	PRGeR5XTVDch1/KjbkVT8x7F+34XlO2uiFSerLJUUp+lmHdZ7/6x5WF9oChqW9BV
	aEATBlaHMlwM64v111HsTVo19q9xEpJPH8rPp0ef3knW7nrYHbAFEA6bUoMAlrLU
	IJouhg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa39equ-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 19:14:57 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db0d4cd685so166722137.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796930096; x=1797534896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dKn+F4urycQzJLOBZMh1BSAwdnOWQC7xDtdM1Q5O3OU=;
        b=PHwHWE5rm/k/Z+Dercew0+7oHM/4CGKH7CNawq+z31mOPCnygpWpVi4sJSf9IVd4mE
         31TAcrZwTiMxUf9QKBUrxQQWKryDph7TS7EliDhn2CdOf+qJ895Zw5dcl1BjxJ6yiRxt
         z4Tvmse+WmfWFLxjUk7EUSwmDjZqIKB8S+4eqssMUrd1Wvdo0lj6/jbG0dZJ79wWbr3O
         jwDvERkJW+eOPjQiUqC1Y6jllXeIgpcMXqzCpwRZ0AHwMq+Un1wN1RaR0WcQ53dOQiyl
         KHOYHoGa7cpMg5KRhuAtqOiB5I1MZX2nGV1UYyqv+xr5A8Ajvu+AxuqEN9HfUI6Fbro/
         lu/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930096; x=1797534896;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dKn+F4urycQzJLOBZMh1BSAwdnOWQC7xDtdM1Q5O3OU=;
        b=idysC7OqJYyl2RVDpmFjOo+WWjt+YKRynwPXkx2+HmWa2PkPtRt1PoVyrRa2fjlu8k
         X4J2WFfI9rEDvUERICYDVCzGgvyqF9H8AKSgHEvd04b/qKKPw3q40FNE0Eg6gKQKW9zv
         0Y4OP84ugJtQJssAOkhcvVP4Ug8REvO5ksPf7mCovhUN5fFUY+RuD+X7/NiSWPFFQX0H
         4LR1zlFoXvW14JijP2OfK3BlM3ap8SdkdApIN3Ou+VhtAfSxZV9oxfdy0N2wt0hgK4qF
         9DuY37h/RCEdXdUUIHaNNs/TWm7oaVPEBC2BQeI23aBp/aCzlECwSvjq/G3wJWtL7qb3
         SWaw==
X-Forwarded-Encrypted: i=1; AL+hErGYzkakgh/0NTrUymNSA4uoXuCPUoKIfNOuneyAsCQWckVGsAxpj1a0FLTbXd91LdAHBLD9RMO2tw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrFzEf4nUECKzReGYju1g9znXJfYkas67kno5kecnvGqqLOlQM
	T8JxZGSxtEg4bbwFsWa0vBSfFAwR41wxikW22qp2ZgmDYlxhzvq+UcYbfLCxw88H1rTXaOika4p
	1/XArD+ny6s9WXhDto8NvCz2yYsoHTrP2NTvxzJ8G8iMxw7heV27hfNydwclRxw==
X-Gm-Gg: AZFdTZd5ZmmGdx+id+uU1kShmQPBedMG4DXnMaxCULZYNce8M1FK+THE9mr3Cpz+rqH
	pZW6D3rWi86I4AJLF+yUSHyNv+rrgtsl9niICXh1Fty0LKGqvMa+aGAVtzUYo/Ht0ESeLxHL38K
	vTpjRV55DsvpqkpK6UDWJwb0rloVGQ59OcIgGIu4HLdWHkvhivSId9rdGJ9tJTUGZuEwSssrgBx
	fTnidtOlqLrlBU/V458IWzkk+6a2OuELPmriCQhPNwxW29Tj2BUPHihvtXSz6+ezpEBsWHw1Jo/
	xZaFZD/SO8bftHjX42Qs5Ad8p1Y1O/GoayfM/AQxXlYjMBn6r6tNz1o89neKHfDy+cHNaCSPiF2
	g+83JCFTZv84vLEPaZxDr8IwU1AFrknIL3A7S+B8FdP1d+l6G5CCTZdSZ8hSmkPTnphRzngKe6d
	yvDgZj
X-Received: by 2002:a05:6102:3ec3:b0:7db:320c:8f2e with SMTP id ada2fe7eead31-7db7328b1f1mr76477137.23.1796930095739;
        Thu, 10 Dec 2026 11:14:55 -0800 (PST)
X-Received: by 2002:a05:6102:3ec3:b0:7db:320c:8f2e with SMTP id ada2fe7eead31-7db7328b1f1mr76441137.23.1796930094992;
        Thu, 10 Dec 2026 11:14:54 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm256783f8f.56.2026.12.10.11.14.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 11:14:54 -0800 (PST)
Message-ID: <d8aa8e47-5d03-4984-956e-f9909098587f@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 21:14:51 +0200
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
Subject: Re: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, bod@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
 <b4f66cac-c0f9-45b6-9c04-6d59cffbd17c@oss.qualcomm.com>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <b4f66cac-c0f9-45b6-9c04-6d59cffbd17c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NiBTYWx0ZWRfX+WKhXUNSkbXq
 cCiLH4sVxrh/YMuyBpbguYKjyl0Ujuw22uVFmyWK1BQDmAG8T/lM3jCgusbuQrZOSlm+nVPnse3
 7LV6URF03tccJ9FiUKAMadZOr8nZVUk8OReLOWtbAQ72wisuqAxCtytKP98dHPMCaw6kC1NNSoZ
 HLd7XtXe4HjFH1iXT4psFszAkbz7FtxIozkYv81G/wpfXelkv1TY+k+SNcJL92pomNeeA/gQwfv
 x3Eub4CgpeQH4APYggUpGGtViayfD0h8kO4HB8tp0y1B6lquX/ALFbXRqBQ4OXE9RMn28Nhp4iu
 zJ7riG/z1tXy5Vvo6stxlghr/twiat4SugfuxRBRXPuXA560C2Huqw0PjxZvvPL8nSUndWq19t6
 tj+KsLXobWKGqTG+nPtkNj5+r91X7ot40FvOmaNgNjevZ4HHIKvsYDQjVisT6HTJktj6BgP9Qc1
 VvYKzUHc6xGDOi4O+/A==
X-Proofpoint-ORIG-GUID: HSmhzQ_MNPcRUN3Xjj2oko7N16Jn1bKH
X-Proofpoint-GUID: HSmhzQ_MNPcRUN3Xjj2oko7N16Jn1bKH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NiBTYWx0ZWRfX586oa0KvyBLj
 sh3jx2H8XK93lJeHjM7EOQT0rV7lAydENVeYZ1TwYXqjrT7r/xVeMqFmHWYE7ZsY0m28NoH0hJg
 mn8fBR3LPvKQW0cn0iyh8F3kXDxyazU=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1afa31 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=yNLXCU-PxtcIrRPkhAIA:9 a=IBhXI9ieD_7mSrCe:21
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100076

On 12/10/2026 6:06 PM, Gjorgji Rosikopulos (Consultant) wrote:
> Hi Atanas,
> 
> On 12/10/2026 3:33 PM, Atanas Filipov wrote:
>> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>>> Hi Atanas,
>>>
>>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>>> aggregated votes, and the rail level through an OPP table.
>>>>
>>>> On every runtime resume the driver writes the static QoS settings and
>>>> enables the camera NoC error interrupt.
>>>>
>>>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>>>> ---
>>>>    drivers/media/platform/qcom/Kconfig           |   1 +
>>>>    drivers/media/platform/qcom/Makefile          |   1 +
>>>>    drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>>>    drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>>>    .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 670 ++++++++++++++++++
>>>>    .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 127 ++++
>>>>    include/media/qcom-cam-icc.h                  |  26 +
>>>>    7 files changed, 843 insertions(+)
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-
>>>> core.c
>>>>    create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-
>>>> core.h
>>>>    create mode 100644 include/media/qcom-cam-icc.h
>>>>
>>>
>>> This is an interconnect provider with bindings under bindings/
>>> interconnect/, but
>>> you put it in drivers/media/platform/qcom/, why? Maybe you should move
>>> it to
>>> drivers/interconnect/qcom/
>>>
>>
>> Agreed. v3 will move the driver to drivers/interconnect/qcom/, with one
>> data file per SoC.
>>
>>>> diff --git a/drivers/media/platform/qcom/Kconfig b/drivers/media/
>>>> platform/qcom/Kconfig
>>>> index 4f4d3a68e6e5..95ea812c4996 100644
>>>> --- a/drivers/media/platform/qcom/Kconfig
>>>> +++ b/drivers/media/platform/qcom/Kconfig
>>>> @@ -4,4 +4,5 @@ comment "Qualcomm media platform drivers"
>>>>    source "drivers/media/platform/qcom/camss/Kconfig"
>>>>    source "drivers/media/platform/qcom/iris/Kconfig"
>>>> +source "drivers/media/platform/qcom/cam-icc/Kconfig"
>>>>    source "drivers/media/platform/qcom/venus/Kconfig"
>>>> diff --git a/drivers/media/platform/qcom/Makefile b/drivers/media/
>>>> platform/qcom/Makefile
>>>> index ea2221a202c0..f5b95ba6dd98 100644
>>>> --- a/drivers/media/platform/qcom/Makefile
>>>> +++ b/drivers/media/platform/qcom/Makefile
>>>> @@ -1,4 +1,5 @@
>>>>    # SPDX-License-Identifier: GPL-2.0-only
>>>>    obj-y += camss/
>>>>    obj-y += iris/
>>>> +obj-y += cam-icc/
>>>>    obj-y += venus/
>>>> diff --git a/drivers/media/platform/qcom/cam-icc/Kconfig b/drivers/
>>>> media/platform/qcom/cam-icc/Kconfig
>>>> new file mode 100644
>>>> index 000000000000..8fae973ce1b0
>>>> --- /dev/null
>>>> +++ b/drivers/media/platform/qcom/cam-icc/Kconfig
>>>> @@ -0,0 +1,14 @@
>>>> +# SPDX-License-Identifier: GPL-2.0-only
>>>> +config QCOM_CAM_ICC
>>>> +    tristate "Qualcomm Titan camera NoC core driver"
>>>> +    depends on ARCH_QCOM || COMPILE_TEST
>>>> +    depends on COMMON_CLK && PM
>>>> +    depends on INTERCONNECT
>>>> +    select PM_OPP
>>>> +    default ARCH_QCOM
>>>> +    help
>>>> +      Core driver for the camera NoC of Qualcomm SoCs. It manages the
>>>> +      camera NoC resources shared by the camera drivers (CAMSS).
>>>> +
>>>> +      To compile this driver as a module, choose M here: the module
>>>> +      will be called qcom-cam-icc.
>>>> diff --git a/drivers/media/platform/qcom/cam-icc/Makefile b/drivers/
>>>> media/platform/qcom/cam-icc/Makefile
>>> [..]
>>>> +++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
>>>> @@ -0,0 +1,670 @@
>>>> +// SPDX-License-Identifier: GPL-2.0-only
>>>> +/*
>>>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>>>> + */
>>>> +
>>>> +#include <linux/bitfield.h>
>>>> +#include <linux/bits.h>
>>>> +#include <linux/clk.h>
>>>> +#include <linux/device.h>
>>>> +#include <linux/err.h>
>>>> +#include <linux/interconnect-provider.h>
>>>> +#include <linux/interconnect.h>
>>>> +#include <linux/interrupt.h>
>>>> +#include <linux/io.h>
>>>> +#include <linux/math64.h>
>>>> +#include <linux/minmax.h>
>>>> +#include <linux/module.h>
>>>> +#include <linux/of.h>
>>>> +#include <linux/of_platform.h>
>>>> +#include <linux/platform_device.h>
>>>> +#include <linux/pm_domain.h>
>>>> +#include <linux/pm_opp.h>
>>>> +#include <linux/pm_runtime.h>
>>>> +#include <linux/property.h>
>>>> +#include <linux/slab.h>
>>>> +
>>>> +#include <media/qcom-cam-icc.h>
>>>> +
>>>> +#include "qcom-cam-icc-core.h"
>>>> +
>>>> +#define QCOM_CAM_ICC_MIN_BW_KBPS    3000000
>>>
>>> Why is this 3GB/s floor? Why not use kBps_to_icc() or MBps_to_icc() etc?
>>>
>>
>> The floor will be gone in v3. The AXI rate will come only from the
>> client votes, rounded up to the next OPP.
>>
>>>> +#define QCOM_CAM_ICC_BUS_WIDTH        32
>>>> +#define QCOM_CAM_ICC_MARGIN_PCT        20
>>>
>>> Please explain this 20% margin? Is it an arbitrary number?
>>>
>>
>> It came from the downstream driver. It was not measured. It will be
>> dropped in v3, and the AXI rate will come only from the client votes.
>>
>>>> +#define QCOM_CAM_ICC_CFG_KBPS        76800
>>>> +#define QCOM_CAM_ICC_AHB_RATE        80000000
>>>> +/* Set minimum bandwidth required to keep data path functional */
>>>> +#define QCOM_CAM_ICC_HF_MIN_KBPS    1
>>>
>>> What actually needs the MM NoC up while the camera NoC is resumed -
>>> maybe the
>>> QoS writes? The "SF" path gets no such vote?
>>>
>>
>> The minimum vote will be gone in v3. The camera NoC slave nodes (hf,
>> cfg, and sf where the SoC has it) will be linked to the MMSS NoC and
>> config NoC nodes with icc_link_nodes(). So the client votes will go
>> down the normal ICC path to DDR.
>>
>>>> +
>>>> +#define QCOM_CAM_ICC_ERL_MAINCTL        0x08
>>>> +#define QCOM_CAM_ICC_ERL_MAINCTL_STALL_EN    BIT(0)
>>>> +#define QCOM_CAM_ICC_ERL_MAINCTL_FAULT_EN    BIT(1)
>>>> +#define QCOM_CAM_ICC_ERL_ERRCLR            0x18
>>>> +#define QCOM_CAM_ICC_ERL_ERRLOG0        0x20
>>>> +#define QCOM_CAM_ICC_ERL_ERRLOG0_CODE        GENMASK(10, 8)
>>>> +#define QCOM_CAM_ICC_ERL_ERRLOG1        0x28
>>>> +
>>>> +struct qcom_cam_icc {
>>>> +    struct device *dev;
>>>> +    const struct qcom_cam_icc_data *data;
>>>> +    void __iomem *base;
>>>> +    int irq;
>>>> +    u32 irq_mask;
>>>> +    struct clk_bulk_data *clks;
>>>> +    int num_clks;
>>>> +    struct clk *axi_clk;
>>>> +    struct clk *ahb_clk;
>>>> +    struct icc_provider provider;
>>>> +    struct icc_onecell_data *icc_data;
>>>> +    u64 axi_rate;
>>>> +    unsigned long ahb_rate;
>>>> +    struct dev_pm_domain_list *pd_list;
>>>> +    struct dev_pm_domain_list *rail_pd_list;
>>>> +    struct icc_path *cfg_path;
>>>> +    struct icc_path *hf_path;
>>>> +};
>>>> +
>>>> +static int qcom_cam_icc_icc_aggregate(struct icc_node *node, u32 tag,
>>>> u32 avg_bw,
>>>> +                      u32 peak_bw, u32 *agg_avg, u32 *agg_peak)
>>>> +{
>>>> +    const struct qcom_cam_icc_node *desc = node->data;
>>>> +
>>>> +    if (desc->merge == QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE) {
>>>> +        avg_bw /= 2;
>>>> +        peak_bw /= 2;
>>>> +    }
>>>
>>> Please explain this aggregation policy. With one or two equal clients
>>> behind an
>>> internal node, the un-halved port value wins. Looks like halving only
>>> matters from
>>> three clients up. Is that the intended behavior?
>>>
>>
>> No, it was not. v3 will drop this policy and will use
>> icc_std_aggregate(). Each node will have a width: a port uses its NIU
>> width, an internal node uses the width of its shared link. The AXI
>> rate will be the max over all nodes of max(avg, peak) / width.
>>
>>>> +
>>>> +    *agg_avg += avg_bw;
>>>> +    *agg_peak = max(*agg_peak, peak_bw);
>>>> +
>>>> +    return 0;
>>>> +}
>>>> +
>>>> +static u64 qcom_cam_icc_axi_rate(struct qcom_cam_icc *camnoc)
>>>> +{
>>>> +    const struct qcom_cam_icc_data *data = camnoc->data;
>>>> +    u64 bw = 0;
>>>> +    size_t i;
>>>> +
>>>> +    for (i = 0; i < data->num_nodes; i++) {
>>>> +        const struct qcom_cam_icc_node *desc = &data->nodes[i];
>>>> +        struct icc_node *node = camnoc->icc_data->nodes[desc->id];
>>>> +
>>>> +        if (!desc->rate_node || !node)
>>>> +            continue;
>>>> +
>>>> +        bw = max_t(u64, bw, max(node->avg_bw, node->peak_bw));
>>>> +    }
>>>> +
>>>> +    if (!bw)
>>>> +        return 0;
>>>> +
>>>> +    bw += div_u64(bw * QCOM_CAM_ICC_MARGIN_PCT, 100);
>>>> +    bw = max_t(u64, bw, QCOM_CAM_ICC_MIN_BW_KBPS);
>>>> +
>>>> +    return div_u64(bw * 1000, QCOM_CAM_ICC_BUS_WIDTH);
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_set_axi_rate(struct qcom_cam_icc *camnoc, u64
>>>> rate)
>>>> +{
>>>> +    unsigned long freq = min_t(u64, rate, ULONG_MAX);
>>>> +    struct dev_pm_opp *opp;
>>>> +    int ret;
>>>> +
>>>> +    if (!rate) {
>>>> +        ret = clk_set_min_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        ret = clk_set_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        return dev_pm_opp_set_opp(camnoc->dev, NULL);
>>>> +    }
>>>> +
>>>> +    opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        opp = dev_pm_opp_find_freq_floor(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        return PTR_ERR(opp);
>>>> +
>>>> +    ret = dev_pm_opp_set_opp(camnoc->dev, opp);
>>>> +    dev_pm_opp_put(opp);
>>>> +
>>>> +    return ret;
>>>> +}
>>>
>>> Have you tried to run this with a real client and PROVE_LOCKING enabled?
>>>
>>
>> Thanks, good point. With PROVE_LOCKING on RB3 Gen2 (SC7280) and CAMSS
>> as the client, lockdep reports this chain:
>> icc_bw_lock -> prepare_lock (clock calls in set()),
>> prepare_lock -> fs_reclaim (clock registration),
>> fs_reclaim -> icc_bw_lock (icc_init()).
>>
>> In v3 set() will only store the target rates and queue a work on a
>> kthread worker with SCHED_FIFO. The worker will set the clock rates
>> and the OPP outside of icc_bw_lock.
> 
> I dont think that kthread worker is good idea here since that the
> expectation is that after the set_bw call the bw to be actually
> set and applied.
> 
> Lets see how we can resolve this, it seems is some general issue
> where it prevents using clk set api's in internconnect provider.
> This also mean that icc-clk provider has similar issue.
> 
> ~Gjorgji
>

I generally agree, but at the moment I can't suggest a better solution. 
I would appreciate some guidance on the proper way to implement this change.

Thanks,
Atanas

>>
>>>> +
>>>> +static int qcom_cam_icc_update(struct qcom_cam_icc *camnoc)
>>>> +{
>>>> +    struct icc_node *ahb = camnoc->icc_data->nodes[camnoc->data-
>>>>> ahb_id];
>>>> +    unsigned long ahb_rate;
>>>> +    u64 rate;
>>>> +    int ret;
>>>> +
>>>> +    rate = qcom_cam_icc_axi_rate(camnoc);
>>>> +    ahb_rate = (ahb && (ahb->avg_bw || ahb->peak_bw)) ?
>>>> QCOM_CAM_ICC_AHB_RATE : 0;
>>>> +    if (rate == camnoc->axi_rate && ahb_rate == camnoc->ahb_rate)
>>>> +        return 0;
>>>> +
>>>> +    if (rate != camnoc->axi_rate) {
>>>> +        ret = qcom_cam_icc_set_axi_rate(camnoc, rate);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        camnoc->axi_rate = rate;
>>>> +    }
>>>> +
>>>> +    if (ahb_rate != camnoc->ahb_rate) {
>>>> +        ret = clk_set_min_rate(camnoc->ahb_clk, ahb_rate);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        ret = clk_set_rate(camnoc->ahb_clk, ahb_rate);
>>>> +        if (ret)
>>>> +            return ret;
>>>
>>> This will leave the AXI rate applied and cached if the AHB step fails?
>>>
>>
>> Yes. This will be fixed in v3: when the AHB step fails, the driver
>> will restore the old AHB min rate and the old AXI rate.
>>
>>>> +
>>>> +        camnoc->ahb_rate = ahb_rate;
>>>> +    }
>>>> +
>>>> +    dev_dbg(camnoc->dev, "axi %llu Hz, cpas_ahb %lu Hz\n", rate,
>>>> ahb_rate);
>>>> +
>>>> +    return 0;
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_icc_set(struct icc_node *src, struct icc_node
>>>> *dst)
>>>> +{
>>>> +    struct qcom_cam_icc *camnoc = container_of(src->provider, struct
>>>> qcom_cam_icc, provider);
>>>> +
>>>> +    return qcom_cam_icc_update(camnoc);
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_icc_get_bw(struct icc_node *node, u32 *avg,
>>>> u32 *peak)
>>>> +{
>>>> +    *avg = 0;
>>>> +    *peak = 0;
>>>> +
>>>> +    return 0;
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_icc_link_path(struct qcom_cam_icc *camnoc,
>>>> +                      struct icc_node *node, const char *path)
>>>> +{
>>>> +    struct device_node *np = camnoc->dev->of_node;
>>>> +    struct icc_node_data *link_data;
>>>> +    struct of_phandle_args args;
>>>> +    struct icc_node *link;
>>>> +    int idx, ret;
>>>> +
>>>> +    idx = of_property_match_string(np, "interconnect-names", path);
>>>> +    if (idx < 0)
>>>> +        return idx;
>>>> +
>>>> +    ret = of_parse_phandle_with_args(np, "interconnects",
>>>> "#interconnect-cells", idx * 2,
>>>> +                     &args);
>>>> +    if (ret)
>>>> +        return ret;
>>>> +
>>>> +    link_data = of_icc_get_from_provider(&args);
>>>> +    of_node_put(args.np);
>>>> +    if (IS_ERR(link_data))
>>>> +        return PTR_ERR(link_data);
>>>> +
>>>> +    link = link_data->node;
>>>> +    kfree(link_data);
>>>> +
>>>> +    return icc_link_nodes(node, &link);
>>>> +}
>>>> +
>>>> +static struct icc_node_data *qcom_cam_icc_xlate(const struct
>>>> of_phandle_args *spec, void *data)
>>>> +{
>>>> +    struct icc_node_data *ndata;
>>>> +    struct icc_node *node;
>>>> +
>>>> +    node = of_icc_xlate_onecell(spec, data);
>>>> +    if (IS_ERR(node))
>>>> +        return ERR_CAST(node);
>>>> +
>>>> +    ndata = kzalloc_obj(*ndata);
>>>> +    if (!ndata)
>>>> +        return ERR_PTR(-ENOMEM);
>>>> +
>>>> +    ndata->node = node;
>>>> +    ndata->tag = spec->args[1];
>>>> +
>>>> +    return ndata;
>>>> +}
>>>
>>> Looks like a copy of the existing qcom_icc_xlate_extended()
>>>
>>>> +
>>>> +static int qcom_cam_icc_icc_init(struct qcom_cam_icc *camnoc)
>>>> +{
>>>> +    const struct qcom_cam_icc_data *data = camnoc->data;
>>>> +    struct icc_provider *provider = &camnoc->provider;
>>>> +    struct icc_onecell_data *icc_data;
>>>> +    size_t i;
>>>> +    int ret;
>>>> +
>>>> +    icc_data = devm_kzalloc(camnoc->dev, struct_size(icc_data, nodes,
>>>> data->num_ids),
>>>> +                GFP_KERNEL);
>>>> +    if (!icc_data)
>>>> +        return -ENOMEM;
>>>> +
>>>> +    icc_data->num_nodes = data->num_ids;
>>>> +    camnoc->icc_data = icc_data;
>>>> +
>>>> +    provider->dev = camnoc->dev;
>>>> +    provider->set = qcom_cam_icc_icc_set;
>>>> +    provider->aggregate = qcom_cam_icc_icc_aggregate;
>>>> +    provider->get_bw = qcom_cam_icc_icc_get_bw;
>>>> +    provider->xlate_extended = qcom_cam_icc_xlate;
>>>
>>> Why not use qcom_icc_xlate_extended() ?
>>>
>>
>> Agreed. v3 will use qcom_icc_xlate_extended().
>>
>>>> +    provider->data = icc_data;
>>>> +    icc_provider_init(provider);
>>>> +
>>>> +    for (i = 0; i < data->num_nodes; i++) {
>>>> +        const struct qcom_cam_icc_node *desc = &data->nodes[i];
>>>> +        struct icc_node *node;
>>>> +
>>>> +        node = icc_node_create_dyn();
>>>> +        if (IS_ERR(node)) {
>>>> +            ret = PTR_ERR(node);
>>>> +            goto err_remove_nodes;
>>>> +        }
>>>> +
>>>> +        ret = icc_node_set_name(node, provider, desc->name);
>>>> +        if (ret) {
>>>> +            icc_node_destroy(node->id);
>>>> +            goto err_remove_nodes;
>>>> +        }
>>>> +
>>>> +        node->data = (void *)desc;
>>>> +        icc_data->nodes[desc->id] = node;
>>>> +        icc_node_add(node, provider);
>>>> +    }
>>>> +
>>>> +    for (i = 0; i < data->num_nodes; i++) {
>>>> +        const struct qcom_cam_icc_node *desc = &data->nodes[i];
>>>> +
>>>> +        if (desc->link_path)
>>>> +            ret = qcom_cam_icc_icc_link_path(camnoc, icc_data-
>>>>> nodes[desc->id],
>>>> +                             desc->link_path);
>>>> +        else
>>>> +            ret = icc_link_nodes(icc_data->nodes[desc->id],
>>>> +                         &icc_data->nodes[desc->link]);
>>>> +        if (ret)
>>>> +            goto err_remove_nodes;
>>>> +    }
>>>> +
>>>> +    ret = icc_provider_register(provider);
>>>> +    if (ret)
>>>> +        goto err_remove_nodes;
>>>> +
>>>> +    return 0;
>>>> +
>>>> +err_remove_nodes:
>>>> +    icc_nodes_remove(provider);
>>>> +
>>>> +    return ret;
>>>> +}
>>>> +
>>>> +static void qcom_cam_icc_qos_init(struct qcom_cam_icc *camnoc)
>>>> +{
>>>> +    const struct qcom_cam_icc_data *data = camnoc->data;
>>>> +    size_t i;
>>>> +
>>>> +    for (i = 0; i < data->num_qos; i++)
>>>> +        writel(data->qos[i].value, camnoc->base + data->qos[i].offset);
>>>> +}
>>>> +
>>>> +static void qcom_cam_icc_irq_init(struct qcom_cam_icc *camnoc)
>>>> +{
>>>> +    const struct qcom_cam_icc_data *data = camnoc->data;
>>>> +    size_t i;
>>>> +
>>>> +    writel(data->sbm->clear_val, camnoc->base + data->sbm->clear_reg);
>>>> +
>>>
>>> We dereference data->sbm unconditionally while err_logger is optional.
>>> Maybe make it
>>> consistent?
>>>
>>
>> Agreed. In v3 the error logger will be mandatory, like the SBM.
>>
>>>> +    for (i = 0; i < data->num_irq_errs; i++) {
>>>> +        const struct qcom_cam_icc_irq_err *err = &data->irq_errs[i];
>>>> +
>>>> +        writel(1, camnoc->base + err->base + err->clear_off);
>>>> +        writel(err->enable_val, camnoc->base + err->base + err-
>>>>> enable_off);
>>>> +    }
>>>> +
>>>> +    if (data->err_logger) {
>>>> +        writel(1, camnoc->base + data->err_logger->base +
>>>> QCOM_CAM_ICC_ERL_ERRCLR);
>>>> +        writel(QCOM_CAM_ICC_ERL_MAINCTL_STALL_EN |
>>>> QCOM_CAM_ICC_ERL_MAINCTL_FAULT_EN,
>>>> +               camnoc->base + data->err_logger->base +
>>>> QCOM_CAM_ICC_ERL_MAINCTL);
>>>> +    }
>>>> +
>>>> +    writel(camnoc->irq_mask, camnoc->base + data->sbm->enable_reg);
>>>> +}
>>>> +
>>>> +static void qcom_cam_icc_erl_handle(struct qcom_cam_icc *camnoc)
>>>> +{
>>>> +    void __iomem *erl = camnoc->base + camnoc->data->err_logger->base;
>>>> +    u32 log0 = readl(erl + QCOM_CAM_ICC_ERL_ERRLOG0);
>>>> +
>>>> +    dev_err_ratelimited(camnoc->dev, "slave error, code %lu, errlog0
>>>> %#x, errlog1 %#x\n",
>>>> +                FIELD_GET(QCOM_CAM_ICC_ERL_ERRLOG0_CODE, log0), log0,
>>>> +                readl(erl + QCOM_CAM_ICC_ERL_ERRLOG1));
>>>> +    writel(1, erl + QCOM_CAM_ICC_ERL_ERRCLR);
>>>> +}
>>>> +
>>>> +static irqreturn_t qcom_cam_icc_irq(int irq, void *dev_id)
>>>> +{
>>>> +    struct qcom_cam_icc *camnoc = dev_id;
>>>> +    const struct qcom_cam_icc_data *data = camnoc->data;
>>>> +    u32 status, pending;
>>>> +    size_t i;
>>>> +
>>>> +    if (pm_runtime_get_if_active(camnoc->dev) <= 0)
>>>> +        return IRQ_NONE;
>>>> +
>>>> +    status = readl(camnoc->base + data->sbm->status_reg);
>>>> +    pending = status & camnoc->irq_mask;
>>>> +    if (!pending) {
>>>> +        pm_runtime_put(camnoc->dev);
>>>> +        return IRQ_NONE;
>>>> +    }
>>>> +
>>>> +    if (data->err_logger && (pending & data->err_logger->sbm_mask))
>>>> +        qcom_cam_icc_erl_handle(camnoc);
>>>> +
>>>> +    for (i = 0; i < data->num_irq_errs; i++) {
>>>> +        const struct qcom_cam_icc_irq_err *err = &data->irq_errs[i];
>>>> +
>>>> +        if (!(pending & err->sbm_mask))
>>>> +            continue;
>>>> +
>>>> +        dev_err_ratelimited(camnoc->dev, "%s error, status %#x\n",
>>>> err->name,
>>>> +                    readl(camnoc->base + err->base + err->status_off));
>>>> +        writel(1, camnoc->base + err->base + err->clear_off);
>>>> +    }
>>>> +
>>>> +    writel(data->sbm->clear_val, camnoc->base + data->sbm->clear_reg);
>>>> +
>>>> +    pm_runtime_put(camnoc->dev);
>>>> +
>>>> +    return IRQ_HANDLED;
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_irq_request(struct platform_device *pdev,
>>>> struct qcom_cam_icc *camnoc)
>>>> +{
>>>> +    const struct qcom_cam_icc_data *data = camnoc->data;
>>>> +    size_t i;
>>>> +    int irq;
>>>> +
>>>> +    for (i = 0; i < data->num_irq_errs; i++)
>>>> +        camnoc->irq_mask |= data->irq_errs[i].sbm_mask;
>>>> +
>>>> +    if (data->err_logger)
>>>> +        camnoc->irq_mask |= data->err_logger->sbm_mask;
>>>> +
>>>> +    irq = platform_get_irq(pdev, 0);
>>>> +    if (irq < 0)
>>>> +        return irq;
>>>> +
>>>> +    camnoc->irq = irq;
>>>> +
>>>> +    return devm_request_threaded_irq(camnoc->dev, irq, NULL,
>>>> qcom_cam_icc_irq, IRQF_ONESHOT,
>>>> +                     dev_name(camnoc->dev), camnoc);
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_runtime_suspend(struct device *dev)
>>>> +{
>>>> +    struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
>>>> +
>>>> +    clk_bulk_disable_unprepare(camnoc->num_clks, camnoc->clks);
>>>> +    icc_set_bw(camnoc->hf_path, 0, 0);
>>>> +    icc_set_bw(camnoc->cfg_path, 0, 0);
>>>> +
>>>> +    return 0;
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_runtime_resume(struct device *dev)
>>>> +{
>>>> +    struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
>>>> +    int ret;
>>>> +
>>>> +    ret = icc_set_bw(camnoc->cfg_path, 0, QCOM_CAM_ICC_CFG_KBPS);
>>>> +    if (ret)
>>>> +        return ret;
>>>> +
>>>> +    ret = icc_set_bw(camnoc->hf_path, 0, QCOM_CAM_ICC_HF_MIN_KBPS);
>>>> +    if (ret)
>>>> +        goto err_cfg;
>>>> +
>>>> +    ret = clk_bulk_prepare_enable(camnoc->num_clks, camnoc->clks);
>>>> +    if (ret)
>>>> +        goto err_cfg;
>>>> +
>>>> +    qcom_cam_icc_qos_init(camnoc);
>>>> +    qcom_cam_icc_irq_init(camnoc);
>>>> +
>>>> +    return 0;
>>>> +
>>>> +err_cfg:
>>>> +    icc_set_bw(camnoc->hf_path, 0, 0);
>>>> +    icc_set_bw(camnoc->cfg_path, 0, 0);
>>>> +
>>>> +    return ret;
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_suspend(struct device *dev)
>>>> +{
>>>> +    struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
>>>> +    int ret;
>>>> +
>>>> +    disable_irq(camnoc->irq);
>>>> +
>>>> +    ret = pm_runtime_force_suspend(dev);
>>>> +    if (ret)
>>>> +        enable_irq(camnoc->irq);
>>>> +
>>>> +    return ret;
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_resume(struct device *dev)
>>>> +{
>>>> +    struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
>>>> +    int ret;
>>>> +
>>>> +    ret = pm_runtime_force_resume(dev);
>>>> +    if (ret)
>>>> +        return ret;
>>>> +
>>>> +    enable_irq(camnoc->irq);
>>>> +
>>>> +    return 0;
>>>> +}
>>>> +
>>>> +static const struct dev_pm_ops qcom_cam_icc_pm_ops = {
>>>> +    SYSTEM_SLEEP_PM_OPS(qcom_cam_icc_suspend, qcom_cam_icc_resume)
>>>> +    RUNTIME_PM_OPS(qcom_cam_icc_runtime_suspend,
>>>> qcom_cam_icc_runtime_resume, NULL)
>>>> +};
>>>> +
>>>> +static const char * const qcom_cam_icc_pd_names[] = { "top" };
>>>> +
>>>> +static const struct dev_pm_domain_attach_data qcom_cam_icc_pd_data = {
>>>> +    .pd_names = qcom_cam_icc_pd_names,
>>>> +    .num_pd_names = ARRAY_SIZE(qcom_cam_icc_pd_names),
>>>> +};
>>>> +
>>>> +static int qcom_cam_icc_pd_init(struct qcom_cam_icc *camnoc)
>>>> +{
>>>> +    int ret;
>>>> +
>>>> +    ret = devm_pm_domain_attach_list(camnoc->dev,
>>>> &qcom_cam_icc_pd_data, &camnoc->pd_list);
>>>> +    if (ret < 0)
>>>> +        return ret;
>>>> +
>>>> +    ret = devm_pm_domain_attach_list(camnoc->dev, camnoc->data-
>>>>> rail_pd_data,
>>>> +                     &camnoc->rail_pd_list);
>>>> +    if (ret < 0)
>>>> +        return ret;
>>>> +
>>>> +    return 0;
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_config_clks(struct device *dev, struct
>>>> opp_table *opp_table,
>>>> +                    struct dev_pm_opp *opp, void *data, bool
>>>> scaling_down)
>>>> +{
>>>> +    struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
>>>> +    unsigned long freq = dev_pm_opp_get_freq(opp);
>>>> +    int ret;
>>>> +
>>>> +    ret = clk_set_min_rate(camnoc->axi_clk, freq);
>>>> +    if (ret)
>>>> +        return ret;
>>>> +
>>>> +    return clk_set_rate(camnoc->axi_clk, freq);
>>>> +}
>>>> +
>>>> +static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
>>>> +{
>>>> +    struct dev_pm_opp_config config = {
>>>> +        .clk_names = (const char *[]){ camnoc->data->rate_clk, NULL },
>>>> +        .config_clks = qcom_cam_icc_config_clks,
>>>> +    };
>>>> +    int ret;
>>>> +
>>>> +    ret = devm_pm_opp_set_config(camnoc->dev, &config);
>>>> +    if (ret)
>>>> +        return ret;
>>>> +
>>>> +    return devm_pm_opp_of_add_table(camnoc->dev);
>>>> +}
>>>> +
>>>> +static const struct of_device_id qcom_cam_icc_of_match[] = {
>>>> +    { }
>>>> +};
>>>> +MODULE_DEVICE_TABLE(of, qcom_cam_icc_of_match);
>>>> +
>>>> +/**
>>>> + * qcom_cam_icc_link() - link a camera NoC client to the camera NoC
>>>> + * @client: client device with a camera NoC path in its "interconnects"
>>>> + *
>>>> + * Add a runtime PM device link from @client to the camera NoC, so
>>>> that a
>>>> + * runtime resume of @client resumes the camera NoC first. @client
>>>> must get
>>>> + * its camera NoC interconnect path before this call.
>>>> + *
>>>> + * Return: 0 on success, -ENODEV if @client has no camera NoC path,
>>>> + * -EPROBE_DEFER if the camera NoC device is not created yet, or another
>>>> + * negative error code.
>>>> + */
>>>> +int qcom_cam_icc_link(struct device *client)
>>>> +{
>>>> +    struct platform_device *pdev;
>>>> +    struct of_phandle_args args;
>>>> +    struct device_link *link;
>>>> +    int i;
>>>> +
>>>> +    for (i = 0; ; i++) {
>>>> +        if (of_parse_phandle_with_args(client->of_node, "interconnects",
>>>> +                           "#interconnect-cells", i, &args))
>>>> +            return -ENODEV;
>>>> +
>>>> +        if (of_match_node(qcom_cam_icc_of_match, args.np))
>>>> +            break;
>>>> +
>>>> +        of_node_put(args.np);
>>>> +    }
>>>> +
>>>> +    pdev = of_find_device_by_node(args.np);
>>>> +    of_node_put(args.np);
>>>> +    if (!pdev)
>>>> +        return -EPROBE_DEFER;
>>>> +
>>>> +    link = device_link_add(client, &pdev->dev,
>>>> +                   DL_FLAG_PM_RUNTIME | DL_FLAG_AUTOREMOVE_CONSUMER);
>>>> +    put_device(&pdev->dev);
>>>> +
>>>> +    return link ? 0 : -EINVAL;
>>>> +}
>>>> +EXPORT_SYMBOL_GPL(qcom_cam_icc_link);
>>>
>>> This is exported, but i see no user?
>>>
>>
>> The function will be gone in v3. The driver will export nothing.
>>
>>>> +
>>>> +static int qcom_cam_icc_probe(struct platform_device *pdev)
>>>> +{
>>>> +    struct device *dev = &pdev->dev;
>>>> +    struct qcom_cam_icc *camnoc;
>>>> +    int ret;
>>>> +
>>>> +    camnoc = devm_kzalloc(dev, sizeof(*camnoc), GFP_KERNEL);
>>>> +    if (!camnoc)
>>>> +        return -ENOMEM;
>>>> +
>>>> +    camnoc->dev = dev;
>>>> +    camnoc->data = device_get_match_data(dev);
>>>
>>> Should we check for NULL here?
>>>
>>
>> Yes. v3 will return -EINVAL when the match data is NULL.
>>
>>>> +
>>>> +    camnoc->base = devm_platform_ioremap_resource(pdev, 0);
>>>> +    if (IS_ERR(camnoc->base))
>>>> +        return PTR_ERR(camnoc->base);
>>>> +
>>>> +    camnoc->num_clks = devm_clk_bulk_get_all(dev, &camnoc->clks);
>>>> +    if (camnoc->num_clks < 0)
>>>> +        return dev_err_probe(dev, camnoc->num_clks, "failed to get
>>>> clocks\n");
>>>> +
>>>> +    camnoc->axi_clk = devm_clk_get(dev, camnoc->data->rate_clk);
>>>> +    if (IS_ERR(camnoc->axi_clk))
>>>> +        return dev_err_probe(dev, PTR_ERR(camnoc->axi_clk), "no %s
>>>> clock\n",
>>>> +                     camnoc->data->rate_clk);
>>>> +
>>>> +    camnoc->ahb_clk = devm_clk_get(dev, "cpas_ahb");
>>>> +    if (IS_ERR(camnoc->ahb_clk))
>>>> +        return dev_err_probe(dev, PTR_ERR(camnoc->ahb_clk), "no
>>>> cpas_ahb clock\n");
>>>> +
>>>> +    camnoc->cfg_path = devm_of_icc_get(dev, "cfg");
>>>> +    if (IS_ERR(camnoc->cfg_path))
>>>> +        return dev_err_probe(dev, PTR_ERR(camnoc->cfg_path),
>>>> +                     "failed to get the cfg path\n");
>>>> +
>>>> +    camnoc->hf_path = devm_of_icc_get(dev, "hf");
>>>> +    if (IS_ERR(camnoc->hf_path))
>>>> +        return dev_err_probe(dev, PTR_ERR(camnoc->hf_path),
>>>> +                     "failed to get the hf path\n");
>>>> +
>>>> +    platform_set_drvdata(pdev, camnoc);
>>>> +
>>>> +    ret = qcom_cam_icc_pd_init(camnoc);
>>>> +    if (ret)
>>>> +        return dev_err_probe(dev, ret, "failed to attach the power
>>>> domains\n");
>>>> +
>>>> +    ret = qcom_cam_icc_opp_init(camnoc);
>>>> +    if (ret)
>>>> +        return dev_err_probe(dev, ret, "failed to add the OPP table\n");
>>>> +
>>>> +    ret = qcom_cam_icc_irq_request(pdev, camnoc);
>>>> +    if (ret)
>>>> +        return dev_err_probe(dev, ret, "failed to request the
>>>> interrupt\n");
>>>> +
>>>> +    ret = devm_pm_runtime_enable(dev);
>>>> +    if (ret)
>>>> +        return ret;
>>>> +
>>>> +    ret = qcom_cam_icc_icc_init(camnoc);
>>>> +    if (ret)
>>>> +        return dev_err_probe(dev, ret, "failed to register the
>>>> interconnect provider\n");
>>>> +
>>>> +    return 0;
>>>> +}
>>>> +
>>>> +static void qcom_cam_icc_remove(struct platform_device *pdev)
>>>> +{
>>>> +    struct qcom_cam_icc *camnoc = platform_get_drvdata(pdev);
>>>> +
>>>> +    icc_provider_deregister(&camnoc->provider);
>>>> +    icc_nodes_remove(&camnoc->provider);
>>>> +}
>>>> +
>>>> +static struct platform_driver qcom_cam_icc_driver = {
>>>> +    .probe = qcom_cam_icc_probe,
>>>> +    .remove = qcom_cam_icc_remove,
>>>> +    .driver = {
>>>> +        .name = "qcom-cam-icc",
>>>> +        .of_match_table = qcom_cam_icc_of_match,
>>>> +        .pm = pm_ptr(&qcom_cam_icc_pm_ops),
>>>> +        .sync_state = icc_sync_state,
>>>> +    },
>>>> +};
>>>> +module_platform_driver(qcom_cam_icc_driver);
>>>> +
>>>> +MODULE_DESCRIPTION("Qualcomm Titan camera NoC core driver");
>>>> +MODULE_LICENSE("GPL");
>>>> diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
>>>> b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
>>>> new file mode 100644
>>>> index 000000000000..eee7eb9c4c2d
>>>> --- /dev/null
>>>> +++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
>>>> @@ -0,0 +1,127 @@
>>>> +/* SPDX-License-Identifier: GPL-2.0-only */
>>>> +/*
>>>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>>>> + */
>>>> +
>>>> +#ifndef __QCOM_CAM_ICC_CORE_H__
>>>> +#define __QCOM_CAM_ICC_CORE_H__
>>>> +
>>>> +#include <linux/types.h>
>>>> +
>>>> +struct dev_pm_domain_attach_data;
>>>> +
>>>> +#define QCOM_CAM_ICC_PRIORITYLUT_LOW    0x30
>>>> +#define QCOM_CAM_ICC_PRIORITYLUT_HIGH    0x34
>>>> +#define QCOM_CAM_ICC_URGENCY_LOW    0x38
>>>> +#define QCOM_CAM_ICC_DANGERLUT_LOW    0x40
>>>> +#define QCOM_CAM_ICC_SAFELUT_LOW    0x48
>>>> +#define QCOM_CAM_ICC_MAINCTL_LOW    0x08
>>>> +#define QCOM_CAM_ICC_SHAPING_LOW    0x20
>>>> +#define QCOM_CAM_ICC_SHAPING_HIGH    0x24
>>>> +#define QCOM_CAM_ICC_DECERRSTATUS_LOW    0x110
>>>> +#define QCOM_CAM_ICC_DECERRCLR_LOW    0x118
>>>> +#define QCOM_CAM_ICC_DECERREN_LOW    0x120
>>>> +#define QCOM_CAM_ICC_ENCCTL_LOW        0x188
>>>> +#define QCOM_CAM_ICC_ENCERRSTATUS_LOW    0x190
>>>> +#define QCOM_CAM_ICC_ENCERRCLR_LOW    0x198
>>>> +#define QCOM_CAM_ICC_ENCERREN_LOW    0x1a0
>>>
>>> I don't see where all these are used? Please remove what is unused.
>>>
>>
>> They are used through CAMNOC_IRQ_ERR(), which builds the names.
>> This hides the users. In v3 there will be one macro for encode
>> errors and one for decode errors, with the full register names,
>> so each use will be clear.
>>
>>>> +
>>>> +enum qcom_cam_icc_merge {
>>>> +    QCOM_CAM_ICC_MERGE_SUM,
>>>> +    QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE,
>>>> +};
>>>> +
>>>> +struct qcom_cam_icc_node {
>>>> +    const char *name;
>>>> +    u16 id;
>>>> +    u16 link;
>>>> +    enum qcom_cam_icc_merge merge;
>>>> +    bool rate_node;
>>>> +    const char *link_path;
>>>> +};
>>>> +
>>>> +struct qcom_cam_icc_qos {
>>>> +    u32 offset;
>>>> +    u32 value;
>>>> +};
>>>> +
>>>> +struct qcom_cam_icc_sbm {
>>>> +    u32 enable_reg;
>>>> +    u32 status_reg;
>>>> +    u32 clear_reg;
>>>> +    u32 clear_val;
>>>> +};
>>>> +
>>>> +struct qcom_cam_icc_irq_err {
>>>> +    const char *name;
>>>> +    u32 sbm_mask;
>>>> +    u32 base;
>>>> +    u32 enable_off;
>>>> +    u32 enable_val;
>>>> +    u32 status_off;
>>>> +    u32 clear_off;
>>>> +};
>>>> +
>>>> +struct qcom_cam_icc_erl {
>>>> +    u32 base;
>>>> +    u32 sbm_mask;
>>>> +};
>>>> +
>>>> +struct qcom_cam_icc_data {
>>>> +    const char *rate_clk;
>>>> +    const struct qcom_cam_icc_node *nodes;
>>>> +    size_t num_nodes;
>>>> +    size_t num_ids;
>>>> +    u16 ahb_id;
>>>> +    const struct dev_pm_domain_attach_data *rail_pd_data;
>>>> +    const struct qcom_cam_icc_qos *qos;
>>>> +    size_t num_qos;
>>>> +    const struct qcom_cam_icc_sbm *sbm;
>>>> +    const struct qcom_cam_icc_irq_err *irq_errs;
>>>> +    size_t num_irq_errs;
>>>> +    const struct qcom_cam_icc_erl *err_logger;
>>>> +};
>>>> +
>>>> +#define CAMNOC_PORT(_id, _name, _link)            \
>>>> +    {                        \
>>>> +        .name = _name,                \
>>>> +        .id = _id,                \
>>>> +        .link = _link,                \
>>>> +        .merge = QCOM_CAM_ICC_MERGE_SUM,    \
>>>> +        .rate_node = true,            \
>>>> +    }
>>>> +
>>>> +#define CAMNOC_INTERNAL(_id, _name, _link, _merge)    \
>>>> +    {                        \
>>>> +        .name = _name,                \
>>>> +        .id = _id,                \
>>>> +        .link = _link,                \
>>>> +        .merge = _merge,            \
>>>> +        .rate_node = true,            \
>>>> +    }
>>>> +
>>>> +#define CAMNOC_LINK_SLAVE(_id, _name, _link_path)    \
>>>> +    {                        \
>>>> +        .name = _name,                \
>>>> +        .id = _id,                \
>>>> +        .link_path = _link_path,        \
>>>> +    }
>>>> +
>>>> +#define CAMNOC_QOS(_base, _reg, _value)                \
>>>> +    {                            \
>>>> +        .offset = (_base) + QCOM_CAM_ICC_##_reg,    \
>>>> +        .value = _value,                \
>>>> +    }
>>>> +
>>>> +#define CAMNOC_IRQ_ERR(_name, _mask, _base, _type, _enable_val)        \
>>>> +    {                                \
>>>> +        .name = _name,                        \
>>>> +        .sbm_mask = _mask,                    \
>>>> +        .base = _base,                        \
>>>> +        .enable_off = QCOM_CAM_ICC_##_type##ERREN_LOW,        \
>>>> +        .enable_val = _enable_val,                \
>>>> +        .status_off = QCOM_CAM_ICC_##_type##ERRSTATUS_LOW,    \
>>>> +        .clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,        \
>>>> +    }
>>>> +
>>>> +#endif
>>>> diff --git a/include/media/qcom-cam-icc.h b/include/media/qcom-cam-icc.h
>>>> new file mode 100644
>>>> index 000000000000..68c230687377
>>>> --- /dev/null
>>>> +++ b/include/media/qcom-cam-icc.h
>>>> @@ -0,0 +1,26 @@
>>>> +/* SPDX-License-Identifier: GPL-2.0-only */
>>>> +/*
>>>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>>>> + */
>>>> +
>>>> +#ifndef __MEDIA_QCOM_CAM_ICC_H__
>>>> +#define __MEDIA_QCOM_CAM_ICC_H__
>>>> +
>>>> +#include <linux/errno.h>
>>>> +
>>>> +struct device;
>>>> +
>>>> +#if IS_ENABLED(CONFIG_QCOM_CAM_ICC)
>>>
>>> I would expect that with a tristate and an IS_ENABLED() stub, a built-in
>>> client
>>> against a modular provider will fail to link. Is this a possible scenario?
>>>
>>
>> Yes, it was. In v3 the public header and the stub will be gone, so the
>> clients will not link against the provider.
>>
>> Thanks,
>> Atanas
>>
>>>> +
>>>> +int qcom_cam_icc_link(struct device *client);
>>>> +
>>>> +#else
>>>> +
>>>> +static inline int qcom_cam_icc_link(struct device *client)
>>>> +{
>>>> +    return -ENODEV;
>>>> +}
>>>> +
>>>> +#endif
>>>> +
>>>> +#endif
>>>
>>> Thanks,
>>> Georgi
>>
> 

