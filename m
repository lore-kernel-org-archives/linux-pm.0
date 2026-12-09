Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825867;
	b=WlKT6CWZdUhsibcXg8ly3HUxubzHum+zLz7psDgVSJI/5m2Ijx8uY4/Zrd/bJtGXm6Dq
	 2TY5Ef5v71QN6Joz+3Y0R4ahwCjkgkG82bgGVUY9yg6Otu6fzEm99Py7XODYqJSb5Ery1
	 OeNNjPVBl3hVTIdI1Fr0AUq/acnsX2Y0sm9Zu4CEGk8sRwWHgrmtBlk3h+tmzcVjWApeb
	 3OryYwYsFxSNXPpWrhjduldYhL/mLpFo4LUwkh5KOqvfG9vq27FB/Q17C+WVApFXC/iN7
	 GgJqY48CvOLNAkX15vzAsh+cnP7HuI7iWHbCNanR2LqQYNp64i3jD504nbi+qs9x13A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
	b=2AQEP4aCe5nDx9kkTW2fou7UP/BN8vSTb8VPkKPDfFNqsLN+pDPj2atOtz1A4DYwzpJx
	 k214U8AzHfUNj1lpQV8uH7spxYA/amYkvtoYRcqcFj2F1DzYHSukOh1Z856hFzloHc37D
	 Gj86FMedwWZECvdobEhKBWyTonplf8WTrl8uUlZpdMOPSg7rQQxfubWbVKj62KBccu1z5
	 04U4k3voGuvnPe/TEXjTroU8Dit0UMxau9EbGCH9Okplfcw7lmywQiUj9i+90WWHkSLTU
	 rmbvFRwT8QB133r13FFmGsMF6CEwHtkvPMRGvDxBKPy4DOpmVrOF6GzeFFRSH6iRxlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkB45cax;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B72606A330
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 14:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B72606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkB45cax
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASUna3665882
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 14:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=; b=XreYaFUoZo2nTUE2
	X6CQhW3Na7l42QQBltiyUlmLJP1lsnfoJyHeGTmkgo4Aw6KPAyNZ5hjJY/cxyL4S
	zSWPo/tvl2DddmRInwBb2ELOTO3N+525GRjTthxlAYKDwm7FE0zu84IPa/VDrh2a
	KDoewPdrwY69BtX+d/vyCvew0WD7L5665nLBHfn32WDV9IvoApIPgSWjJPMV6pFu
	NJVwf9lgi/WakASlyW+lhq0vxyqAl9mw4+mQKyA76mN7nWR5hNqDN0cu6nRsHvi4
	4ke6vv3GWco2v3qR7k5AQy5BLLd+C+y2mbFJE6eeYA80KJJVTDJd00D6VKJMzeUc
	IVkH9w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aayxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 14:17:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949664eec1fso24299785a.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825864; x=1797430664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=PkB45caxPY+bALIZ3uEALEqWyexUPjg5dkF1zVJZ7DZJE29PJ+EOhBg+QXYEV+CLoM
         XAC9JmjrT7+opjXE27jHZIjUQkxQSymfcA1DyecUz/exyJAwaVgSn8+1+eOABqI4AG8Y
         7pdR3DPVQ98bxqeSmmQOLkaq1B3TLI5hAx/xywYnBI9SwtC/mcxlV3tMbWwmeP0sNfsW
         wHJIiBbiLKVDbXN6A8S2Lr6e+1ZkK/AffEZr6cGSq5wgDNLHnYLcVwaLixg11GblvMe1
         CQWnnABeGj2qd0Pb9dKmS/XVahfK7coVNs4xsZ7x2CAxNoWp48FoWQVS31kHJGn1xf7c
         PzYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825864; x=1797430664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=tG56j+LDCbkf8XRm1/YPN2LQZ6XbToxSOygdx6w48iVrXhrXryq5R+yk88Jp3lc04I
         kFupvyGFzxiXoFS444Cv0R5EL7wKvau/Y6e24s5JXvMPa4gYaVf0CZVMyIUJAb21Ev8Y
         Z+LIUwTGfznTCsRbIqeZAUyApP5ZWt3eb44GNCA88Lis2i6/w1DZp5qB1UIJ/EB46iHu
         OEsxznNfg4Qs78HJuKDu++xMkMc+UUC15RwJv9opORmfiaHsnTMx427jxhKuUp24OUjV
         UkTXTgt8Bpo0Xo7iwHhF0oyhRKbDLbUeQKY6FKOSoaN+5rkjTDWa5LiYiGi+UN7ALXl2
         om1w==
