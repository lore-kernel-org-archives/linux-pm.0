Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679834;
	b=UvUVCW+Nv0UNcCuasLucOfE9duvLeWXAQ3z3nHYtlVXwkVLJr8CZUYg/mlcZPL81rfI+
	 y3JQM6gzSOmb6zKouu+SBLiS+cKLHkm9NYTrO4nnk6osNjaBiOutbkEIf+tnE6j0pnfck
	 5hAvxrNUdoh3VZXP1KJhadgN17tiOvJmUIMhL4meVq84aOgJ+Fm1fG9TThMcRt47Y6Xpu
	 ZSfHr5qoY14wuNRoIERChtO5Sd6xwJe0QgA6Mmm3KMMukr5uWQ8wLXGNB+LiF0b0+1dpM
	 /hY7C25xFuc0qaUluJ2Vly94Q+zIiQcuZ0031QuaKTeMQOcG0gIwUQT2m9snxOLHNSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
	b=UOKfUEJ4JOD5/pOPmRm6/sBkPkM8pA9QO33st/gzvQNrfPsKPwmte4QXKR0kdfVX1J4a
	 CTlcjCWcM25hXcThhcCoUcdqZKVKsWX70SQQwGNNrn8lgzPg1SMRtG4rDzAqcny47v3Fc
	 3A34ZRnGOMSd6dJnmPGFEUs3mx3FnmtK3DVJLMDp1C5sRmizvCrJ89/2ij5L8IhrDD4so
	 ZQZ3KzUWe6S2pRRB0lmSZle2qQmqL2pmmJk9avfkVPNVJ1SbF4K5dpfnzOJrk+tdmIdvB
	 n9pgdJ3k3e+AYFhCephyluA3M14pOWlMVRZ9xZkif3arlfopFQ7I+qwftXdQilXdPxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih7WOaZT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6111606A338
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6111606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih7WOaZT
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6udJP2075663
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=; b=LZkq2Eps99vLfWri
	Ik9TUKFVOMCbP7AUSOFkRGDRYpckatHKCDFE6IvExpVnKMe/1FHsf0sqt2zp8AGn
	23SlzDrMgyekN7elfV+aBWx8IaO3Av7pRnBPKxVIVvKd7isQ7X7wxlhWBYT+R4+/
	fk9VcDnUWrRdNrQcjh5UNlcsw+Ht5RA1jh1bkyGTAzVnqvdpC8wB1Qat/v3ceBsW
	zl0TJ+KC5/qYiVdw7UMty80qAY1hcyJyM8gKYUd/D7do6PdGv5IDwU9LAtnCAfxw
	lavFCGWXi53Nsta6FQa130f7nXtHqWkh4m3hWk1hitoT2j4q/ync9g7dkwAQXQ0r
	ZJWdNQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0nbr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9524467e85bso6483485a.2
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 03:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679830; x=1798284630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=Ih7WOaZTDnuLOwNGUe4HbwiH1VKzx24nhfnzg9scHb3/yXhbIi9rBa1XK2USG3OINx
         JHKQVM/ga9eqwhSlp0/b8nk505fyn3i7gpBZhjSUVkMdbTOh/DVjYxvA3rxQB8hoeKOO
         /mI8xMARUIXvzU5YBnMdu67bHjYdNS82CyMUUldo/rcSTItDHdDrS6fYAFN5RtwwhtIa
         I5MbKWkZpyiCxXQ1fzSVS2CIQu0ptIlCPP5YLU0eHdYD21UcPE/6nSnR6xfPU6/HThB9
         Z8eHNJLKuW508nXyarQDdxMDcRSZhC7wFKThI24umxv4Ilm2PeJqvuMYI3YNV3b1OLCe
         3C7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679830; x=1798284630;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=F82HjINWZXJ/NSeZ8IYWqCXLrTmE/27jyeL6YmW5QuqZoLpKtEuygHPF3OBODfVwWL
         OA78L91rkvxL+5ZSZjUsPW/hvpVzBn2lJ76vzMhMaN1Z1mnQz+hv6F2A1HGWPHPPiKli
         VgCyLgdxkVEOe/uNovnX/6Dpib/XKy1PoeTy7cF91MrZWTVJTF1ocr5VjKdJk3sodVpl
         lsRLFXcznck3KeJmIWp1IFkfFSmmIiPjeuFUzpYR5bLa6U4QtqnRCCGMkd7JgJ0PAx7e
         Z9pZgCGy01ZRPWL5JNgipoBJY52B6mj6LHEA+mRA7UhiTOpAixZcL8CfOX//BPwYl7p5
         3b9Q==
