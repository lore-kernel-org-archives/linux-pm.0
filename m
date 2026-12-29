Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547368;
	b=HEy47DoOepuFsTze5OYGZf8QCnyIu+FFgXT0H/FNbkl3lr1ITVvwlIis15nRlilbTaWi
	 /EgPzM2B0nxzvh/CAhpz79VDD0dVIdvyfc4rfbGwFgVFFlTn+5ntFmHAcm+q65j7VsNhw
	 slD+wwDDx+9qfU65CSSytgjoOh6IONKjJR6HyFD9I1FBg8+eF20Yjf0QVRVuNPGYkOARp
	 CTSQlgzcyNESGtH6pvcw0Nk4plpFdlolf27Bc8I88EaXLNM62+acbKnPo49AgvPHSxb9D
	 cumog9li0dCL9WU3guKhDvrWiSAF6qY7RwqE1ZfQUcLKIC7TA+ewZ7cXQrceetIgArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547368;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7BY93KjT/1zqrEeCN+44hSKZ7DjniDz/8PdpTBybI9M=;
	b=xmQI9r7pA6ZPZGMYUquzzzOM1xf4u7JySiFtBxSrlnRSU75RSyonoJKg94TJV/z0vRAI
	 gpwQlAmk1UjKeiMVVTJAd23TlJs/MgPk6Ab1UNm7a1JWO6Skb47JhYAbjqj907xm0HY/0
	 +fllGdALeDgmX61qY2Q9SuQ3cPaSGAvHw72H2nwjb6bHooPQhCW1LNi8sdiU7dIshOQil
	 APAuNaK3GWu/dnkE2sVQ3HT+5zKo2CaPN4VDWG+mg7GLr2AEWogPkBiib89+mHVDx2mNZ
	 tsWojS1FsyGEOoPRb1SK1/w41vAOcoxDPvdC4gbapLeDs5zSJT+eUsAeY8jgMux9xog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oHSdbA0K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BWZjesuB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A60606A31F
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oHSdbA0K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BWZjesuB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkarx074606
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:29:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7BY93KjT/1zqrEeCN+44hSKZ7DjniDz/8PdpTBybI9M=; b=oHSdbA0KtNZb/XTR
	nY2PcL0YAtRh1VeIFfZR5K+gkj/c2xllJNOOCwNk1ehuEhcpxn4KPVlkDD2JFJI7
	jOh8T2wfU5RzpR2IvPk/rNzcGg3ZaA5ajVpkDKsBqMWs7FkBk/syfFIt2DVNCAEr
	56WWGF9HwYZUC0s7/i7JXQF6CxWLnnBWfwrspf8/8rLlrQLmy7vh5Psx+YA0I605
	gLeLGP08Vmi0r0dznv+I1fifehGtvhzUDM/LnVjFIbFBxy7wxMsRC/83sycutcF4
	q745T7UeToz6X7f0Nc3WtEOfUFoz8hlzUPb1raSeP2teA1Fz+2/38+1hdk8y9qlc
	oVY1Ug==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn3vvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:29:26 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so7315204a12.2
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798547365; x=1799152165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7BY93KjT/1zqrEeCN+44hSKZ7DjniDz/8PdpTBybI9M=;
        b=BWZjesuBIIWWLY3cvLxF8knaLNRj9bgr7K0KT7DOaBp64v9xkgxiyFISg+pMXtQIOC
         yxRgp3eMLwot7gnNBNxhD2bIYJLkHxw0unP1+dxwBaaBmlNpK+qlqRNcXkq4CGHSPcoV
         NqEd/jkRik50OlIyKh8H4SugbomG3sIJXt3XbfeuRm1lybzXILFUHeJqxYLTS9+ukCoK
         HqRzxTHxCJBDmq6pv1OyyIROilMci2/Hx7+NIzh09xRBCEKPhacK/AwugYN9C+yLJe3E
         lfSTKpnxr2n+4u2EPOLxKUds6V7BnpMnvEaXm+bXnon4+kDtwlGMvehf/bzJQPef1eBu
         r1FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547365; x=1799152165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BY93KjT/1zqrEeCN+44hSKZ7DjniDz/8PdpTBybI9M=;
        b=Uls+H3CDfk8fQEtXQLPzz/72QzMyzuonCzgik/m2lihYGa+XVuekQ4X7YDY0Ge8NcS
         Y3YyG9v3ui9lJtAs9fg2shhAbuOVstuERNfE7CwQ83Q57/f1yKZp94MIFBaS/kBBTVMs
         Ip72Hqy77hRJAMSLJw5gd+DeARWMgvZ8FKhrl99LpQ5jTdLF6COzjvKXsPA2I/MCoNhM
         yNxn6cL4w/YljmiYsusjvysNywtto8+CowHraizj346l0WDLVNtmneJ7qxPI32IqS5oS
         NZWm6MRYHOt3+U/cxQNX3GnOvtnjOMZaPtw9M9Sv4K+Uf7Elk67/QusLyTHAeGYaw4kN
         tSJA==
