Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854945;
	b=E58AP8SZOAyRQ7MiXzmqwlQhrC2y6NFZCseKgfZWVwOyfx2NzsjiF/TIag332KwOaATP
	 UIWvqLe1B0iho6Y8WN1XgTC4S/6AJ72WmtV2lXzJhpIuSXtmgzEGHjdFl5clyXY4AaQZ9
	 I8tL3cYHXDOJuOG5udbZzdeFCSSzeBWTUgzY9pSukRiGvTTYOI/KvFiMJ6Wm2LOrhMR11
	 Sj+nBytvFaRbQYPHkrLPHaAUnbZ2lutR4gYs63jf7TBOWsttxh53w+bt2GWohV3gAtW9N
	 yPyQwoBgeCu8b1Oep5b7DDDlCimXoGqH6hOhfKdO7ghJOmZV1O6Es1sZtzgcYIwjBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
	b=ALUmFqosMJIJoSJ02pxJgkddfLixcgM55FLhSB6oRN0ZQqP1N+dScLBfTC7+xxCS4hqE
	 HWwNFb9C2sqDm/HEVZEIZK/scrslDawSH2xk8EKdr/gBDjWjSXaAj4A6Dcm7R/gJ78QiV
	 GzSLDohg7wTOV9lwlYEZ6kp7TIyq2F8sSHsQJh20ocQWoSkRonZG7qArBM1ogXejdBQaN
	 8c0tqNse6XkVqwaiCa4FJfkWIaEi3cfgA4kIgfi7EDqNlaHK7AGUOIiAFHJaNXoH9GQs3
	 dw0CVk2xrjLmgD45yDbQWPHdaN2MVvU8iK+mTnpP6BtU3ytc3PRRwxewO1Jspw5TGmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUnfIa71;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1pVrt4S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF76606A333
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 12:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBF76606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gUnfIa71;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1pVrt4S
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVM0G1886895
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 12:09:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=; b=gUnfIa71tYpl5N5T
	9S6GPApFCbeyv7ZdkF+sZvp7qd7Q/Ba6ENyp7dInLfLrQv+wg9ZMvxgQJ88Y6ctZ
	saBDvzQ85YQ95/Rl8Kvlee8pe8JZcSMzDFFf9uKKS6SB74D2ATNcn2MQL0vZTpQ6
	rvqrF8PISNsVU/fA7wf3SvJY9Yp56CIDGT2lhuGPyuhWoXIXLFzwA4UQaHAKkTdp
	+8e4H5rux9jwzp4aitC7aUez0zHpXHVQnaybDKq5R2GGx79GTYXr8lbToUkX/Khz
	zuxh+nPdQTmAO/HSO3Am2DRK8FItgRIweVPFxU1KvLOobvLgY5xY030i4pQbcJij
	t/5uzw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgkgv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 12:09:03 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db0636d859so157336137.3
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 04:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797854943; x=1798459743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
        b=c1pVrt4Sx3gH3b8PNEFNx8oLXGNGcaX00bToCClgtc0vLV57pB+S1ScS9Ql+tYqD7V
         PcX/X6k9rcUPSWHfRuNIelqkJC0UUKbRdSkMXntS53RVS2BFqAZLP6KFWGp+mH1C/ON5
         p8tVumNWNRa5pEC6p5V3hCbakQ5U5Ho7m4l5wyDLxadTn+Cidz4Ri/MSwFNiwiEr47tJ
         iUVv6jV3xOUC0GXS+lWr618XknrqhwqjxCIiUwEPpyqqNM5JWve72VvL/OC4fLJ8y6Tp
         ODbVVm11IkFU2TK3sAeHDsYiCwhEHkt1MDMe++B1hDc0mc4GAIsaJKj/xINZUZomKVug
         kJdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854943; x=1798459743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRndWwgIwrwaAvU8xMcWW8FeommqVUuYpWpAG8JUnTQ=;
        b=xbnAytk3skAzvUefruj4o6CS2i9nsl2+WX7AsqkCOSq1ICFlMfsWsLTpEDoh6ixfAk
         IjRgqJb9nSVmsVtHx0KYqJT6LaW+Kl3JNK4p3kepulomuWj/UGn7wf5OCrZzI0qrIH4V
         imVhiv9qUtoF4UzK3clWr2zwj0A21PthN9dlAqCdrW2FBU1bsnbvx/2LPgv9crjEgR08
         gg58dZRMcCSdeFLGtBwwMcx1L61wxpcTEe5cekl3Kx9hf06WO3G0ANIYkLiMeCIvgwDv
         Ewqlql31LBa6Nuegst3ZzV72f08Gd6ZJVqOly2+Z1owbqx5Gb7dsBTOfKgMHdlO3eQdS
         8kPw==
