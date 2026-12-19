Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677548;
	b=3kJKzmzlG2ciYFLyMLd9XlqBMEB+46CX4VkGTqcZ2tuAg/4oTM7h/81XINna46b9Eigs
	 KvdH28q7WXi7HufuGsNslCs0vO8aA7VKkHbyJtIbFxvTHSmgX12vylUZPr/7QDtv1h2nk
	 UZzUU64habkvCt7/EWx0EOeDyGgVGborGKrJFExjEf8CGC0TiS9YJLE+QEywyC9j1q3uM
	 2YszKgDR/RmOWK7P+IJdh41Z5pzTUtRxAl6WVELC3D4Xf9Ar96Zwea7RYUJZmwzd+8PKA
	 IiSnbyXlHlwNpr/MUJyw7hX6rXrEtO5TiygBBUe0M5mA/+4Te4SbOuSg86YX20y5vIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677548;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
	b=YmQ8ripFKqz2UFy47zCQRHgbf4csAHi1v633k6okH/v+4uh8Kc1RiAm+6rhWx8+4by7+
	 Y7wiIqijHAKiH5dv2PDp9/KpDgzZGPflzYIDebSY8E1QDPauG2hWcoDA2SyCFzOgm5BRj
	 Xetx6Zq/yE+s06wyLroDSLKmmohTLvsVibTulbVKKq0HQMbB0yGFUBGSSZc9cQwYS/BHW
	 WlZNbHkPClfHq/TLMqgNvTrVRD8LQNU/BfqAd8fJLfhTnu2vjlNTpYhT3L1lpGNiMreJu
	 6K4UHI+JKbuZ4U9O+T2iq8mzBabt0mwMRxBTWzJ1e3faZkzukiUAWwMQvA+70een+8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irb2hpBF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FE4606A333
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FE4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TvtHtfob;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irb2hpBF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u9uK4062565
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=; b=TvtHtfobMutwfuY3
	yJZqf5XV4v7XxyXHl58ULoHgRTgl04OJrXb8rjiIjfClpm+oyRjeOovdSFfzxwFy
	C+P198dKC1RWDbgjwoLNZz2M1oTVpGiDZSDnEUVEebtG7OAIgd0h3LJPZijXNHW9
	0sNDoOb4M6xqRRPVPf0bmk4L6s6PKeKqr2RrVOuNErJM/wRl+tI2qpVkWT8b8PM1
	ssjNmw7aV4Mba4ki/WzCHVn25LbqO31srY8OxgCxps185XA5tejgm7EnvSWinzH5
	xt3cCe5h1zdm95AxyxaO7oBWBDXvr25EQ1Q9ZNxfQntxBmupUyUXj/R5LxOT9M6D
	5vZHPw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540qa0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 10:52:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9524f783ab3so4982985a.2
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 02:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797677546; x=1798282346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
        b=irb2hpBF+mfsu1afInCDYdqigX58FXL+T8sAE29CO5DCjPcpMZrLTLh8X45CTOJEfz
         8TfjscAUt5PuVi1tWtePcA84onVCrgJF9SnkfK1liazaLGIlbW8fyMpw+HV++joeokFu
         niz2xAqPyYc8+W5ojjgV85DwTIL/udA9OTVXxIa+E3wCbsVq/xSl2IniAS1gBF5fBV/F
         wgkWTcvGngUTvRMSB8A2b2h4MnQ/Gx+CD4Em2E1iyX5yf86oDty3BGvTJZI/CZsgdzxm
         V8QNcm49uxU9vNlmiCJcPXi8EmCtybPQtkpzehX+tBwPJl9MSMstAZHsqRgICJifIFFp
         gtAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677546; x=1798282346;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7aKLrzeNxcieu67DflWoJ1ScaxKsbz53ezbeOqMBlVU=;
        b=P4VXM/4j+vLFH6kd9px6fzDb1O9tveqwkJKqFQZUMqY5RPjLWMLqs2ig8xuLE72oA3
         MskBthLCQqQgU5hQw8IMAzVxCo/OxDq3dLa552i0k7pM+A6VTEOpLP2NHLhx214e/+eS
         aaT16sHo4t4FLw24PnkzVzgOlAmTJub4kRI9qdtPWDfuAIl+VkQPwZGlcnTGueuIj3V7
         iBNc6tZm5dfLL56UFr1KtY6HBYBW40ml9BH7VjUXaERpki4Io/wmop+Dv0L7M+EFss4I
         xG/u5q+owetsmnttRGE2wGfaOIVlc8KFWbILiITQY51CsMg6J20dF5aGEMuLg8jSfJay
         Nm3g==
