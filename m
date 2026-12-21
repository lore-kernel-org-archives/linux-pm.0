Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844164;
	b=fqSgp6chI7Cys2puJQQpdg5WNzIprspnfw841LyoE1hADsSrEK0HusteKpVSe7GSSPtC
	 DGPR0hVwbbBm5nMqA48ZeIUj+2rme9TCW7/H+kSo4t1sDKlx82XBu+2htQugFjxO0bRt1
	 oD2x6Wycwt3dQ0PTPkCEl6RQgfmYafi6okIeDON4VYaWyeKcoQ5EocsVAp+PT3mzP4c5Z
	 gJHQhoT1EvQwA3WyU25/yCTuKdVezhh/vLn4gwUUQZ+MLgg0mzD/Q81es7SEzJzQ1v9+Z
	 XZqMeUK8F+Ki2BXrG+Q0omkpDkUcH74RexwPY4VxLREenkl7iXzWZoeANw4823f/KWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
	b=Cntpm81PRpoYwatCyxTebK3ykzA2y9BpybMuejBG5vxRgDG6PPmkPYlXdgWx6vlOuwx4
	 /Plc0uJ9XCoZGLBUpYDFllvNVaq5XJDbrhMrt6S+4+kG1ZOtwmMFTxXPdg3jP1NuY3jTe
	 Zqzui7QtUQNXoMmFC1L2D/+JWHUpluK1vIZa03CmBA86MeIBpnHK0pDNEIa3wVnUxM5IO
	 pYkIZzMDOGi0i/PZlpcCy37jJKCy4agokRjH4aKIIrHzSRVqfBzIpNMiQQsKGYjw8LnvY
	 LmS5AcZsotwzD/E6nf2RT/LMQGU2TrNWp47MdMQaupvKuTvYhxJnOaY8S8AxFMf2Amg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqtgWMEd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04CF606A33A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C04CF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ADvooeaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqtgWMEd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pTXd4038497
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=; b=ADvooeaIWAIgOsOm
	C5yJppd5HWqlwrxvkVr2ylIHOjW7pa7MjMTUjE++3juP67fR3YbugDJ9Xrgmcrgi
	gOgIJ2vZdOazQ4LcHbb2jX2dUQTNgW3PgAZHX5tyfnkj8/2ke6THJFklB2gYVDMo
	D6mXWRZpnAuUqNtghRjV8MEPagzjhGARyVmsYIy9wxPDfng7X7q2P/rVyZsdvgHL
	TamBnxFqmYmpwvSzN4Q2vnAVX1/sH9+85xZHTDTovrNEs1qbxsLIBIKsYFhLzcnO
	u60dxCChtty8+QhlzA71EZrvaWXaUMO8rzvlT/XnHLHGVIDYZRSVUV36Ih9g1NPb
	NGWoBw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k5cba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:09:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56075ab7cdbso4104741cf.3
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 01:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844162; x=1798448962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=kqtgWMEds4IsStQT3SMoZUjffmiZGJYFcSsWg42vx/DD4L1Uwh0EPTlA3Ie6x13dl6
         owR306bejx06D5dfWQDw/3+OvanfFrM4/5C5smVCp+QlLa4R5jan14QZiLA82I93y9J+
         S6kC+iJGgFCkCoixvXrlQ7LbfIwy7s7+pUWQRHnsFlgXDc1D+x550ONHGmj31b+J5UZZ
         byu//bGw6mJhTWhu/oYdex/xzY/tiWd0V6jEu9YN9HjyPEkgSI34V/6apfSL7g9HHFPY
         b6k2zhF1YZmDa1bYmWX7ml0M5n4VuDfHoZ4A5ggIKgMAiUfyVJ+YAbj1XVK3ma69rXfk
         4Uag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844162; x=1798448962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcHKNA8or+pJGzuhLfg6+lq1X1QJr7GPYiZCDhsKxcU=;
        b=a9w9paDPrugx8l7YsoVW4XGIcvJPQOAy7HQ9KPqL6hP4t4XzxNJulrP4ZLTfAQzhzp
         6ezkr2FZoIP6dIlWilzDlMNMpxAZKuGUaTpxmh+yxmHMuvelVgHRspbu84nVPPC9+Wzt
         uX2KVqvgK6rvFERq8G3XhkxUSAsRknd2v1Z1qvUgTZ7IKBPXYBYIq5AhyoS9C6OLFBQ5
         ntNb/5+3qdXK96oWD2uBFve5OYvCXBzlZMkliSzv7EDiCH42tqidyLPYFENeE9stwU40
         549gkpINzrq4Sk6y77RddMgSVj2DD526gkBAYTapFJyldns2trjdG08FERh92raE7GLT
         Jd1A==
