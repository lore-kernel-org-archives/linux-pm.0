Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045325;
	b=Zb99sEI9JZTugVGPntilneI9IOy8onjCWfgQMK9GL1hbA3ET5PiUA25bKe/D/euSu1CB
	 5PKHuHgS+dAGPeVNNdzR7ZyRjFvIrciylhXHHcTG1U1vqyNVUfMjyymxfdztxHTDPx71L
	 AloBClWERAfcU4afKIC1WfFELf27ZMLlUMLAIqSXuJSQUGeAkY6i518uV0l25hIGszFzw
	 pf7s7ibxjXrf62gtKZgOMMid3k54QicSA4QTBJRu2TNS1cVRv86ZSCqIBgBsDBoXuaSQ1
	 59b2AUosplwlACVEMykMjvYz3sUkGLdvoV14AUTHZgRrgEjDv6LNyXeD4NFGWfmS/kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6kRGL9mL0ypkpT6z2LOhRjRlN2f6jiJDLUXm8AvruS8=;
	b=iMVHR0YtJuYijWFLXqXDQ2TVuHt/OoMjN0hGwio90h10o2rGofbJeWmHwM9cte8Nfc5x
	 tM6gIXNawKttD5yWpRLKBGXkm4IxVEzNoHnKmqdsdVwjaPQZv3FISRRiL+/ZJRL/AARsQ
	 ZciqcwBzPgQs7eEHxBKxAttyR51suELdx+mpeeE0bfEpiippaUeZgGORGGFR2ZYx8MXuz
	 6knaOZOWj5jqk501cyk0ua3ab6ZXhQYnr9BIdvbbKtvB+XbSPX3KLdPh8U/l4izVfHD2+
	 oQ+qKifvfhl/qKPkOWsGiUqru0v5BZ1azyP0JhIPc92GQHlgIxf/pj4lve9Q7e/KtqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avAEk0EX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHARRaZZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187AA606A325
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 187AA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avAEk0EX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHARRaZZ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8HF12763943
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:28:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6kRGL9mL0ypkpT6z2LOhRjRlN2f6jiJDLUXm8AvruS8=; b=avAEk0EXBB9g8zP0
	m7F+Ke8aELj+hJFzlEJMaACLn5uz/EEDhmUasB4Q5YPishvUd67yZKgOmttOkCRx
	DV75V3TnjEXb4qRharMdLF3Z3ikX2Ewu0TeoldaSVhdu12abukdiJRLDAiRh/YDe
	l5uqRvloKjQut4Gl4xzRUg18CzAZYmIq4eyM5Vo2MdKYtlEbHys5y0Pn2zFf7gi4
	TUCwGFXmWG/5MOre3y92hDguLXaPC8MOmlxtjib187kqF/flSdSEv88YmueWvvSX
	WksbP3IKyYTt9A0AlII/IS1iGnaDgDsV6V7FtAWtZisYUFPRyvh2C4ywqHW/7esq
	FMaFng==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95nds63b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:28:41 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ee433ab272so444491e0c.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045320; x=1796650120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6kRGL9mL0ypkpT6z2LOhRjRlN2f6jiJDLUXm8AvruS8=;
        b=IHARRaZZDOoNKaANaloPmzriUxzrgofHdFhAAYu2Ch/m6WxErF1Z19a7G26XfF0Hai
         WuVjUIJQZCAxyFi6Vlzhqxfa3C5EhB1XPcVSizBzVr/teYy9Jy5YWcquIGQpYJLS/rSC
         dlHrI6nsmF8L5bpNc1j32lCsQiO4YXcnPYmy+uMx5Q7I7WHxqo6/7WqmS45qWmgrYxTc
         JVGggrluPCduWCJCTGOAVvaYEI0x+YZpxCNTIWY2P0Miit3mIBFLGWAIhsFji8DuTI1D
         +Fq74QyfhJFVs7T9UTo9evX7NvyRstkn+t6B0J/WJxnRcOcPaq4L15wedNEAwLNYTS1y
         l34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045320; x=1796650120;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6kRGL9mL0ypkpT6z2LOhRjRlN2f6jiJDLUXm8AvruS8=;
        b=05sz53U9YOKfLJqPUKqGHv1vSmvGEz1WgZfSCRG8VJ+t5eSh4U51cLQIMkUaGCCudp
         CLVVggf4Spm4w9MdFFxxhy3ofvC0Foq9KNxZSJpNvIQWb42p9J03GCEA0CrFxKc5BqF+
         mXIexOOfMUhJnxxiF0Sh8ySbkQXzkKV4A58SLYBltJcjM9ptV9+S+ZhGGBXgcxCILqQw
         kT3nIHhMH/mDsBQ4a4RL9/7ERg5vbJJhB19jI4+b1stFR0wVYkuNQKQA24sY0Y+qdB5B
         NkNJAFQ77wGr3oElFxtpT9sCBdqF1QNlmbCpP8Gkevb3TAcL/s4pRRbIAtZgETYG1nkp
         FPBg==