X-Forwarded-Encrypted: i=1; AL+hErEctD0GVBfZvO0TiUhgvYlwB/eNcw/Y5OgPqmDvKqxQ/pc8vtznLXKTijiyrivN7suWY4VuWdtYjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJCo95vgDRVeuMpv5l6Uvk0xyvLF5cnDq7Y0jCQofZbfwJP0RH
	Nxb4gdR5HmhPhAe6cLSgH95s3Dn5u8jBkWRJWFGllCAJKSN7bRfnlpT06MUXc4EyvS+KZKXbZG3
	LGMRPPxmI5gcQegeZdzhWmRQ/kh1hqkUthCr+PTeNE6uO/mqnQ8p/r5MxZbEeGg==
X-Gm-Gg: AZFdTZdW8gYtvY5CoJ6ls1G3Q2ZpPGw0QuolqQXqmEK5L6HyCcK3R0kf8anWy9q5Q6z
	JVTCXGnpH/qAa/eFyPbUpkZFAHPAAfh/eUndTzNaGpIsjwjTTEiQHRa9vG7MIRXZlTN22CWoXT/
	yEu+z6b2kirA1II67e0HS/P0he2zWLGMQw+uk2ANENxnY0NdD31A3CoEkAZo2OE3vvdQWnRWEt6
	Jcm3sq8tcvNLLijbPXCAsnN/OYCaGJiiMMhHHuqlAnaKor0qeMx3QBOhGKxn3g5d2z2ErdH27yJ
	DQMfQPrftZxJy3Eowz1/OlSzt4sC617V/icoQevhruloQyeUTU9c6IH7p93Y4IRh8wZTfXvlgqv
	/OJAqLopkxVZcJHCxINO26So/ZBWz1t962oNiZ/z8hq9/z2sCfkMmGkYdXNqbP+5o3Z3Hd/wyi3
	HsqFo9MYbF0+NxiA==
X-Received: by 2002:a05:6a21:8a81:b0:430:7bd0:208a with SMTP id adf61e73a8af0-430df1d166emr20875070637.14.1798547365174;
        Tue, 29 Dec 2026 04:29:25 -0800 (PST)
X-Received: by 2002:a05:6a21:8a81:b0:430:7bd0:208a with SMTP id adf61e73a8af0-430df1d166emr20875041637.14.1798547364683;
        Tue, 29 Dec 2026 04:29:24 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce46f97995csm7074648a12.20.2026.12.29.04.29.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:29:24 -0800 (PST)
Message-ID: <d7212fe7-03a4-47b2-90e4-dcdbbd421ba5@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 20:29:18 +0800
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
Subject: Re: [PATCH 07/14] cpufreq: qcom-cpufreq-hw: offer all reduced
 core-count rows as boost frequencies
To: dmitry.baryshkov@oss.qualcomm.com,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona
 <jagadeesh.kona@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-7-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-7-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX79gd1z3D3nvo
 SPz/F56ATKhna2S+7B74ZvlgKX8had7W3+6iwE0IzhFbNUvQLMxy/S8yv/859kdze9BqqksUium
 IMQsIN/rmo9sH3cEBwPf6PQbVojRhHypP2JwEA2rv8F1cK183ou+o4SJ6gzfhCCTvuS+IuSrXuf
 B1IM6V4cmO/mWNzVc3xFD2gXAqwpvz5CUK9IP6u/1+GdoksE9gTweJW/xEwMcRTXouAivCjarHp
 X1tDgHTKwYLHni/mUmfWH6MpaZtnXAdXw5BWCXz/Y2lGoC+nLmbabYHzUIOIwMNOJiclFCa6Pgv
 dCf3fr3Ch7c7YmVl4Ce6i606WusrqZgKWMNF8Zs6UGL1eerEVpk30pvGfo8Fq2NZKfJnft6MZgG
 el52Rln3DmIoS8HZlbIFybCRn+XBMN3zGr5Rbxzt6NC7iX6aFdZTebt4b/u+tx9xcB6+CIwO+xu
 RQIUuJC2W+yHEIuV8WQ==
X-Proofpoint-GUID: WYfDfiL7H5OgS1Svg7y71Ql3-VQ2n37n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX3wJFtHI3D+ZX
 Xky4g/Y/9XMxAKp6+T+LNCmnFf7Y90/PEsLa03/LhyJX0uCH2KWC46M9JsMjieOs3GauWYYAbNg
 PpMzlNpKwamkorvPiN2EsJtlvzo6Fz4=
