Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326828;
	b=KQV2WDG33jsE685/bR6WXf2yR6usnrukyd7YBB+G/f68G7l78X+EL6iq+ceijNrsFTNV
	 XzrhOHTIC5NvhRz84kRrP1NsaKJI1Onzn6vfGt1MOyvxiQsLbOTRUtRELnCOXVhPo9LrC
	 O6y5qS8DqGAb2kEdk2K5bcQv+1KkBfgWGwwaA2WEwyNAT4FwjUlLOb7lP7VbRllgONzry
	 GJZeu3KOGcdJMmOADSqDmDbLR66iyd+FS9X6uxYu8/JeJPyI7jSUgyzVm3QQ0N++hP5e1
	 P0VA/JLf/+AFoQn78y+IlnU8ytDbjMjdquv806b7+FSCjZuhJuGllEr14C2DYY3zlLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
	b=QdPq+zIk0ylwlNO9l+PSJ6LykW/ZVDwbGNLuWOg+XYKcqW5EjhlJc7+Zls1VoxkFl7xL
	 0qhdmtfpbcfYBZgO+TUNN5zPdE73aC2JZNW9YPyd6vdg/CClKDJ97ilixdpp4C144Fyxc
	 O11T72PMyYaAXjsLS+O1FJ2r96u89wZ5KYnp+OsTSIZrisUFRiad/37paHB1v172Is4wk
	 XZ0BTEEVc2bYyc+kzDShUiFXOzIvD26xU+TX9BdbgczrClMNGYmepWmwuFLc01mNYdJ2g
	 UwCT9BAmJ0GCGbQetjXxmxaL6ivVQ0RJc9vNnGLjg8Yinn/tJgo/IgZRtFKZ4kVpU4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4+4xjsB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70827606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70827606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtBpXbpf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V4+4xjsB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53qZG145788
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=; b=DtBpXbpfaxtdgFO1
	8Ru0Oo53uZXV+mTQe8ZvpMfMt6RZnVE6j2TF+UxUgfc7RSzwSRG8greuA+42lHYq
	BPTJGKIxumTxHV//z172f5Ys5rkjkc51CmLsW0Xrde6ROlHJPO1m56ExEql6lJRs
	i+3B3epBTYf+tttZYFkOAx9C6ESfgVYBfj8PTEQKctm9MMk2+wiLeDQ8f4sT291O
	r9pXIHdcmxQOkTujquhulG7QYNNLcKGSXQ12KOYpTaBUWDCwmBW3QsgMF7UCJrC4
	3nt9epZHS6xWGazV2bWxNnKwIEhOGdPcQ0OaD/WrP6gZ8kaFkMoEL3Ao31pDv1WH
	XTNM4Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh1vn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:07 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1329701cf.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326827; x=1797931627; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=V4+4xjsBZ8rXoLkZ/B7eFLpKWo7HUGBl2IFcfZrNBg/8hAUtEE4HBI0LaX9b6FK9Rw
         e76v1mhzf43OQP+nbYKIOr6YirWVFLzSAaL8ZdfkvuVVuJLEGYe+klYrvtOKFaox4Dxy
         YmfsXq0LSrBCnA+X3A8WGBquyxAGhZ2FCUJar/39jbD13Tw9/1yn4ULdeh9pMEbDmePb
         qlFxoZZGfnSe2/1Hd4j32Uo/yRHGyRXoDSWLix2J6h5lyMS6sp7S84IiUU2aP/jX7ZS6
         poeSi4SZNaNFrbZATJhTLQnVI4YGrtm29t3gMdso8e6mprAYqO/dBqa60F0fMeL25z4k
         4pHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326827; x=1797931627;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0GJOhd9rVQz2PtP7XSU8TUOQkwwL34MosaJbBJnTyA=;
        b=X7bp9vBfrax+YdPXlEPALSOnuah5w3DtkYDm3HmQJpYlGfpGhYxECedW697mlhPyqK
         JQ8R1dgQ2OHJtHlDR+s947Hv6eGvGih2wAwRxivNKxZ5MCLVrGoZMiCEAjO+xp1SZUuO
         cLSpo5xVhsDsqRz6a45uCkcVi3Nz4ii/sIJ0xYBb5cJoFRK9DJ4b3MEdPdoxa7yBCQQO
         vazPbVkwuZVTfvPcE5krYRHEWb8gMmWV6Vv4tgdPjDowiM2I4FGlMitoLQcu1oASETUc
         ksAPBXcrYvoN4u7wMTALtbdLqQipD3+7ZGHMaWzFpSPUGeASnSoP01dBGmjKmw70QZUE
         sOng==
