Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421689;
	b=2ySt5u4RkmD1usYn9yPbf00jhHWZ20LtNTYCQSE+2Vwd7Sk2n85PU/BYnDf72ucrBYsL
	 9MiniydfHAI98ukTXXAJTATQ/CI/U3MKdFE3I95gfnYwjDGAF6hbs8Yy+HzjYR7+f3+7x
	 aGeaqO3h/pNbHB79JJPViGb6Z3uTXMeuSac+3FDmQoxujrTzOlDA6K8htJzUfbaFQRmS6
	 mK7ojml8gNsc6PV0kXei1ztlqmj0bvH3KY/vesYxwwDiWtySbsXSO/JyZKjFcfhwlfAqZ
	 nL3I4Y5qM0SwQs2Lwb2cP0Z+ReBwE7KBA+gB47lryzZh7FFWIkYaWEBfffZJcwVoklg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
	b=vS0x9ex7CcJAxSHCrsTfByKN8swRHg9+988svDvsnDuVuLJWehZRIrVZ9PvV5FIey0pI
	 lr6m0Hc02K1IiBKg28inH0WJ64hkiLowuqVpjpXaMr3h61L38/qqXecZTlC2ZW0LHGlpR
	 BLNGGb33NV+R/rUojPHuihGCG92xDTXZMy/F5M3zRaqlAsUKCakwUlXRL/xB0PDeocn/0
	 +Qb9R5Y8Ch3/Fo1QGWo5wSoXKCu86s4kh6cyg0OwwtpK933hX62Hp0bhJ1u+wnGUlWJIq
	 zY67RMeVOgGWS4LwNBs/Z6PV7P2NqlVzoJTaTmCEDG1Af9MNp5gLw8vzcGovUqGFITQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZclCSZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYtZnVj8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1B0606A31D
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZclCSZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYtZnVj8
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5Z73380492
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 11:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=; b=ZZclCSZnN7fa98Pf
	ZjhqVJv5v9oUM6W4PTB6UNjQAUCAvg9iaRzqhSlzlMowfuN4M38RePuMyo0CVQ+Y
	+4TmTwPIiHj7qxfGuRJMkVCRUFbwCT9npf+oCvvqb3RJilb6HY1YeBwuPMtxDye0
	aa0Y/e+dJ9zS0B3WgMeTeMw1YKnsMdOoE0Tcn76Nq3iAfBDzbwbD1G4iYeU66DuL
	vK7e1nTDBIGMLfRX7Z+BnaBpf5BfXkO4ssWKAXKNTL4zlDm2+foJdx6qtThuMXIO
	WEpzGNfE15JYQ5JWhTi5e0nej8ctoja/5qkQyp1hCXG62tu/0MEKYxptFRjay7XN
	kd+M1g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a8wwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 11:48:07 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56033a7dc23so2297721cf.3
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421687; x=1798026487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
        b=iYtZnVj8003mykADjWg3xxsf3oqTnC2f1lHRnXMTbSkuFqCO/hJbit0MdILhZqXxQZ
         AZPvN42NL2NHgb3hFIpFt3uX9db3cQFORZRxIGgl5aif4sizSViBVbE7gokDv4fOt+FC
         ltrQjZJYac5qlLizaLwU+t5zr3KRu+3miEKH4CqbfLNTwoE+CKl5eqPQgQpXBYZ5SLsP
         OfNZ+8XC2zLVclYF/00gnTRIH+WuEbDqulN3ku5wu4O/88BGQSo75i6pW7CZG/RrmXWv
         m1Pfxt0Krm8NkcY7YzkXqgB6W+8YzfyXEaLmUe3n0r4QCj0Xv5kf1/jsKL7THKeF7smq
         I7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421687; x=1798026487;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
        b=cEj1Jt/y1GaoLUbUy0RVEdN0L4MWvLFxDdGwf5CfznPYwumbX++K1mcOYZM7U6dMtF
         ri3FKxDlu6/diUp3ZWYhEQ55KE0hTB0WFcFRqQxv7h1StspOIdrp4v2AFOIGu6HYUr8M
         ZfxCK/0FI34Vgvm9KLtS8cNPOuE99nycCtbN/JT69fBT2SK8qPtdCdbOD7RwDs+ayF1W
         4ZzAGn7Yit5AP1PnVIL1naayAfB27VqObKq+neWE/cvwPR+iBtxpb+aevtjgpx/35Mw0
         2LC/8Q79iQe2hZks0ESprTv2yIZVT2tPyxq4UVdINnDaGje1mQ5NR2htRmD6lfDdYFZn
         1cFw==