X-Proofpoint-ORIG-GUID: WYfDfiL7H5OgS1Svg7y71Ql3-VQ2n37n
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b33a7a6 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=FgqRO4on0scaJLwG_7QA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290049

On 12/23/2026 8:19 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> 
> The LUT marks conditionally granted rows with a core count lower than
> that of the first row, but the driver only recognizes the turbo
> indicator (core count 1) and offers only the last such row, as the
> single boost frequency. The other rows are either offered as normal
> frequencies, which the hardware doesn't always deliver, or dropped:
> 
> - on Qualcomm SM8550 the 2803.2 MHz row of CPUs 3-6 has core count 4
>    against 5 for the other rows; the hardware runs it only while CPU7 is
>    idle and falls back to 2707.2 MHz otherwise;
> - on SM8450 the 2496.0 MHz row of CPUs 4-6 has core count 0 against 4;
> - on SDM845 CPUs 4-7 have four turbo rows (2707.2, 2764.8, 2784.0 and
>    2803.2 MHz), granted while a single core of the cluster is active,
>    and only the last one is offered.
> 
> Mark every row with a core count lower than that of the first row as a
> boost frequency, on OSM and EPSS platforms alike. With boost enabled by
> default these rows stay in use, but they are disabled together with the
> other boost frequencies, and a fallback from them is no longer reported
> as HW pressure.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> Co-developed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 32 ++++++++------------------------
>   1 file changed, 8 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index ca13d9dce6c0..196e0fac364b 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -26,7 +26,6 @@
>   #define LUT_CORE_COUNT			GENMASK(18, 16)
>   #define LUT_VOLT			GENMASK(11, 0)
>   #define CLK_HW_DIV			2
> -#define LUT_TURBO_IND			1
>   
>   #define GT_IRQ_STATUS			BIT(2)
>   
> @@ -224,7 +223,7 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
>   				    struct cpufreq_policy *policy)
>   {
>   	u32 data, src, lval, i, core_count, prev_freq = 0, freq;
> -	u32 volt;
> +	u32 volt, max_cc = 0;
>   	struct cpufreq_frequency_table	*table, *pos;
>   	struct dev_pm_opp *opp;
>   	unsigned long rate;
> @@ -264,6 +263,9 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
>   		lval = FIELD_GET(LUT_L_VAL, data);
>   		core_count = FIELD_GET(LUT_CORE_COUNT, data);
>   
> +		if (i == 0)
> +			max_cc = core_count;

Not sure row 0 always carries the full core count.
commit 0eae1e37db8a moved away from comparing core counts for SM8150;
has its LUT been checked with this rule? Would the max over the whole
table be safer?


> +
>   		data = readl_relaxed(drv_data->base + soc_data->reg_volt_lut +
>   				      i * soc_data->lut_row_size);
>   		volt = FIELD_GET(LUT_VOLT, data) * 1000;
> @@ -275,10 +277,12 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
>   			drv_data->alt_lval = lval;
>   		}
>   
> -		if (freq != prev_freq && core_count != LUT_TURBO_IND) {
> +		if (freq != prev_freq) {
>   			ret = qcom_cpufreq_update_opp(cpu_dev, freq, volt);
>   			if (!ret) {
>   				table[i].frequency = freq;
> +				if (core_count < max_cc)
> +					table[i].flags = CPUFREQ_BOOST_FREQ;
>   				dev_dbg(cpu_dev, "index=%d freq=%d, core_count %d\n", i,
>   				freq, core_count);
>   			} else {
> @@ -289,34 +293,14 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
>   						 freq);
>   				table[i].frequency = CPUFREQ_ENTRY_INVALID;
>   			}
> -
> -		} else if (core_count == LUT_TURBO_IND) {
> -			table[i].frequency = CPUFREQ_ENTRY_INVALID;
>   		}
>   
>   		/*
>   		 * Two of the same frequencies with the same core counts means
>   		 * end of table
>   		 */
> -		if (i > 0 && prev_freq == freq) {
> -			struct cpufreq_frequency_table *prev = &table[i - 1];
> -
> -			/*
> -			 * Only treat the last frequency that might be a boost
> -			 * as the boost frequency
> -			 */
> -			if (prev->frequency == CPUFREQ_ENTRY_INVALID) {
> -				if (!qcom_cpufreq_update_opp(cpu_dev, prev_freq, volt)) {
> -					prev->frequency = prev_freq;
> -					prev->flags = CPUFREQ_BOOST_FREQ;
> -				} else {
> -					dev_warn(cpu_dev, "failed to update OPP for freq=%d\n",
> -						 freq);
> -				}
> -			}
> -
> +		if (i > 0 && prev_freq == freq)
>   			break;
> -		}
>   
>   		prev_freq = freq;
>   	}
> 


-- 
Thx and BRs,
Zhongqiu Han
