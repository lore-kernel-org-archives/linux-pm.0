Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706556;
	b=wWrtVpF9pLgbjvoCjRTSOM0STtlaTEjTon+5wfy/bHCM3s2PdwkCE/LEouPuxdMugWig
	 wcjuIPTgAAPSJvB+GQq30IHc9xRBP04ChZ6oYXJc5sGkx1QX9oDV3uGhBbfB7CfkTqD5b
	 uEUVdN3SuwPhTd576vaweglD5qkPQfIofZJKJ9Pm3LfQKZBg7/sFTVV5mzM3X4fLfA0+X
	 eCe78M9P33l+gK2rTPVQB/guLhpOOkNILk2OvSP+5lMZ8Kgv3axzb8y5OindpNjSdA+DF
	 jBYeAz/5VArdhyhdwoemtkVcrMrvRsMIRzgV0bC776uEnjSojQMdTcMZaBlqsNueTog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
	b=Pz1qhUylmjR243NkRf4lZv9Sq2rN8GME1vlEjEyUolSnFTV1QsNq+EFoW9LTlFdCBP8u
	 NSG7/fTD2NDJUgel+LrvMd8sUKi5xnCKxsVwOXaVvRkZGETjW4QGkhcn98yTLDCWtH4fU
	 6XAWoYP2co9EjYpYrTc2+DXCArNwR7kBJ+SXIDixaEf/McqJm7S8W8dW7zFS4w5pER19d
	 QxHCPJxtx73dQAWKsvbyxA/Phg5U1xqQe0QeKByIS8fLLZ9UEDEOHX+xl8Sf3mul4ycy6
	 IgK1EF7Gb51FAnD+IZMvnOxEsZmU97pr7/icRnAHMuu8f5ge9NuHlYYuFDEva3VRdcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCB6TLGT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y7JJOYbb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D14606A334
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 05:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D14606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCB6TLGT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y7JJOYbb
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDQSX563800
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 05:09:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=; b=LCB6TLGTWPCmY9ST
	5TRKU5JI/x10/i8qQ8yFuICmmNYZ2whT34QImpbhjST5WEEB0hzLzb8kFLeiH0Vh
	pnD8YvhvyG+1rV7hwAjaAneXgkdsa6a3dahXy6gA/EIjwpkOerf06R3AE6NEkg+m
	k+pgLf1iJEF+uAy3QHnXK4XpBOWFaTFVfQ3SI/KwpkEW1d80BF+9V6ILHGMZhEkM
	FPLqcoDN60le6q/rAgAIXNhhXIOhnCNDBvetozgjbL1y8H1LK9f9ugSHDkRDbNaE
	8O4u/z9r9ahpgcoOizltFkfM8BQ4i6GWRvYgFZJbw5acA4B7VkCfc90A1KzNNrT8
	6uNNrg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduaym5f0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 05:09:14 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b574438300so5043242a91.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 21:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796706553; x=1797311353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
        b=Y7JJOYbbHy3VnmO+rNnvV853Kz8wzKsHDwWMcrZOvTsGujeO6G6rwF0h3ZTqlYl4pm
         BZFxNeMYDQFN+CkRiogxTPP72+uDJVJi68JAYaFqiL3UItrcjwk2aLSO84TamSisxQ64
         wVsfisi3pQ/WWvrf0GNT80glYt3RzG7Cw4mwoAYNuBtcApwiavuSrcowqmYIrsQjXVvx
         aaJuPbxgm9Vs5w5Nz5PJEHkyqt5MBypSwEdvpKxmuNr78O3ZuchXc+CRpjuLVyWggxSk
         6w5qn+wMzoO76b1GRR/XmeMNO9NVJ8wqFBuzYTUgdyDSOggKZzto46O98ZYt9msdNYPj
         X3gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706553; x=1797311353;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
        b=n2eBaNUwZ+TVlEEyhdLnXCjvzCE9rKTO3knqv/Wsvh04X/LYZc97Wm4PjkDJc6pxlF
         5xthvNvDGn6Zn5sMDehfpJ5nIIm1gG4XyzhVnrfqpt2d7tNxON/RcjCEJbycpAVgc9fw
         0PGaVG82k8wxx1wEt95OUnBCwHR7wJoAh3Yk0NRjnFGRymNKyMxhqRWltbYWBlPrd3z6
         VhAqmoAETmlG5KSqxN0cbsY1ryAd8YeDGkKg6J9r4wBkh/ar0YakoUUbcv/FUfoxiHfO
         4xGjmZ64z0/t0Or2qxS+tEAQsbVL+9+bSuzqm1kBYRCU9O9YEXv74VPh0Q3qJDlsky7+
         HTbw==
