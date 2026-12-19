Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679154;
	b=Na635kKMVsZkardYJyQ6enKZAbbqBHsZ8H5pjvVsNfknliQ7bOP4SujRgO6VigSygCPA
	 hoZmrPKRTmpp8m40tzbPBHxvc6SXAdofcI4v9Ouc5C6nwKGabX1NpDIkIdvCDwOUbGrnf
	 iU2ZQEQrquS7/UVFuuJPb9xYxY5Kyajg4luEoTCCQbv0tY3I35I2uFgXYno40CEd1ZVJi
	 CcE57N2Uep9ZVId+Cjgp9FrZqyCkOPARJ21g2U4Pdj37PfBVyYo4xsLssTvV67yklkqU8
	 hdG5f5HaOewGZ1kHbC4PoQbpuGOaS77MxPpiAH/oQVRFM17Jr8PvUlnMwbF9+Is/+nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
	b=pDLgovveyDmkURrDK0XIKDR8sa7SwFwym2eO8etMegRIH6YRzVetuqQYkCmN6k6V6MTx
	 rPnTs5a1AywPQltracN/gt2nDtXxOWnZXIBNKC28ZCMuvIriS8SgwQ51qtf94Cv67Mka5
	 5wKwlKnVUC3sy1DBOAFKdaNfbLPju4BKc4mump4e/u+mBgADiK4y1ec2uoul+tc9BatO2
	 eJ0f1XMezyYf1mUQufiOIvRnVeBfVHJVSlEU71QX4NKMgP5cXDS5vPkpHy7MScq6SBNJY
	 SW4VDWuN49hWoXp697xWG+l1GPrnz9CuBmQAKIaLzoFBcyc3CSWPR0YHCi0qlemB+Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3mg7f4T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22840606A332
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22840606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3mg7f4T
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tpEx1804664
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:19:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8zdYCNymRG8+csWuN/eiLPDS
	YNhymLaA5GxguSDXOMQ=; b=STXh0im+q1Ix2wdWKNcWXr5OMDTk7FEnVytRlABd
	VEyFEURDJL5TdRHnv2XlUBihYIGYyI7jaiXtwEDylhYnlhPgWQ+wY0bHhetf01r4
	gPqcXVbGyIIGGGXyrjiRMqhw4wAhiN9GeXAYkRMMB48WZIJ3jBAbXN8ZzsVbz8YU
	XAAKnLnEnVDazKYGM4HnriaaQyiOqfHieeK9mjZZhZy0B4VmTwTmWfFe+XDyLXCA
	GowS2RMWG5Ig86DrQ+qzNdrQki8YLe+b2dOArkGb4vIXt2EfhHqceCi4ViRMxuF7
	BDQ4Mw2P4zrQ0h0CsPI1OXFPz9fd/5tTFh+msfCCJFK0Rw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ugsyt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:19:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c91069873so589225785a.2
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 03:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679152; x=1798283952; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=N3mg7f4TB88Cr6Z7RZUv9EeE+U6hLiJX5x4oZDU2VdU/p4XyREMeAfQedGtCMHkdhX
         Ojp5an6DPMsWY6ZiEL5OzcTaKIXwwlOgCz9O7Vr8H4RUlgWnWsmVAT9Kg80U6wTS1S+G
         6VAKcaMWwF62H5KhglzcwFB4VQMgaG02HPX26KS+XTUTJT0Pr1YCKYCOMkvQw+bSiEUT
         W/W+WuNgpjEnA2jc5G05zBlBrFXUDeHdRECZ+Vo9yuNpwjCtOEKOy/lxidyAdikrQs8y
         vFSc5virL3lAvI9fYPT8pKWtKgWTwbja9CBclvmPkDe1Ma3nQZZlT678xlLPSss8PQNk
         E+BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679152; x=1798283952;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=ssAwtC4xcqZAt/9GHmhYZc7Ml3VAMxgl6T9PHriTP3O2FkS4ZqdmGVZQjar7k5UrR2
         cguglGKTAPyxN4XL9t+XR4ce1XkTKBMosMM0ls1Me2p0g74EOee4rqqTKtIV+hSYVvLi
         ZZf8RvO7nO+Q+9jmfV/LOQ7DRA4Y41oBjsaaK48iljpu9MkBLzV06v0o73Rt4gB6ls7Q
         Ta4koOFznVGz+SXKwWpnaMYNTjPgzwRRkANNsjvbaIGu1DerMVhsbnxfa8mOLijOZ41t
         8fGUKFqlNSh1x+deL0pGr9IxChjJ8aN8CJ6f5kOeIdNVgcYS39Nsmq3yyoqBosnwZ7Kl
         S/tw==
