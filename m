Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845092;
	b=yL8OEMpEU/ZPCpl0Bd3kRKhzAvticAW91w57GBkoWKzZ/lRuT2CMS5ShZ+l4/1OXIy/9
	 cYQK2fgGWXxd1Vl2k+fBn1zzQ3x4uqPInJlTlpImNwn7kRCWKc3dJRGIilyvt+wm5MUsv
	 bxuYtgVFWBItpnuQLE81AQqoSRSmLnysGjrXXvzUNYixH6ImPHIlaBoeoC5C4qbmWsu6u
	 wmZUXKZm8jntfJhcWWs2sxMecl8kB60Rgy7Y17kuVGXt7g4p88EFOaSHSvj1haheck0VS
	 drYhNSSRp2+1friABTTl652ezO6pjWXsa/whjYQVsHeTxEpY9rxPSIGQZa1Mutf89dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
	b=1v6tmk3q6V92trzTJLk4qa+UoJ9EG5sF+4jbn+P6FYHOMmkJAvhftfB05EIAfiOxjpXR
	 X1zM384dR7r6Gx9phf5KcapTd5+LlSj09YY1mTxrOMOCl+kQH3zRY1tJfpPzmOM5wes9X
	 t3cFzrIMkPyV5eazJsCQK2TnBU4UkHO/zjgcCUewZooI5WD2mcVi4deaQp4/s+aiF9Q+H
	 vqAa3E1P2EVlkHfFaN7E212XupIUvvygRP/ipJ0CW4SzeCFN811Zu2lGgfj1XT+PDEjfs
	 06ys6g+CYuJGK/UoXX7hB7dtmaN7UiIxiEwsnbOZNqu9YF3GJKO07Egu+/x03L4FGoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KbyxxhI/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEBjgTnA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F391606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F391606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbyxxhI/;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEBjgTnA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pDGb3784801
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:24:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=; b=KbyxxhI/1NXvghG/
	UZY6us0sRAPL2+pLW3OsVPwUrfaT4OlvF4Zf2756wRzo1HWxNbL+fjAREsCrn8FK
	xqjvUgicwSedk7IikVvUqkF42MoyqDWM8O9b2w7/r7dWUdMVQuj0LjGTGQP0AYMU
	um84IDIcoxBBm3R9NugncRwA+zSHMxthlMMYbZbYJanF5B+jCDHlm7vfx0v1qqEH
	bkqE6fXTJQ/lk0HOYOyB1Vx4TPSHBkPzCo9HfT/lwTeYPXdGCHw1gNfH/q3QxEUc
	7RwQYhiTm7TTiqFUndizilLVcCXwlh+Xbwgrg5/YmiU59RGz1JN5U4azHzgted+C
	Al7E3g==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2agk5y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:24:50 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9248fd176c4so2406786d6.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 01:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845090; x=1798449890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=UEBjgTnARw6R66/0IifQlqIMBgufkkEJdlqBUmJf7LBQg7QaVg1swo9AQxX35dI+fV
         hBLl8Cs5f4qJO4UhwviGjYXFBUCToTJZkzKwurKXQJJ6jQM35xj6077hymhCxXfuWZvj
         OqIvQ10QBAD/HpE6dfZC9H/7HiMo+lv17JsB/2sHdNd6Of0VoL+zSSWsRWxD3gwtm+Bh
         K+Sx/em8w3uDP98wYw/Dnn0qUZEBLMXQWloornBlwU+dMbySOUswwf1CNKkk3X1N3/pL
         kK1SAnDGGBfKM2xaMuLwgmgoJuDXoSlFVsH2gRPWSX9wfBBjrBSDPkDQFKCDX+2ATBvi
         FH6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845090; x=1798449890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=CYIemGqZtznXuuhzkcjp5oGpm93xN5yLNdhhxP/TigVRvyEMD+zM5wvXJibRB2qA4f
         rRZuraiuAYbG4rPYHXq140Ymfd9MuJ/32W1/X0EVcItU93gpdZu4GQhdfLkvcutxUKZl
         K8kyJ4TxeHEw6DbzCq4wOicbhKSHaCKxy5n5gYgBCZpMDGPQwnho53xD2M3v5TeOF2zm
         1krcHFoQuA12TDTL3YE8aoDGB7h/zhYeESPSG3dG4LyyKS/M4UFN2bQR7iuDFzcQnaoc
         uAVBS5osYRDSqQ+F1Wx+ofLhMoExSGQYpNyL7YS/AMsaetA/f/yj9Ga/xQTMN4jEhaxE
         Q2BA==
X-Forwarded-Encrypted: i=1; AL+hErFhu8Z1tqfUsc4blKvHvBCmrDbo1Bz/nLTW0+sO1zNY+zkCj2QjNTswCgoNgpv8tz19So1D/jzulw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOlE2uwZar6IjOhRO0ZHPVFNkZOBP4WQ3yB9X5EBL5RcD0bSDW
	5TqtMdhhh6AM/ObvtslU0MDBR0bx+gRutnCoSRcqH4/i5WK3tk94Fpg8XTGrSd2vgjpO3Un6l3U
	VtzVJVZi7+vbdY3VbBgKkNGn9M9CcfHYzkxwvsNZWhcyqoFTNV9XXJTpqGtjvLg==
