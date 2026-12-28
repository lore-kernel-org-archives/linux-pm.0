Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465398;
	b=OvTUl0KooVIqUkloV5FtYcLeAd9CWwD1ugIiGKncjf9lxX5WSjrQLhUOBxn3Cx2sb4eJ
	 r2dnphztfalKhHTKnyLGO0/VHCQx+bYBPN0TOTOcoccbgaxk0gEzwFsMCMx5EmiraKOg/
	 HpPSImoLhvntF4XqQeffTP9mAASQnYz4Fibtsh4lcSsNh8rjREm1Slg6t/CUmdZNj2vab
	 xPLdeI3/oKxT4EutRRXCr70/SKAX98vNmF89HgvK6nygqMK6W4ClyQvi6woM30AnuWN+g
	 i7gr7g+QblvplAPxs4/djj9wueJZU1jvtEHoDwpjUUOxxUcq2iKX08y5gbyq+DqzAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=;
	b=P+l3+zrhm59JoXEJRYLHeDZt8/FeE3PYAcHBM65XXedkbOmlRHE4I2al8BJDbswWZAgB
	 9/xHt4Je9fu4n8sUBnqTy7HlqULStBoGsYDLCU8faVm+8yn5czNisK7oIgKbUl4smVgjP
	 lZQvdzMtg/OEpUvkeevG/pZK7Jg0xJR+v8KgyT6otH7Txx/3F2/NZ40bEc2z376cMf4M1
	 0sgpvDLYsf/+3FqEJ0ejfAvQtm0JCsXHTOcz/Bzxig9XcfNRx20ceU50TjKBWhmwtPswn
	 DEPkGIpXOMzUFfFiB7IFuww1P4gaq46kaBiuKSgJAAIEfbtKA3j9MQHsyicfu/RIekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPiWgz5g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPhLAlby;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C17D606A683
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 13:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C17D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPiWgz5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPhLAlby
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpX552637514
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 13:43:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=; b=DPiWgz5gTqMbPSGY
	uZS4/V6i7K1Br0Gox6c6r5h9OqWFgNHAGEgHG5BPEAE4yLm+RBE1QB/Vhp9X1A0t
	165RUVf+Yl5a5hrCYYVCmjPkDxerEz3kEAU3AeM0SiO63LzRKuXGm0+SnB2ihGAp
	IAGivpi5xDBIcU4cas6aEl1rJwvKZnO8zLL6rbjCY9qFLoVsSgJ3fq7DZDPe23Vq
	sZEZXCUHoR+3K+iSJZNkmP0CWP0BUIz7wFEPNEF4Z1PvR/80HDwoXQ1pU3hMtbUo
	u63WB1ERquG60shonlASGWDrMER1OiafoVJj89buo09iDtTc0m2WZ5Kn+zVtHFN2
	z60XCg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7nd4y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 13:43:17 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso5628985a12.1
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 05:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465396; x=1799070196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=;
        b=LPhLAlbyg2Y1URz5cBPQaxyYr4BULYD1pVDPG/voK2f3kKozNKhTXKVExow0lxdvso
         AolfHDUT6XNOyo2njsKnfIwGwEqebuAal+oLN/yMFKMb06WFXVDeJawK2Vr3SWImah5X
         wWrXFnI4hp9m6Di1ko62ZQNokOgCMxzCBTVrK2nrZmWkNE2ROg3/bhL60N+XE8qWFTll
         rQfZa+G0LY2PTONl5wtzhNvjjGIFEj68krQ252e4Td8ZNl6V6aTj4rMHIZfJRpuwbJh1
         8c6bNoeFB12DIgiEVEv6mrW/FQLbrPWlzhvYE43MBmC5klyx2yHCT2HLpWxHYtWD8L8U
         /tsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465396; x=1799070196;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SEwMGuG5ZoGhHQiA+ZjeG2D4kzo8okFSlDgZQL1iFM=;
        b=s1uHChRsrL2ndvC51DxYvR71/E5MIpYbWXIrJ3EpWRTs8bf9659dq5wskH+1OFYZcH
         OXf95DKLprgkNobTX8xYg/OyFFmilv/wMt2Z8IrAKc+40qW5idsCunV0QDts/q8LmMMB
         Phg7A46Ie6Y7XWTqtItm/xypxGwLWqphjZlnFOwEPDW5ThNIJrBGcKKug7KkPDoy5vxd
         aKezBPF8rMB4BkEdi9oJ31W77eypCgRoIkBmzJMyXa+eqIsAajbfF25Df1w1+3aFaVLi
         ZoJK23tu/MukJkYr2o/+Atxf8prlHBU8Re1Gjr/I9RSB1kM4oMI2A3aUSr+Dz3GeZCvZ
         suNA==