X-Forwarded-Encrypted: i=1; AL+hErEOxti6JqZkDRS5g0zOteUSmdO+qgDVXav1faWB+6vJbnePKfAuDKA63Iwlr/73F039O8BRr4xDZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+w41XOGTqwxttykz/LMHOTFLle0XXzf1C5RR0+jiGQ70vYQPCO
	r7q+lD7OwpJjEGTGMT43EZjCwdhdXi+S42x6qNu2lzlYBp7kfkJ2bCchh818zvJXddN9+MiN2Gg
	yQDboeSxt9Ko3Ckk7tu4zPyAbHp4W6Swzu2q4ISgUHF1zZVRUVityG0Vi8hmIMA==
X-Gm-Gg: AZFdTZeX3zNSxC4Oc9HkpxZQ9MF11iETFGu5h4ci7tlwHS9JLhyvwiAmV5H9Hf+tdg9
	NpzVj5i/vJdiuPHRcRO24nXTKrQ8wRJbZCfhBx/NWFZggLtS3gZydSpkGVD3SShOw0oHnVVivv0
	lPQTK+GFjLGULzyW26JOJ+VigilaCVSKVps54YzQvd3nu+a3uiS3Q1ynFtJ2HWMtUxUV7iClNkJ
	CZuA5Ug3qGGo4nfoF+szKYAfPmrZei+kfVBWMq/WQQblc0ZDpAq4xQWSb4icObl0zD4DhSloUE1
	k87oPjhL8FdRw5mFANKDax8jXJImxysuus0iq5cXhrtye5T3xdRmQzEadNSRAL0kduUE0CMHFxr
	HCxIJYzmqz/kYoZpZuX0xjRZttF/nslXC1/BHQbXjotMLO6DZADA0I+lY7C/IfZkWXBM+vH0=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218541cf.2.1797326826816;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr24218051cf.2.1797326826308;
        Tue, 15 Dec 2026 01:27:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm35863466b.69.2026.12.15.01.27.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:05 -0800 (PST)
Message-ID: <55bfc221-ec16-493f-81a8-645ef0eb402d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:00 +0100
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
Subject: Re: [PATCH 10/10] arm64: dts: qcom: sdm670-google: Enable fuel gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-10-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 25UerW7DtR_hrcHSTmCV2gVJVzFFssCY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX5CG0ikyiiGaI
 CNzxcUKF0fTaFEA9+oFiHW1bOlPRPK+/S9Mvfs403HufzxCT6sE4gVey4IRs/M7QoCsDU8Zr1lO
 jEEjtbeBhYyXETR06cZgoDffcEOqhgYPwL13ZQ9UFwJiArD5quvuKcFcROPvqNGdDGfrAIOE6Wb
 4CSnWVKkQ6yU0KERBCqniSmYJsiJWgyEXJdDGtGfCuFPg1YmZroJMB8uCaTtKnmzVVVrmw2gdMB
 KtaVp8lNEoyDPp62UejXidQD6giNW0G/YiMgCjfF8O33AQ/CQGm80XOw5Q5eJjzHe6E+vgSmFoN
 S50di28xuSY/nKLXtjMgBvvo7hnq3Lb3Tcss/pANl8mcCllVlMFLNCDbVy0RDJC5XS7DVbbGXOr
 wINbMpu/pGtF38Oq9DA/zQe16QFDMFUi1lPtYAwHAQ5OALecHXi9wOChwYtoU8/bEVbIVnLUpPn
 KXA23DU34EAqbDuCflw==
X-Proofpoint-ORIG-GUID: 25UerW7DtR_hrcHSTmCV2gVJVzFFssCY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/HrxAilrnVh1
 BJlXjrnDAJpIi1RGYKskx+mIbS8P8STBJOlM+vEdl1AQU55e5K0+TTfMygln90d5xCudNTqnbgL
 2MGMvhb0CWm09KWStmkK6lNS/KzyxWQ=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2107eb cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=IhuqfWBl6p22UXEeayEA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PM660 fuel gauge on Google Pixel 3a (sargo) and Pixel 3a XL
> (bonito) with their NTC thermistor coefficients, BATFET current-sensing
> configuration, per-board charge termination currents, and JEITA
> temperature ranges.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
