Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590467;
	b=mzZxoipdvTAaEIrDTzlzEEvC4sc3faYdY5RKwd34kZEMIPgnJfmlO0VSHuWWrgUwEqes
	 WL2Xp7slytJxlIix/YaR7EsDxoBp+nCZd1kXWq+MaVP8W4SLPROI1w44pjXlT4L/Np5qU
	 6RmKfCskbtqVMn+alCaGDCTEuKHLVoh/JVDAOXWH1nQ3RxzqDRMOY/hjp6H7oVrK5r3e5
	 sWELqOO4ZYYdf3gr9PZEO2vNkGyjY4Bvw/pvS9Dkt23z5TNzNJUeTrMnYC/Jaua91YJd1
	 RgAUHvS6Sq0NrbIFHwCWfYPcjuyyolTDpz/4sN1X5T1wv8tX8eSAjIufiUzBS+KVTZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590467;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
	b=hvMGqPENLxrR+Pk2Mbpln+pkQWKUnEBtlmaBmsjRBEqsUJbJIY2sHUuTZFQi6IEtyfF3
	 xV6ohIjALYjKCEPzJCHyhz1oEv5M7rk8UETrMxa/8gwGyVqagycbD2Njk8bhQzuUzwSxK
	 QagotCFOby9TSixGj8u8lcrRTfaRUCEquh44PPetMUINvsIWgWUaZEW/OPs+VICNbdCQt
	 fKjzLLz7oWjX7aYBjGxgd+r4WHgRSlaw6rYFXuhtPIVq4wgFWzJZu2KpK21TCVJNDGf86
	 U4sQSYpXjC2qRU2KrRaSqiyDFjcgDgugTklCLSPhKY70GGS8CSkoB5lK0rBmKaghk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FheC+9Gl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irO2nMR9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55736606A331
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 10:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55736606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FheC+9Gl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irO2nMR9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0nY923019
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 10:41:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=; b=FheC+9GlkQKivtLi
	Zc8V3LXlKFVQfRMefxcXedV5kVH/GmWhORfnaRvrTvudU7++/vXLdI+EZjXZbWSM
	wxLCG5vGPsxF/HrI6EvEQwaAk4DqHD63ekYeCF9Ue382EmPcFPCm5DWW6iafX2HQ
	WOoTFOuFMOVxYeXeXvpZ7L8lrV4f68wwr/TT5Y3LfCcnDg/m5DnIJvznn2xyBX6U
	zmSmT7zVJ28Eh2ao5pFnrRHXxIku4P9RxZXZwmBPgf00TOJkhRZyMJ05VqYcBB4t
	F0+A962rjvpb32STWnbTr9xZUhCtLm5ki4AjGBArBcdbv+fg33l/CVxiamT7LIOC
	UWN4hw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu6n4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 10:41:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94f7c41163fso19524185a.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 02:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590465; x=1798195265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
        b=irO2nMR9CY5GIEbeqVJz9SYWRjpCbkJRV9PFBTejkLByy/9yr2nlwyaZH15w+ZVcZ2
         usE6V8of4tQtXrkOzxFsQ8H0AKpZq34uuVbSTuQIZ/SirtgybIoylNTgpuyFfFlWBHfa
         Wk7b61xPKxCq9q6yLYgtnm0a/mXGyXnq1Ka1rDDZdXCjTv2shyUblVGme4jfdMXuD/iB
         btpT9soqNJDE+2LUFlAJ5e2qaYSRwuvkym7Bqx9W3B0aR312I/tjA0XGjYOuw9qbV7Sw
         H40XzhAeoCMT6JufwF2B7wzJXloh7pBw9/dawP+9wd9CXtHx8fpD1sVSQs56QiXqomEk
         cvxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590465; x=1798195265;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skykimjId0Gl9aVolk/nasVGb/S05DfW1vgrDV1yFzY=;
        b=TINHFsC/SifNAgieB2DTfzuf6OQeW9YuaqgxVTCFUsYt6UNPyBX9qTM/qNTmINMLkl
         UgaXrSBSeTzAqS862/DRH4eOiXZLg6+gkrf9PbOS3OyShJ+LXaIJ0EdHU1fcJmKZ2ROF
         2D4gi9HMEkQ8yO2kF+dIlEhb6R+KG/E35RU/otQbmg+XZUy6xasRtDxAlspEaG8sS/Z6
         gXgJQDSGANUZ+uyCNqyXJfcIyxLX2q3Hamyw8tw0pMJV8Q2/FaBWfljhWqEJwHAq7ZmI
         7kEMCLzP2GvR5IKADvDYMgbLSS04Gght/eGAL9E5Xj4o1hOLq58DmkW8rbhGDVDCgHVw
         FSbQ==
