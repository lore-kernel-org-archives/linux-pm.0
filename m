Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539742;
	b=ChyMK951B0Qh8CbvtRXGNQ8mdePA6VuufjYNhAygznpihtMGnGbJSSLjjZ9ecvBjdjZQ
	 GV0UHIKdL02PLM7L1iAbPF2yV3sEiDzGflKu164Q4NJMndB0BQDDvmflhCn9OWs43cFQ8
	 YVuCsqM0QBI8ueXbRtPG0imx1obeoCr7L+F8v1QUNCgSPO+4pPbpLVIzZx7RO4+tIVMl5
	 VWZP8caOktwi757Q9AiGQuRYCGClbNL5tUHcM7EOT+PF2g5RsSjIM4EhOLeArfAUnJAdE
	 gGGCO5rN8BNuPRX0EdIuh1DA+CpqXaOrEZGRKuy1cqy3P6QKVvksCGD56X4k3dUTWkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=96g+ZihEPEvQcrT1RBZq4bFBYfk7D/8MpO5iS2mW4wY=;
	b=3rNOHQULxIY0ZCoVZKZRS1AQyyqaweoOh197+cs0HR+U8Z3tHfHvEGd+Ftv/HLn61RW9
	 10+I1xrXepVhrvNbkM58xCPjGck9y/hW1qw9qyM0hL9bhtBeZ3iAI7vHtUhSZP5eHp8O4
	 hiUhslQ9kxcUUUx7p7FHjQFWwtv/Crj5xO5hrAZjVt3+5LFtaogbV0fnx8ERRlS6eqE35
	 tMcQ+ov86cgLa0w2VnoaHs0QPu3tZ4ROJ1pKSNXnAKrpvICJU1y6sjuiCwXJOLnuzF+CV
	 w3MAapoD65ExNsc6N8lE8zG3R1J9sNguYBTZNZT4dvYqLIbk/JXV9mdsbn4kdfDnPaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMvgWPW7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQUgZGKA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF111606A31F
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 10:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF111606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMvgWPW7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQUgZGKA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7lGOA2406288
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 10:22:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	96g+ZihEPEvQcrT1RBZq4bFBYfk7D/8MpO5iS2mW4wY=; b=dMvgWPW7jtXhug6n
	hINneKD4uiQSNm2Q2Tx0OWuqQtAkUDNqIw5xHTVA/CuunaUq3hrZalzAqFCn5Gnx
	cPBo6BcwxgksXyZecR+dRoskr7/MkIVOv53nscZ/E1A0s3bdgPNicuHvkoArn/Xc
	6joxFXM+f97otUUBeRsVrBgwPBXCU+tqTBZKi6XyGwLjfS81UVsbMa1AGfJhrCSQ
	u6UtL6YvqfugHFgb+dlIf+hg7VMwkvbELsUN+st5b77HVZmpz0SufXx/HonPLnF+
	jIVgmOVlPW/Jf+7q3NkDc1mOFELNWEzK93oXOrhEBa5G8yxqfKTjwClBoOziR1uS
	N3KijA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qj07a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 10:22:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so89002755ad.2
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 02:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798539740; x=1799144540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=96g+ZihEPEvQcrT1RBZq4bFBYfk7D/8MpO5iS2mW4wY=;
        b=HQUgZGKAqBt+62xKU0ajVhJlcq+Isqe7aMp9l5mTPZ9du/nPre0p9eOdz1xfW3Yjvj
         rHFjlwreuCQAfuM8/PS2fbULnMzOS3thdJZ3Gb4OR1S/UfdYbPttm1uxlOK2iH2DCfZM
         2d/oRz6sQsDBTSaUhZyoCNEPpHRhVTMLzYnCDXppb5Z3Tw3HC1VhxrPPALLoR518PPLG
         YQVXSGTFqh/FN1bu68JhWRs4kT0M399URqvFye1qX4xZJvU6+UhQbUlvIlmv22dCf+I8
         bZUmY79PH2g0yKn3Xa1Y6PUkb5zNUTvXf3rZga/IE2NdtXqAbw4G43aJCjo3YAeY6ltB
         IlKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539740; x=1799144540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=96g+ZihEPEvQcrT1RBZq4bFBYfk7D/8MpO5iS2mW4wY=;
        b=2uvR1K+7ajtbboKEeBlpdHtKs52CTx3Xfwpi5CqOFBBFAzSeKLhoJSMctK9aCPMV2M
         sjydgbUS4lTGKGAk1R8OSb1rVvhfRB02mtpGCSnplLxypoVRm8tcs4rwcTAcxqAbfx7n
         /2izO9Di6NVFXPHSa7U52pSdQWk101G1TkS4sA7FnOAC5E0Qes3NduBkHRoDeiIlmcUE
         HKOlkqT+yHQtviJKzMdMgt5c3FJLar08r6ZGltaik4M1lnnX4BL9Ovi7BjOmsebA6Pzq
         O38aBRPsijIJEZQghvVDk/a5zTZd3kW/AoHYh0ENqogP9LwOHFmmqzSc8NXW11aMvEvY
         WI0g==
