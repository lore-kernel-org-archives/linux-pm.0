Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131297;
	b=eqNiwy4dtMErg//o/yYQN4lSTC3dzkgp1Id6mfPeO1xrm93LN4FUDX9q3VIUW8WsVvmg
	 2xlEeQ0Gm3p6lzk/CV6KivSE5/uS7a8YTUI5S2uhOg8FRX0QTbHALE1O/G5LcukKq+efw
	 2FPpGL+OZfSJ3mrGkEshzP0yzXqRB8uDnnM/fuETi8ZpVRHIitamEV64dazrk8peeuvLW
	 A8+C1valO8lORAc2DbKwT8WpwJSmikbHlneol/TMOMXFExbaZRdu+wy7N8cXirC2VZhZj
	 ppam/o3gMFidn+djMPQGzCKrs+dNQ/tpy2ck01aT76VJxqCZttPJJXxslg0s2kIqDpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
	b=Mi1UOhetHxNstKAY/BF1AWHVjYej+vzCZVRLuPnSQXikwfS4wYTccaIOHBulITGqjb6b
	 V/sWbgEom/pJVWm+a1vDQT82Nx19bP8tFP8wWa8xcOg/WXmoKBy91nwh/Ozrhxt08mYs8
	 kcGVylkfdfWlTJh3x8jbLVmPyT1t2i3y1RoYbyTONRWxZrkw5K+2WyIg30pYpeiMgIZZy
	 6NgwP8+z4VoY88Hy54p/UB4yhTXB7yLCDxx85Q7AoTU8LIMmnXxE3tljoga8gdpoPa7pm
	 oXBcTawRSGxT6PAmuaZkIPU0fT6nS+0Z6sKvsPkrVgfPUnxnermvTRWjW3ezB8oKbSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YxKr/csq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud5OqP+J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC55A606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC55A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YxKr/csq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ud5OqP+J
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1T552072033
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 13:21:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=; b=YxKr/csq1ZpmjMRg
	8DZ18sGCb91+jKzGNftqOGaE/gwhI8sL23ESS23FrXshocBQlQPfzm9vHyZqKwtJ
	d8TIIOqe+uJaRnQRhb1cR+/5ezMMMbONMMbDXGuxYLUv+OWTJz/fG6xBIbJd443b
	rcB/JwAZmv3OhiECt6DQncL40yVn7new5EklTO+fmRZZbDA5Y+qhmGo53gY9ZiyC
	0XkAj9oI7KeFjbRxVILhzRM10P6PaCWSQJYTLhyvN/CfLELOKQbNO/A/YIrcwlV3
	1A/5PiZW+DNVdESVKXiAegq7sF8stLoJEYbOjkiVKF4KjQRbHyPVJVzkuByHsT4M
	rKBlHA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhm67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 13:21:36 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5eaab6f56c7so684378e0c.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131295; x=1796736095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
        b=Ud5OqP+JqvPvNa93X0gDb4qnW9TvuDiEc4grZGhls9Gxycfci6H1qdPgIpBP7HDQSv
         BOPHhUnI/nqMtZP2a5Rg+58PkeEk1V0WQgvBcnSWg+T4PNjj9hfy2BAwsA0xiPiJ8yzi
         AOaujaS+hczO/DQDnepZWVCH6BfREUSxiL+r+ULzWU8Rz6onVUbQqlVreNDBx/q9Rrb2
         m6B8QlgBQvK8tN4BcFBjogUxdpV/nOwskzC/VYaKgn3I3HH3lclybDXdtMicRgvwmXdX
         v1mtPqKFAdhWfugeIGDn1C4P6R46Gj1aawihltJ35gFXOVOhzGTZJi0TMj8zTXdnRzsW
         Dndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131295; x=1796736095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEmzToDGhtXntfbBBE6s9bV8saKjWvezCpScmGMaxYA=;
        b=hRX3ljaSXOfL292qqix7aDyVVvzf3tqCTB7GzGVjc3flVodg1IZhZa2nPwRwp/If62
         UV/FddunieW+F0DXfDgoemtxEzlLQbMbUdd8y5HuG7AuyAE4a0th520fy8pyuyzKTVoD
         /eWNcCr4u/vk7RtrcwSBgLWNh7lb8ROeW6ef1FrW5h/4HF/JyBqSHEyQIzrYiwC6ujMg
         XvX0GaY5nxUwJM6VxkfOJ4Z67oAJ4TVXm8T4Zx1V2EHxAMILN3JYYoVj+26vVFzzlYLD
         xmCv/jXsmT3KB87O1TZY0aigjwnSxmeN22BiIY6dqQx3zwRoWSIS9UeUTQgAY+Lk3/bS
         Q5vw==