X-Forwarded-Encrypted: i=1; AL+hErH7FJrTWdU+lvL/kPs2YX7ft/L/PGCMl6J5nAIQHjpV61birdK+c8fYxJV7lkNsZ+w7r+bMtvikAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIS5ehpZym+axz35qeyL3SWMq+1BXCsjs1TURq73dCT38z62AO
	KtXowpGWhUwcC/tVsMRV6JwdqXIZalX91fJzwxTrqXc5Yo3UNFmcaUEo2GPJUXMDK0+5TR+LbZ9
	aU6gf4sp4xw8ilfvRsijq6aZVUKYuZKZi79D60m+INXv1IwNToyLS5id+Dj0ACwMBQdaVPg==
X-Gm-Gg: AZFdTZdkkQ6sbDJ4XOr1c0HPDy7ErelJ3kuNBdeVpswmqO1qumV8I2vaql/KxxggI38
	nSvrCcntzeOOgRv4SqBIEreEElGWKdniJjEkbBKVnCnh1ZpisqddsDvVvtESPUcORsuonvTRX8n
	u0kU+CjaO3/9vZsKRt/vuVElv/x7d1vghWYzRTMJZdAptC91xSBEzdUqckeFEpIKZDnUiqyARA4
	PehixGE8yhQ3pQ7vXlx7F0cWY9WgBG/SrB2AGNmX7bbdd/Mfa6YKJyaBcPzp8c1QuGNKfHST1Ls
	4g+K40f/hQzVTxj8QEEKL2YbwbJyM/A/sIl5hoIMPbsNSP88AxF9xX0KiK57EgX9tOmalhsagBp
	zeAT2E1enQXA+gURmTS36NorI7iVX27a69iblxfYcdCILF63cOoIA8k+hmCgC5WyikN5AMoR57W
	KflXFNXw==
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr811888585a.6.1797590465433;
        Fri, 18 Dec 2026 02:41:05 -0800 (PST)
X-Received: by 2002:a05:620a:1232:b0:94c:a84c:63d9 with SMTP id af79cd13be357-94f13c28447mr811886185a.6.1797590464892;
        Fri, 18 Dec 2026 02:41:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3905198a12.21.2026.12.18.02.41.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:41:04 -0800 (PST)
Message-ID: <492e403f-8cd6-4a48-aa97-4d8a7a014e0d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:41:02 +0100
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
Subject: Re: [PATCH v2 2/2] clk: qcom: gdsc: Use devm_pm_genpd_init()
To: Jesse Casco <jesse.casco@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>, "Rafael J . Wysocki"
 <rafael@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217204223.54227-1-jesse.casco@gmail.com>
 <20261217204223.54227-3-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217204223.54227-3-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250dc2 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=eTmPQc-1Utp_Pc0Npa0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: rKSz4bT0KcH-Sa_37RKdm7kg6i9veXKE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX9ptpvUhLwfue
 N5QXjnevupvGzYbqUtZg4eLmxENC4mhdE9zB/zTZXZYOB1/MznfeNQVzXiRbRPAE1FxJdl1oanv
 QB5Rdcqdcy2vjvLEHWhwzwEU/CwT7kuwSL2ZTxQypO5y36vjBmkS7wpnPJ5qemr/1YeORGJUIEd
 VHKQuuSwda3aaqo7wWaOEBhmMc+/+bmC6uO8r9zf6FGc+ttr+h2ZaRxht+1nVo69j8K7M7Ycd7r
 cXuASUdOyIchJHMBJb6XQE6qlw433/4DSaAZpWF+eskodtuNELbP1+yAMd0NctxYP2vowMweN0T
 joqdTptvlagGc02Eka/7/7I/ZkIpYqRE71FjTciobUsolaswlIJWwhHBUxZXEV3vxHtjBonjG1p
 CvTz8nrCIh1Q+hglHWxiWY3bmNebO0j21INQYFg0I8i6iMLi33HSTOy/R4vMwKoDGZ3Cc73LJCV
 hZAL3DKrg9bj6S1zvpg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX7Ceq89EQ/dqX
 4x5lMvjlinAMNdAH/JMJ5Hu27CybH7fszku1nCTHgfyKRX90/BIQn4uVQqSsAJfjnSygwHXbQXb
 WPK/YGzUWRjBjLvlxfbn+SZ0r07xJQY=
X-Proofpoint-GUID: rKSz4bT0KcH-Sa_37RKdm7kg6i9veXKE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180042

On 12/17/26 9:42 PM, Jesse Casco wrote:
> If gdsc_register() fails, the power domains it has already initialized stay
> registered with genpd, while devres frees the regmap they use.
> gdsc_unregister() does not help, as it only runs after gdsc_register() has
> succeeded.
> 
> Use devm_pm_genpd_init() to remove the domains both on probe failure and on
> unbind. gdsc_unregister() still runs before that, so it only has to remove
> the provider and the subdomain links.
> 
> Also remove the links when adding the provider fails, as genpd does not
> remove a domain that still has subdomains.
> 
> Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

This reads "I didn't think of touching this area until Konrad poked
me and said it would be a good idea" whereas what happened was

"Jesse thought fixing this would be a good idea, and Konrad
suggested a different approach", which is normal during the review
process and doesn't fit this tag

> Assisted-by: Claude:claude-opus-5-5

And this, again is deprecated 

For the code:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
