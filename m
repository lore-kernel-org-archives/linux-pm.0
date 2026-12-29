Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546082;
	b=mCclRsiJr6PA8P3gku+5q6NRbXoog8DJWX3sDNPY3RyyIy5WLmV0Y9rNmlMuP5m+Uj5U
	 W/jfqJ0U+gLuKyVJmTVDksgWW1Fk/G8R2k+wcMU3GzgLCRgo3nI/4YNExWc9c9nS3aPD9
	 087wLjJjucCJVj2Ca9HVzPEwjhqjB/MJNqjE5JIXVecWVdK2gkxIbHM9A/QdwJKdMsyHV
	 ya9FSNEDcV0H3pMXi/QB5XRPTYCoRSHz6M07F5Lt7p/hP01tnFSuLQmulp4MShgWC+F0v
	 sgTa9sy8mr0CMUioXP+fzqG81rYfy0nq+3ld5v/iaDT5RUfVFdxCWcBkucmuZBTaKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546082;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=;
	b=UE6Xqqv0RHcr+SHx7sSlYfBiD47NBRJcck3GU0zKYeVlWXPsTW3LXbt5fCh2XQDW+u5y
	 rNOFQXlgnEw7bdSOQTmfH7hyCqxukxbUU733/T0YEj9Fz3Ypc6oplmT43/84Y5w7TrLWc
	 cQcI0yICGwo5hSNbk6eNaBWTmyXAv/zdkvikeamy6MeZDz7ZlvCp4q1bQ+euPhvzbuWKP
	 PyvnWWKR/BTF9z23H38d2D7js1vZDwLHsNBk31/HUKnE8IVrdcix7Q9o0DlmgQ5kNzocA
	 E1tYSlLC2g4SsA1TGizwgSvxkggmzMoNijp5xMDlp3iBBhYy3xZsn0mq3X0Rk0UKw0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fClrMAox;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O0W4RDsB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE2E606A687
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE2E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fClrMAox;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O0W4RDsB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkTfg1549882
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=; b=fClrMAox9iGCnQEz
	h63leRTYJsYvjCbWEO6OmrUPaIFsFFJ6eIXSczIV0D/Bb1rtHY8CnWQ0KeLZmJ0Y
	0Gr/gjuAq2LeFu7UzFw/boW1EaT8qviAAIu8sMIFqQaMLnMUt+OaHaKpY3Dv7Nax
	SZ1nMqdfEMTUFAMC5xhA5EAroBpSNpVRrMBi9RhtPmZ5b/9j6FKbZ8OFDAQbSWCq
	YhGS2Rkg/f01ipaCLKhWZpPcHIBSiu6YtMQi7urdyYDzGin4s2rHFVepj24u0U7Y
	0KgdGycC2nv+Po8yaWhCwCagZekonj4JRaYJPh0YBPTcHSjtX5GQI11198mGtpoa
	fHn5ow==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttgf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:08:00 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso6757055b3a.3
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 04:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798546079; x=1799150879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=;
        b=O0W4RDsBccqKvxR8h+DFA2pvlkFFaxc08hyyy9i5hvochoTLaNIDj7fIBJCc4cAZ9t
         uuxei6rOUeWxlCqoYGLpAX5Zk80uv5EDbY6RTbcMlleOiHKfubERHYcNuynuBkZIPv3u
         p8vEJaJ/YtZ75pTAzlVRrPw7tuWqFly78bcrAHHAQXklkkY37VYpt+lZPdGyvXaBcClF
         K+iKaOi38RTKtqoC5BVNQrNZueIqsx0ux3Omnz3Ys4vraymGobOwkc66lRrlaynLBB4i
         x7dStQrtDKHlA4JDFPRHck4OMuNR2bRfD3Q/RcDsi1XKyRTfeX2e+/RO/pqVc7Yms3tn
         VaAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546079; x=1799150879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lhztad6b5hZXEt96TVdJmyISKUiA3ndrtJb9ZvDSGiA=;
        b=kArL/Ycl1WHmQperpL5rAMqJEcMA8EUl9Mpk+rnzcfMn73ifHdFvLoj1DGR6577p+U
         KavFBB5Wc0PVkRB9Y1txncJ4I7pZosRwyslOpHGYOPvRBAc7BXXTLD2e+bzhyiMJgR1I
         65sMOQjwpt/OiJWlTT/7CmmU71ecIyflIXmEiG2EgAyk9Nwl20Zw0chNEIrGsfQbS0Zg
         yg+VNbfjKEx0Jcmn5NNgDkBWuYXPDNEwo9lX9qQFdHM5N6HQBr/EYl80UzYlwML7c+Wo
         KjtDd0csVN0fTQEj+gRZiC25F+WNqoIksRd2SHxBDOpPgsf5HCwb5sxyyyVO9v3QY5Pg
         7Kcw==
X-Forwarded-Encrypted: i=1; AL+hErFIUSFjobZratIvVHYLidkQDCE31LEu5UVRfPrN+vHK1ud3jFc6zOVmgdLmWS3RUrZukLhqm/HiYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyJ2DdBNuGM3xsLmUA7Bqv0MoioLE6fQq7UAiJZXC+jG0fgVjY
	XwX5Ic1BkySSgl9784MzWX4WMdrTM0qrJdMdIBB6FvxCUzZG1VChh4+Fsmuw2oLcmzWVwqOBVAo
	xIZ7GIOR2EpL5I+xHuLq4U5tkf1YUo4Ht2U98RG0YF4luzlGwhXdw9LJ18dETdQ==