X-Forwarded-Encrypted: i=1; AL+hErHJrJ1PdmnomvMlVZzn77h/KZPsR7z9yN5vuebLo+ogHj33uB1gL9jSG0iHoTLD8reVPyvI1gbtHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uExXI1HCM7ZioGPmFPJifwEg6wBOxXmb5xum0G+8rgOo3NGeNBP
	51joAsxQ9frx9mPrshMwlmhe65Pvd8q+UAgsgAjMfi4RcuyGUhG+FQg9gStVtWnKuC7fHxPqQ4p
	qG2Dh/Q8osRQLPobqXHXgrhEBVztY9bl8T55xYaNqaEx5pfu08AJ+WfIX/4+6VA==
X-Gm-Gg: AZFdTZf4rvQiWCfKHI7+b+6TW/YgdoEri6YjSV3IiNvB1/mXwKKB3mGG0uuMiHbmbez
	gCYQW3fj/6z0lgxnIt4EBjdoVMXSsTZuK+wHUDKYjpu6wJMz5ntLHPQEhIEtLs6skKwfcepXfH2
	2z66OLgSQ+I+UXqPesaebLJyHl9eFOcYOiEpmg2rNLfkqMKGCUNmIOhqSWYAA8eegoHW34TKNhr
	+n6pcT/RzfR7HSPrBd/S69R+z9J3LCPUGunZlkMsDUhsF7fswSZkVQ9JNJHGt+1lyJABe7eUZ9p
	FauREaXxJDmzaLcqL2dkG5fIKaaeeRzzmZ292TEOQrR5CS9TVEv01uASN8ZejZoYIofYCk9R7Z3
	4caRD35q9Od+F8VoCXmAcrGHvVpL6LWXzPjXkeLiZUXtlHTsw6ovkvtSZeDjOiY9TkfLnLyoG9n
	V8rzYewsc6AnvgWoPeaTCp9UcP8iKpvzsWsG8AvmNjn6zi6shL1+axsA==
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr16780534a91.67.1798465395633;
        Mon, 28 Dec 2026 05:43:15 -0800 (PST)
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr16780505a91.67.1798465395062;
        Mon, 28 Dec 2026 05:43:15 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm34328645a91.8.2026.12.28.05.43.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 05:43:14 -0800 (PST)
