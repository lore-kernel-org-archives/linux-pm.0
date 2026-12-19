Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679069;
	b=1oobgs4o1VPGx/OE964BzlV9dCYHzX8+OSuRU00KgHBl+jbvxtZYdEPiLGF/ZQ4dQaab
	 keFarPjWe3301RRlBnbCwn1SLu9NVMptmd+zus1zlmRr6RZm4qYuwFCpiFJCfWo2fnUPu
	 wkQCydJ+iFhqrMW2ROJcypWoncPgRVUJ5yS1dHeRO6aov64+29yptnm/mM/1Ifi5HqvR3
	 zvYHyTBsArg3iyO8mvXsTRIMLP6kJfiyHQAlpIfMuy0qKQiGuEhsX6KdNzOLI+XkW1vmg
	 grRjTSd29ay0TjuokYwKAzD9PLKXcd+K9GobXKSyacJcyNf8isxofwbeVKNnETAFuXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
	b=WMDH+T5Rpq6vYDbrQYEiIzOQ4d7uiwN2WPgQnKtiprB0UTtUlKWvQbj/Cb13BWbsZ/lT
	 bAGLn1CXCEf2YQiFHUsmdNpTuFbvJjZSlkgDtlfu9F8C2AWFcC1p3VkMTonNmqw+lZF3e
	 vJf854f10NpJcKlYNNw2FJXAxm6rg3R8/LZkzt8JFXMlaQiFsPEvK8/gsqEPNr/vl4gIh
	 yTYMmxfe83nJi4+1ohKLqgFAddEAyoDXCg/K8AsHuuuxYZTuJDhCYP6VEJjqK6OFThcq0
	 /ZZkwyPVhOhg/2LBOknYCw+i98M8vYlSR9rx+MLHDjiHgxXW7SW29q5BtgLotL+3sEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlV+jpB0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF63606A336
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF63606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohcA7jIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlV+jpB0
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uZHK958303
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=; b=ohcA7jIngBc72mAx
	qmG0Y9GpZrPy5hOKkuO7J2Vxz+Ek9h7xSaaDjSe5zk8pd33csT/4WgFyfSJT5npl
	6Cze6fHB55j1fDI4hS1foTQacyED/rR/bU/lk0qn0g4zeQkR8bfav2E+NP4U2G8r
	BF486a4Xc7gzDBlEOJUu8NLZpNef0zUHQqSovOsa2bgkinbrc/mF/0tnFmaBVYkJ
	c3rvmavugUBcBtqsmg0soHtgdai9emAEqiujX15z6lEY5w7ozcZYRTXBeyyj1rv9
	T9ksIuVochMaDiFZJ141xhdJsTDqkdiAr00xW5ucoc5+nCXJguQ9aoepWxLdLheh
	yPIGtQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrwj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:17:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-943fffbc5dbso66467385a.0
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 03:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679067; x=1798283867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=PlV+jpB08DSIxbAc4yq+4WA1m6ft8Cf86jHO7/IBazBoO/biTslnw9QThfmmAxceTn
         UfscnY8wSjtd2O9bQg5AfhIEzakHQgzcIQJxCHe/5OE4dAZe/QrUGU9qkIIxpWiSN0JI
         MDMXFqRJ3bjKNqEaKlU6M0ftcgeIwazRR8/+qu0iJSTEe68GyLS5tamHOpYP6qjYOtcu
         FCeLloA36t27OGfQuafZ8lTs1mfYW8ZQV1gWqQ54vDnv+eihiOKe6HAHqaKKs5OdL0ON
         dsJUADOWfGU4EogLwPIiPs0RLcl/nnt46NErDSHYOjGZRne0LLY/ngWZRweZ5b+6Vyjl
         qEpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679067; x=1798283867;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hdNGm/WapF70LXf0V9gN6OtrRjnB2wgzabJyHQOUTsA=;
        b=SxejWZ9bdgMUxBqd+kDUZoiY6BXuE826nfj7K6Uy3LVLvUpk3uEPtqsl0LPkXaTqJU
         7oRY1dMSeXut985xef3WFrJ4QlHxA2WgunTKjz4UiR3hk5/PZJkO0nwqzf1a+orXGJXT
         sRdBBmPbZIQJ7XQNzTm2rreBdAXCy6o5ejOF1ILqgbeB2lOmkRv4OB8BcJxhPPe6MhBv
         DUffxGN+scTGseP4SDDa1HQC3cgfzBlZ1rv6PmbYQoJztQwblvel+q3cDpIVMnJ+af4h
         qhNrl3BZq5h4nogbxl3vv7yoDvg9oIw+YpHo5pt7Vn+oyoX5fUI8hjNBpq2EEudlr56x
         29rQ==
