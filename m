Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811933;
	b=Aj8QGAaina4z2UQ4Eefh81LXHm0XNhzubekFcKiYPOWostE0aTguOzpR7y5fAzAwJSeE
	 VUJIt/Go8C1viJSrsXstWaMCE8nyOVADBPPfQSV7+eqNIldem2rR0UsC9FV49o4qjho03
	 SdoCV/+ODTfbv+gRXq9yXsGGlVVqSxuQfl1y5gTnNSkgWY+9C73ur6Xbd4lDS3QW/fiRD
	 IlwoI0paQQgusSOeYifrIEEhYIAuEoles4uwFGKcu4eTPU56NIPlVOipNcSIbgQhmC997
	 6lNG6jZD27b/LxP/XPam6uZxaysIgTgKlKfNYDaG9f9qkqXlR8Jgp91S3T17XXpcDXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811933;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=;
	b=UyZSyBBsPSjNdragNleshPVpp3zFifk8tAVMNtVOrvzVLAUL6lSdYx8VuooNbObYhwp0
	 iVj6TPSeQayPxWpci8QOcyKy/xdGbrcQumKqIoeBzT8I5BnC+h3WrznMicPe0E1ZQpmDZ
	 +xkcQK6ijp8Jjb7R4pMLi77S0NsYWttdG/SG30esvqc/ULSaaYDEzymYbOJj5XDhKVssv
	 h02q86MGfy/FhQbu9cAYlcwDs1q1X670IOTR47QLpeLfr8+mqPeU0HEMC0CijcY+zOutV
	 pEBn5ykHLZo26J2o48JmEAovuB45ovIL7ozyC57tMaTNAjy0zGElKhMVgRX4yZ5VUaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXFkkkoy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEy8Mb4Q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C71606A32D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 10:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C71606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXFkkkoy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEy8Mb4Q
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSM53334547
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 10:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=; b=fXFkkkoyAtJP4ZwW
	sEKl4reaXXk8KYt0OHQfeBVBwhVmFNZObnTZRLrAidXS9ZUWtYqTo+PA7rE+k6LF
	YBctDhV5Rx5mCGk5dUCyA6EOEZdX4ZHiLWyT9AYpe8+nvM6AG98nZNhf50ezbiVd
	piGpKNAOJREN+Ewoqt56ALlR5+UaN0AUb3lr3Mxu0pQMXBN14OJEg2vbL8x3w00L
	pP0WxKA6viVkVvyDjl6wpIEJhS1zcT+GN/nIf+XPhggaE1YV6eyOjzDU4Or96iqW
	wLGj2zOu1/GS14cc6u/Www07gPpJfDHoy49bGPuenUCM1VC/82jBJMHPBMBnokYp
	ToHXeQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22vvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 10:25:31 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-530cd3dff25so1475581cf.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 02:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811931; x=1797416731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=;
        b=iEy8Mb4Q+ww7uE1AB78Duo80WMq0NukkQ3FBlfiIj3Xaxpb/H0d7aXaqP1ykDh6oBB
         3cMa8B5JMJN2U8DCh7bZJo4y7DO30udGN0axVGUMuydgqTm29S0VZGgTtsWKa7+9UZZp
         xrjGXRnNNP1jMhK3lkpqkLe3J62WsUmaJVOnaV4HFdotHouWvFK/ThvXs2AzaD0qPvnt
         cqVMureuZOw4lUU10YafqqbPJ29RwhtO0TTtL0Aw7z0QDtJDZbO6T5uZJKzUdD+nJ4Sm
         AJbDfq0tCz2E6feH/FaHv21S5TjZvzHig1pWo5OWLLvns5OJmu7RHJbRZs8cCSnNbzT3
         2KJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811931; x=1797416731;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=syIJCOs4uE5sBv+0Ac3ee+aNcAFZYbfB4DCo5CHOFvw=;
        b=CVknrZjxILbbfjrYsjC1SudJqkUcItKmI7f6OzhDDCL4AC7vj4CfII8xtdihbNM+8P
         an6RXnWP03z4HLEUWcYG0BlO60BIySYQtp6qfa48+SoTVaQSpzZBaEp4ExriE1immieV
         ShJyF8SXEOJ+YdpLba5bD2cUbRv1K5LIC7hohgqzbbnixOwbyVbJ0mAIA6YTpcGdA3HC
         7TZ6l0I6x4OqdN9CM0vvlK803ipgPS9JE83/GHQ6fmS7aiTfPkdStZJx2jHKmbVZuje3
         2KLV2RLiHlikWMhynQXrz8ok9Mn0n6VGex4bG+8O+zlAlhhoXqQR0HNo8UQqu3RPidvr
         R2WA==
