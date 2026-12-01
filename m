Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131308;
	b=T23UsvtI/glZJLywEPfsewv9cLQtROwte973Q9Ahg+clOaQjLKnEEPcershHXMaut/dQ
	 qsHv/37jzTb4MsDN4gx28CpbZoAui/GYpdsFQ/AfaOCJirtqaIiLFrRbg3dHg+C3sT4Go
	 8Zxcrp1VgSCiCfIP7miFwfT5m0xIAkazAXCF+XPyx/4jrYaomcn/zlOi6IHXugR2CqgQ4
	 zaQDFwAWPjS5uzqd4o/wozr9j51znC3MJet0Ea88x+ZCMxQIgQ9ctpshoJKfVn00mqknN
	 LDXmxNW/6/qiA70qYc1k8LAn5qtNeyvoLmQG8dTE7C4eXeO0ia5R6eBSl/8hXwyCZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
	b=LI2KAvSbSsTCkU7iFN2ugonNWjuNGq57zDDinFA3mh1VbQ7TU/HaDi4KrIKF5kN4RzCC
	 V7ovc7kak4ti6jp4P7XSz4RHnLJTQexPx+lmuVOo7hBAMVvEmTN1eLzH+jSPWob6j+DuT
	 Weh2YFDvAd1XvfbWtk9DGQnI9aopUapVMDsP2/GXJkZSNaHc9AQ328sd5/5jEcs3yx2jQ
	 CbtTbDhQiwJYB7SfI9oWXCGLgO6Ah78fcfUHlnkXqDciYtaoDDn6b5QCOOFDpsnwWb25w
	 Jmwx4Av8hHaGi440TPMQrX70duHNpv9YFC22HzPZmuqFwLLj7vUlyWxWvdnj1TgGOmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ0da9qb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZSr92B0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1133606A32A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1133606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ0da9qb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZSr92B0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1cgw1722740
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 13:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=; b=eQ0da9qbtPz5sEPr
	GhuIPt3z8c8l9Y7j+YVMU9e7G4HMi6H7MHzH9mNnlu0qXZ/qeognhhhtPkgYgxaQ
	TThuWm/JtrAYhlI1zEkm5v+/4hiUfcElTgjAMZh58FMiy1LhJ/urPUmI1fyYsxQg
	p36kvIKSnwyiXAjU4lc9hK3/INPKyemv4Ofzt6VOnrj02+pVc9Uu2slszo2grpdk
	7T0l9yT/A5BG8NB7T2Z2dtTQSOpYKbgDlXrTqogTh9ZspF2WOpjdTL9qIatfrtS8
	xrvYW8HydPpN9pO11H7TIzDAH/fwZszjF1LZOQcHJ25XPR0WUbTqIPUUgul5BxRk
	eDocXA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkfr3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 13:21:47 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ecba171914so599459e0c.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131306; x=1796736106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
        b=YZSr92B0+8/tNXzx9idLWHXqI0Di4yqi16qA4Jh0MmrRIcaHHzypGDsgQp4mPuOT4C
         JjKVaw+sICvqKFphEa75jhPbD5M7XIT76h+KkBnloYXPq0KVayuWQGkFOlB9grXlcar8
         n95d+OowmIue2XTtN6cx6bMK6bkr4Wz5zY1bbEnHoenS7tzm/vpywCWJHh7ekvbCqCy/
         +Yn1O82Eur0uxpqJV2j6KT9YAu+6zNkSahjhTr+ife0QB7ZsFTpGmTwvfkkZXnirk/Ai
         re4SBqX78DMDZNJ5Qj+6bUruTOC5VLikHtrTKDkL8kqCrLfHr8zEkIxhfavCcGPtthzM
         B0VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131306; x=1796736106;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
        b=ChF8uuB1nihI2q3tQIRGnr8II+uAUsx/ofDG06ol+tU2eOsmXHmdfTyCcNI3FJ6yRg
         YKwPA9pE4v2yUxXFA2uUBm6b3SVcYWCvEAq0WkuxPLhvlnJhdZhrbHIKa+jyQWep6p8H
         graGN99YSSo1HuvK1net/P7taPGmaQEg1I9z2vV+ArvgBK2hQ2NdQuzKu0iR9QOEohIq
         C6rbcIHVZAFVLu4m5P7uDDYt0J05rMxBpPX5JHBfDY0peMxuLZTJBENAX97IIbkdyquF
         d9p5rJ5J4p03AFSpD5JfZdW2hLsa0XVBruYeYRlDo2SqQgMKWuZHEUoMKOq+KCPqUiag
         TzPA==