X-Forwarded-Encrypted: i=1; AL+hErF+eWqQmLcu1P22kNX4Pj4aBg4JMdPPvMB8eEK63XTLSxxKozVTqUWZZ1DptcGkRoCW/ZPGN9uY+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHM/MIynYpMs1frrXP96QWguGFDmc5WnX9T7wzdl4HZloatV8rN
	e1s4eniiSN3vLajWfDtP1HdUH4FIRuQNfRs/W/Uop18d55dqa9hpn7xRZyQ+lWDyrSFGqo/iwjd
	WIM9R0NsF0dFdPzKtFDeLZ85aRyJeoMIyHLIrb9kUJ8HIAa0MyKvFEAL5EJYntw==
X-Gm-Gg: AZFdTZcpO7BPK1Qt6j+m9/joMlhU3kHVD3DXRnqsKx/wT70vk1dgO5BFbej/FxMItWl
	/u7zJXz91CjUM7B2gk1Uyb1P7gkF7rdeLZfQ/1I2G6M/tTHjWWaF+9Q3nW50X56VQRFlENbMmHM
	qDJGR2Q3NUAMdoQuvgGUwvumDDNetMzmJGvRIsWg7OlfPxAzazazozlFtn/KoTqfnNK55hyQfjH
	DNj0vY55Gl1agPitJkrGdtZiyeC/zK45CvHC74EYVFnOMMD6xfuvHNw+/GdOhAN35WhFT1bVY44
	P6uAs4z4AOblGHPqbu0JIfQVEd3FhnZZRmnckU/zTt3yayHbyUpGUHOQUyAuuTvMZ4082Q5hokG
	3gfVDJx1IvDsyBbh/QhqQNdwJpoLIk3m+pd40bsChbTXFgIAuHAE8yvUdLhlOxSYHjG2cH/EbC7
	x4Xpq66w==
X-Received: by 2002:a05:6102:8350:10b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd9087b2e7mr1791589137.3.1797854942998;
        Mon, 21 Dec 2026 04:09:02 -0800 (PST)
X-Received: by 2002:a05:6102:8350:10b0:7dd:7e22:924f with SMTP id ada2fe7eead31-7dd9087b2e7mr1791561137.3.1797854942540;
        Mon, 21 Dec 2026 04:09:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1025495a12.5.2026.12.21.04.09.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:09:01 -0800 (PST)
Message-ID: <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:08:59 +0100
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
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Robert Marko <robimarko@gmail.com>, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org,
        viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com,
        broonie@kernel.org, angelogioacchino.delregno@somainline.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Konrad Dybcio <konrad.dybcio@linaro.org>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-3-robimarko@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201213534.343361-3-robimarko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b2916df cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8
 a=pGLkceISAAAA:8 a=C5EPxrfxtHPOhalRblkA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=cvBusfyB2V15izCimMoJ:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-ORIG-GUID: kKNDTcOjnuA1xX3oGPtI7EUKuHfBtlLX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfX3RRVlcgOD+k+
 3u4SzLSGvLVGFvLBB0Txj12F7X+QEtaZKOLlHnZXrQqKtY5igHgo9RhmjWUQyxrnTTBLojO9XTa
 ipagx+Rhe7csQwIZRxlKRcjFCoCianp/J3MJsKgwgxqjRw9cgILfWCE+fGzJtnS1TRKaqMA5Gax
 StG70NOmgFcXaSWNBxhVVYieadPq8pkV7jxkbItiQPtWjQwTrE4ym8uF7XVlDsMa4ZyhhC6f6DG
 dv7zbv2YO8cct+NwnnVYvDkUELGr1U0NmeVV4OZjfp0AIf8HKYkfnWf3I0ZQQp4T0JoF8aKCL5y
 ZUoUs3vv+rvP0VPvXZFyPOTTeLMeuxtHJg0z0tS8UED5uDn0WqOR0L7JdtROPcRAeVOinmO6VUq
 v5KiDEbTIDbSyQBMv5zC4zDowKonrfCOXE5VIIDyn538L8QGUb43GlJBVc1R1HLlcYsec1/ynng
 SvcLXqaomW4idwQ2YKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMCBTYWx0ZWRfXw7VoO9zo/fSS
 euRP4MG4rM7zsDedpsB0GfzwDH0mnaQJrXSpHKF97ez0LXnkjWn8LNf4jbKGe5Ff7Xp0kwDJmon
 Z4XaRCcszWW3BBdOcZzioYlUUQvUkU4=
X-Proofpoint-GUID: kKNDTcOjnuA1xX3oGPtI7EUKuHfBtlLX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210030

On 12/1/26 10:34 PM, Robert Marko wrote:
> From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> 
> Add a power domain driver for Qualcomm CPRv4 controllers. Read
> calibration fuses, map OPPs to voltage corners, and handle CPR
> interrupts to adjust the supply voltage. Expose the corners as power
> domain performance states for CPU frequency scaling.
> 
> Keep controller and SoC parameters in descriptors, including callbacks
> for SoC-specific OPP selection and array power mux control.
> 
> Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> Dybcio.
> 
> [Konrad: rebase, a whole lot of cleanup/fixes]
> [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> 
> Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---

Dmitry picked this up in parallel - can you rebase IPQ support atop
that?

https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/

Konrad