X-Forwarded-Encrypted: i=1; AL+hErF7/hVLd/RHgRyQls3fJ0+2z3cj69JwzSAUCNZkAr1LW1pqOyduNb+MjygmAfVyJ/sSFih7ylF1mw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/9y+XaOiYijqsFnrnIVyFn9sXSmBGunaUar6n+AlM6tPolQqAv
	rebtIc4qT/ENwYWPZmUc6XhzEMihDU4ZTeTQNH2rrcqgfNUfBEFe7JqfIxaEXbUewQJFGsSRA43
	1k99ucpd9ew7TOnUBT/10FfICrMRD9D6CZEYP/WsVdU/EjRNsoGjuHaYA2TdPmQ==
X-Gm-Gg: AZFdTZdifXwJrYpDmBu4O269+/yUnajagFKCIH4MjnJLixQDqCOfWwDCwbV4+8jV9v7
	tEhnHz92fzv+m0nZCf02esOMeYYf98ce7yXcK4WktfXKSz0DXG30FqgNhPcv+opZo44XMVXkCCf
	WHXTXIaqP6FPl3+lwUsn48HmTAKCACEYws+HQt1BTHod6F+omHsoR6cWHsXK4y6hHCKfg7f0Csm
	8Slko6oGrhn1wjMnk9gwL5qau7iTUYxAPNCpJyH9OhbfpL2CBDOy6nlIPw2CIMf8Ygr/XH+S4lk
	i5pU3q4UjKCPOfJ/68t57loAMGkLC5bwId5T1IopBIYEIsBZgnp3bVzAAbn1zVCVVhSLheoK92U
	PeL6kkbdcbwDrdb8mx+RpLAQJ8iymZKNzc7CvHYKvLds5QteNvKP/iub9TFKwixXPy1Anpw==
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32975036e0c.1.1796131295269;
        Tue, 01 Dec 2026 05:21:35 -0800 (PST)
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32974963e0c.1.1796131294772;
        Tue, 01 Dec 2026 05:21:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0776edsm9409918e87.73.2026.12.01.05.21.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:33 -0800 (PST)
Message-ID: <d6ce195a-b384-418e-b1ac-df6f5d96ab26@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:21:30 +0100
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
Subject: Re: [PATCH v16 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
 <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v16-3-ff2a373e16d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MqKE7hjdtIXKvs7fmNQrMfqnEooRJxtS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX0MXavTY2w0Rt
 LxRQcZxLs/d8u+yNJHJCTnmXQ2UIJ8JJK0eXJiJzI42rANwiZcRMaOQ7ujK0GvMDDYX5qG4m0GT
 SqRT8MdjBqIECxO5XVaLdBugl6ZHzKnQYdxS81POb+eef89ou/+FCDxGt8ttOeSdUeslRe30gRW
 fBWTFxklT3HGox4d2OHxqnFHGPT3fzH1Dnq0F61TJ1Ebx//CqYEwfyESWIfFZLOnWwyKb4a+xlt
 Cl+I1Xvsk+RZg6SnnXceylUkKhMPXWS6F0JMGBc+9ajw9mg7c0HPVSESQLK8dnTkoZgoWTzEkuY
 +eyj4aIY6qOlg2nF1x655CLv0u8s1D5pH6j35BhLC+1cuCfwQUeqJDm9Y38G8IeVgTOMUxJVDpG
 LDbCWdPxXEaXA13Ga1gls4wnFPs4RMSKlahTOwe2WNWOQfb9+/xIDDxr0XFltnmzG6wE8d+z4M3
 BELMG1nteAWND2KkZNw==
X-Proofpoint-ORIG-GUID: MqKE7hjdtIXKvs7fmNQrMfqnEooRJxtS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX2p6GDJeKFcYF
 BKVA5zmWjfq64sd1bfCr731kJ1TSTjM0ovfj222dmbUM7AA2dS5LfyyCOPXHiIdHhuFi9K6GtFN
 ak8pjOQQMCZ8XPLm6ToNwL0jQ1G6vG4=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec9e0 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-0unf_D2tE5ZuV_aO3wA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 1:37 PM, Sreeshankar K wrote:
> lmh_probe() hardcodes the mapping of logical CPU IDs to LMh hardware
> cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4 maps to
> LMH_CLUSTER1_NODE_ID.
> 
> This assumption only holds true for 4+4 big.LITTLE architectures like
> SDM845 and SM8150. On platforms with asymmetric cluster layouts, such
> as the 6+2 topology on SM7250 where the big cluster starts at CPU 6,
> lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
> not register its interrupt domain, which in turn causes dependent
> drivers like qcom-cpufreq-hw to fail or indefinitely defer probing via
> fw_devlink.
> 
> Address this by introducing an SoC descriptor structure (struct
> lmh_soc_data) and an explicit mapping table (struct lmh_soc_map)
> associated with of_device_id match data. This encapsulates both the
> algorithm enable flags and the CPU-to-node mappings per compatible
> string.
> 
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