X-Forwarded-Encrypted: i=1; AL+hErHQMtM4/aVk4d+jkZ5vLdJsnzg5emUe51YGUQmrE00Rz+bbpsS6Bk0ZdEYsQLJ+w+6MMW42UfDlmQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/gRlUHO5tB2nRe7VuTKqkZwV6aS8Dxce4SeLASSalliqiZlU6D
	SLXSUCV6A3tPFZk1X7EeWwrQSTGsigNcB5yFzPxsZuN20lkHSRtriQ5ujrjnhwwsAQzURStRcoa
	VtzgDYwmy8/aYlnaZSSMCJZVFTRpB+3F0rDRoq4Q6M9Rlr5QDR3I1otlwwJWVWg==
X-Gm-Gg: AZFdTZdoo3sO2gofV0VHQg5++f5XoNEZtJU9iethsyYwzp59D9O1e+/JIDvVzfv8NpA
	IvU0wocfFRISkeSlxZ/B3JvUndoFyMPOkIcPSZ3sKA8zWuC54MrYP/WbEg+H6mgMt71xYqy9RxC
	jG9iNJdRNcC6MrC6szhd0EbUEUwSKWMeVAoL5SyineFdi4C0wv079jOVgs0EWOtw9/B7wmTfk0t
	axvG1ZXiWnu1Au8huEza5yLQugC6jYjAQjbeZN8FToSLOjNsdz04MRU68Kw6Xn6oSN7LVAJmEz4
	lc3uSVVgiijqFCzTKmnu7fxwIR5+OWKkdk8pmXaBAEy0jEGlMFAFqKLzoiBFTPJehaoDQIq5XRe
	qAApTZvku9dXAC4sk3S6N6wAU/F9BUmdeo6Aubr/fRuiVioaaHaR2F96l2Qgcn2TkI1t6nw==
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28223708e0c.3.1796131306243;
        Tue, 01 Dec 2026 05:21:46 -0800 (PST)
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28223645e0c.3.1796131305748;
        Tue, 01 Dec 2026 05:21:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c32313f9a0sm5235530e87.58.2026.12.01.05.21.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:44 -0800 (PST)
Message-ID: <5f74fe6b-ecf0-4efe-96c0-30244841e499@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:21:41 +0100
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
Subject: Re: [PATCH v16 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
 <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec9eb cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Q4R6WLpK51wB1Xrs0_kA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX6rMaK+YnKko1
 +0jhhlVKUH7yuyuZT0DVCOKfNOuAi4J+r9zwN+JmosI9QKY1XaOO6FCiouH9nuHA2+mbIBxP0yc
 sKx6eic9/qO10Wz49d8rpKGlf2G5q10=
X-Proofpoint-GUID: N4kggeliIihbmCp42SvVG0QPsDyxGoYD
X-Proofpoint-ORIG-GUID: N4kggeliIihbmCp42SvVG0QPsDyxGoYD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXwVTdIkZ7bD+B
 Egmb4d9UMttyQWyy84MEOMupUIslVQ47DGpLmogoODr3dGkt+Vu40LUO3BZv+uhjV8ABojqCkoR
 r1+8J9M7q+ejS+oO7f8MQMsSefWagiNX3ZfrR6mpuuy4bGCrLlzLSkp6+jYtBHbz/VE9jp10bvJ
 YJhGLOjXpD83w+l7RY/WmMvFS/DwfQC9ib395sgiP7FVr6WXYRGfBQh+OKoKSVx3C3XuYl7f07V
 j+Hy6DOFvl/mnj/t2bMCqkSteHygNtSYO3kAtko1E00tcaR6O9KQNNE8uF2pNR3O4ykmMsWv1nE
 FObzN+BXA/XgLO7lu0fpAzZ7PXKiKVBHytm30lS49S66EMEGUoq3meLk0j7OMJmIOBEoj76RLBr
 /vI7Dvfi9g95jjA830TmNoGoF+t+MoO5q5J72SicsLUuKAPeMEfVbp7A6smzu6RMsMpD1ZUeiED
 i3u+8KwRDGmjdzpoOcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010053

On 12/1/26 1:37 PM, Sreeshankar K wrote:
> Qualcomm SM7250 features an asymmetric 6+2 core topology where the
> Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
> starts at logical CPU 6.
> 
> Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
> LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
> the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
> can probe and register their respective DCVSh interrupt domains.
> 
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