X-Forwarded-Encrypted: i=1; AL+hErHzR10XrRk2hHFPOlU7Cy2QoBJ0IJHgtWQLIIclUEWbF4SOzUXbLWU4Vy/pMgZ/QCM8yfxIwp8Vbw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrrk9RsZdWPAquVdV8GCfCWX1O+TpO6NlUW3OVKMpjHktHT0TG
	YiVMnEAcEMNhjxjTtvHjcUFUEMmhK5xgybYwClGbTBYcWNZhsmUf0g0ugifeWGoHYexnjZbKY5o
	zlGtJn2BFczbWLfvkbMVYgxFgThmEMhA6ou0u7GT6k23lhSHIFEmRlawDITPqsw==
X-Gm-Gg: AZFdTZd4ZRVL83epxgEcN1CN0xfaIL7598s073GTterwA9cNjBLsHGZYLFqFHs21w5k
	eSGhXkYiq+j20j1iEcMKHiPqvTqEv44z2wzJPv6q4fyxZZ/j56YZDN7fR/2KenfPSoWMUAAiaYC
	soOCyaDEcMSVtLFRoVDRHF8DvnISZaEHWVIEJJk0sCmPDI5igsu6JMk0Es2erM+RDd+p3Qva+4T
	1GtgGcBGa9UEVSNfc3CqsJr3cmBSYEXPyaRpi5SHtRKv5S9RhVH0rmZEaUQtmAuHy1Q834vadPr
	KyyVBPGSKQVsisVk9hw8jGYJ08ISnvXulVYNqBmtCVaaKv53LWrcCgDhXB6wtdoekaNPRLYzx7v
	BYqIee1y9B298+49uvZtOKzpPO/VEiLNi59do1HGhwSJy7QeMuRj2ej5jY/ijdx1Z+olLO8XB4q
	0DlehRUg==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123433431cf.0.1797844161747;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123432831cf.0.1797844161120;
        Mon, 21 Dec 2026 01:09:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm159221366b.1.2026.12.21.01.09.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:09:20 -0800 (PST)
Message-ID: <6ee4d8fe-b45e-44c1-83d3-98859ba63ead@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:09:14 +0100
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
Subject: Re: [PATCH v16 55/70] arm64: dts: qcom: msm8996pro: read the GPU
 speed bin from its own fuse
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-55-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX81DjsHcH6J08
 l0iUxibyv2l+TG35TYCDXNbvqXtoeYXyhQDAKsdJe18ruV89mXgxR3EjjwGnECXrjdjPuy7vWEV
 CtBrhJ4mMYnOJtYJXI4wRGcy3fni3ik=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28ecc2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=ZBW92e6TXgLlkU1uR4kA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: PuzPdGV5MGXBEh8p-ySky59cdBsNgAa1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX+PDjIZpjad37
 HJj9/21Y3EMQDf98FGrjWCiNzM1tLHVrp1ba8zD/viiZ/l459bHexulNvT0lFV6UkI2BYhOjgXR
 OWQhEu0jX1sy5/G4d0SVVuVFoazxlG5ZSd2eVM4oeu6cbn6V9Qp67vCGCbIqQD8DSs1+ogvuLr+
 lmqox6nCK0zwcZtSsO7EeXWkh2HvL85kh2qCt80qNSr2Izwh1ZmLvoqcrpVaeBgqjN1Ierusa8w
 Rqf8XGmrQzZjx3HMqERYK9Z8jeuASFeZPqmObzGqqk4ta3mXT0P/hCIQTTyCGeTk/xt1EKIpisF
 CBdRDyt6paLVGhV8dXs+raKQNKKEJbVi7dc+j+RYb5lMHFHTe3UBenu3BH9tJUWDiLW1b+4v76i
 RFTsmnp7Fs1Fb49LAyxiaEJkJamH5DY2a+P13cekOZl18NKve8oPCpEEChW74jP93dVZ1c7XZTu
 irg4XbHoni6ojkQQxng==
X-Proofpoint-GUID: PuzPdGV5MGXBEh8p-ySky59cdBsNgAa1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The MSM8996 Pro GPU OPP table is filtered by the speed bin read from
> the MSM8996 GPU fuse at 0x133, but MSM8996 Pro fuses the GPU speed bin
> separately, in bits 4 and 5 of 0x13f, which is where the vendor kernel
> reads it from. The value at 0x133 is the CPU speed bin, so a part whose
> CPU and GPU bins differ gets the wrong set of GPU frequencies.
> 
> Describe the MSM8996 Pro GPU speed bin fuse and use it for the GPU.
> 
> Fixes: 1ae55caf9e93 ("arm64: dts: qcom: msm8996pro: expand Adreno OPP table")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