X-Forwarded-Encrypted: i=1; AL+hErHWONVzE8dtJDd8+T7bHqcZv9RpSVfHrg2c0znRgxLeZSBW0oyjoIDtbfkG8tnJ3z4YI3F4V1bCLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH59rf3pazPZY3xnUPPQvmMwk/Phg2YoEAdhN2HYsRJ4UonJH4s
	F8oy/0I+IHGLPvQSwXrVbSvGGaOGLI6Ndcx1rmhzxRS7nEvmA06ATc02oI/qGNw+/FQErNpnC4z
	CZCTZK3EtbbGEHdKvR713F9u9b/d0Y1lBHtGiZLkljmSSzU4Q77pmlTRUxCS/9A==
X-Gm-Gg: AZFdTZdWIuOq08pTA/JQR0O2PLJIzWu1Vwj4iHQOCFI8wsjsrAhj2qY0qyF6WWWfOap
	4b7PRWbrt6T9ae8KPPmHgIvaOYGvMQBso3+UeHaxmklViRlzT6SyxDvsppNQGxvkb9iDzBKHMwf
	4oa0EZbW0f9gRZVXGO3NRV3TMymyZJm0X4XyKrhUOAMG5zikZVOIa/kZtdm6mzJ8qukHHWjUrO2
	3csUNqAfCNy23PoEXRrXsqWuNSNvr9MVTBNk2rI0XCvgB6PWDQE5iiCDjQ3Bn9xeJXQQgo1uIrH
	TWVrmXPlfyugEbyanwhQBo7t/EdqUPw3u04pNAfhVWooRvH7FbfLBSIStGlsl3FNIJQP730mLU4
	8I/7RgnP6mxm9GXugDbV/Xnm6o8NbVaoGQARiBEAMD6Yg1WX7tiStMse1S7oVmRs/V4a6oIjz6q
	69ilItxw==
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280373185a.2.1797679830153;
        Sat, 19 Dec 2026 03:30:30 -0800 (PST)
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280364585a.2.1797679829625;
        Sat, 19 Dec 2026 03:30:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce4434e7acsm344781a12.14.2026.12.19.03.30.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:30:28 -0800 (PST)
Message-ID: <ca42ab2b-dbe9-47e7-8e94-1c0f22e712d4@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:30:20 +0100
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
Subject: Re: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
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
 <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX+WTRs/JqIgnd
 W6EO2hJ2KGQMzOhDb2wk8GC3Y0l8DFHoe4FPHOLVJRwclwfpiaQ0/hJSvAXCEG35JyMAmHnaVLm
 bmWCM2mdNLRYJJ/O6jXY8RaKFUF5oK8=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266ad8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: MZ8SsFI6bM4qAA3CxZ6c5IKe_B29H_S4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX8nXlA+CX6XPL
 URd7m8Lu7T3vEMW3i+iwxHHPqvl0bS5VIOfvb0wEnTZBRhf6S0+Uz49JO6IoTnWqiRv8taP9Jvw
 vDz52iy1KxYcHCP30v3Cr3yzmSKySOgJNbCB2ckOJs/804Jbb3gGVPbf8s/XhFgTEgz3tKI0STC
 bxQD3uPqiX/CIChFx7f+11CM4OnXzJzbdgBTizmHVoNmP8R5S0MF7KruskmpIw2WiyLjNkd0MJp
 mbY3RRHKys2V4R1YlVio1vetlmwdb1JBaS5bW+28MmcaS+fDY7D9t4Cfb7hBrs0EPVZfcERVTWl
 MGhOzPQnpsBNLBb3hRUNtS9E4zpno9xKPwB0ksB1ohJkgGvEDrYQ+JxlshtD16OsSW18Ubt46AK
 aAkuliqRSKn4SqP9QgBhBTQEYan9NJAk4+wgvhLI8fd6s7Qtr1oneIg+hfUhs19CU5GYEPPe25z
 uc2UoVZXhDQ6RvUAWdQ==
X-Proofpoint-GUID: MZ8SsFI6bM4qAA3CxZ6c5IKe_B29H_S4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
> fuses its open-loop voltages. Skip reading the quotient when the caller
> gives no cell name for it, so such rails can use
> cpr_populate_fuse_common() without declaring nonexistent nvmem cells.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
