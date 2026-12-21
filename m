Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860831;
	b=fURlcH/oYiYm8qgxi/yPwTynJ4jntUlrIlrxVky1lh7u432+9yOepHW23ZHjJtDbt3+D
	 O0RTzAlfDQoTFyfffCme6szWYYDWfruOWxaEqVisjdrGdqBl0LM2WfLSciosX4ETW4zv8
	 3AQp6spGgU39nmJzysLdrT7ZW9bLA+ou6tED1zt/6V0+uyQq7WTwD89pL8s7Aka+V9sXS
	 eeMMteB0VHfWGAaYobJ2W4NpySKQBKuNmcvDbo3tHZJiG459Qcp8IjQT8HvdSeCceSVRy
	 HoAu0Id9i2pJjBD7GIFU6DfJeZQLgPmlL2ask1OGRi/s8XdM4kPHbVwURK6LMMUzMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZYYvTS5DIGbqAwLQO6gWQPLAYEY0CjBoYuFi1nQUXX0=;
	b=B8Eb6mSPooB0URSpGT1tSlKgGpsSpOEZq5OxRCF1ks2M0gjDTJMyb76OqrL13u+mdb5I
	 77zepzV+vMnKPHLGBTgsVrJlCM4cyABsGcYJOmEtPCWjv89GJF/KmOIlqcyNXLNtSJHWp
	 Ed4g9tIt1ffk94PP/5e3ZhY5lOU1jN+y2r0WVaWw51fJjFpKr8mqQ+Ln7C12L5Owh7/1i
	 8QgJqMziV2BMscPx4Aev4V4hLbV8ktWORyzua/fWirgnao/Yh8/4VQ8Bldl2Eh2G7uO4R
	 xFNCvPnAuMJsAa4l5kW8xwLOWyvfQA5eqQ/GXvxnHb6Y8tDFH2ghkCGyJa1Cn7TUA/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNKyNrtP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk8OOyVV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C0D606A335
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C0D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XNKyNrtP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk8OOyVV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVPK21036929
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:47:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZYYvTS5DIGbqAwLQO6gWQPLA
	YEY0CjBoYuFi1nQUXX0=; b=XNKyNrtPJsKeixqq/zu4z2fUaJp5YNtyS/W8Vpl9
	OdXHP67PNm0dJzsXMNyqV/IrEeKTs7IzncTnZaW8D9R3y+rQvIYzhj8l9rzJ5Z7m
	Xtfz36BDmj+3RqbRcTJqfSJjUoTgl8pf1LIABz7tFLOgqT40kKWM4W2CjvZ0ACoX
	9DFy7hyB5Rsdz/p6t3InIwfvq55osBLeIn2f0B8prEUEsOSw/x2NDi/VWB2DRoYD
	5BjQ+qpAPwsZRVKrTMCConruWyJI3SeWKYwnifXKijdAwAjzpgBRrOM+pJ6u0fL/
	spmzuUWfdn2oOjwGBupKqwpNw7dHoKBXtv9Y0K6BDaN3aQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rhcnw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:47:09 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7ddb2b9ca7fso85472137.2
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860829; x=1798465629; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYYvTS5DIGbqAwLQO6gWQPLAYEY0CjBoYuFi1nQUXX0=;
        b=Jk8OOyVV/fQfaO5MTdOhdosYNcdRatd8A3CfIHjMRVNYjhVFVH+kG3o/St1DDNbvUU
         38gUPHIdNqxbpP8p3IzOYypIscf586SAomSN0FaBnjWLxgIP/r8pZ4BYZYr/1ecq6fMK
         q9pYhk/U+32E05A5b3RwSG2Go/XTjEqccuzixWg0T0SsQf4dh8pECixtWlHVSxSH+GSY
         bz+pAXJADJM1aReH/jx6PHndDh1gAv5H1CJ5N/ZsxoX2sV9OZv/o+t/JnyUkLfqBjxU6
         m2sku6sAS0DaJiL+twqYoFGItJ1VMfRadhgF85oqwYPj6EqZwHtHiQ6tAESOwqhwW2yQ
         tXew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860829; x=1798465629;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYYvTS5DIGbqAwLQO6gWQPLAYEY0CjBoYuFi1nQUXX0=;
        b=e3Sv1z09rkSFt2c+hjZkdxig6/jkA3mMikIQDXhIP4luYV6ihJP6GHBvbBKcYuYEGo
         lmhTapD7eELzfJ5OIlBrefq4LS8N1RNgDX1vAxDP5FK7oVG56uxyxoGe96EmqD5Y3LdL
         bgsL/WbXcPvC0neMd7DwkepVF4RXvhdqT4jgsXDUHRpmncRv7rdhByDIiWIpNks3jUw1
         0vUVG2SuKMoyIYCnmE4yLfpmkTXch0vWQSAO8YgP0xMhv5ZG2P7n+gVsSbOwWQY9Pec8
         rpQ6WGPrxwVPLXYIsXXsvrEbTDYIEQITWldAUKzUluOr/iEfK+CUhKE/klULJ+joldu9
         jEeQ==