X-Forwarded-Encrypted: i=1; AL+hErEUfpZ4nilHwjKnMnQ0lfVgpchSNUVxuYHodPz8T1d4bRMSvKyjJuuDOJFY2/FJ8ZA2ZpoRBPpqRA==@vger.kernel.org
X-Gm-Message-State: APuU4Z89ysZ7ILVanexPJmOm/ELFyHjmQxb3dfDeNQRLpNjC63Oamtew
	pn4J4r9wkwVNj6iC4fe/ROEzIYj5z7XQsm1oVuIa10I6+TvnJqYaq6FsXT1lawT4Fn79O3FMFuS
	SHdGowBfpZtvaMVTtwlLMuT8+ByBMc9JCtXueWlm0drIMMe6pGLxUmuPwYP/BVQ==
X-Gm-Gg: AZFdTZcO0jEe2b0hHwzDn+9t/XLXi+qOxHWbJqxdaomI/tKg/yipNLHepP/jwk3MNxQ
	FPsgYdDs+gCgF/Od4zbkclK+6os/sfwU7c0DcAGxpeaB/jd+rjzxxX5ady+KTJJdKMHen8tiU4L
	EZMIDKF6qUlpnTx6KM0/Q/HbUm85YHzWwwa8iH2HqcRkSvHkxLqQWAAJ2S7D9BpTELzDLpJ/jD3
	9bU26RIRDOcbQl67Ae9UXZiZpqTMg6dWEKcD1sOP2Nq211sbW4e/d7JRBILNu3Vok7OEKqpOtzA
	MqXlDp06twJRFWHiSGzETCrquwA48LD9VW9t6heEP9upL+Io7liF2CJRqhAid7iZINuZj3pR5/K
	E1+tZXXKa5AbA6XotkLrflWB0YTkmHzKFCV3FfeuNq4K4fo4dwGtFKd3rGFyZvsWLO+zKZw==
X-Received: by 2002:a05:622a:6f0f:10b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e84fd30a1mr9093711cf.2.1796811930358;
        Wed, 09 Dec 2026 02:25:30 -0800 (PST)
X-Received: by 2002:a05:622a:6f0f:10b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e84fd30a1mr9093321cf.2.1796811929744;
        Wed, 09 Dec 2026 02:25:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6666fa30sm608920a12.31.2026.12.09.02.25.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:25:29 -0800 (PST)
Message-ID: <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:25:26 +0100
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
Subject: Re: [PATCH v4 2/3] powercap: qcom: Add SPEL powercap driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: V04k4aH66dlLhU3I8_jLaiMylORkrx4S
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b192c9b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=9ed7VC2hMDD-m8O9muMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: V04k4aH66dlLhU3I8_jLaiMylORkrx4S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX9jdPL5C+/pdg
 MQjHXYbGuTl9t/WJ0DykxOhpAkK8gAuoMumD3RMjjODpialGNnq5nfrxrKkiTYN15Z1ElgEM6zz
 ie/mUcAxjVFz6ouqHxPWCI2+KiT+z+g9pxfL2bQEKLzC8q6YyeUV5BzqoiWxzSZ4E4qhBpu9E9y
 /whwAU1Ou6AePRdXRsZp/x07LFj/vH5vB6iOa5HbyadQKuCS44Eu5bwFsVityJqDUGl/mZL+t42
 TTU5YKZ8ZfReYBlDaCMm5TSMYO9lfyU8RpZPKSqrIyxOAe1+/dxEusleKloF1Lwl1DWRZ/eqtgY
 SVQbwMHfZyyDYyim1FrCou2nJ0x6lZROQLV/6CF+Bu0CMHaHstBmxaw0e1w0cYg4iufyCZZNHv2
 69iri2YRcUQ9cdwAXOxL2g53vWrVXedh7Xbwvx6nnfbfCsDIU6UCAemoQK9Rd5KX6h5ooR4yzC2
 CaqdLW+ANU2mRG7M/sQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfXzurGSg+rRhuh
 nfebF8w7NgwY7wJoAT3WaAo2spMkwgiq2TGX/e96iS8NywIdqhebLny8Vlzs1kxHwoUs3Un86hX
 7EHarn5beOKUjGY9p4gAZ+DxioROPAY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090038

On 12/6/26 12:56 PM, Manaf Meethalavalappu Pallikunhi wrote:
> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
> based power monitoring and limiting capabilities for various power
> domains including System, SoC, CPU clusters, GPU, and various other
> subsystems.
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through powercap sysfs interfaces.
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> ---

Sashiko has a number of comments

https://sashiko.dev/#/patchset/20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com

[...]
> +static void spel_system_pm_freeze(struct spel_system *sp)
> +{
> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
> +
> +		if (zone)
> +			spel_domain_pm_freeze(power_zone_to_spel_domain(zone));
> +	}
> +}
> +
> +static void spel_system_pm_restore(struct spel_system *sp)
> +{
> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
> +
> +		if (zone)
> +			spel_domain_pm_restore(power_zone_to_spel_domain(zone));
> +	}
> +}
> +
> +static int spel_pm_freeze(struct device *dev)
> +{
> +	spel_system_pm_freeze(dev_get_drvdata(dev));

??? please don't create single-use functions 

But more importantly, you had a driver that was stuck in review
for a year, and you decided to increase the scope of it for no good
reason, only delaying it further.. I don't think we want hibernation
support until we get our feet under us

Konrad