X-Forwarded-Encrypted: i=1; AL+hErG4sTImKdEsaqG1yaTrZ4/HljHRLLW6xk3ce4+Z6iprcZz3UV5kurRsx67s1Wfurpy2RBcKd7BOww==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrA9lRnvBp0589s/RygTDiL8mABGsO1pv+hjyM5MQ+uGebNzv7
	Y98pO6xpBxX1kkBpBoM9xgmrd7NUskacutlwTwHjGrzFMUKVTJDbdVo8T9ZFG7bQHdBfsNcILvK
	lyN7wp+ZlK7Kbq1ffKTw2SJZBGkUdADadXMQRA4TYjRLLA0fmG5PFsNsgyYIr1g==
X-Gm-Gg: AZFdTZdPznNP4yWQFa6Mzs9ed3Dfumnr9M2Wgj2EULY7I079Mk3l5zc2AdN+kB3L4wk
	GHgeYcvwRFZ70ERFYurUjE3wFEnUjdEIGt7IjrOhhWdy40/aVuFN5Oz65t0gS7+lUn4mns/QQFW
	kCqFbUxM+Wog8SUGwqY6WIKvE/akMm2QuCm0ObmPd9YRu68HYYJEMVnWwx/RVZeXI8a6MIphPTN
	8v8OsPcZJOJuaQxI/ULWCet9N2mkFiEjzhmeejePjs/N4xiuH7fLXJo1ng57hUIRfwxIRNJBry5
	Qi8LLSMRdRq+YNomRl+P8H8QlwMTNQwwEJBMZUO3VCaD6p/JvOEwPxJl4+E6HsDYuDVOnHDDrE7
	nodEKIjssUF/IQDqhzgdweowjEtXKQKGHDzWNoefjRaEtQea3tRCpq6eA25TCZJPL4nvPFor4pE
	mgZwOoPo6xHywQBw==
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id d9443c01a7336-2f7721473a7mr186518985ad.36.1798539740271;
        Tue, 29 Dec 2026 02:22:20 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id d9443c01a7336-2f7721473a7mr186518665ad.36.1798539739741;
        Tue, 29 Dec 2026 02:22:19 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm172633015ad.74.2026.12.29.02.22.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:22:19 -0800 (PST)