X-Forwarded-Encrypted: i=1; AL+hErEeXgA6P4g1xMp60yIvLLfPKYRdOoQhL9h46K9TMqgnZRF2GIiS2l2GYxJpIFuep12T+FRIdNm8Vg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFoircuVCMpnSz/tw2a0hfYdhLp7bTCtFEBCxBbc7eFPuWLQB6T
	5LXgi9cQIayrHxhSaJZUdJ/YBXk4vufxx1aEos5q4aSpufhBSmM+SmZTsZ8lo6O8i2xh7/QvNs+
	cKAR+3dKTYZLB4cP/kg7xBfo49qKR1Oj6+eNMhfLZm/USRbSa3orzp4sW1DeBG/a6VZmaDg==
X-Gm-Gg: AZFdTZcqyYl5X1KSOyIrbiRmEIaFF9SJ4iVUyrHX95uBIWvTIq2k9smA4jcudQ79yp0
	1rsQ9Az9KG7Ch7wzg5M31XNMTgosBZeaeQS+UoLeNhhYVK5fHZbiOprLU96hbvhvvesVdvWtoz+
	8vCxduypAtwxewbVXUpHLlqHD4S4ARSGJ7s1ymGfsjfCfHI20flu0Q8oFTnEriTHPEa1xL9EZ7T
	eSh+FmX/4hBRAHV+eCNswpoWpwccMVlzBdxPnzJ335fuFWAIvyct8PpjLwqUbAkbay0dsCQpPui
	XzN6qJAN+1GvbLgnP4ZDG1pGUvB95nUvAIKrVjbqGoqy3CPxw8rbC4T5P3XccAxk++In6Q6oHbc
	DGssfJwlwhjXzMWsROsMNKHx/LMfQdT9BXPIisNp30QZ0ZOjxabwU0ck4XmPSen1EN8rKDCta5z
	Pw9IwqQg1RsHNq7mRdTrXVy3Bo1QFTyrB6RoP1lfRxgU/SmR/YdtBLqnzOoUzSg8qLoohyR/3S
X-Received: by 2002:a05:6102:5344:b0:7db:831e:8dc4 with SMTP id ada2fe7eead31-7dd90346571mr1913352137.5.1797860828797;
        Mon, 21 Dec 2026 05:47:08 -0800 (PST)
X-Received: by 2002:a05:6102:5344:b0:7db:831e:8dc4 with SMTP id ada2fe7eead31-7dd90346571mr1913336137.5.1797860828240;
        Mon, 21 Dec 2026 05:47:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e58cdsm1436549e87.33.2026.12.21.05.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:47:06 -0800 (PST)
Date: Mon, 21 Dec 2026 15:47:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Marko <robimarko@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, ilia.lin@kernel.org,
        rafael@kernel.org, viresh.kumar@linaro.org, ulfh@kernel.org,
        lgirdwood@gmail.com, broonie@kernel.org,
        angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, Konrad Dybcio <konrad.dybcio@linaro.org>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
Message-ID: <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
 <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfXyiyBhXF42Qi5
 KoMqdDs9tz+8DKmLhehIQyHUTp0k95GmZj40ai+iqeGxZty7IwaoFIzNxRRJ0pYgNTbwk2y/uq8
 FPhMR7VWgsdw6xZXn8NNu5Z4CjeA/b36nNE6MRdGQCDnbI07OixHENHsy/DIlGUnCJHUp0VdmxZ
 q8Y/QukwVrAE7EImhnZe1UU/mxbosBRF6xuJRAf1XR8t4vCmm13eaKkN6L+RKCQ1GVuYpay2yg2
 r7mB0vMqMSMkpXWCplIrg4i6nN8MgNZVZy7jQQExnLZ9syzQ14YZ1nyaaBvIMvB1d8dfvB4NALM
 S0fjBIhfu/8IxQCZeDd7ApskXC3e/ASkpOpUsQrGMOc3g2KfSWvucNBdHWyYvO7o3hISkkrTMj0
 2NWvDzf5ndAQPB29zL108xfC+SWW1xq4TWyqzXfvH+XACmNGv2ZLlxkozlyxVrvD0+cdsMxdqW1
 OWFvlTljFnUXRO5kVwA==
X-Proofpoint-GUID: l7ToewJuMStTKriA0XXjHwu9dqQaxzFk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX0jxiXeWNsGnM
 pWRt0yu+YPo6lKHf4/E+VgkzgvHQkksFxgfITgAf0YB24gM1uE9mMfqnaIZJHJqj4S7NUtn7AB3
 G7bzykY/n9camIXcJG0Insn3dTHuSJQ=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b292dde cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8 a=pGLkceISAAAA:8
 a=uSwl-76bPHLV_ZvB6toA:9 a=CjuIK1q_8ugA:10 a=crWF4MFLhNY0qMRaF8an:22
 a=cvBusfyB2V15izCimMoJ:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-ORIG-GUID: l7ToewJuMStTKriA0XXjHwu9dqQaxzFk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
> >
> > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > >
> > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > interrupts to adjust the supply voltage. Expose the corners as power
> > > domain performance states for CPU frequency scaling.
> > >
> > > Keep controller and SoC parameters in descriptors, including callbacks
> > > for SoC-specific OPP selection and array power mux control.
> > >
> > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > Dybcio.
> > >
> > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > >
> > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > ---
> >
> > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > that?
> 
> Hi, I saw the series, it should be possible to use that as a base
> instead, but it's going to need to wait until after Christmas.
> I am worried that it's going to stall again as it's quite a huge patch series.

I need to take a look at your patches too. Maybe it would be easier to
land yours first.

> 
> Regards,
> Robert
> >
> > https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
> >
> > Konrad

-- 
With best wishes
Dmitry