X-Forwarded-Encrypted: i=1; AL+hErHKHCOMyKGgBthbE5TUApjnJmFai5cTH21vlG9EYmtw+XMhAh79dBRjhlgCuMPAYNQF8U/1lNidNw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdmbNnJDv0NExtXFwtEBzZ2EF4UcVnl0WWNytEML3JermD1I/l
	XQCkQ4L2DbjpzwEA18OroYGWFz0alYZo8z5Ff+XQo2L10+KjqT0EyYxdel9DrS3gNKjHTvEnA2b
	kTVb0R/W1r7snUqaEdh07SaRyrUgOMSiFaXz8f7oDJQiIqh3OIDrghsO/kysrmQ==
X-Gm-Gg: AZFdTZfsOnXkHhdCg4p6esB7NmjHos/KrHkMXqQDotw60FSnE/wV/IlgLSNF9CDY0sQ
	uJFsombQ43x+T+0lQB2lrgW0zs8fpq6DiC1reDsiNqVlK0KdyPfOfhkIU7GBWa4HBTSmbuvmgUN
	o5H7shIFPRVtVFbX6RZUJqhxfDEr7YxRxG/YzSapqDYp1dh/+XSLPxpAjb64R3WMRtSUuUHNqQS
	x3SBf0fYrxfHC8VASi6s7Gphw9Na+A5m0rHgrQ6elyx8Y3QWRVWAUZGEgU8ePHIeOGCR1aOb5R4
	2CHnN7hQnwnfld0z0f0U5/M2SDyzYpKDyG1sd8obr7LEXnfeLCVsgmKrC6R1lH9jjGAejTnELcj
	VZJxoTMcXIL3eQqbX9K5TPmd1UmX8QzmjjYCHuWyGPk74pvlF8BmpkSAlfBovU1vqBD0lEL0c+l
	rhVgr7LJPW3heHpZPS7OGI9vCPLHUJbQeeW8RYsvDnxVP51j0l+boGJ6laFBhqFXzEn0I/jERO
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242061985a.13.1797679152478;
        Sat, 19 Dec 2026 03:19:12 -0800 (PST)
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242056285a.13.1797679151923;
        Sat, 19 Dec 2026 03:19:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm313327e87.6.2026.12.19.03.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:19:10 -0800 (PST)
Date: Sat, 19 Dec 2026 13:19:08 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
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
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
Message-ID: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXz1s4DVJ/yL79
 sAVMjZduUDHZeBvrJafDtCPU2F03OKwao7ddK3OOMnPym7/n6oYp3FuCBX07HOdmx1zJBZ2bvp6
 lZpQDTUXMrMgwyC0AvxpiXKgIAdwZ4DOGSWMuAUrPKO57MswY2ieTigku9fUKF8c2ijS6iztoAS
 Oh4DCWkIFGtV2kShVm7SEYfambqfc9Txj+djKpQLWXT0hxtamgp2BeXlni5YECrI8EAZVfrvgqh
 yTel2Y4SA1SLzaEn5gyyfEqMU84SB3+7S2PVzQiLKXx6nz0laQ89UdbHFXnLuHSI7UggFfCPyTy
 +IGa4BytTrIt/Kl1p5niUvEzHD5baD6nnoG2hzZjmbjRUV0rDguhIGAKQXXsKy7lugrJXMbhtjI
 f/uEwhhEXEJr7/cf3pBJ4gZTPMq3clPJ0pgnHCK99KSFWyvBkyWmiBfgnFGZ4YSWxlNM+iqnUsh
 93YMmPnXsyiucWRhoKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX2RjTq4Q0NcOs
 FYrpf8XiZXWqfE2s5Bb/DC3+PBAjpPJ3jIsZmJoWvNGP//iPpaDe8YMe0cl42bIjYct/Qqm2egK
 sOZYFSsltBpf8Dzwg3gPYY83+G4aKeM=
X-Proofpoint-ORIG-GUID: A6VC2aQRM5RAkBtZewWMO0i0uGBApWTf
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b266831 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=b6oOg5BEd1VyfTopL0gA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: A6VC2aQRM5RAkBtZewWMO0i0uGBApWTf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > Drivers can read the SoC ID from SMEM, but not its version, even though
> > some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
> 
> I believe 3.0 is pre-relase and we can drop this

I didn't really care about v1/v2, but I don't remember if v3.0 was
something used in wild or not.

-- 
With best wishes
Dmitry
