Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844392;
	b=y50ziOdSYD7SPlWEZaLoV4Dyf/l7iGvCX+YclGnrDvKlxbpY7EsqpD+5XpjppkTTMZeZ
	 DCfzg/G+erJUXmv8rVi0qCLMtdNbvw6l/vVc0mkxXXabx/DfToIMuEDk2yxYP9qcYOzE9
	 3aUdrqFEe4I5+YmqODwF9d5MArqjwkF/TTvQo/ogsau6avR2jMnXW8Zn/eBHmuOZjIit+
	 J3v+MhoN7d9rw/+8BRJ3lgD6zSYQnf72QLiEEeNricuQcs0fhBvWpIqj7+9Y4J2aQxtxT
	 LAh6c/LeKXZm6r2x9aUbQN4xFnY29XjJrlYDFmEW0s9mUcLeGep/A8LfcYpZlkFJgFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
	b=HXU63ZnkyLeCWxL6oFQSnFnRVv6FddkMCwR+9aOZqhmSn22AXrCZhkb4YsHG7DbqphY1
	 K9DHT0+ijivZnyNIrB7fc1Ly8PU8QRJUO8lKtm1LLWEwH4BpzmQEeSZIr9T+EJ2lwMuge
	 +tf0UGijmvxztBnrfq5vi8jB3nmSnfFWQC6Yh9N6hK8GGivpcPoWcMrxFBQ+fG46D3gkp
	 N2hFoqiFIezpO9ZpvtCCGlXjKxI2QfYUhmkpSgGei/STbGbN7G0oCB8TpzEv8ois2UkIO
	 ++caAGLNbg+gGeSMgi/Zhz115Qb5JFRNcP83zdfj0TKmDg7eYlwYRP8qaVLPtLG9mRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jO3FyhDK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQScDxex;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01E3606A336
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01E3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jO3FyhDK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQScDxex
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pDBm2742585
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:13:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=; b=jO3FyhDKeaBYMwnm
	4PeeSAz0oQVbHnW+hk1ZlfdYoBUZN4/z6OrAcZHFrJkJ6MvMVe+bS2XHwgpjdd0f
	pyr9fwXYWQuOMx77gdBDK+vQEe0T3+lrxQQXZSzfBRUB740hPLW58ch1kk1OTOAw
	ra6CPFQPRw+r/2CL5KnvJeDBq+R6bCKkihmlR7wd43ohfO5PFjHSOmX3Zt+sMqQS
	PjWr1WeM7dm8LDPyGUClHGP5LdU+S3kwsdRXefz6FA2RlszLRnHMQ8y9PiAb2XTV
	b8VwF4nCd3RiBlok5rYO/p81bCnsg4bEdvbaaO2WZb7gvDIaehQJGssr2Si+mBvD
	UeCAQw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188hy7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:13:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b17eb5792so44532285a.2
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 01:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844390; x=1798449190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
        b=IQScDxexjiFTK/TnPiV/Rhx2CTRWLXsf9TMH/yZWB9h0MVqHLzrNLDK8Ky8NcrGUvu
         Zx3AD4ZZob0k9LVorY8caSKv68wjOWik2zG2+cuCgkjKC3+ErdEfpC62X/+RB1fEyPe7
         H52Z4HAo33gj0WlC16Frs5WzF/C5/51Gfz/MeT67AJVeZwPqKiIuZE5Mf/TDD5eiFQDA
         effKja0gvYrgCAUjJN82gVIC8k90ORL/H+wbYkL8P5aVo6vJ1hfwRGJgSNz+es1nyWBz
         lFMjsc0LMtsvb3YtDWvvCu7e0Tnh2Gbg1gOO9MEnKlTE/Afp/VBRES3APTb8ue6Z/FOU
         XVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844390; x=1798449190;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
        b=UrSjt6mIVRZ5MEAoi1thOxSWMONqiqR6GN9lEWl/dC57yAEBHtRrTUbQLrVj7hQBvK
         Sy1nA0CcBNQOpEUdVdUmNZTJrGeuEWqUaa7+nBCEkZlUZOBnrVlU9O1xQZ6qHjbaid/f
         2mJB5eRYlUhJLC6OQonjpR+bA4PWZcaXmijh6YWcilGmN3c8mJSugZm2PXd9E76Yhxa4
         DcN/wSobEb3BCo4IladPSA1oiM+uiLYqPZfa/cKGo1xYK/eAPtLWBs32wTiKDPR4eJ6y
         Bl9FeRR4m4qMz0ikDGRTgZjQWQqUuDePWnDmBDNwslEgX0WLzO4p2n7z4UQcbnLcq1Ha
         P5bg==