X-Forwarded-Encrypted: i=1; AL+hErG6E4tPVAEhLG4ewdBC37+d7UXi6sfFso4lvxzMuYldBRliARQW+F53jGc1MPZBy89relYwx1eJSQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Vscw0ixYfOTfYjeSi6jr2suu6BDROG9NbiBbcoKuAqwH3AotJ
	wzCuSzyPJeo2XazWb2yXsh54pZveuY8ZRou/wbBonlYrV0wv/ah5sxO8jXPfG0nUajeAtQSCYMj
	IUcjhh4Sv79JI9vyTw41oiMVHEVoX8n3wo2/D0eX6eUTO8FF8o4yx1DFxLXVCag==
X-Gm-Gg: AZFdTZc20TSQWCrULN62iP4YSshayC2L4k5OzXT6WseTumG6cIz3aIN0HrSQ9k56/J+
	ndp5XHxLOVcIyzwhmhuoaEDB13kpCaKrPWaG5lDfcUZUjUHQSy+ynoqFlcY6NlqiMdB02NaWkQ8
	2VNhKFeO/BvfpemJWwybQN/zQXGWWCQZbY7PQ/i6DMnxDmRFCZTQSMcxMrULamnIFxpf2MAqnRq
	NKReaxsb+wSP7BAXm93KTHK9pdOgT4mlrivRMvpox1WhsVV8eHfKVcRfV+CgSerQFda4my2PUhD
	/lVCplupmBkoZ0UYev2SuhX7IcEGEw2moVHByxWBS8d+COgoE5+xNoLhhgU40pzK0zviCFi40zD
	o6twFaPmEzIXsOKLvQ3GZnhUscydDo65YV9iOB+olRL1e2PIi98DQX8KMTE9NpViVQGCINg==
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213748685a.2.1796825863715;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213741085a.2.1796825863013;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm753076a12.19.2026.12.09.06.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <c582ba72-ba2d-42ff-b490-14307bf7ef9b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:17:37 +0100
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
Subject: Re: [PATCH v4 12/12] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196308 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=G_JuVXCT-qYIM7piWUEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: jFc_amGrBufTL2Ur1P6m3f-GgUu_L283
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX3zYTQUNnPF8a
 MIKK42qVz2fyH7wNh6TucdhgVKi9e2au96leX6zfQv/YRh3cnRoB/ts5ey26tqv4wR2QywzPEbs
 +/XfWmcQ6rGpnKU5ajbuqUI/Vb6KlHHOlHsY+1XqVLjIk1VaBa93JFoSgLR9aV9SH6ZTy88N/X7
 gzDHgT3CpvDNC/9ylJ+0mBnZhqWHcG5HzyUpyz58YGYxfhAg9lf3vTDLHDxV5/QRlAixwOy+2i3
 FbBB+cBsmJxZR4AlzCk/Fysj5ClcXk5DzHYS5l8lMOI0Dy1EF62BC2/ujkH9Dqy6IHv+oIGbrs+
 xa3tFAyoP6Q0kTbV910G2s5m4k2e1+Qv6ivbw951Q0bF1HY4aT/aznIS+MsA53bY+rnRE7qjo4a
 EzsEI0Hz9zVyJwy4Eu90AeWTraEd4kSK17Wr4iq0UFXSS4r5qRzOHLQDbH8jspXdoEghWJgQ+Yh
 //pVlVGMxFsNYrH+gNw==
X-Proofpoint-GUID: jFc_amGrBufTL2Ur1P6m3f-GgUu_L283
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXyKms3c58D6O9
 VDh6RJCSTgP05ePhXw0HlAkXb5aE3+KPsdexXrh8Bhh+45sh0dDe4VtBJbv28hylO0Mm2B8CSvc
 ES1lqPqUBrPEMZrjGtOSzzWSNypzSos=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090053

On 11/30/26 2:46 PM, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the compatible for now, and the rest is in
> halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---
> +++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "halliday-samsung-xrvst2.dtsi"
> +
> +/ {
> +	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";

In case you need to resend for other reasons, 'model' is usually
kept together with compatible in the ultimate .dts file, as a
convention. Perhaps sticking a "(rev 22)" at the end could be
useful, up to you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
