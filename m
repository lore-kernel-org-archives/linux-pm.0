Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141945;
	b=hndAyWN9xff83pL4h7d1sl5fLdWRLkYcT+WLGy7N+nUolH9MZbzkDqe+ZuMBUzofdOrC
	 421oMYBksKl5oBP6DYw0HBXrUA+uVJGW3ycmLJYF1+kE3AOWxypv27tQERtHhwiwuWo1S
	 Op8wGGof84oZLWrXdwP+vpSnzX2n9jdE+MlAxC6kyrfQqAAGxjF1zyrBH/l69j1s5cCl/
	 35cOeiWF01pANBGieIDYt/k5rNBHEfGfMORRzll0lzvVMvyoAVp8U63af71hw6dBb0lXb
	 B4VgnMbW4FUvjzVrs503vxWdW/5WoT4ygpXoeHJJfCENbQ6LfKjEZ6twjlJISUNWQ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
	b=ehCWjf6zCTiGbbam0EgsW606aKGPnK8aFolxg47/5zRKG048XPZa7f4gVnaqLIh//zaD
	 5BhhynALsM4sNTUfVr7lloEmZa8UroGPxCyFf0KuUK0Prf6hh2ZhpPtUcR3chcElh1r0D
	 BHIvtS2zV+i9NbqjN3oy6YFxhdZ41D6J6QLnN5HdTtxAC7jUr8W5ELuo92cHU3H0RsZkc
	 bl5JFIekfLyvTcuIXHFUFrXgaNBzgxt13J+SMuC2dPDSKtMfSnEBJSjXk/gfgiTpHOWoq
	 qi0lTB/l+46EqdjCk/ZidCsDKxhqPlR2Q0KQATIa+E2oxN/UcyeZW2Ma8fuF0cZwNpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m55fQqOd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIh+8mou;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5E2606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 16:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5E2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m55fQqOd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIh+8mou
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7AhA2749761
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 16:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=; b=m55fQqOdALcyKCmT
	8pAmQzDronwmREfxwFUIC6//Stp7QTQptYElqXD/is/1vR7lsxQ8b+vRx8V//v0C
	m7m2h+5WToobQvNBAy+6YXKNkB961zuJzIOopS0qTtA3iGpBeivgk3eQsrfxPDPY
	nTpn5KXu9FOXqTIso6t9JGLuQPsyigMXbJ2GaO0VSS9R5PHgQRTukd2c+huT+yR6
	ydEBGr0mUxoesKESOvH3R6tAugQA+BJKJzfa117NQN7EFoDNMSH24dczLn2wNW2V
	eC06ONvM0Bzq2EfvJT7ZIHw8aUiajM38vZbKG4S884YiVad71nX3OAwVAgfSbsDj
	3ci5wA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33pnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 16:19:03 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-920fb8b9859so172244036d6.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 08:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141943; x=1796746743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
        b=cIh+8mouiUtOQ33+pmjiT4h6KT0g7LBzEN1esOQc9iaQikuyfs6JRcFAWhI/QrKo1n
         N0cR0KGG+M6XLFowTOOd67F8yniMrQCg3RlOCbfqXj8o7mRFjiT93xXHzwmipG28IA3L
         HbB9y3ycBeX6pRICeRIHoJf0PA9FG5tRvn2jjZwwKFezIPlCe9nQrl7hW7osrhwrMSuQ
         QdbAr5rxjWlHsjLDjyep6OaZfe8mcpdxyvT3ObbuaIMkz9qe+DY0Joy1d+wUVwbpHArJ
         N/d7Uy/VXz/jUiDNJzyC+3qFdDbT/j0b9omavlulhtnNV0qoi7Al84+VYQIjoFYZ7Knx
         DwBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141943; x=1796746743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILSgVDIZKmDzvW0LBYOn6EZVj3YEH4UDZ5Vm0P7G1MM=;
        b=hcdKLAjuivGMJaHXiqvi2Dbg44ExtzfM7mCED16uHH6FJiPaMZ0JS+7AiZJINI+dSK
         agAy93dk6/LCI3u8ItyLpAAjN6CaKTxrJX7fCNEGVUrfy0Mn6FrJP4QpAZFOremppPL0
         ngqfzK8awKKdaPH6hPz2prjuVQ124DFtnOPpDnpDZDdHHpEVTY6dSoYrAxhzcPplC95v
         NWZYRKHoBDil1GmwAPw04rest1P70rVRzkTwa+ofgvF9TwjQgRCSGt18NZZpAOOsbvXo
         fjgPrQil3KDqIREr6hTv2RzhER4VKgmG5O35ivzNG9s80jJ/80SUq27mV4i7KiIs08Na
         Yhlg==
X-Gm-Message-State: APuU4Z8xjPoyjgWjJ3ZF36jpuknHvSdhp4Fr42I7F5Zla+hfE/UFk6Fg
	dACXk2RK18WntMyasAxHH6EMZhFuXOpBz5hV7WQ3Ze4SLLwUxUqrEOQQBYiX4oCCRlP+PliexpB
	lk6V4CsqbXNEa2W2lwIQaTIPUKL4DvUb78tZ7IZ/K07NYQB1me2J3HZXz2a4oyg==