Message-ID: <da9360b5-94d7-45e8-9188-64a76db09dbf@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:22:13 +0800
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
Subject: Re: [PATCH 03/14] cpufreq: qcom-cpufreq-hw: report the GPLL0 row at
 its real frequency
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
 <20261223-qcom-cpufreq-hw-fixes-v1-3-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-3-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b3389dd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=s7t3qvDkPU8MqVS-dnIA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: cpE_zK0lLBWQIzh-cpmCF7QV-Kkqpa_L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MSBTYWx0ZWRfX9kPIEnYe3WkV
 KJkts80/93NSRYTKeyJH1t9n32RRQhcm5P87TgIxl8zWzj8RQ9gvlLsIeIJXFd/FtI9c51nSv9c
 rjKnUIxTC31jUBN+zwton+OGIBSZhzleH/W6n2C/tLQtSRKmtzXqw/vM+h7VdjRJ2ILpHVgRNZ1
 5uBFIDH1QVz+XFtMiHbbXlExs0QehzdrxnB1kQI/cW4J3wIp1pvH55qPinxRoq1UFPrTX8jSYnA
 xqIWPoHWd4EHHz/kpMio6iQ8eNb3CgAG/uEZnSLX4E+pSY7NdHPzBDaaXGFk2ZJt31CUci/Utwz
 IijjZ7gQMoD7PSuSA7mN8VWmZAJ5YDkPqRWKI6dh3B9Nukd69iGwlz3DF+x6ajnKCxoMmOAhkaH
 hgrX3OaTPhu4dY94v0MayhzhdgsQA7ZW8EjVT1D6/MYpW9QGvuLAVYLeyDQ8bEto3atFWGVtRCF
 cLFsOWobFDqZDb3Ha5A==
X-Proofpoint-GUID: cpE_zK0lLBWQIzh-cpmCF7QV-Kkqpa_L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MSBTYWx0ZWRfX3QeCZd/5sNSZ
 3koLzhCyAAJBhStXPPWdee/ouUU81Y7xlv55ExLyzcL4DCdWERayAkzvXO9qXSIURn0bsTQlNm8
 LyfO9gN9OL+mxhoTs9Qf8GZIdirWdBw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290041

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The lowest LUT row of some clusters is sourced from GPLL0 rather than
> the cluster PLL; the driver lists it at the GPLL0 rate, 300 MHz. The
> hardware reports the row's L value (15) in the domain state register,
> which the driver converts to 288 MHz. With the cluster at 300 MHz,
> cpuinfo_cur_freq reads 288000 on Qualcomm SM8250, SM8350 and SC7280, a
> frequency missing from the table, and cpufreq considers itself out of
> sync.
> 
> Remember the L value of the GPLL0 row while parsing the LUT and report
> the GPLL0 rate when the hardware reports that L value.
> 
> Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Nit: Agree with Sashiko[1] here: 0 is a valid L value, so a separate
flag would be cleaner. Not a blocker if the GPLL0 row's L can never be
0.

[1]https://lore.kernel.org/all/sashiko-outbox-285196@kernel.org/#t


> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index a93277b89836..8c060c5e8f88 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -62,6 +62,7 @@ struct qcom_cpufreq_data {
>   	struct clk_hw cpu_clk;
>   
>   	bool per_core_dcvs;
> +	u8 alt_lval;
>   };
>   
>   static struct {
> @@ -141,6 +142,9 @@ static unsigned long qcom_cpufreq_get_domain_state_freq(struct qcom_cpufreq_data
>   	lval = readl_relaxed(data->base + soc_data->reg_domain_state);
>   	lval = (lval >> soc_data->domain_state_lval_shift) & LUT_L_VAL;
>   
> +	if (data->alt_lval && lval == data->alt_lval)
> +		return cpu_hw_rate;
> +
>   	return lval * xo_rate;
>   }
>   
> @@ -261,10 +265,12 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
>   				      i * soc_data->lut_row_size);
>   		volt = FIELD_GET(LUT_VOLT, data) * 1000;
>   
> -		if (src)
> +		if (src) {
>   			freq = xo_rate * lval / 1000;
> -		else
> +		} else {
>   			freq = cpu_hw_rate / 1000;
> +			drv_data->alt_lval = lval;
> +		}
>   
>   		if (freq != prev_freq && core_count != LUT_TURBO_IND) {
>   			if (!qcom_cpufreq_update_opp(cpu_dev, freq, volt)) {
> 


-- 
Thx and BRs,
Zhongqiu Han
