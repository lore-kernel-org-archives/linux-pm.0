Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843550;
	b=a0FBm7hLVRkgJ0AYJrZ5n6qT61IHXij1011cKsGfhoWn7PFssV13ffqR9PEdo3TF4UWE
	 cCRGS7REjjHPvCI8/1gOQyC6au9x1/8DsXVz4LTFHzwD3gELraobAIos6Z+XJsEMMJJwl
	 6IVwXQuo/NRIb0Ip8PUIaCRZRu5fasktGl+cDu3iDjOcttmeY30S7ZNbbckfWfiGX+3sn
	 ee31u6sUOXwE5EdCsHWAAVsFssX8fJ0omVyhLwub5jh//iA+TIAHCfeQ7h24Rl6XyhlpT
	 0jX6zBck8wOkh0jj1BHOIQWOYvypTaH2YGiissx/tyupXgkDb4NFFwcefq0AF7ngDQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
	b=YYpr0xOEpbkSaomnhMVr2hNrEf5wW7t7YBpynsBJVg9FkyG48lzlUU5fGgjpKHc6W4W7
	 ANoBWd3yUEBHQr7nj10A5QPhdNXSd3hW8RZy9DI51FDB/OvsRxsX2OfKU3CWLViOEzmC0
	 otSO9XcQU6dvc5OrvFLqSWiL8HDg3UUbCMlDQpJ0JtqfaBgxbAf9qhp9fXkLXxmzpefAg
	 bSUB3NVjvYy7WTtCmu/OL89j4QeP69Rp6XbD8p6Xwi9eJQOMiH3Wl/Apu76P2FNJo2XP8
	 u/dqYmGs/i65RPuF61jcl885BlDizL4rWH7eeECemUKKPHahB00/6PNjWYAbHHFXt1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTdxPWOZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EE0606A334
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 08:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44EE0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTdxPWOZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jmaB911371
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 08:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=; b=lPjkkr9oXwsUZe8h
	B/KN8zU0tvpIRxF7umIbyzMP12q+hIczsnBSzTlD+1f3cENr83oCQKRfDvv+ngYV
	/RvXTWlCuiDfABXANwTy05QtQJVOqiPuvnlQqTCgq0xTmBnzAiG9/yLJwly+PVIk
	Zm2mkwUSBwMyI4ZVK6Xe1G6+0O/5PdD0kS0rwwkcgbgKvE8WYlN+6mwXgFxjheTb
	hHu+eLcE3UPGx/RNE9w7SYPStngsoZYKIoztrYruSxBDGMGqJadzzlK2AYxZl4sS
	85RhVfrbdhfJzwdFz9mxkemlifDplndE+hDLBFoGzk7dZ0kB6ZuHvJi0KECONNKH
	9mxFnQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx81u0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 08:59:08 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92479c6cd5eso7851786d6.2
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 00:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797843547; x=1798448347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
        b=GTdxPWOZwMQ7d68eSZnKteShmEIQp/ljtQYCGejkC8D1NOhC9fwKNkMUQ2taLhYLFH
         x02PN5ntgq4XIRuL1YUMYsRrtUyz0aKAV9BMhxyV/z/IRRqLfhqQGFjrNxihfsk4hL0/
         l5V4kzQvzfKJOqysCQRMtWFkj209Q30WuD6C+nGmkQYfy4sjEFubeh1VRZf7jM8P4g7m
         C7mNJDLlQD9k0DdsSexAkuFMmoWmlvsW5mPJkADiHWot/flNHB2oMUOFYQQ71QcqfPZs
         qIwOc0o3+Vq0z14jsLU3VwXFzsePKkGPSc8bATp5epZ5ONkbrWXkOvAol7RbFALggShI
         751Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843547; x=1798448347;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
        b=SvvPa1bMcrwd5sKOAToddTIx/dpdiGhisaO8LpmLLwOBfp5ADQ2Tg5PAKbl0uzh5uc
         exqM5T0TPle1PlSjrjR7AZeZC8eaJ55B86szEOR+h1TSJQ4wtB0jYxHNfPS0k2RbgHhJ
         nryZehPuuywasmx2kSiEtC/bHvTYq/nIHshrqo10fnao9sjNDPHWV8tn7A4CscqEaPxe
         mVH6y7LeKtCQB1Nx4fzpfdDCzmzHbIjH6e4BiA7J0ip4jT0KZ8BAYoTmuRZO1JfhgRyu
         7IadI6NTqskJW8cC33dXq61MjQ/ejuWNuyauisZ1DkQT/JeYRS4QdKNl0Nn/L7GXS2Dc
         5cGw==
