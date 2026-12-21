Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845440;
	b=BthC/CdDHoMFIYdUQ7PKF4Vgelx6oSu6JKNZPMG6jSx7aUjzjGTp8xvD2RrvIhkhpYM8
	 DIzFXSo2dtSfYgFL/xIKmwUrH2lcb3mwxIpjBireQN2H1X2uUc/lf0//jFEbA23bm6aro
	 XrvJy6Y86kLnoRr139FlMzrAzatPR6AJQCWNfWLoKjVGgf0tRqwRpCYjxUA6iwmB1AkM1
	 /niL5O16zHNqyj5UKTd0l5WjioWc+gjROrmaKmwLnKpWjPhrIe17McCWhmSmGRf3Zvnrb
	 VPDvAI0KGdryxDKcJGjV5Wk5wWZTx5gTvjqKsI0aJz9rw4i93z5sojPoaozpCQYKf1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
	b=dSC3gJRJ8ZaDqG7QNLFa3KrzY/rlSM0unWaYjxDOyApYJwrbIGj8Yc6BXGL1cD65HqX+
	 jOeFfyZi1gernuLpSmTtzBogGs22VW8b7H7v19PCwv1Bk8TWnwtMrnG1AIbHSd700K5XK
	 0+JoQb67jGRC/8iKOEwW385qvTI8q3bKLgneAK20RRBXN2+BduFjszrW11eJHmO8ABAr1
	 ySsFZqf/BGoFGtwqPv51GEjnoTjujRIBPdNKqxhUzYU1tl4HWRTaoegv7oeD0Bo/mWbRv
	 EwIuColiwxJeVsbFryr4SWYYds7oebCdqgDQMcHmlnaxQ3jGhgZu7lKMV90mcarwZNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At2bJCWF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F80606A338
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F80606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At2bJCWF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pe3f2961541
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=; b=Dgu35qfy7ttNDoNJ
	i4SwIkC4gLCSdJby3AzNgVrMzYQ+Es82uVRFpGFiO1/i3b7eVRujneCuK6m0I1SM
	+0KBfmJJsI/fxXZ2AcMcqASyZsFvcGk+YBjfsknvsYOw0Ii+bKZUSLU+SMqB1nYl
	oGJzlh3uLU7RGUtY/LN9zlZH7DHqFgq7ghdsXokAtX6G84oXWRmvn2FwiEq+rBkb
	Nsgw4Xkd5eqwZxLZTfDJp9cAjlvdARryaM21frtBAWSfK296xPKWvycsrFzl+qKu
	AIZ72Q6kCf4qcEm39vVCdaU1V10GHTQ7AkmHu8DWuho+Pb+dBNeHVIoh+lSPF5Cb
	DaoTpA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hwp09-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92479c6cd5eso7926136d6.2
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 01:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845438; x=1798450238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=At2bJCWFoqytQXW0DYwitCmPkZZUGo933ERtxgnC/jiORjx66GJXIJPfpRbU+nyADe
         RPOYs76GBsHvDwwwXDx8XWiPKxtzTx5zSIalgiypWu3vmwSge10KyC5yIEF7r7pFIMmm
         SexQBeej67+ijF71MivF8JWQLs0Vas/g8SEhGSUixW0KfpSzDb7aAwwzbV5qetjUmYw+
         O9tNG7ioKKpi7waY4hGE/9COpkmkvuY9qaiQtWujKaIVHu1JVld+3M3NlrEPf8WzWnIz
         qDwlQJVZn+kWo3QdN0vsRTLK3Z1m+ziU89AqR8HVXZV6EjHXb5XRnhypBXv0moi35ucq
         9FNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845438; x=1798450238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=S+XD7lo5f8qWBXeF09nAjtN7oztKc0Ep5kO0JzqhhcW9+gS5ctGdM/Enr4gZDmHw8w
         rN5MeJcCXRllCwHa30Vqz3wsohzolSGpwoF0YPQHZAPBC84Z8Xtt8e8GtEvcLWgvIucq
         kLLAhwrz47cjmsPceAQPeAC8zbhpcIrhMHcN+okg4aMXpWeOmPv53WBPIKZ4ozTuASbO
         v75MU39qezWP22+EIO0WpF5bKaQ6wKWyME/y8fsEV3KT3Tsk90CVxsMnsoxGOQFaqSlY
         s2YlOwZ8Q0V6hIUq9U0OYcu18MxndVfIpR9l439k1gOC6siQpAA5MnJl3be4voMlvglK
         STqQ==
