Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844925;
	b=VA2okUWx9JdAsNp6TZH/m/dF/uqvaN4t1hyQs4HUE+SdfveoRUMSs41UF8FI950CPXA7
	 Q4RCXjOIIzeeL1QBmcib/O8L9itSSZ+/X76ZSIR9XXA2o4qywcRoKUQBWk8Q+8jN28+sE
	 gmEa67w5LJPfe3+9mRzOgbiL1Lbs/RODi6USZ0ZFXrg+QVROmdVn+IeHDVXvxM4JUYOom
	 gjmquS/xEhGxdl/52NlGX4PJyoxVUbLQIPw3IGmQEJIUOBbq79F+zWc+zbqWU2q+bU3HX
	 XJMdoZHrpOoEfNRSoBdCKn+xK0w2Yk85LnDouRYNsEJBeQVB/V8ztetMift+dcA3g7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
	b=cUJyfVn1znhuxiHeZdwjjxWGAm2VzCrBW8tOl8x428zBHSy8a7i8bexGvgei09ynLZw3
	 hZHkGgxbxOCtAMaYT0e7Z7folt6TsuADmVnm1oKeARwWBAcrYl8STOi0UIABg9rFZme6V
	 pr6c4Qj80Q1/nMXs7smGX3YPcEsoJBTMsgUvfm2X4YIHjc7B4V4yHTIXEAICxp9nzPDtf
	 AU6oYeaCANXcR0l6tpnsrTGuDsqRo9Vq0BGbB02BSI64X9WTh8lj+4Y1g0j+C0ndfXlSF
	 XgTVr5JA7iifCaR9yQuZYN0GIQxEimQerdWDaFIEW0pR9DE67/+lK8cbWKXA9FW5Npg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bApnp6cZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6ECE606A337
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6ECE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=asDHlzJm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bApnp6cZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jm2w911383
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=; b=asDHlzJmjCJU7HCF
	SgQaJ49ulb0zeeWaRtu4I3SMtUoHNB3qarlquvvLFwXHUH7MpTsmbDIWMmjfOv++
	HJ6bWEkW8TuxKq25JCch4z1vlhxm8FK2ESmdsW/asP+D+NxiLNzeNSNWWjre72Af
	pbwyfQA3LeckfjHBpdrMpn2X8hG9UZWp4Cz81ptWV5DtzS1C2beYj71hFyNLfadb
	Rqqux6hsd6ysoRiu8meLi0EBN1EAUiYFSsvYLisK9Ot+16Q5fWO+ZlO0Apu2VXYK
	UPn1D0FZwgym1HRxdwdCVxRI19qeFfTVdBjxVMwIV78efsKsZiXtMJHxERSWXlj4
	yE7xdA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx84km-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:22:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9524f783ab3so54698085a.2
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 01:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844923; x=1798449723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
        b=bApnp6cZpb2u32YjNw6irzNYiJkB8SB5I/27JXrYNqwQ2t1osP/EyGoQhVLeX8glBC
         W3E1DFxJeOCA0E3uqbXYB4Evs51pidtiLsNITD0UkMK8aufwDrRuVIsDBliaS86jiQpE
         h5JZkpXznT0ZmqMbslym6HX/Qw0LeN9GgGqxnDREsgTDrthnQmyQxffzHEKdHX76EisO
         A7I7xtSFRRFRoGApdHKJohiFzQYylg2/ZWGtel96fhKvqxVeC/U2aSeXkGYi7Q50arMK
         PiParnSZbBOGkC6cqgeViGhNfEz3KEblGUNG4IFu7lX6KsQHs/QS5b9kNQldE/ldZOKC
         ou2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844923; x=1798449723;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFHVTrL7uk2iJWUpxJ55pW4urBn9SYlCu3TASN9X4Ns=;
        b=VNySgj9zuvyDNvrK77b/K/8O5e6Avh6P3r1P+APq8fRMsSQc5B/Cq+462S8j/6U9Gi
         GsoMrZb7724LVRDbDNtApVLyEIFoRBl1LKD6YVqTCcK0Ruce1NnExK0jpIf3po4WW10a
         /Py5I7v41mzm0F9hMMj+aNLslU8LEHviOTsUIvkZlNFnpKH71On0j1ET4jXb1J0Ir4+a
         DO7ALdd2fupLjd+7lq+op0AePe3D5nYFldu+DIC9z38a3E1B/g8yQi4/hB7mA1RRaXzz
         Ry4PhbNzigPUDXpC/VfpNQnVLUo8ugjDgSWIaLDveGoVX3cqFXkpvW5MyPOrxsFDSBTd
         XBog==
