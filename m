Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506906;
	b=iprPB4ywuCfWJmHP+f+PTXhUcSUNp3DHWwk/HJ8wrb28sLV8Z5Ityy43NrwAQhoi+bmU
	 XNRPd4c2f6806eIcpkT6p1wb1h6ZScRoVtQkrHJWvxTpVU2Pr5QRshWAr7AjbLDVlQhha
	 xO4lRHxZhA4Xd0NuqVXWa2ZGWDCm2YLQlqzuUSxCGFLjn6hAu09ONus00W3Tl+Ko+f/EO
	 ORDvyYHuIy1MG1fsknz2+NrlextNoDnq14+hrpXc/FcyYNs2arJQCAXCqpwncPXbV4UEl
	 g4Y8QaFy1oCgcU9qoAmpigs8XgPNvXqLIwXP9y87na+7dk0CHa0pWhazmejZkCosyRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
	b=v1sR6ZkEeYXDOaadLH8g3z7TU9/5vhn9FRNcr4VknXBOhDK/OuTOZNcApZmnSakivbvL
	 FUhUr25sNbtVurEyvoOdeGDwDjVmeLVwtQyyrbWpCxV4ytr5wom1HYiIV4Yd+hL2sKtga
	 QUzymf3WqAqg7l9FIv1hIQ4c1W4CpHpvPMruHAfVyS6RgBT5neDiF842LsgtLviQeZ3en
	 BKwqHadx96ncjDEHYKiHpIQIeVo3dPWtWnlH4K9Gmnan9L0EtcyZZejhhpDnL+cOycJqC
	 TaRKy6Ep5oTGBCG4GEn8QkuwyKQ74zI8D/V1uIYJwjGcNvdLesnzHXQgDr+rDkfFTsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNkNcczF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGmrprPS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0798A606A32E
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0798A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNkNcczF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PGmrprPS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTMQ2375830
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=; b=nNkNcczFpKTFoXUr
	iRcu8kz/rvHY4dJ+ODUaoC7rNd7JDQ+TJH+zZTuko4aX7WsQFFcC/Sdp/xEj7kGz
	mQPBoBRIC/Q11jsX8PV/VL2BRVnL/5O1Y4bwmQyi0bKmQgRkbKFnLao0InT1lxVi
	qvdtcZIutoAsg6siYF9UVGgKe3qIh+kD6AlytK+ZTktoqnzj4oyaS0nKJjzpRgL5
	tMKUWW/mT3zvFPY1Hr9QbE4RDSAjB8KS4XQG4IN9DW2hAQCZXl1wOf/QW1T6oXXB
	Gu+fUEe7HiZuOMoTaePAvepYHCEYG0GH3VJZXuGaguN6tog4LQnjN2o03sKxU0PS
	QNe6cw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjch3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:28:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-943fffbc5dbso15674985a.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506904; x=1798111704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
        b=PGmrprPS2wc0lIXSyniU1fOOdBCRKaMmh32SKAANBgt0GqUZXJ8QR/B1M64sC0Ld8V
         iDBi3AQUTKCy95VElK1s/LknZ/0Yb5ZvdWBgDzLuB0FvM6yP2gPXLcSTi52hJ8MSfSTA
         35cGQk1kF6rcLF3kwjniOWxbUYmJU/MOjqb2CrqdYm/mTGEZGGbAajTToOZcFWer8O8f
         ts6tesn9H2/16jr9FQYiBRVUb7RtZKSuttHp2dlP77OFBv54eOaHsnjhm7292NbdYitT
         Z84Ccn5E56gafVggbExLsZRs4bmCBvTZIftQ4nIhjJH7HUQpdqxgrGInQLzQZQSZ7igl
         ZCvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506904; x=1798111704;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57HSYQaThWW+6L89utJvIGLLS2H5vGDw1DAIvadIhHA=;
        b=esuSzZOcXNQxHQ+hKYxYP7zbpm4PyXcYQAZnhB9R5vrxGP66UbJ2M4rjhqjEA2/x0r
         hP2L4yNNTiSpoa/Ur8kyCEWSRVg7MApTe2tYqrLR19XmN4e5icp+0L6XTBUEU5dzozS/
         3UeAykB1W9ep8rwU36xJUFFIkIclVWwkInQ25ledDf440igeuGghy6NQ1B/qbTGbz8eo
         r2Vdg0xP3ZDt4x6MP4rTD4PlLyy8fWQy46V5tgkEe24s9L0anx5yBtVsj8yGePW8Y0kH
         AH80QZSZCPHQHSId7/pVCe5Kf6ZTqRq3LUrd1riOtXewDoobLeJHKpKeWYvp981LlsiK
         kH8A==
X-Forwarded-Encrypted: i=1; AL+hErHL3+cLehjvcp0D0UuvIuIeiPKbdS+VMVJMMk8LF+1V2DNgpuxHPjZOTymHj+JB4go0tIIh72N4tQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlgzmnPFVYL8s4BapL7/YSEt0lxHg/SUbIILeyEsjR02RG+bJU
	xonETghKkHDLIHvcHGEIW3ukxZQDgEiLIC4sTnQm5F53KbKmJrYOiHTIvVitXb3hRU2Mkv/nrwQ
	T2aoUdrhqH4L+7gkddR+hQCTJXzcMSJNZF4mkAcY+8le26LCbJxhYlGY/q1UV1g==