X-Forwarded-Encrypted: i=1; AL+hErE4HSCkSBjeaW3NoeYz0ZCDBcz+3gWZfGxOmVZ3lsbcECu5QCyVswnXuzCmnIOz4qJVM9RA7Q8VdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJeCknnCPDJRhn00H/XFx1ByWROf9ly/L5FKLs4r8wpuFszBKu
	w9e78ufnah6ba1t8WoI1z8wMxhMvsnTvpDyMXuvUk2Y8kLa1xn7lD9ZezgBWIFAK+uRD2HiNLse
	ta6hM8CgBuhg+L5Q4Y948MtefGl5OOjr7IFmNabXh4GTRgUcWdY0H6pKpFNy3dQ==
X-Gm-Gg: AZFdTZcgbOE2snZKz0HiMarj79qqlOmq7krMa6pY6r778QSZG/xg4l3Qs7wd6P7LsLg
	QOthbIWhbt52PI/c656rkzgtJyj7KzGuZyszRhN8+nhdvxCV2+Ys5KBljhtDh+TO14JMje372AP
	QrtK0Za8uFXLc1R/CSD5e/DaxEgy9W09Nk0RDHHGOE2XlL9CqMCJji/UbknHTvAyf7ZcynBP2Qa
	+B1CeunSlV+GP1qxOCPPQv9Ecfd2wOKn0LD5oJl6hwtnB5OTAutxBTqk1zrhHH34G/vWf/NtKfM
	pGCKW7orqumQ10uQtSS9ZEi12h7mRBjw4clLWUCFbgl5jcDnyZ4pUL5fdbxnPfx7cBrrQJ2KZL6
	iiEwR02twIU35wKdcq6sfvYbvbtg82uKsvgiQksLYgMzo385Tk3CgQuXeFm6a7wumHzO/I/0xKU
	Gg5YvpaQ==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr125171611cf.3.1797843547428;
        Mon, 21 Dec 2026 00:59:07 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr125171301cf.3.1797843547006;
        Mon, 21 Dec 2026 00:59:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de26sm160027666b.77.2026.12.21.00.59.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:59:06 -0800 (PST)
Message-ID: <8843ed29-a5dc-4954-93e5-86ca96b6af42@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:59:00 +0100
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
Subject: Re: [PATCH v16 54/70] arm64: dts: qcom: msm8996-oneplus3t: use the
 MSM8996 Pro SoC description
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
 <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXyI8oagf77oG7
 7VemuW5+sy+87T9D1g6pZlKJXAxxTfNoAx8r86EcO09YnjowXQ+xhSdabmyhmX9iZaILX/dmgTP
 9JIz1YFUTPkc2G9ZAvroXM0JCy50uoM=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28ea5c cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=9vQWrh8b_uGCweR4CpEA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: IV2pQ49fUREmia5wVb50inLDkkmvbrqa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX5pI1DocZ17yZ
 ixYYHXMuCKtQV9xLn2e83KOgjv4W+cF4AObET/hsocGqoCaVjEW9AEeXqjS/dqhuxJBBPKbIHsO
 ZtsE9eqnuoyh1gMHEcjxrcRnwdy8x/USDc9AXjvjHWe1OT3TtBqgzSxusOMDbEDc4C/SbtMFap2
 j8m+8kaX3jipWecYVYaHQEFF3SQ9wCH9JkdzAuqc7/EHtVPUmUxpAVP8VBIiv8uQXHcH7V9Ql5M
 75gUuzaU6Fj8glmBmQ04w2Q1sHmkrCpoI3q5MwtmROd+ZmY0iUFH8taoYhIXORm2s0vMyoGUcUI
 up+aiNoC9h+3/sx4aeTTwvZ2wBQZFVR6BELc9WbyT9WhmLFATdPFAxCRlZeOrraFng1DboYt2vf
 5RHNtBa4aq0NcnMX+Z5ptH4NasIlrJrnKbfCKHDM2Vk7o9nTCpiWrypZnoFLUu8sCoy7XpiMmlz
 1hE8p8Qf1mBn70Bijnw==
X-Proofpoint-ORIG-GUID: IV2pQ49fUREmia5wVb50inLDkkmvbrqa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OnePlus 3T has an MSM8996 Pro (MSM8996SG), but both OnePlus boards
> include msm8996.dtsi through the common file. On the SG SoC IDs
> qcom-cpufreq-nvmem puts the speed bin in bits 4-6 of the supported
> hardware mask, and no MSM8996 cluster OPP has those bits set, so the 3T
> ends up with no CPU OPPs at all. The non-Pro CBF, GPU and CPR tables
> are wrong for that silicon as well.
> 
> Include the SoC dtsi from the board files, as the Xiaomi boards do, and
> have the 3T use msm8996pro.dtsi with the matching compatible. The
> OnePlus 3 output is unchanged.
> 
> Fixes: 5a134c940cd3 ("arm64: dts: qcom: msm8996: add support for oneplus3(t)")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