X-Forwarded-Encrypted: i=1; AL+hErEsDMIgsVRT8VkiOH7BysfCNeeLEGYoLvOPuUrqvSEcrTNCjqpxeQy9B6qKI5yM1YejSsJxWo2SIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjlO/yTSS8pmAwB8rArwAhr+lfP34lShlMsTTp8M2sgfUJcd5i
	inyqLh4MSjE+md43plzGM5HfByuvAKymUQQDcO+rW96QDZRwq5QQw7ffjL6XpWDWDaOuep/eah5
	hwLkvGOkZPH/Yuj23K8qeb4hgn5rvb8Q5fAjG0sxH6AhZ3/P0o7uIC56gxtOD0g==
X-Gm-Gg: AZFdTZcl+EstO6MfLp/9vQ9mWZdxm6LSpQPszv+DMxUh8L44aOZlFnWZahXYwBOLPxu
	kBG/YDHjFODwL+XHri5NJfaU58oGuy7AWDuQ/7HI7SUVjdwUjwtFEBeDxC2VCWi0JTuNx54dc7d
	WeN+KbVY8uo5Pi0p2XFGW2aAC665s25hGcJft0PSOopUF2okHMuakQ//DrWzklcxsz8mQ7uZwYL
	01/PZ0RoOE77A585y90fmLCy7bsSNwJcw74EOmoiD8xaYYvuYKU/KIGYrJUTG9xvlpC62XomyHz
	GiCCjaUTaKUOUyt1wZFC1vLeA6O4lp6samBjrJSGlRYnsuI+mjnPTPOGO0639O51MnSgC93bOzW
	shwkKB+9f1EcVroJHSP2cIpIe5wgnv3tcKW/380mIZmrd+9BAnVy8+drzhuZ7Q2qTLSAl
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr11951120a91.10.1796706553348;
        Mon, 07 Dec 2026 21:09:13 -0800 (PST)
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr11951089a91.10.1796706552870;
        Mon, 07 Dec 2026 21:09:12 -0800 (PST)
Received: from [10.235.8.108] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd21117sm2213416a91.8.2026.12.07.21.09.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:09:12 -0800 (PST)
Message-ID: <32e51ae4-3c60-4be5-aa01-c8b69abd5b4d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:09:05 +0800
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
Subject: Re: [PATCH v2 1/2] clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset
 entries
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
 <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX3XuJ9I+CRN18
 5YxPupEcM1EiwcePTfPDgJBUh7aq3xCIeDDsxXe0e9t1fVePvx2N5v48FZhntGJlUG3ARIwvjhD
 2PYz0sGeTlLDKK7xvfp4UmrdjINGtXZh8n9WmeIQzK6N11/gJdF2CTvt7moKukqlugP4gob3rxP
 LwNoyXImeuEMYZlF6WqLxAiU+v+XhHpMj+ZGDnyKeGEaVmoA2Ozb1FRy4CY44Eqc9P7k79rmhIN
 k0nOls3tEJGB+vSkmYxBFeeR7jSbt+fSwycLD5rRmwGa4wkAEmwPPzfRB2q4KYr7NW5lHo8hBlb
 Fcs1fFfYUbRD4+9LZm/CjdLf5KCz7LKYfmLUy+Ew5E6EjMr8c51dT/6YEEfsupR/1VtM6dx7VP/
 eII8n4rvGjtFf/9flCF9SBn7mMTN475cjJJF5l+725NBKwgScfxu8G+HPdWtAE50aYAcdn4bI/q
 /PKjaLzZxXkr7fSODsg==
X-Proofpoint-GUID: meUB32XgrYSU_1FNLYKEipiGcOuKLwuf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfXyuEgaTsAqV7i
 Kp8FgyqhiiYcAnlIzEPzZ+YR+JmMmBzMMj8p5ffx8Mx+N7v19+x4uVfTW3VQ10X5qIYuWmWuALN
 2kYrOA+/h6TafzN7c8pVP0d2eh3g0AI=
X-Proofpoint-ORIG-GUID: meUB32XgrYSU_1FNLYKEipiGcOuKLwuf
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b1790fa cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=J7oy1vuObNtVuxo7EB8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080020



On 12/8/2026 12:48 PM, Kathiravan Thirumoorthy wrote:
> Add reset entries for the UNIPHY0, UNIPHY1, and UNIPHY2 XPCS blocks.
> These resets are required by the NSS block for proper operation.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-ipq5210.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
> index 76adfa8bf2ad..d15bcfff1759 100644
> --- a/drivers/clk/qcom/gcc-ipq5210.c
> +++ b/drivers/clk/qcom/gcc-ipq5210.c
> @@ -2601,6 +2601,9 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
>  	[GCC_USB3PHY_0_PHY_BCR] = { 0x2c070 },
>  	[GCC_USB_BCR] = { 0x2c000 },
>  	[GCC_QDSS_BCR] = { 0x2d000 },
> +	[GCC_UNIPHY0_XPCS_ARES] = { 0x17050, 2 },
> +	[GCC_UNIPHY1_XPCS_ARES] = { 0x17060, 2 },
> +	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
>  };
>  
>  static const struct of_device_id gcc_ipq5210_match_table[] = {
> 

Reviewed-by: Luo Jie <jie.luo@oss.qualcomm.com>