X-Gm-Gg: AZFdTZfefewc3l8NpfQBFMzSiLMe6TsRErwHmc2OjDP5/AszWn8yvzBngNkQh6bTZ1G
	8ve0nxb85VR8TIZnffbyLITU059aqj62tblu5k+FVLlPLFoulA/7o18fW6Pzpt4lDSeACYZvxht
	bCeVXYF96WVWrCkoaaVttMwZ1KGQUVSICyF9x0kJN7EuvTE3+p41rVNSLYQXr00O7MEEh43rGln
	6tTQ7ohs+qsrrifu3z/4tMnIskff/esAf6ekph6vpJs1ECbKgMzrZ7nrpmpexDfS35Q0HhghVxe
	4B5Tam+rIyvONxKlpK49UsQyvsbugg8ZwXOR8+8QTUeu+EGph/kzbU3fYIDlLXwTt25LAD/aZQz
	NGgcVbHIQT0RZO/Jxo8PokhxcDpgv981HtfXS0c7Ve8P3zeNk1Ukm07C/sYPqM6/8WQc55vWZJM
	gAtDYpOA==
X-Received: by 2002:a05:620a:a88d:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94f123df56amr212523985a.4.1797506904089;
        Thu, 17 Dec 2026 03:28:24 -0800 (PST)
X-Received: by 2002:a05:620a:a88d:10b0:949:6e6a:e85c with SMTP id af79cd13be357-94f123df56amr212521385a.4.1797506903634;
        Thu, 17 Dec 2026 03:28:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650edbsm2748405a12.9.2026.12.17.03.28.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:28:22 -0800 (PST)
Message-ID: <1b37d1b1-58fa-4c76-907a-2bec4fd14c80@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:28:19 +0100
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
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: msm8998: wire up interconnect
 paths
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
 <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-6-b1179274bd6c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXy27H8cssClI7
 heWJTI6OI/jBFFLeNP+17dLa/n0322rGPWDMfbARri25jfAY/+LzK4hihsB4sX2Rt+aX65pj+sD
 O31CeouOWYjGxLbSu04c89ZTYUthfec=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX2hKE+0EBJ1sX
 ZRFI88nnh9qqSrebXk6xKdX8ikEKRAdYhV95QXtptZyjNTeYZpq6q4iT84ih5tmqgkq2zyAtx4E
 mzS26ypgwASqEGZFOtK5Z/IU+QHmDlrrsbCW3gC0uqm2RQuswtZVaqrLY2ECoWagkqQm0sPjQAh
 AlCierW+PDkUckKDRlXf5I//SaqOgq+EIpZY8uTQl+yhn++PjIwNDTVNCGxqsMyT942owkD/p/z
 NozFxHM6BwlsLbBg2d1yBYQ0rZHKwZVawcl4v3M85zjg4FROyIeSyl+GyHOYTJmpPrjgimbnwDV
 um+AzMyQf2WOGcm/ckrqLeFFcy1N7SDYgGXcZerfPfk8HbOcALKUt2+GjPkFvUOjKncq5Og0Fe3
 uxvvOOYXGsEx/ZMFxAjvfK6Aa/otyXZ88OL78avbSBLf7Qazz13QpZnsU2szHcl3YsrkypZzG0P
 JEdQTNzI4KXxiWttBEw==
X-Proofpoint-ORIG-GUID: POt8WflN8q-1FBqaZIztpP8VtnOLvXtN
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23c759 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=3wio-q1cJ1YwesTtRIkA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: POt8WflN8q-1FBqaZIztpP8VtnOLvXtN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045

On 12/17/26 4:13 AM, Dmitry Baryshkov wrote:
> With the NoC providers described but no consumer referencing them, the
> NoC bus clocks stay at their boot rates: nothing votes for DDR or
> config bandwidth, so masters such as MDSS or UFS run on whatever the
> bootloader left behind.
> 
> Add the interconnect paths for the GPU, MDSS, Venus, PCIe, UFS, USB and
> SDHC2.
> 
> The GPU and SDHC2 drivers get their paths through the OPP core, which
> ignores them unless the OPP table carries bandwidth. Add the peak
> bandwidth the vendor kernel votes for each GPU level, and give SDHC2 an
> OPP table with the vendor votes of its data path and the CX level the
> vendor GCC requires for each rate. Like the vendor kernel, SDHC2 votes
> no CPU to SDHC config path.
> 
> The data paths are voted in both RPM sets, as the masters keep running
> while the CPUs sleep; the CPU paths to the configuration slaves only
> while the CPUs are active.
> 
> Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This should be squashed with p5

QUPs need a vote
Venus is missing a MASTER_VENUS_VMEM -> SLAVE_VMEM path (vs downstream)
(but we don't have ocimem hooked up?)

Konrad