X-Forwarded-Encrypted: i=1; AL+hErFQDDytv+HldJVxTwLh91+z0n0MNl0sRYwEqEJ6T1GZLwnLrMVV7i6q2DY4ksSXSxGJH74mPzPaMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMMDzMtPDg3uAbTolThcoRZeFNtavG42FgU8xc+Q6vHXhefwLJ
	a2LhZvtKCdhpY6vppu1FwTVdNIEGXCg3k3vYiLnMH8XH7eI52uOImSqKUHllUHHznC/ChcxCglQ
	S68FmsAsU2Kr2Bnlrnu9ufrFNoWvxfbSl4WhPwio9LQQ/R0Bh9waLOoQQyp1siw==
X-Gm-Gg: AZFdTZfP1M7NqWjqQiMYunTXsgvzUwjD8A38CSYB/LMd8hCTO9VzLlSvoHcWYXUuIlM
	ch6dqlbgLaC6rhRSfaqZeS7aaWNU6/kfiKtmac+ge624djbTNsh6HF1ZgjJAhSKzil+5p6X6hNZ
	jl4ijRjs5930FlA+Xjhg8EQN1C2LJJkXEKvmpnN1LG0POICjjHf5NMO+cCHgWoXIYTG/L4N41gK
	9kt1ZuSiYMPQGnrEpaxN9/z+zRdtI+bMmNhv4SaqpbJL4uzmlE3GCM+tLxuBY11mzU/VBjJCA/x
	QVKXl8GPUeDO2SVdrp4EKX1HUQrFxW5dif2ESaBWKzRgYctFH6mVyQ0x4WfW8Jnf0M55NiA567k
	0OPF58We0gFASyR6DRUXxLq/u7JzpkTfKtW6QY5GH2vxxxX7AvA4TVqIpqpmxZwxJs9dUjvY0VB
	yvw/fnGg==
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222035485a.6.1797679066989;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr222029685a.6.1797679066406;
        Sat, 19 Dec 2026 03:17:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm34087666b.5.2026.12.19.03.17.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:17:45 -0800 (PST)
Message-ID: <a53f0283-526b-4add-9309-b6a86f236a9d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:17:40 +0100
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
Subject: Re: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-1-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: roauQnZHW4WSZdLh1ggg6JXzgD2gbaL7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5D03a3lHX+hd
 ADHoDiyNBvL2NVlHf9oltQFwi+IFlAkdl9oznWZSH3HzefJDtkZvQMmKT9MmqGiJKaT0QWR9Sit
 LRrTgkxyANI1Kg4Qh41qMo+KZcc7tDk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX+e/e8Pbl1ZiQ
 AEmX2YY/bxt30gHMGTNw8vcQZ+LqqdILBpT4AscsvNoRgucUcpBxxswFvQdWsKoUvXMXNQABLez
 32A1xiVld1sNqK9WLevdClYzWlamoEp6bctBLuTCPc26ClLPB6TzcBtn1uVjFyZIvn5p7mB6TMJ
 G6MqRW/swllQ3WrQwmyd715kWseKyef90RvisMwLHr9vwc7Cz9f7j6gRAZr5uFg/+6h4wHKAwtT
 qcOlvPQIhKNpXR5GK4HrkkgTuH5Vrc9WkCUTKqluYLJZmaqz3pvw1ekcYtmfiIXn/aLbeR6Pgjt
 JLCo1bRkoEoBu3RR0oYrcthZxVNBUY5Fw9W3kvXP2iizr1aeoIj5av87YlOB5y7DoQmDIMVqKHe
 NctFY5SoyvBUMk8KHw+z5oCQO5kBVsgiKXG/hTJL2tGxb70tJwoEw5QKOk2guJwND8fm1Ke9EwR
 oIYxBRvZdfzhaNiR0BA==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b2667db cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=dWMOtqYE5K2LGFHnKUcA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: roauQnZHW4WSZdLh1ggg6JXzgD2gbaL7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
> returns an error with the core clocks and regulators still on. The
> runtime PM core then considers the GPU suspended and never calls the
> suspend callback, so they stay on for good.
> 
> Undo msm_gpu_pm_resume() on these errors.
> 
> Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko suggests we need to fix this harder

Konrad