X-Forwarded-Encrypted: i=1; AL+hErGW60jZi4Y+1BhGd2R3XaKG6aaS9rZkRxRqtxDAQdb6Dx/u6gYJCuNXqpHrOiF/4teGZwQgO329Xw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxu8KUo7J6Vu/+CQguj+p7dzpIKhuusmENf/xyzz0EngbYAgd7
	UQY9qNr40n5Rq7/2FBvq8/lAXmIytjqCH+ZYTcdUCRp4VyfTrVrD8HCFMgXB80BrPpMiYLLRzhz
	8nqGOUiUVcegmL+s7h8TQvCwhAWZ3CHyazwtilIbHcqSOQ+99vWaxIIL/ZgiU4g==
X-Gm-Gg: AZFdTZfmhFb+nx6vZrVQB1EosRJGMAZx/h5lAOuS/WcrJ2F5vFRoOiCRlZShQQeSlgq
	3D6CW7V0CF229ByT6DK1cULuR6LDvn52NC4YSLPfunguVEcB90AcUAZodYs2t/1/r1w9lr09ZWS
	JEBfd5UAtr+7ZxVsIbLNwSutyq9ad6v1uUBSmYqgDjc/pc+81OPJXxwispn5sgM2l7drbkb6ZSq
	2IogEctFCQPGI/7KO/FFFja6/J9hIC06w2lZfkchV8xxxGL/we36irdmtbHmiY8frwfsZ/ynbSC
	4nYcZFgZkSB9We7hRFlFH0rzIs0DAD3+27TeDvMEl2/1C4Jvi764wmxzjNmwJ9rnVrG4eEDJNAH
	oXuw+tBBd1jlEp5bDwO23FWcNq9+UgtwGt3CBruThhwy75ZlahSH1nTV7+XurY4RmcDxMuPd1gL
	7nYun/Dw==
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr4347331cf.5.1797844922799;
        Mon, 21 Dec 2026 01:22:02 -0800 (PST)
X-Received: by 2002:a05:622a:8456:20b0:560:88b6:d424 with SMTP id d75a77b69052e-56088b6d590mr4347111cf.5.1797844922312;
        Mon, 21 Dec 2026 01:22:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm152049366b.60.2026.12.21.01.21.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:22:01 -0800 (PST)
Message-ID: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:54 +0100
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
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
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
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX78xQk2kJrUiw
 N8PF/rcE2+/RPrJPFyPo5nchlq06RXLuP/d0aKxm8lTXydhuU7ZtPVltOw0RrqNUSXOXJPHsA4J
 0P/DLeVwISoSIu7knfYOSlDXZ6qJerg=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28efbb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=fZODfC4NkjE_dla0KLIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: R3zSDxCDfZLQW75tifZCmWWwN_YIb66Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX48QM/bW3zBWa
 EIKn/O38l5LU+JciicpGekDvlp6BbYJoWENVw9yxQeOZytphHJNv0NZ3lYNz0tXYcnzRDBLXfD0
 p4rvPlqpHWLgdLme5lkMzje4fgLOJEnfdqbk4wk+QpT6Z3X7ERHUKIKerMCVJcL9///kFgAd64k
 3ENxzf7fopMJ+lQCG92Li+W3vDs155BPIjHXl8Hilffl4BR4TATf6DUi3+/+U+yD54xxQdbMWvw
 R/3IajfFMJjW8vp8nMudt6hsiNSDeOC2ZSnz4hwUz0hGwA48EnOb4DltBhttOPubdoMT3ZPEEgS
 x/GiRbkTJPbTx/XQCgCQeJkHZp3kQ5QmlEGSA6+MTCRG0Ix/fso4XHTJqtvgHkiRZ52i1iv08oM
 /Zfpwdb1TkCGMi32egAxic6KBkpTZgEUCM70YmW3tktymLSmdDTK6KxORcpYzJQpkGaajFhUGxS
 SHy+rlC/Yf4oNKBUNVA==
X-Proofpoint-ORIG-GUID: R3zSDxCDfZLQW75tifZCmWWwN_YIb66Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>
>> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
>> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
>> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
>> scales the rail, the top corner can ask for more than the regulator
>> allows.
>>
>> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
>>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
> 
> This belongs in pro.dtsi instead

Oh hmm this is a spmi regulator.. perhaps we should just create
msm8996-pm8996.dtsi like with glymur..

Konrad