X-Forwarded-Encrypted: i=1; AL+hErEos2TuJLPmkllZwbXvRCdDrrSk8EIYMJAQZ1/fP5nTESk7sg5VfzPmS2ZfSbj1BuNMxAjhuUVTyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGRNn/RJviaASTnQQQQh1UGnv0lgJgPVe7AUs7eh9GIOwoaB7k
	36ro3rMqb9ukXwBVhWfkhGKnoU5gMWpnYcdIWiYdxMBhe4CdZuzGqJpslVzYJ/6Y8mto1DrdTNY
	43vAxottlJ2sUB4Bd5UWTK4sKGZtrrVj/iw2nPGszmibX2PI5AZ8ab5RfuOVJRg==
X-Gm-Gg: AZFdTZdEKnDiKzivAXixO4CzWwnSQr9/KVs+8uu6qTMXzJQZ75ToypJcVVrxeKH+Zeb
	P8OX58AVxXc3uaLc77JYYVwyggKFrvQFgOL5rXgJaEsl+HwP15FTI8ypARNibW0IAQaJI1X8mXJ
	kpcp8r8voVGJX3pvOCUF/jQuR6gq14MCWHT1/iHXphXI4JZ5GRXf3asnhlzuXjLBDpDwiPWB0so
	IPZJeM/BR8ufQyTutodlkrAaN3dgvH3S4kX0g+8INQOLUQnBSftrAUI0bWsaKe4ZEbWJ/UJ5ny5
	9OmK1hXoGrUi+knQMSv87McZL5C1eg6wjVQrJKUsVGoiUzrTPjsiyD3BMbjVx8Ndjc1QVfIEwbh
	snLRc08qJq6lhZEHKb4VOmGO8OyMKZDByVEJGoY/jnrQVWgypbltiCYkwTDg4t0NHMnh2v4XxZN
	wBFujDZw==
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148600271cf.0.1797845438110;
        Mon, 21 Dec 2026 01:30:38 -0800 (PST)
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148599411cf.0.1797845437401;
        Mon, 21 Dec 2026 01:30:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca64dsm157774266b.15.2026.12.21.01.30.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:30:36 -0800 (PST)
Message-ID: <c0919ae2-934f-4463-b11e-19135b4b2a0f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:30:32 +0100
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
Subject: Re: [PATCH v16 67/70] arm64: dts: qcom: sdm630: add the L2 SAWs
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
 <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ZVMV7EFbtTAJcJ-E21jQDxttRw6nDD9E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwlwJAeo7cRRT
 3/oXMtgNzfuKJXselP0hehAmXdiQvxCxCF8Jm4e/0T0/acmJz35SepBWi1/lCA7LI08t4SkUoQ1
 s4iP0epU0pXH2BEgK5F/tSDrjdiL6Sc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX+NvcrjeIigqa
 hL8cNHtKqiO19cCKzyka+gckKz9mkjdVdHzB7dxG6v5b8p92S54pUc+pR8BsUGrvwEOqxLgqGFD
 eZl2TBOExDeodJWOEzRFMnShzNlHjg23MlCr6aamyUWoPwv2u5EiBh1HWxbRiE2II6F/068mzTU
 CF1KLAZqjVCA2akWOHZWZ6Yl2XnP6J1AoD2ymMWk8b5pfSwwDVRRzFDghIltKXu55j661CYSLoT
 d/zEicRiHAmDiH5pAv3vnA4s/G/sTuVShAnQ7PCZtrdtD2sPHxtW4bsTJ9G8M0kDk4WrABXd0QD
 qAm896eMVNNsjJx1xK225oMJZwMSzNmN1zwoHm02sVtdHi0JuA9CIZawqUwdZpG/YCQYzPMU/bT
 QFBctecjSpQtmDf3VW90tbAq4YRGya+YwTC4WKQndpapvqaJiiwvQ7jCAtK8rhwCfzHZUHipyvu
 88pweFfHJKWkc6QFabQ==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28f1bf cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ve0KNXPnF9S20QlUtVcA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: ZVMV7EFbtTAJcJ-E21jQDxttRw6nDD9E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OSM drives the cluster voltage through the L2 SAWs, which have to be
> configured for AVS. Without them programmed, the clusters never leave
> 300 MHz once the OSM is enabled.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
