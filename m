Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506545;
	b=xYfRLi0LeQAZRxdZtluOA35dYf1QY/+g3GX+X77lmXGzbrbBM7zkiN8xtHYAP+Hz4GSZ
	 qYtaV+0F0DOTtB+Lv/0OreFK8A/PHaU+ejzFQ5r0IB9E4d1liWghpqrabx+EnP/r2c1pc
	 RPddfLsTXdLDqprH/oHgRufkkCufu+LFa1XvIJ0x7KpsccWhMLCGOdpEi3bdl/pRnnPPo
	 jqXREi348W+WkOM19tzV0qcdFGFqsaYc3KjV6QPUTURImEidqn0oQGckTudVao5e+9MQU
	 CB0sgRhdLwqqyeWHKa3CMgEQmR+hM7O17WCJmk/oODjGXL7doe3lyr/IKH6XnVWrO/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506545;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=;
	b=SRIrHqBjRG+xc5jTq7gy/h8il5Hn+H2vr7YkPeYXZ0TerOBOIyuN+YbWgHqyrjzP1Mct
	 n1Knt6VgjysJnrDXHS1pwXmZNs69BqDrf7zii3U9t/leZr0JXDodO7NA9uw3SI+pPiBvC
	 4jo6JRnDHmQfbISPGT+nqWicoU9SLpgag9Q+y1LKThnuoMgDKyq5Fy1gg/sCJlEgpHDIv
	 VMnX4SpJxmxbhAKqDmZGw3VT/Bn62SYYQUhrzEqmld/7ZdUYYWRxbSpM5BdNJwor7Ylhv
	 K+IUpNQsqmc6wDyCIB3dbmDtEf9WwhF4eEeI6azdZx9vIHq8oVdFGV0VEsm6ox/kgEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mibku5CT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4t0DOMt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80040606A32E
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80040606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mibku5CT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4t0DOMt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBAtGe2339357
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:22:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=; b=mibku5CTFu+odyGE
	9LDXK2DeA9NHQam26/hpgThYTxB9z+eTOkLULO9mB2J8Fa9YIyT4FEF52m9d2xvt
	eupJaXaCu6C6iNuj5rJ7gbBehuGSysUSBpLMAiCgsxKssSCLS3xeyAvpJrnxmd9F
	bpO0SK0cTX6nvMGjhpBjpuAPFxoKLkCwp7oP6+64rauNUAGsiZpazXFxnfqP3hCt
	i2jlQrqGWg7WYKzFUV3zB3Rk2zNLsVRzpgLcAaEq/Weoon3Wt8CfmeGIKTyoe2gZ
	yPPWo7lVjS8xbMIP/X5BFn/5fBLZ9YN/fVaNeK9gWzK00F9mFTHR5pfwxnoXd7VP
	AKML9g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjbtg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:22:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so1315291cf.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506544; x=1798111344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=;
        b=T4t0DOMtdG2Fa2rsUUWLXT9K5ZhHnh1+cE7v/aN5Nvo1v8FIFflZo0GjT3qV+xJXN0
         UQJfy18mcREWjTHyfgHV03fqwaOdFHkaSULg5NHmkZAePOdRj5ISEkILIpzoozfDfoy0
         wQIM/pSlDiArlcPO93WjnDjByaaSzQjRtccRXdvvPkK6j88lqq3/wQt3BbThcJ2aqqZg
         qU7Ron/zs0ApQBY8Cqz2HxDlZVwbNYQEXGW8zC6rZzgFIdAyqER6ZGqvR7nuLySRARKY
         lia450M0n+1Ezz85mAsbK7QYav3co6MpnMPZxtpQF8YCq32lHdDAZtsTUrwdpO8IdqQF
         4Wcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506544; x=1798111344;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2hALhI/AyvXEelheZ1H3/gDfwOuZBVUCsXytISqdOao=;
        b=vR5hoTXoLaeOwA5g34jzPy22S530Gx/ySopOLZlsiZbg7qgTHWytNI63/rUnfudkMm
         K2Q0udvxf+H42JdAQMdOGcR0FlJGq9e4lfKDSzhhX618Il6WQGlsoVb1cZ+uMrDEIPCv
         TPpP5dAT7UXEOeoxEb2YLXhTrjqXm/na1uHUTZaG93okFMnadAjPXL1ksanNAYUWCt/V
         h5Ag0nvFNRnAroOAbwn7ngsnvpiFS7QopoZfDN7krGV9BJjB310GwnmM1jlOL68Ockfs
         5Pqi83Sdt+0EvLUlGeD+LhfeUPmcOBhDEstJUlf0IxGL8eQsuOaiaWuxdmTB8BycOIWA
         vURg==