X-Gm-Gg: AZFdTZdhRgzIcx5/ssJpEIS2sOWlmeI6l/zxFngChDukMv5ftlJeRKWk0K80/Ya42Oo
	dlc8oTzXFfNYwcodweXhJhNt+qmrUU7WMXpKgh+LMQ5fKPC71WTe33dscoU3ZW89xuJD2mZRu01
	zZu3HxsviTYXx5Y/XFWt2cUHVEoGGkYmdmlg1V/Cttc+jIkac4KZ0h2t8d0q85prd+qPOC1TOPS
	QeiSNK4DvlfZzljUuKxNy6+TRT70olFicq78EP9GlUrTKGvTrWgAAfH88EPTirrcdEJa3Paq/FN
	GPGqEWq7RWFofpjmWNf4DuwS/HqBdYe8j2szN0EB2C0EuUSnyNI/jMBy5RzCKZBmdADgMrsnyo/
	zLXBdjLjdYSIAL+5UShZL8G25uSGf1Pc7lKqN0sqleEhmKvXLKc7GxnjDKJqwBlK61w/oBDlRWA
	Iwgo3FPvwChd8j6Cbmqwq3l6QWLpMj3Ta/0w==
X-Received: by 2002:a05:620a:6013:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-949bab3f274mr6755467785a.53.1796141943096;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
X-Received: by 2002:a05:620a:6013:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-949bab3f274mr6755459885a.53.1796141942421;
        Tue, 01 Dec 2026 08:19:02 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38319asm2867169085a.16.2026.12.01.08.18.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:19:02 -0800 (PST)
Message-ID: <001f1f92-df18-4cd8-a08a-00ecb91482e8@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:18:57 +0100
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
Subject: Re: [PATCH 1/4] thermal/of: Add thermal_zone_get_zone_by_node() API
To: manivannan.sadhasivam@oss.qualcomm.com,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: xY--1LqvHqGs9y1jhUhNgM5x5oO6B9Ih
X-Proofpoint-GUID: xY--1LqvHqGs9y1jhUhNgM5x5oO6B9Ih
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX9mmmAfm7+LJB
 teqsHVdXXRvtuc/GzltaO4tZ2jkOIn3c32cMqyGm8WHCXv0GWH9a1EinRqMig23/8rDmIfru0lq
 2scN5o7U9XChJY21w/qbSex25n/35T9E2A8K7WmELsrbp6t4bTD7A5Lt2rt5CVRjFNoZ6VyRnm8
 auZMwVQe27uVXO6NM2BFlEBJNykrFZmtz7sX1UrpQ1RBGkkfTNUHh3/4P28+1TUEp9gIE4bEGNV
 5qv4FJckkat+HAWP/IU9TziWdJgPauzBHifA42QrfboGkw6CKEShscCW3lTZc8TAp29U4Rg/dSV
 +tGjb6ito5pLxuEIsOTUCQTqZljWoXbL0Q8bnRD8OyOORqhkoOTGU6Sc5Wg0OlDueXqmpSMZ7p4
 va1kCqa8Yqk0qfaX9DcYPTvI9L6PcAnp6rgfnK9oz87enTwJ51xX+bA3ziCyaUIHg43/MXzFH9O
 p4o6lv0X8P97nVmK9lg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NCBTYWx0ZWRfX2MdI4FGiJmLN
 j6jSzs5qFqajjRZjmh9R9RUha6VMxkIVTY9RAbTkLeehzgEDJ3JQW5G+adZPyywgmaIT+OWo27z
 TN8Jkpegn4zA/hR1qdmYTrUMUvfTaSg=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ef377 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=D1S0m3lUjtf2td8vFFAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010064



Le 25/11/2026 à 11:17, Manivannan Sadhasivam via B4 Relay a écrit :
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Add an API to allow the drivers to get a registered thermal zone from OF
> node.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>   drivers/thermal/thermal_of.c | 21 +++++++++++++++++++++
>   include/linux/thermal.h      |  8 ++++++++
>   2 files changed, 29 insertions(+)
> 
> diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
> index 9e96fb1b033e..e38f67c19c8e 100644
> --- a/drivers/thermal/thermal_of.c
> +++ b/drivers/thermal/thermal_of.c
> @@ -530,6 +530,27 @@ void devm_thermal_of_zone_unregister(struct device *dev, struct thermal_zone_dev
>   }
>   EXPORT_SYMBOL_GPL(devm_thermal_of_zone_unregister);
>   
> +/**
> + * thermal_zone_get_zone_by_node() - get a registered zone from its OF node
> + * @np: device tree node of the thermal zone
> + *
> + * Thermal zones described in the device tree are registered using the name
> + * of their device tree node, so resolve @np to its registered thermal zone
> + * by that name.
> + *
> + * Return: a valid thermal zone on success, an ERR_PTR otherwise (-EINVAL for
> + * an invalid argument, -ENODEV if no zone matches @np and -EEXIST if the name
> + * is not unique).
> + */
> +struct thermal_zone_device *thermal_zone_get_zone_by_node(struct device_node *np)
> +{
> +	if (!np)
> +		return ERR_PTR(-EINVAL);
> +
> +	return thermal_zone_get_zone_by_name(np->name);
> +}
> +EXPORT_SYMBOL_GPL(thermal_zone_get_zone_by_node);

I don't think it is worth to add a new function for that as you can 
directly call thermal_zone_get_zone_by_name()