X-Forwarded-Encrypted: i=1; AL+hErEIhHqVPIF+TkqRIjYHDES6j5Vj788HDrBHkIkD0iSbFeLHT+KCX71xewcjkYNqniJNVE2oQvmqaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3CLx6S3W29yKutdQIA7a2RoX2K24j7PHoiAVEV5pCBw19kjfW
	ea49p5zXuII2LSq9NaZK5x2oXuGdD2/moJK5MiB2iB0vKB/2yFAFxFHdo7Jqc9Vhb8BXKRuh2Jg
	JwA/hNphFDCgXO8Ca0YNprNGPPuP88+ZytVgSoKNS5RKZLt//p3/AikaXI+QF+A==
X-Gm-Gg: AZFdTZc2TBJv5bc7yR0H8WFn0MQawtRvXEQ3/Svs6+VUD0v0qpfuS6tJrLr49NY/EP6
	6BusX99q6rSJetOT2oMCLpmfpYNFDzL/ZLmQsL28i64+NNAVlXcG6odz7Z+zNujMb/BlIHGuxJ0
	S9Le+B675uXYtDiUX8H2bU0uD+z3AUGlVD0qz2rwg7zGUb9ukovW2oIPvL5zYKK1gOopw0LEHig
	NhKiG+4pK4zTlrvwn4noYxaMOZDMvvgFxbUk6W2ZYkKlkVgDut1QJ59iZaLKvyr3x+ooEuawbHk
	uKBJ8Q4ofqs3YOsKCn9bNKvYwqGXB3/Mn5H2zWp6U32en9grtKQm9g6wyi5P/Rrn/aAFMoqF8o4
	Sr8Cn/NLTy2shfKC1nCnLg7+4yL0YSYT4TvH6DGLKX1dFl63FHUbD9U+g8QTPHhD3Z73a012v5e
	hRL8ikSw==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr55039671cf.5.1797421686829;
        Wed, 16 Dec 2026 03:48:06 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr55039341cf.5.1797421686346;
        Wed, 16 Dec 2026 03:48:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm73179466b.12.2026.12.16.03.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:48:05 -0800 (PST)
Message-ID: <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:48:03 +0100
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
Subject: Re: [PATCH v2 07/10] media: qcom: cam-icc: add the SA8775P data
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
 <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b227a77 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=QK44UmQ26xBUvoXE8iQA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Cb9xJjm_NRT3k6Ivfctcv_1V8k0G8d9d
X-Proofpoint-GUID: Cb9xJjm_NRT3k6Ivfctcv_1V8k0G8d9d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX4tJ30qRv87WQ
 N/v3II8YB9kSwkETwuE89UFVwtt3X5j6dM/SXgPmTO9UX15VwespMgqv5UyLbq1l/jQEc//lvNp
 0kQTWa17ANw8LmPQYAxoUBHw2tvr7rI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXyAJ0E93WU7OQ
 3qE6pNdt/hU1P+qBWmaWa45E+AwVJ6KgXFT8JB+jdXZp+pFbRiHdjC5QAhxaVk240+gnmkx3OMR
 pR0xq2TaS5roamMSJ8eunquMaeWR2ixeRaRU9PK5Mjqi81lCDyIlMesweFGUJe5U0bBPdDnHSyL
 +0eNjeyvRmt742qdPsLp+7RnuLBlRWBaQLfDFM5PkvbT++qqjl9Gk8F3H3h5vMA6c1SLtgQCCHl
 Fxdq7XgCgjTQFZKUS9hMebn3E8r+86lFV7keahxwKz33+LTuFAaY+/j/+6i58dNjhdYjS57hU0B
 oJGh1kx5THSquMb/Ci0AW1SvJEYVCWivJXa/m6qWlafnpQiKPno/9Pmq6Z+Lk1yAKB5XYS5FDtZ
 c2mXxhCY06djahbQVCbswtHM+Eydg0h1f1yxk4MLytSgMiYB9i7abK5kOfywe0eiAsmx39I5cmZ
 aEtXcFyb5iaMJRJmqvA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/4/26 8:53 AM, Atanas Filipov wrote:
> Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
> settings and error interrupt sources. The port list, the rail levels
> and the QoS values are taken from the downstream camera driver of this
> SoC.

[...]


> +#define SA8775P_RT0		0x6200
> +#define SA8775P_RT1		0x6400
> +#define SA8775P_RT2		0x6600
> +#define SA8775P_NRT0		0x5c00
> +#define SA8775P_NRT1		0x5e00
> +#define SA8775P_NRT2		0x6000

I think it makes more sense to keep them sorted by address

Let's also match the names - 0x5e00 is NRT_1_NIU_SWID etc.

Konrad