X-Forwarded-Encrypted: i=1; AL+hErHQD3m7r1hONukeg4mWIQgRTJTw1legoAp+sr8iiql2FXY99HF1jXu7jeW1vgcn+Jz8tApaodEazw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXe21oPpwg5RJ2Io7jvAP8zD6lIs+LhzL2hr2Wb8cx4hkl5JNb
	NYscCPTvujZGpjdi+o1y4iyVd8EsJAbPIh9wiohTJwXqcaw5u1RqmRz19bCkEfq83zqcQ2kGYEU
	leJk6XXsBvf/EMDFQPMnpF8Hh08C/TDJgNC6qS6G38IFMI+u82PbslcIsDq4OdA==
X-Gm-Gg: AZFdTZcBW0NDRXSD/tTtJYyaNPJrkMPF3Lnu87nHXtjJ50dVeSMK76eh5Vh3UAGx1cc
	oiRu9/KjychmzHl4Y+F5hZcWMnlyU/Vns3b/Pm3hE13YufzzmPXLtxAmRUHkbVFSmtCeYEVi9sT
	4W/57ZdlxTJ0OlShj//rcVzazK9aWEVoMwY67gBrDURmpxwl/ffuGCuiJ/mVp2kj/gpbQgu/iZT
	lnwDk9ta/8OqzOVrUtneBXj5v5T+oTAzzXVObdWFURTjYnIWOEZCCd6HJXrpKx/tF9tthfQqST/
	MPtzDhaa3ebc3HRVdulcZH+dZBeHQVkLIyZ0Zvk6GOQ5rK/A/fx3AXLXRO1G1K/ulYNFQt+Z4iu
	5dsHufD+asFDbbt+P8LVpJLk5TlduREiodueHFnyDVPDxFc3kIT8cqb0A9kfEXK8KGvZ7eebDDj
	UTScJ0Bw==
X-Received: by 2002:ac8:650d:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-56050a4a54fmr23235501cf.3.1797506543713;
        Thu, 17 Dec 2026 03:22:23 -0800 (PST)
X-Received: by 2002:ac8:650d:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-56050a4a54fmr23234991cf.3.1797506543181;
        Thu, 17 Dec 2026 03:22:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm2102913a12.1.2026.12.17.03.22.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:22:22 -0800 (PST)
Message-ID: <2ab3a3d4-1b2b-4db4-9879-46141f2bd6de@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:22:20 +0100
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
Subject: Re: [PATCH v2 4/6] interconnect: qcom: add MSM8998 interconnect
 provider
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
 <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-4-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXyEsd+J3GpqFp
 wivV3WRHUI8puzwL3vXdFVDLXcHUeqHz66cRYqNamfd9A3ZQDnpBWUnYvwbul55lZJSbAcJp7lA
 wx6bAdOll5k5QbEiTNK8+IB9JYhFCfA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX/8Le2R60ip5m
 8pAcdv98gr/4o7Bl+vDN1GXyBYa/peckCejv7hEUbm7JDh8HMV/IUYd59nL6wxxBsqZ2a8IUhiN
 nJ5/OUyUumC3HX79c5+9y5l5LgRS2Ye+Cvd8QO3orG/WilPMXuahCujYjW0dG9hrQQcPDXcP9N6
 izG3romowft5SbuLgW3+BbZ7+5iA0MyMJKK5o89hm29BBBxR7cm8aZbFdsjjKbfHcq+4jUxad2R
 lfEqQeZHaEQ+rMbUFJg/T3ikCMPmR6eOCZI6jtKqhf+U8uaEtIrluwIFV6v1yNS7d0ljAKCAPOk
 5Af8NHZnr4j/Dy7/pr4J17q7JSOXiN/W5+vYXheFbTXNISJENZNpUd3iFfuQliXf1ve38qbE3L/
 uVSt4t4absZh0HCX7+bCnrh5yUNjvy+5R0U7m26fqEsv/nVuDaT4WYzYU4dfr3McmxiAipnXZUK
 pHJAtDn0whsWLbcXTpQ==
X-Proofpoint-ORIG-GUID: Aaro14HrZQkKpFbcWdQIHabD7kz4T3xX
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23c5f0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=to9PWu2TfOAR31G0D60A:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: Aaro14HrZQkKpFbcWdQIHabD7kz4T3xX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> From: Konrad Dybcio <konrad.dybcio@linaro.org>
> 
> Add the complete MSM8998 SMD RPM interconnect topology, including all NoC
> providers, global graph IDs, local onecell binding IDs, QoS configuration,
> and RPM clock resources.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> [db: add the vendor bandwidth coefficients and the CPU route to PCIe]
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
[...]

> +static struct qcom_icc_node mas_crypto = {
> +	.name = "master_crypto_c0",
> +	.id = MSM8998_MASTER_CRYPTO_C0,
> +	.buswidth = 650,

LLM points out that this is highly unlikely.. although downstream
insists this is the case..

Konrad