X-Forwarded-Encrypted: i=1; AL+hErF7n1rS50jMDewYsbOENMjzF1w8Lc8Gso20FmqIdX8X2VJerQjWVn3xvdm5sBNwCf7u23G1YYBLCw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/blPiltKT+iRV/ya3XSxzN9REOmsUSmG54WAS2p66TOmmp35/J
	z67BBYvZyNN5fg2RV0+TXZWZRCfPDelMUkW9rLT73sm4H0Sds0VZef7JljLC29S5BuHwzyo4hNR
	T+ZroL7GdBnqf8xGwgzw9Q0Og2evQSovMNI+ka3xlAbU57VK12P75Swq1Pu31yA==
X-Gm-Gg: AZFdTZeG4aTnReEmDlIGnyqJbD9avABkmjghT8ZR/Mq7EiX/92f/JGlGzUyfL0uiMX5
	X7L2atZb8lekKGkQB2SOtLicLEGh90zVMObZ7Jm2xraqnLkRTSQmhOWykJ6NpsjIOwbvGAKarmW
	r8r0Rnp3XrqOn3RLyQdiwUgB1V983IvodYx1SHDf3ssT15hPCBWoGBr3AhX5EYx5eP2q82nfpiu
	Lv3MzPpoWycj62CbDPWsTREZldmh8BISJXyDtvjwdad4SxuTOBXikjky0Ey4b0n5PVQP9o7Z9Wv
	XFOxeViXnggsWDqFxryK4R0cYlsuse89O6W33YYLVIgDS33UkvAnWMBMsbFkP5J8UHXV2wVwKzp
	1lWBygvsfJQmYS6uQhwpQmpp6chikuP7Ev7Ks60+ZwG2XQm85qCyMqLFpQ/CA+++Y3K7/CHU=
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr22601950e0c.2.1796045320019;
        Mon, 30 Nov 2026 05:28:40 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr22601910e0c.2.1796045319491;
        Mon, 30 Nov 2026 05:28:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1142228866b.62.2026.11.30.05.28.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:28:38 -0800 (PST)
Message-ID: <55f7f3fd-9b8b-42e9-afdd-7f937f1493fe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:28:36 +0100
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
Subject: Re: [PATCH] interconnect: qcom: select REGMAP_MMIO for RPM and RPMh
To: Pengpeng Hou <hppiscas@163.com>, djakov@kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130130656.79415-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130130656.79415-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d7a09 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=XhCcVTaicvfchJVmxzUA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: Ywz0FiP8nd54Ok6RVIouLq7Au7b-44D6
X-Proofpoint-ORIG-GUID: Ywz0FiP8nd54Ok6RVIouLq7Au7b-44D6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX1R9IlG8AVuKv
 8ugDx3YaZVxKqnUO74sa6AoBCvntb+IY/M1Uzq1y8RfWnplHqJe/uNEuuuLfvjbeuoCiV+Gj7u/
 6cgr91RDMHrJb44QwEx1TdnE5GvQ1Do=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX4x9us8LNaUCV
 ACBFu8wv3oehXHhUBm2WjQ7YLCBy9fn8JKl6zZZzsfeDAayVwhbv2oEha6D73cZBCwmOKMBEabo
 mVk6mLfHRHd/qlqfLKCrvCxY4lAdjwusklckgVb7MTPEx+6Db1jG98Oou4+tpa827tis9Us1Ms1
 TsQc8cWmN856Xa7OEgQav/p1o4H35ENvyV0FJwU0l9GVV67/GB1ct5J8mlczwwdzXX831mdA9Dt
 o5y2ACQbDcG4wSg/j7WQm6AHGDfKpAqxeo8Y3hmouwnqbe7XxADW/Qca0oDsZNQyKeGklwEf82d
 bEQ9cyFgmWwmwPm6c5cpi45B6E5KR9PaCEFOJ8XYeGXk5OTA+QSmQDVNaVoUfj+Nyjj/g1LfykN
 usOhGNKast/FoecDr6iHKv3HZD/jTz3b8b/BqDVTS9E5MRMWSKPedQ89zGpeKrHbE5/SuMUPqf1
 Zh2F7eOLIKLBdG4Lx/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053

On 11/30/26 2:06 PM, Pengpeng Hou wrote:
> The RPM and RPMh interconnect implementations create MMIO regmaps
> for their register resources. INTERCONNECT_QCOM_SMD_RPM and
> INTERCONNECT_QCOM_RPMH do not select the MMIO regmap backend,
> leaving unresolved initialization calls when it is not enabled
> elsewhere.
> 
> Select REGMAP_MMIO from both implementation symbols. This ties the
> dependency to the objects making the calls rather than enabling it
> unconditionally from the top-level Qualcomm interconnect option.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 2b6c7d645118 ("interconnect: sdm660: merge common code into icc-rpm")
> Fixes: 0a7be6b35da8 ("interconnect: qcom: icc-rpmh: Add QoS configuration support")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
