Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222583;
	b=3ita76HMNdkHdR6tkGS/JSQdGqGMMnb8HT+R9YrPWd4ZxgJUI7YXqV2TwhtGpCdIMRHy
	 GY5kYTcCCA9kg/hyxBbBEfl5kHqFyIJZdX1U1FofxfHZwP91gBJiCWJbkEjwJgkrzJ3j7
	 KSU//Fplut3lz3Fx+oX/yIXI2ZVOEiyD87goEKTUIR4G0NGM1lijGuaDnKHaI8OFAaLPW
	 o+5yyZGLBipHIYY6LfwQz+TfeaqUSH3ReZk7hHZ+JfLPONnS9cdN1weZUZ0Z8Z8aYMx2s
	 LhYrOWWocycFNcdrClLjalhPlZzDsrDkgEDspO2JXQhafC2cAYf8Z7v9e/D6i7ahisw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hzmTHR2wxQzqMaXCw+BUlTcLNvhy/2V/vjQ+eLgoAHk=;
	b=0LTHDVmMVtpbUTMEZSGIrnmSo662mKdeFZrg8U5e+1emvr5BM5+s2dfSqHnzFuyjT4YG
	 GSdJggWHa9q2Jc8OF4teotD7FKjnfeNVHED0SiUlIZ0U6gX+/MdO/PK2U/7Gyj1nrv03w
	 ZX00Z9h8Qitwk2T84mRqLz3PGUwVsdnPYSaNnjklhhuWfG9fD8+BeA6SrHUX8jkxnawU6
	 7XwCI/SI2Wz/UV9ABINk0aoc2KIp5j1utFlYCz8YbgVZnnnEPuNAcnBFoAASSEFjfnsIN
	 PrVZNXs89A5LDApg1AlJKS/BO0R7aUWkm2qSEiVgrT/AFlzybTxNTmj3crR8GX9wXlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bbih0KKB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZmJRQ5mM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E40606A320
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 18:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E40606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bbih0KKB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZmJRQ5mM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1WOE3980484
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 18:16:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hzmTHR2wxQzqMaXCw+BUlTcL
	Nvhy/2V/vjQ+eLgoAHk=; b=Bbih0KKB16gsXuZqRqmSSKJ7/7ha3TEb9xzuSI3D
	cSY3kQDbdJLaV2Fj7t6XsrbK/sA4InFESmazIVhdKAsn7BRuG2SvyGqXfA2nmps0
	UhngzP5wjWUhnZRnNbd/bR/xkM1rXc6P+kD8Ls3miMnZd3OEmI1DFCHfrfDfToaS
	e+zTZ3SbeFo/xgScO/UxKUjts482udTcmpqKJ4D5VMA1LVhKKAuzuokmMCtyE2om
	u43aA8fBM9pBuDVK/+tndOVUWfiTJTZnaG3CJwAKg2OhjL8t6AmakvphK45ffeeL
	Px/tRaTLIjaZBC6NCCGiWHhkR2Pwo0isEtAqaziIPu/Kig==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g02c56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 18:16:21 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531089004bso750463885a.0
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 10:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222581; x=1798827381; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hzmTHR2wxQzqMaXCw+BUlTcLNvhy/2V/vjQ+eLgoAHk=;
        b=ZmJRQ5mMtUKOCleN49cs7kxo8nwKQ9hH5NVShr5tlbSVLhZmzLeh/kOz/3LT7m5CC0
         VcnC5EY7MUPIJQpJ4P3ybZqfNiinuDmESZFwAHUEvVaRHbmnxgA944cvAkfI9rvCLQD4
         uz7SF+Ca8jFI0rPEbqwY6wEsoTCqjz7OhHK4CHe3CkHw5F5wjbYxaNcywjG55xTxOPE8
         mATLuNfEv7/LUaKwJvrjTKvlsMyFuWlNFqXhZww/dutWmWFadS0XGf8jbCq79G0qtZh8
         qZ5zvAkZ/nr42ZGRwtPSk6aK+aRNHDWb2U/or7Il5vhBW/ir5qSvJ+xBhiC0k1b4P+/X
         oyfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222581; x=1798827381;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzmTHR2wxQzqMaXCw+BUlTcLNvhy/2V/vjQ+eLgoAHk=;
        b=uT6Nd5yK2ihaXQMmg4yXnQe+huvWlpLn2/JknPOb9QA9SGIbBuWKpT9+enJ7Q62OlH
         H5P5Aak1K7Bc2wUaklkRvkKDndHZ1Cm969KqLG4RK50mk1lxISw/yrwWe0oMzh7omkUQ
         lUSPF5b/hYK15FYjeBPL18XfSB159YCMRnupW/eVzH5bH8jg5dklowAF0/9t0TBS7Cbr
         GK2tYI9fy0Srs8SzGsjXl99SN8jb8xFSHH1sWWv1ggOQn0tO1RLw8hBj5xKJXUv1w5ur
         +UokTtBtBqfoeffVcf8bHSsQdeQR2KlkHN50oTSYc7N8pLr/LsfHFMvqBC1rz1HMWcCb
         8hrw==