X-Forwarded-Encrypted: i=1; AL+hErFsylk7UAsl0fYJpVnRv0nWQUPOdClfa/UrWGc/0nD9HG+Ynar0UpSGyrULwUJ0m9x+kcbpywzKGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIR3jFtfZ2bB8tGfuy90OYXsyCySRa+i8tRlTSiBU6b+Bv1faj
	5QMZL/1bTqetNybVjbc54DwsFq4WIUXFiceTYpaOVRgFs0+4wXhkWSB0wufbDc6xV/dy+b5t7ai
	gzdpDL6+BUWYLG6/cm2utRpvLrU73AXrvy0FYdQ5O0Eo6251gJ2ZS6/ugx1qn7Q==
X-Gm-Gg: AZFdTZfi15Kdsi2K/5rkO0ILfXR3JPEBE5PI6zgzmoT3/uvUVtyYb40vleyhot8NHUw
	IuR9vnI9+ES5BD6JDFh6X8LA+77qPmiRyl400dxjODnfp0KbcQhGKWA0FQzPjyxUBs3qADAXtFv
	sA0aIICMd+jatrgrKolC4NxjPPqGJ9KOEMOs0JwkOlOFDftDvYpphWpms06RROqVC8tMe751sUl
	cGueF/YvQOwqD5v5I24Eh9FBVQ863b4M+RZRagoPqwn1Yal1RZ4SID9KT1LtUr1hYWsOQ6yir0u
	f4qiUwes1Iy7VCtb8yn6OXqirI93pEyREqsoqHIUE+f8ExmhZce0C3F71t1/IP+j41gjdWynF7u
	7uFHirJ7ZoNB14wrkxkN/ayw5qQvZvRVi3Y8gyhLwiljeVp9JkaXQ2ARw6QhohWSH7GLedH9I5k
	vu4XwRSQ==
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr25098481cf.2.1797677546130;
        Sat, 19 Dec 2026 02:52:26 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr25098051cf.2.1797677545713;
        Sat, 19 Dec 2026 02:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65cfdcsm31976166b.69.2026.12.19.02.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 02:52:24 -0800 (PST)
Message-ID: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 11:52:18 +0100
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
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfX6F1kClCMIOBt
 RkC883YjRERF61/eFCwDK0386R8O2mZxlyUyVxaosVq9CSycZZNG8iqlj/PAL1guXzkeHq5amLo
 H7KwJ+fTzrX27C4OzgBN9I15Sgl8zENdssmXc4HBxjSY31oNQ/WfiyAJENxS7AF2T2jYxPe56mm
 XvCMjMZ+8BRJ2iiDhTZ4z3RYMST9fTdWlNnMP+ajxI4mUvP/A5z6bngtMtwHKCKzpZkTAFT/y7G
 OnCpbEhxLD08ImIOcOcjZ/P9eVMDobhey4L4aaNY9I+K8sznlQL99+og8eJumeF7eUSGv8/FlXW
 RLQprb/INDUmOsIturlwx7EQtHgr90t4BxyQYz+LvfOaQWGv6fEwDO4q8kbJx3b6eGh8ZyoEB9i
 zN+MUYGmdxnwmtCLuam7PFOuCGfiHk63G4bhlEau/J4NsrIc73b8HhGw7waY1bbxyQKqarkxmkY
 i4RV7gG38IxhLeoQgUQ==
X-Proofpoint-ORIG-GUID: AuOSTNlWVs9ebhqaARHwahq6GvgTaZ-O
X-Proofpoint-GUID: AuOSTNlWVs9ebhqaARHwahq6GvgTaZ-O
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b2661eb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0MyBTYWx0ZWRfX7bkmgvSS/Kae
 kNlKCMmSj/THELPFiHORPWupQPQfJMTcpUAazIo58Qyr1OKnnfvJ+5pun3IMrhUZ44DIlDhrjdV
 0M/KNFFd/Sl0+zVKyLpZ6l2XG/TNMCw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190043

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Drivers can read the SoC ID from SMEM, but not its version, even though
> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1

I believe 3.0 is pre-relase and we can drop this

Konrad
