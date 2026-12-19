Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679274;
	b=LqLUN/Ih3/VaTeNVmLVm1NHhNxANsLjSi+kY7WjjAyEP0I6MFJZwpEG9wgXIka2R1atg
	 wZTCUgwlAJiQ9MnN0hzerabWIjf7k13fle2oFOgWxvdX3+0yActJLcNE6X4fVShKb739K
	 N9IoA1Sy559QgA5klN/x5ppr80cWJG9SBiaYTgoiSfGWE6SOMBNd2BYCKwDFzuf4wovXF
	 JHxi5yxV1dlNgqmSXLzY057jUvwRDqiPHyHW3XY5Srk9BHwc8sfwgxcEWYltWl6aoN94n
	 KLxHRlxK8s0GLJuBkFFtzRcOYE/YMybSvnwqZchpEamfNxDboabnPfPhFyXWao/DRcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
	b=SI3mXsrdMmNAEvHzVlDHfSeWYWs2VGeItXJi3r1FLRDPuJdm0/fpTjdigVp5TAusxZ1X
	 plZJOY9twv0lfUlM7JTNg4/rLCIiKeY4ylWjVIujUVtqxzinnfhS7vFtHYEmx8dv+8PqS
	 yWSAxx23AGttlseXP4pP22GeF7kCz75V6ymgDYSRb5JsxbbdcO/M5ipthyB6KmQCrDK35
	 xhKrwdXHmV0k7cL5BY0SAU3B+wTf+XJI8j9ozHS8SScFEnWb6bRDS1P+etHZFj1iFOCsM
	 yD1j04EAeZ1pjMTSisQvpqdaXsB2BgnzXDCnH1opalklMkHI88VbDxJlfALEVD7LU+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlWYPJJW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719F6606A32F
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 719F6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlWYPJJW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6vrw01811078
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:21:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=; b=lWtlPF1KnCmW4w/m
	lqTVxvfMAl/yJOPvqNieLdCmHlRZcB0sCtVH0vyzx77ikkzCEOC5lB9uvoHUonvv
	9I/h0zZFYPTcTeKI/Rf5QCX3yMfyccAKvKcHG6TGTerSZeQfCSkTZqQvTqm2ul3u
	pxxT6PS7ce1WbqKX1ljBzDteiKPdwxeZnuESsieFYNdXAdkOhbQfe49KZlCTKaeP
	N/lbDfzsCtkpUvRVqX0g8rdiU0SAM6MeGWjfu+Af1ocRDxanOuqsa0ZcBoArGQFF
	CuJcx9Nke4iIr4yxOU2V0eBmFwPS0iBDSFnNRcBbsXGOSy+g6mAOTTGFK66kNBKc
	9oHmhw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ugt2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:21:13 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e8dbc494bso70635485a.2
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 03:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679273; x=1798284073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
        b=ZlWYPJJWDAQSDzffc/vsKQfAZpWHULA0YGmDwLpQxiXXG+194n3F5ybyfcPUxjGrpa
         LGVGoKwoc1kQR3kB6estcRPIasxrbroogCz57mBJiJG3a+AQyoz6oAfoS0Cka5ium5o3
         EZVKzA/yaSunWSzvyFWVH6g+oYr95gD/Fzg3TGKN7mNY9Ulmv/YlCSZ+40rRz9V4L8gh
         op6fuNcYNATU2imUvmd5ds57KotBhW1XKpsOReLWS+D5PdZHlwyC8W1QrpCWAzMS1Uje
         a7bnuWWmV3LArcn5shXzVi5Ujg9w4EcpEGVcIjuLbSz5Cz90h7p1cCE/IRIqAhbtd8oh
         /Ahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679273; x=1798284073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
        b=fuiOcoJ1gi1xVeWdNKSjbk6FWnLiLFdBqpqn2+W7z/hFTtpNQECnlDVH1AngdO2nLH
         x94drvcs+Mu2aoxCdt7AU1AhlMUbrfSCtx0Arg/uVfWHGgP860uDocGyROkaFv3ZIclk
         g7d1H+dySjNp/Quw8+L9HTJMnfeK6NjAG+WebgaXrgQzUtZhSQL+cVvdhtX7Z3gk8/We
         npu0Pwo9H/o6fqitstBm3GOWSjwWnbfKNNUpmB+7U012YeYzYbamA8acM53dSrVN/5IF
         2E15Ym/RJANOmIPiNCvTyy7ZHKVYuNaKd4fHHMEckUGh2s6A3Ojb1JrA/IhyCKMG2WBQ
         mKQg==