X-Forwarded-Encrypted: i=1; AL+hErG0Hc/ii63X3P362JRDDz35m4z2v2WRyureo0HUzvtG9Jud3M8A2IpQDlm/jN7cg6/mGzsHhbI1+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHeGvjiyVSTSqfSiNy4GyhpRCvNQ5r+XWbF6Fy5gj0PIiOy74VO
	fRmRR+X2nyGbW6tPCGUbFATFteW3IlpHRImunQ7kIqLdJhaVWFkIuj88naYeZl+hLmr7hSGvs1i
	hm7zECy2ZAZ2YBGPEmLc5XSQ5L0ivsiFsvCb6Q95PHirZYrC65d/3BVwz+fwHvg==
X-Gm-Gg: AZFdTZd/MNCHuE6FKX7dTnDghyAbIh5STgOlYVD95BVLSFuc7ij5rbkiE7iCn8NGBpH
	Q9Vtl7cER5ljGaxy/B+0qyhYBN7CbqYeYJU8aqvS8XvwuXcf6pxmKE9SUT8YzAMjP2aAhUBpWfv
	cWANPzEV6OLrqjV9JJSig1SZN7rZ/36xL282KBdNT8r5FC4gJozQgB4RLZEkWEOT45SH3HAO6K2
	OYkGaFi7ELaSGEeUgEGcdCux9h5sL0eTRQDg4mCkHD0Sdxe21Wkc5Omc5+ZQ0cVO5FVY09Z48Mh
	KAZN4Z+5fnnJSb9yxOSj6fIcwlaE0cadJ1q36NgDqVTM77XvP3oiBqEOAZ08nNskwXoD/wH7YRg
	pdHFnx/+V1pxpzRX+poZssnxj8gvel7ATt69shvX4s53c6mlmu+L9WYzne3b5VJiv5Pqrpd6Hse
	liW/pLSPVaItF+xVmcHnZL3ssLWeB+aXd3EbFsNfJyqKKPV0kTgjw7hbISf0I1a5n/YRp44SvK
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr2438156085a.17.1798222580677;
        Fri, 25 Dec 2026 10:16:20 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94e:2239:f136 with SMTP id af79cd13be357-955a1c827a3mr2438151285a.17.1798222580166;
        Fri, 25 Dec 2026 10:16:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dc5e5a8fsm514062e87.44.2026.12.25.10.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:16:17 -0800 (PST)
Date: Fri, 25 Dec 2026 20:16:14 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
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
        mfd@lists.linux.dev, linux-clk@vger.kernel.org
Subject: Re: [PATCH v16 16/70] dt-bindings: soc: qcom: cpr3: add the GFX CPR
 controllers
Message-ID: <rstvjfpwiwgphw2clnbpjonwywaq4ngvr5jmntophrnx7vs26n@j6lqw6726lli>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-16-34de6f321794@oss.qualcomm.com>
 <20261225-hallowed-coua-of-force-cda7f3@quoll>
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
In-Reply-To: <20261225-hallowed-coua-of-force-cda7f3@quoll>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX+2JvmaiXPRRz
 G48MczYP3WzxhcADfe8ICSXKXp1HkSv0nAMh5D/XJLgxD7S2j4+KRKnPeyNyLOE3HwsuMjs1CN9
 S1QmRcgJgIc8qJawEj5dryxCxVa9kYbV6VAtNBaA2dArrqvoot58X+BYimY+NAk3Fa5/JYj8gMU
 403I/yKn78f7I6LzqJl8yIxDKZCS1nj+b41FUqWnXaDl/7xy0pOv60UzssSHxzgrDXK7xKx1p8s
 bvstk+I2VE5zMv56KryEnAwx6vIkL+I+4ETA9EPOrXQQTLkEDfuPxCvtRWTDszCt0zGGbl3MQ4u
 mh6cAYjmkYEhlVAaOqeZKOmME8k36YTXSdZmDyq/n4Xp3celGJ4PyhwHzyx+8dntICvYCJkm1O5
 tlqLomsEx7xTLtaSrnFNa4wt4e9vvrWbHw3O9Ckdn7Q0kINAJwhA82pmchGj2vdu7YCQ8PeLuXk
 LUSjYCUoULG4UuRo9AA==
X-Proofpoint-GUID: Qkl8SVPlm_bGKdOI9iPqDZJhDr6fpQ7Z
X-Proofpoint-ORIG-GUID: Qkl8SVPlm_bGKdOI9iPqDZJhDr6fpQ7Z
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2eb2f5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=vD8wKVZ4aQ6iBWjwtCkA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXwk3q44BurmtI
 IlOlctE/U3go6DmQGGZ0JNK2yTP3BFgQ2OchQxBcsi8UdIZ8+DamaRlViqqbLe+vMgNbhSs9FAc
 w7LfiB4hrDZKdKhFrelihBgxFYZpa2k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Fri, Dec 25, 2026 at 06:47:12PM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 19, 2026 at 01:11:42AM +0200, Dmitry Baryshkov wrote:
> > Besides the CPU CPRh, MSM8996, MSM8996Pro, MSM8998, SDM630 and SDM660
> > have a CPR controller for the GPU, which the binding cannot describe:
> > it has a single register region and its own clocks and fuse layout.
> > 
> 
> There is some Sashiko feedback...
> 
> > - MSM8996 and MSM8996Pro use a CPR3 controller with core, iface and
> >   bus clocks. They fuse the speed bin, the fusing revision, four
> >   initial voltages, the initial aging sensor difference and closed-loop
> >   offsets for the SVS and Turbo fuse corners.
> > - MSM8998 uses a CPR4 controller with a single clock. It has no speed
> >   bin, but fuses a limitation, a force-highest-corner flag and
> >   closed-loop offsets for every fuse corner.
> > - On SDM630 and SDM660 the GPU has no rail of its own and runs from
> >   VDD_CX through a head switch. The controller is described with CX as
> >   its power domain and no vdd supply, plus the TCSR holding the GFX
> >   memory accelerator selector. It fuses six fuse corners, offsets for
> >   the top three, and per-corner LDO enable and LDO closed-loop enable
> >   bits, since the vendor kernel closes the loop only while the GPU runs
> >   from its LDO. The SDM660 controller is the SDM630 one.
> > 
> > The MSM8996, MSM8996Pro and MSM8998 controllers set the GFX rail
> > voltage and run the closed loop, so they require the vdd supply and
> > the interrupt, as well as the memory accelerator selector.
> > 
> > Each GFX controller provides a single power domain, so it takes no
> > power domain specifier.
> > 
> > The TCSR holding the GFX memory accelerator selector is referenced
> > as acc-syscon, as in qcom,cpr.yaml.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 171 ++++++++++++++++++++-
> >  1 file changed, 164 insertions(+), 7 deletions(-)
> > 
> > diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> > index cc26bddd0b01..0c5462898a12 100644
> > --- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> > +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> > @@ -19,12 +19,21 @@ maintainers:
> >  
> >  properties:
> >    compatible:
> > -    enum:
> > -      - qcom,msm8998-cprh
> > -      - qcom,sdm630-cprh
> > -      - qcom,sdm660-cprh
> > +    oneOf:
> > +      - enum:
> > +          - qcom,msm8996-cpr3-gfx
> > +          - qcom,msm8996pro-cpr3-gfx
> > +          - qcom,msm8998-cpr4-gfx
> > +          - qcom,sdm630-cpr4-gfx
> > +          - qcom,msm8998-cprh
> > +          - qcom,sdm630-cprh
> > +          - qcom,sdm660-cprh
> > +      - items:
> > +          - const: qcom,sdm660-cpr4-gfx
> > +          - const: qcom,sdm630-cpr4-gfx
> >  
> >    reg:
> > +    minItems: 1
> >      items:
> >        - description: Register space of the CPR controller0
> >        - description: Register space of the CPR controller1
> > @@ -33,14 +42,22 @@ properties:
> >      maxItems: 1
> >  
> >    clocks:
> > -    items:
> > -      - description: CPR reference clock
> > +    minItems: 1
> > +    maxItems: 3
> > +
> > +  clock-names:
> > +    minItems: 1
> > +    maxItems: 3
> >  
> >    vdd-supply:
> >      description: Autonomous Phase Control (APC) or other power supply
> >  
> >    '#power-domain-cells':
> > -    const: 1
> 
> Are you changing other in-flight patch? Feels like that and instead this
> should be rather combined/squashed.

There are several different generations of the CPR hardware. To simplify
reviews they are split into separate patches. I think, having separate
CPR4 patches on the ML it would make sense if I'd then also split this
70-patch beast into smaller series, handling each of the generations
separately.

> 
> > +    enum: [0, 1]
> > +
> > +  acc-syscon:
> 
> This must have qcom, vendor prefix.

Ack.

> 
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description: phandle to syscon for writing ACC settings
> >  
> >    nvmem-cells:
> >      description: Cells containing the fuse corners and revision data
> > +        power-domains:
> > +          description: VDD_CX, which supplies the GPU through a head switch
> > +        nvmem-cell-names:
> > +          items:
> > +            - const: cpr_fuse_revision
> > +            - const: cpr_ldo_closed_loop_enable
> > +            - const: cpr_init_voltage1
> > +            - const: cpr_init_voltage2
> > +            - const: cpr_init_voltage3
> > +            - const: cpr_init_voltage4
> > +            - const: cpr_init_voltage5
> > +            - const: cpr_init_voltage6
> > +            - const: cpr_offset_voltage4
> > +            - const: cpr_offset_voltage5
> > +            - const: cpr_offset_voltage6
> > +            - const: cpr_ldo_enable1
> > +            - const: cpr_ldo_enable2
> > +            - const: cpr_ldo_enable3
> > +            - const: cpr_ldo_enable4
> > +            - const: cpr_ldo_enable5
> > +            - const: cpr_ldo_enable6
> 
> nvmem cells?

Yes CPR reads calibration data from the NVMEM.

-- 
With best wishes
Dmitry