X-Gm-Gg: AZFdTZfbHyp0qxQq4Mdg3N9fWRj5mG14DWBMcqHGeAGPrxh9+VyTsIvnc6qnHNbW5Pl
	nvB8OVNHjBWYwjANtJAEX6kghedCE/tHjZ5EewGraYxj12WA1nXXq9JAUbO1g/ZwHymFA2qGJ4a
	qDjRSHJmyDuYZabcT38O24fubARlYZh75riNaihNTrLw7Pr+yIrBT0xSuK13pADD5fAlCpAcQWa
	KPNwKSD9cCXNxwKoCDkxD1CZliLI0+OmDqpq9+BHGFrjFRNDIuFLfchpwpG3TwSAqO00puFd4+a
	oKCw7zTBdb/qMjt02jeM2VnRvfWwlpNgD3fn3wc0JW0xZ7yuS6WFdPWptMOnAl51wLQa2mdCY13
	iaOx66UJ8NPhvrjK2ChXNBY/ApODUZVL6wyt6Z8OPLQ0xJDQ7nCAB9DCiK0stDoZke4idvOF2xl
	bIyqfYHQ==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086801cf.3.1797845090082;
        Mon, 21 Dec 2026 01:24:50 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086131cf.3.1797845089405;
        Mon, 21 Dec 2026 01:24:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm159421666b.54.2026.12.21.01.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:24:48 -0800 (PST)
Message-ID: <73a81b6c-0ae6-488d-87a1-ec78caf744bb@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:24:43 +0100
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
Subject: Re: [PATCH v16 60/70] arm64: dts: qcom: msm8996: scale the CPU rail
 through the CPR3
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
 <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1uo4WOgGeaqI
 fkFazCbZ0u85c94YT85ZxCO9gEbOx4BUS9I4g/mZOiLam7Vx9qxidwnhllnEl/8M5CVU2XWUKOH
 7qHxaB8XwCdCtdVfu1PuZkaGVZJgQrM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXwGLF3JvAsdC6
 lxTWzSgtPp1pezvUEJsTU7YO2v4uEWxZ9egCQhqi5SR9ET4Q7TwEqEitPdlks+w9TG57i/XbNiJ
 oJZiNKhiJ35NlQbdrS67MRYsrvZ8BH9FCMPe5tD9HOI9/zMdQQXPbZ3F4n6ykQwbVRoWZppcknv
 qQEy3RFeIyvjnFd1lDVwkWnzEqPjqVpWKQEHLJK43BnJICU+FV6L33PVsnZsx2jbDmdGJ7ezevY
 pgbDM9P9psgmlC11UuFwL6PKbCaEzpebnnNJktlrLZ/NWoAf4E1ldUpBK3lIVAu/tDqhJaPemVS
 tNHTxW+qB4DDkYpWe+zLypER1M9SmG1DAJc57LHsHRwJWukyaTL6NFOBT5rjZBFKUtMjNZHOV5X
 uL3p+wopRsiVIXDbP9IZHQMgCILkTrDVrBSYXW2HNK08nU7sMZUsNqAnCZ7/o9VS6+wJTA054mO
 SqPxywtLMIbGGnEz7Nw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28f062 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=zaS6FyYYpdT9UCeoIB8A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: IeA2_EvYWyJVnQOayp5lDQSJc5Tzvv6F
X-Proofpoint-ORIG-GUID: IeA2_EvYWyJVnQOayp5lDQSJc5Tzvv6F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU rail stays at a fixed voltage whatever the CPU and fabric rates.
> Several boards also pin VDD_APCC, the SAW-controlled PM8994 S11, to a
> single voltage, db820c at 980 mV and the OnePlus 3 at 1140 mV, and the
> MTP and the IFC6640 do not describe it at all.

[...]

> @@ -816,6 +869,316 @@ cpr_gfx_offset_voltage4: gfx-offset-voltage4@207 {
>  				reg = <0x207 0x1>;
>  				bits = <2 4>;
>  			};
> +
> +			cpr_hmss_fuse_revision: hmss-fuse-revision@13e {
> +				reg = <0x13e 0x1>;
> +				bits = <3 3>;
> +			};
> +
> +			cpr_hmss_partial_binning: hmss-partial-binning@13e {
> +				reg = <0x13e 0x2>;
> +				bits = <7 5>;
> +			};
> +
> +			cpr_hmss_redundant: hmss-redundant@24f {
> +				reg = <0x24f 0x1>;
> +				bits = <5 3>;
> +			};
> +
> +			cpr_hmss_aging_quot_diff: hmss-aging-quot-diff@221 {
> +				reg = <0x221 0x2>;
> +				bits = <6 6>;

This will need some sorting

Konrad