X-Forwarded-Encrypted: i=1; AL+hErGwmGK0O3nVrLdvtCOfoUptKjHMp9yTEUcKZLfMeAuPxpVXIFHgQswfjeXiENe0fEdWwH//vNE74Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5wBK+ywdgwdiu7WPKOIL3rlwDEAMSQt4fV8S3/Sb6nYbWlnQx
	1sSiYlVMoTIEQgwf6aCtmElku0WBA2d8Iz0p0Gol6POkh57MtQd1yiYOPiFTjm5oQfj3k1i/qOU
	4xIQy9MC4/u9OfT5JuDoP999uxb5judj9B1oN+slZ3euzriUlssJmM2TCNbDHBA==
X-Gm-Gg: AZFdTZfAINZnvykSJalBt0NPjLs1wr31eIy/Eevd252k267/45rtKxtd15ebmzOMiOa
	uUiUr1XJQd7N3oldCbt22Y0qlMQ6GjxbZ8akssOmQ78KaiC2xPQqvTYgDSb9aXawCvhYpqyV/im
	4Md80kmURyrbgUQ12kXErgKiMQzZFpnq4yOThqaHfUe4POKf9kbKSQ+H4vNtJj5rJoX4PpwwkyZ
	DPnGLfozlwMcMz7aKJ9gZBE4oCrbwTlaUF4BhxMYfA1yhPHAQW3Ey7ao2WhmAWl892ZMlfrmSXT
	wgqsk+kyuIsDBbXhiOOBKABatOrPbeBJrNo3ZMGJilhZdqlyc+eLC29AMOT+N+s8iqRTibUqlN0
	uYgkMPC0d6wRec2svPnamx8Aa1ONjr65tfB1yJd6lZue/Otsvcvjd52G8mmCwxcjtEaQDako6vT
	eAZYdXEA==
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id af79cd13be357-951d70c2667mr220956685a.0.1797679272879;
        Sat, 19 Dec 2026 03:21:12 -0800 (PST)
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id af79cd13be357-951d70c2667mr220951785a.0.1797679272370;
        Sat, 19 Dec 2026 03:21:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440391sm34062866b.3.2026.12.19.03.21.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:21:10 -0800 (PST)
Message-ID: <01330752-de5a-4a4a-80cc-eee784a79ada@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:21:06 +0100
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
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
 <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXwJ1PaMprWwah
 OsrmlWGVwm4ISAJUuYtiWW6IGSQc1BkUdY85Sizv+qm5c0d6icic9/mYgizpLYX8GoeYUVg1HeG
 HBLmqyX63cCNCAgAV6oROczKBY6l+sBRXhD8UFNdzDD6HHEhNbNr74uldyUqzOJw6Dp8TuiB+fu
 X8eav5cc7rddz7Nmwasbcju75BK/08D6LtY4YgXihv4bdXZXnZzvdSPVHusKyu2VY37aOO5Ha8U
 TyxD1gXhc6eETWAIUb87mNm6HLJ1yDwzuNYGawAp53zNP/XR6ugZpSxGtjskdeL1FiCzpSVu1We
 QF8Kupvp1zp56cErK5BQc1S7yhhFp/wovhgctQYa9AoYWM2f1r6FQtSZgS2tYNDIDMXLYN7pxaj
 wVcJ4vHSUPsIBO+AKIBKDWC1//YsmnuhWBs5vJUb6qm8oONy59fbeapF3FPCyv3NNd2J4JwTNZa
 SgFxppK6bjfbqG7JR2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX3at3ucmOTzzz
 yILUxSh1db1uEVHVoy+HnFiqLvbljBVFeus2oi9/FcS1rhNMpgTdsOYRMm8tECP6ECge+XkNpiO
 6Jdtt4ixPzJrZT9YCGuldeoil7U76lU=
X-Proofpoint-ORIG-GUID: yeccg3Y9H192LDoL0cK7Q6iFd_rD5A2d
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b2668a9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=hIxHOQqClWfih5GIPX0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: yeccg3Y9H192LDoL0cK7Q6iFd_rD5A2d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190045

On 12/19/26 12:19 PM, Dmitry Baryshkov wrote:
> On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
>> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
>>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>
>>> Drivers can read the SoC ID from SMEM, but not its version, even though
>>> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
>>
>> I believe 3.0 is pre-relase and we can drop this
> 
> I didn't really care about v1/v2, but I don't remember if v3.0 was
> something used in wild or not.

I'm fairly sure it wasn't. Run through your devices and I'll run
through mine next week (or after Christmas?)

Konrad