Message-ID: <cfc9087b-8647-49d6-8591-1ef87e841dd2@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 21:43:09 +0800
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
Subject: Re: [PATCH 02/14] cpufreq: qcom-cpufreq-hw: report the applied
 frequency on OSM platforms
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
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: tThKjojBinW-cY-2OstR4_Ka-Od_quAt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MyBTYWx0ZWRfX9iadnaa3cfs7
 oaF7edf3CwSqMs9IwI06+09/k+pbsNMC9BtR1rEggdsUmjaOepOl3l+PkR7UluLNl9JG3MVFP69
 caeUlutAZR2E+++ErT/aS2IXIITIjNAf/MedwM9+2h5vC6voQW1/ZMSQ/7FyL9npdLRp82RQ89p
 RDrrnTPJeftUnWm54Z+Z66l265J4IhyKXSAQcF6e9k3PnXTTCyZfqEr1apnvGnvROlxzSbVKTm0
 nJ3nOE5anVWpmLr29xhBMpWH+Y2E5kX70ML3plQirTRyAA+f0rsKqm1rPK9VZ9dgcr+VbWzbHRS
 LhcM0PqjGCbNPRJh1nz7seHwJ/oF0Hv8txBK99p6lyNwbQmdhuWH2Fa+9cNN5y0BKWtub6X357d
 FS6Xe2tKYUf33odvfqWYW+9kPu/q9f1pNjXC2Ug2DLJWOZ/Te5Md7Amv6XWLCgK3yNUDgVS2Tgz
 7hBUOrBoqFPc9mq5iAw==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b326775 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=rfcGvpclrC_oI6WEMNQA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: tThKjojBinW-cY-2OstR4_Ka-Od_quAt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MyBTYWx0ZWRfXxn8nuBVsIgvK
 s1Zf/DgygQFo0wF3XFf7ZPyaZexF5BNskmEJ95wSbAkhMtL7IKAgbwOZLZzsqkfrlGnlh2OguNy
 PXEYiaaGE+6NwuKhN2sd79sD+9iI1Ec=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280053

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> On OSM platforms with an LMh interrupt, such as Qualcomm SDM845 and
> QCM2290, cpufreq_driver->get() returns the frequency from register
> 0x704. That register holds the LMh frequency limit rather than the
> frequency the cluster runs at: it reads 2995.2 MHz whenever the cluster
> is not throttled, whatever cpufreq has requested, so cpuinfo_cur_freq
> reports a frequency the CPU never runs at.
> 
> Bits 23:16 of register 0x700 hold the L value OSM applies: the request,
> capped by the active limits. On SDM845, QCM2290 and SM8150 it follows
> the requested frequency and the LMh throttling. Report it instead. Keep
> using the limit for the HW pressure, as it describes the capacity
> available regardless of the current request.
> 
> Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 26 +++++++++++++++++++++-----
>   1 file changed, 21 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 8c9e5017278d..a93277b89836 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -43,6 +43,7 @@ struct qcom_cpufreq_soc_data {
>   	u32 reg_perf_state;
>   	u32 lut_max_entries;
>   	u8 lut_row_size;
> +	u8 domain_state_lval_shift;
>   };
>   
>   struct qcom_cpufreq_data {
> @@ -132,16 +133,27 @@ static int qcom_cpufreq_hw_target_index(struct cpufreq_policy *policy,
>   	return 0;
>   }
>   
> +static unsigned long qcom_cpufreq_get_domain_state_freq(struct qcom_cpufreq_data *data)
> +{
> +	const struct qcom_cpufreq_soc_data *soc_data = qcom_cpufreq.soc_data;
> +	unsigned int lval;
> +
> +	lval = readl_relaxed(data->base + soc_data->reg_domain_state);
> +	lval = (lval >> soc_data->domain_state_lval_shift) & LUT_L_VAL;
> +
> +	return lval * xo_rate;
> +}
> +
>   static unsigned long qcom_lmh_get_throttle_freq(struct qcom_cpufreq_data *data)
>   {
>   	unsigned int lval;
>   
> -	if (qcom_cpufreq.soc_data->reg_current_vote)
> +	if (qcom_cpufreq.soc_data->reg_current_vote) {
>   		lval = readl_relaxed(data->base + qcom_cpufreq.soc_data->reg_current_vote) & 0x3ff;
> -	else
> -		lval = readl_relaxed(data->base + qcom_cpufreq.soc_data->reg_domain_state) & 0xff;
> +		return lval * xo_rate;
> +	}
>   
> -	return lval * xo_rate;
> +	return qcom_cpufreq_get_domain_state_freq(data);
>   }
>   
>   /* Get the frequency requested by the cpufreq core for the CPU */
> @@ -173,7 +185,7 @@ static unsigned int __qcom_cpufreq_hw_get(struct cpufreq_policy *policy)
>   	data = policy->driver_data;
>   
>   	if (data->throttle_irq >= 0)
> -		return qcom_lmh_get_throttle_freq(data) / HZ_PER_KHZ;
> +		return qcom_cpufreq_get_domain_state_freq(data) / HZ_PER_KHZ;
>   
>   	return qcom_cpufreq_get_freq(policy);
>   }
> @@ -405,6 +417,7 @@ static irqreturn_t qcom_lmh_dcvs_handle_irq(int irq, void *data)
>   
>   static const struct qcom_cpufreq_soc_data qcom_soc_data = {
>   	.reg_enable = 0x0,
> +	.reg_domain_state = 0x700,
>   	.reg_dcvs_ctrl = 0xbc,
>   	.reg_freq_lut = 0x110,
>   	.reg_volt_lut = 0x114,
> @@ -412,6 +425,7 @@ static const struct qcom_cpufreq_soc_data qcom_soc_data = {
>   	.reg_perf_state = 0x920,
>   	.lut_row_size = 32,
>   	.lut_max_entries = LUT_MAX_ENTRIES,
> +	.domain_state_lval_shift = 16,
>   };
>   
>   static const struct qcom_cpufreq_soc_data epss_soc_data = {
> @@ -424,6 +438,7 @@ static const struct qcom_cpufreq_soc_data epss_soc_data = {
>   	.reg_perf_state = 0x320,
>   	.lut_row_size = 4,
>   	.lut_max_entries = LUT_MAX_ENTRIES,
> +	.domain_state_lval_shift = 0,
>   };
>   
>   static const struct qcom_cpufreq_soc_data shikra_epss_soc_data = {
> @@ -436,6 +451,7 @@ static const struct qcom_cpufreq_soc_data shikra_epss_soc_data = {
>   	.reg_perf_state = 0x320,
>   	.lut_row_size = 4,
>   	.lut_max_entries = 12,
> +	.domain_state_lval_shift = 0,
>   };
>   
>   static const struct of_device_id qcom_cpufreq_hw_match[] = {
> 


-- 
Thx and BRs,
Zhongqiu Han