X-Gm-Gg: AZFdTZcx6W52r6jGGKN8xFzln/fe5zX7JEkCYoeAnCyrbj1ZQEAbPRyGef3wLe9UXkl
	9+1BgPsuJxHaZpnzD9Bb1L1nyEikEFxAYIXgsRO+jCEgvIgn84zSSoWLf+eh/p+msebiiH3exBC
	L+maczt1jJgW60q1N9Cj7ijGIpqfl6WideD9S51lOPwSqUFuC4bAWdVfuJcbUsh0JtA4ejZhkv5
	iw+BdiEBLQ3JSUvmPAXfZXP3tBX66t3XPqqpK6l/j2D6Hjo5qHX5L6CE7be0z+ixTC8NW/J2UCc
	cildelNsHrKKw9KMZd14usMd4EXMxzL87Op6XO18eWXaF+wdeHXypSzfesXbr/qwkeUrbMvznKw
	ASZuQU4AJU0VN1pJYKE6607hAqAl4vs+9Giwv1J3jh+eFkBaz+noP4qOifNLr4WumDc5rKOI5fu
	aIjhCJLzHNqc58Iw==
X-Received: by 2002:a17:90b:5628:b0:3bc:be52:4258 with SMTP id 98e67ed59e1d1-3bcbe524452mr807986a91.5.1798546079325;
        Tue, 29 Dec 2026 04:07:59 -0800 (PST)
X-Received: by 2002:a17:90b:5628:b0:3bc:be52:4258 with SMTP id 98e67ed59e1d1-3bcbe524452mr807960a91.5.1798546078830;
        Tue, 29 Dec 2026 04:07:58 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm5698385a12.22.2026.12.29.04.07.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:07:58 -0800 (PST)
Message-ID: <d62e5784-0f23-431d-83de-9df82ee99a7b@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 20:07:53 +0800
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
Subject: Re: [PATCH 06/14] cpufreq: qcom-cpufreq-hw: skip LUT rows without an
 OPP quietly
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
 <20261223-qcom-cpufreq-hw-fixes-v1-6-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-6-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfXxn1bxel56Ert
 MEqPkmzUwEM2DdMo6Q9sOxm5aTWz+0FiUQqZfCd/vAzYTIOTn6npKdkm3+r//lfCLz1TvIHoQO3
 qxE5mADYrbjWz8LuljVp4jnFOaLENJA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfX+3t0eraoW7fr
 kdZsS090C9oAebTemyD6p3DL94HuTqTaF7fwhLO3wQTwM0OOmhUYDcWodOr64Jp0f501negM8D/
 swySDoQeKQw8B8murakwKidClcWi/bET987fEZFZTKrk7NB2n0f43GCIELOWpNKFRdy1Opci8+b
 eYkUVPPkzNAvJJy9KFI6Mew79Ho/tuwwlJzY+jQJ5ELxjqjKpVmcoZbqwPFAQR5PlEqr4By/6LC
 BPU39+pBC4NN4tsou0NYEZ9isTgIGA63/CqTmNLDtditO58spQ39qUlx78xla/N1RN7/F9Iims0
 0G3XET0279tBtiHY9BAL1S4S3U73A8Aah/WZjH4E80byEBn4tf8pEfIsvRkuqWzZak9BREDmUzt
 xiD4eU7wRgYkWsEb8e5AxGHGZvkO9802MT0pKAYmXq+072JOorUSKQjZXp/vnxYywMzltHuE5PC
 6mK6V2zrKBRWOQWMUQQ==
X-Proofpoint-ORIG-GUID: aiUr0UzLCxIuexZmwgUKpgT7raNiQIwP
X-Proofpoint-GUID: aiUr0UzLCxIuexZmwgUKpgT7raNiQIwP
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33a2a0 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=-XiJ6wNy6HSoTKgo2EIA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290048

On 12/23/2026 8:19 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> With interconnect scaling, the driver can only use the LUT rows that
> have an OPP in the DT, and it warns about every other row. The LUT
> depends on the speed bin of the part, so a DT OPP table can't match
> every LUT, and leaving out an OPP is also the only way for the DT to
> keep a row from being used.
> 
> Skip rows without an OPP with a debug message instead of a warning, and
> keep warning about the other OPP update failures.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

(With nit inline)

> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 9a4781afbbc7..ca13d9dce6c0 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -107,6 +107,8 @@ static int qcom_cpufreq_update_opp(struct device *cpu_dev,
>   		return dev_pm_opp_add(cpu_dev, freq_hz, volt);
>   
>   	ret = dev_pm_opp_adjust_voltage(cpu_dev, freq_hz, volt, volt, volt);
> +	if (ret == -ENODEV)
> +		return ret;
>   	if (ret) {
>   		dev_err(cpu_dev, "Voltage update failed freq=%ld\n", freq_khz);
>   		return ret;
> @@ -274,12 +276,17 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
>   		}
>   
>   		if (freq != prev_freq && core_count != LUT_TURBO_IND) {
> -			if (!qcom_cpufreq_update_opp(cpu_dev, freq, volt)) {
> +			ret = qcom_cpufreq_update_opp(cpu_dev, freq, volt);
> +			if (!ret) {
>   				table[i].frequency = freq;
>   				dev_dbg(cpu_dev, "index=%d freq=%d, core_count %d\n", i,
>   				freq, core_count);
>   			} else {
> -				dev_warn(cpu_dev, "failed to update OPP for freq=%d\n", freq);
> +				if (ret == -ENODEV)
> +					dev_dbg(cpu_dev, "no OPP for freq=%d\n", freq);
> +				else
> +					dev_warn(cpu_dev, "failed to update OPP for freq=%d\n",

Nit: freq is u32, so %u would be more accurate in both prints.

> +						 freq);
>   				table[i].frequency = CPUFREQ_ENTRY_INVALID;
>   			}
>   
> 


-- 
Thx and BRs,
Zhongqiu Han