X-Forwarded-Encrypted: i=1; AL+hErE4DqmH2p5Ex6t66NSaWhT/su09nCqtAAkHnEjUo1cEGZiI9+dMI7TReoyO0aC0+xxoS7+s6npl6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGHhcyEe/XzeHOWjZsfNWKTrzdZcFqf8BEwdTOoPZ80Pf9wzEIL
	bA7P4eJ6Z6GXHZPT7mclHh7AI735rDUsolqB4cV0L0ELe6aqn0J+BXGRx0+pYIfuICCHVit++aO
	+TVuskgMMySin4vMG+skDfEAQR+rJfRvBZvMd+pmMTti00Xyv+/795vDfLOct7Q==
X-Gm-Gg: AZFdTZdSYWW2sanMpI9g8GfpD+fANBr1FQZ3rMQUrDE66kltMEVIiFKL0VNlSNV62RA
	bzLa2d0m11Cfm3C5g6iBh3sYMLwpkHqqlZCDhA0jIWqwPl+nB8oyMfg29JgYzVvcetS0cyVf1K6
	weSdxTezY3BDthWbfzhZqLHtWrCSnKryKmvHyPWwpk2TJKyy99/Q/0LW6DsegqyvmijIki6McZX
	8n9yz/lt4DHySXLpadIM0RoXEMs/OseZqLOTNmjKdWgZVKSMkejC6ME1hBbitnNZZ6urBIlIoOA
	z+f9sAy+oS0n37jchRS5saLM75G7STagA/bHfMcxkprKPlELWbpjgm47cYszD+x+ifP/oGGHzuG
	VWnQvl03zH1AHEfU/eE5jOEDYganR2ZiHArgTxWemVyUlxezNQQa+6Uizdw6uWdZqlYsm0CVnYZ
	1UVwJKxQ==
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1086927085a.1.1797844390085;
        Mon, 21 Dec 2026 01:13:10 -0800 (PST)
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1086921585a.1.1797844389429;
        Mon, 21 Dec 2026 01:13:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce4434e7acsm1734540a12.14.2026.12.21.01.13.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:13:07 -0800 (PST)
Message-ID: <f344d550-03cf-4494-8f2c-d574d5b2d570@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:13:01 +0100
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
Subject: Re: [PATCH v16 56/70] arm64: dts: qcom: sdm660: don't merge the
 SDM630 GPU OPPs into the SDM660 table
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
 <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QRqJxpPCRpS1O0q2Ny7lqRMR68swSX6D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX00QR9ItdLn5w
 yxEHOa7fZKgFWvwnWtohuDX6I+UgT/s6Pxne2DVuyFqJg51WNVNM6fhFprZ2rUBkBeTCvnDThUm
 Ybvifcis83bygGPHREeRQnk+wbeps7U=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28eda7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=fdpKfRzaL-APqVu1oT0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: QRqJxpPCRpS1O0q2Ny7lqRMR68swSX6D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX4vL+pe2Qnmc+
 T6/mCdEKDUyQ6jgzcBcI0P0srooz36hWJ+wUAKO/mVubmzuTIydaBmH28U2kzAYBWYHShyEoYB3
 SUQr/t/8N/5EghNJNm3XLkeRggRB2b3RvU02h7OnYP8mTqjP9SfCzqY1tHvJTQ7mNI/vYpEI74G
 vTJcLb8GJ6Lelgl0/6IdxiixNvcF/mhV29hran93hUIe6NobuPGmMzsKBQ8polEgjmcnhEUeOVd
 rRGNjKjzkOBElyETrxKOvpKMtq/C+K/dgJnP2sOiPUposIeTZgjLx8R7NpRu+2IFVYveGJ45x7d
 B2Hu8QiOvWntuhYkUy19GriXQCvV2VjicreWhVEYMG81YTGA2uQ5JA6SREVo7HY33h7/otXyZqc
 nmr5yf/vN37JVD+NbDQdRR63EXcdbAnPQUzGgFALw7rZP8nyM4hFSCyIVt/e653tugxMSHz2dxD
 JurRkMee3hZ/xajMQhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SDM660 GPU OPP table is added under the same node name as the SDM630
> one it is meant to replace, so the overlay merges both: the SDM660 GPU
> ends up with the SDM630-only OPPs as well.
> 
> Delete the SDM630 table first.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
