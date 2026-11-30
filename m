Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037317;
	b=yNOkStRYwM9LgfqYlROcTgVK+cS4BQgeRT/BPwOwX9/smuCFmcoCISA3sWK+doph9/Vm
	 i8MCHqVJGsDYrtpdDWLGonitATaDMYOfIx46MNECgiTKK2qBhMcqBQtiUdqutd1Z8/3WT
	 dA8jggH4iTwdVAQOFI/2HjZ1xKzazPfVFG2+4AJFh18koQp4ndjAiNiEmggjz7wYqjMO7
	 gtOkwiSkeyiYSZLohUAoAGVxDfiKpDn4PZPrrJiPVc4DzRF9vU9LPWUOWr1uMlpuOukWe
	 61r3841M1WRkavC+fNAX5Fvceu7X1+3XMiY/749iZ1QQvdPyFwQi55TIrinfHZT9W+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
	b=iWZmE+neTWItMkyIS4Yk4zBD9bTRXn0ljTqRFkuMQUxHV89yr/QOjUSLPKGMHwFKAqGA
	 EeyKDkqxrozPKOW7bS2Ka0VEpzCrDj19Ct2Oja+1wb92TGgcSoI9lU5j/uAt6LhuaZ916
	 mUvQYk2R5rtR+GO8T2DNv8jnC9/NXktAXABLnHqtaIAvUgBbTHcErA0UAQpSYrKO0ANBQ
	 UhwCmRUq1ZWmk79sR+9P8PmKjq8ARNy6Q6igPKNJaiouNSexZj1pHL1LBUl7QCv1JlkMx
	 c7bqkILa3HysgM/hn4MtOZLpJdQER5DfeBrU+QaadzVTEA7+A+WRQwlpPlCcYc+Xp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIbqvYX4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WwqIqjcl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C34A606A32E
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 11:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C34A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIbqvYX4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WwqIqjcl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHvfR1969965
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 11:15:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=; b=XIbqvYX4T9ygyMye
	QKx/mrJoblTowJEgjIlU2DBauj/U70Q8K8hSvFUe1a5e+HEonCvqIPsO/exIz/tG
	1BdKSRhoLHZkMxZXm8W+OT4SolfyUBWNWSbQ2MSunkp2SaAyYCsY1RiyfHG7lGo9
	9dIBP7TuOV4U/9p6g85vtIfIIQQCMQostwSrE7iWC3eIRAIowupmtjvzuJVUJYfd
	r5LueCliry94O4lGY2IO2Xe0G4HAXVGHeqaR4tW3jCMwY6ggqMLdlg1xkS4AECgo
	WM8zYfxeoaTWPcAXKfVlLoeqhaBmBOTUmGWt0QclZbiFkPDo6bw4pQCqwNfYo0Bz
	smcqxw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793g7ar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 11:15:14 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso366734137.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 03:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796037314; x=1796642114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
        b=WwqIqjcll7XGXZsk3U0YYoD3Au/3Y4PbqcMXHv6yNqnU0+iIwGyVkyiV2XPoIHN7wz
         j5nDdmO+VjWRFdPvQMLH3kyaAxJhvg+V5+GFl0S9IcV35yLARPj801Ax/MJFEv/LlbOO
         SLnOdpjfIa0HNPmGb52qwvNOy42dU48scF0F/A7VAOdk1KXG95TaNtGTmUj9xgP0nX7L
         3ShyMAnrhF5Yt4VB7r2ZSNDsasKv5QkMS5tuTzpaXRs0fDEzxGLoPA3Ca6umgLPQvigS
         p61KMv0+zsTdVMEWFB8JUS0fAVFQKlYJ97jCHBZKVRd+JxazD8ca3vjrvSAdoX9XS/jB
         bDow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037314; x=1796642114;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
        b=u0IXaPaVLXrNMFtSFztb2vlviMCD17SmBniNuTKaJSyxwpIVIxpa8M08KI4f2Yq+Mu
         zkva38sMEc7iDzngD7v3Zix8pJtJYzpmWzcCIV0WM+fajbUyS6LZ3l/5JuCKWbzwCbti
         YxUTqDTadIvS/Lj1sElDGpmU0EpCcr4z2OWAA3DObvt9DRxBxYb9A49heujg2RzQWqud
         sT4dH3tCBnrB/iYuMXaoZ6FyGnE8f9PZsckLjcif6UKBqlVtqcOeRMtRvhN6Xe5Y9wbT
         vRXT9JKLUELsJcOhzVOCX9S8pYdrRZJo9WsWciarFkvM2C+IJ5Q9niJmORv76cIu/uNR
         bYBg==
X-Forwarded-Encrypted: i=1; AL+hErGo0lamCeA8mcw3qLzmmDSSmf2HRJHN5zvuKfDa812qPM5wPH3Hn74lgP46u7IfQoyH4+OqXGpLvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tfeu+ok17hmlECKAqyHsr93TcF51n8yJhCtL1sK9RNN0xgm5E
	PZ0cmiv3aJBmVMs11q/Yexdjwp1OybZBZccamSZeHdTYHPgUeHHldx81c/9ZMqGloWQ97avSi8p
	Kqa6yTEI9BFh7WVEtICzL4SM4lWz/NeSWDP/ADw1Qa4k9nn360BPHJeRDiq8OIQ==
X-Gm-Gg: AZFdTZfcHuMY9k+geUprhECEzqr4W8be25uNCloGPYPuQNEKNTyayLrpyKplxq11kpb
	p+8R4klrSWUtIJa0tNbQ3POW2gSFXfzrNnDsPqSn3GdHvJ7K3XdEb1oSj9FBjnWKuT8r7wU06YB
	bcumlRKZhmotPPFBCUpIS0lG8bU3OAdSLRmZZfXZPtPAA6JvgBUQZ/4EjoylH7Cb13WjzY0d2S2
	54kH3FvZWqCgqE4L/CpdgJL1OIr8kFjEHdVMZ2tWfaTqbo3F6OeaXYIFfXenUNpMheNVTQmNYnE
	E7DyeDoWtiZqjDQwLANzCaI3TJIGvr1HiN7DXUy+pk1ZlBsvl/28k8JEozPcTPJXtV8d0lZPHLI
	o7jf9AtHLg7wNrNHxtpDXPTOgjKr6HpQ2L57Qw1h/A6PL1P/WG91DfMVeF9uOiJa7gwXW7KQ=
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr21982461e0c.1.1796037314281;
        Mon, 30 Nov 2026 03:15:14 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr21982439e0c.1.1796037313782;
        Mon, 30 Nov 2026 03:15:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42easm1139115566b.60.2026.11.30.03.15.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:15:13 -0800 (PST)
Message-ID: <9b728dd9-d20d-47b2-bac8-491c90e1e8d7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:15:10 +0100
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
Subject: Re: [PATCH] thermal: qcom: tsens: Fix potential repeated removal of
 shared debugfs root
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261120173533.3924126-1-liguangshuo@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120173533.3924126-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX/dTXxJqIR+Eh
 zhNbTsF/qDhZL8CjwqMRrEbL17keYLN9To/tlA3780sL9Mkpb5wq3v8qjGRmhpxQ51bZCsZoXci
 Dk6wAAoOJZ/HW5aW9KxdmFcqiI6nbDk=
X-Proofpoint-ORIG-GUID: fLIOYaf17D0s85Zgo4-CQeRcsiTST6f3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX+HSPYlcStUxk
 mBTuu50FoZFLA2l9N89A3NwHGjsrdHKWSmr942YfsTE9dFGYoJ15Lcr8nB9RtGuE772RXxRT16l
 T3PRWclKI2IHkLF3Pf76kTfxhIdrq1ZRa2CYLWgyADTALijZxptNzVov6DH4mOiJC1xPqFXlNE3
 kkfrOInymOrWoMvA4SeSNppoRJImSLFokLHwxOlJQwbmCIp3EexxORWzu386EPjihozgva5xCCu
 5Q4Qov6Lyvk/sSvcfqqUsrbxhdYHDbRgFuYDqgrrqsYK+Sbcuzqh0cZIyb+BVWFV/V8+5wBVWoi
 uB7lbdbaFNuhzolyNbCutSJ9lD85VYN9YNjFIUrMSobG/WLPlMFEGsvJXHElBbzqaBVGN7BIIBS
 lehq0QzrqpSzbemijM0EYi5ZV0bxfXKRVVIOL8CuHD/nhMSHpPI13n9ld3wKT3/ruTmKfmmgS3g
 3ETgOFhLk20BuoWtUTA==
X-Proofpoint-GUID: fLIOYaf17D0s85Zgo4-CQeRcsiTST6f3
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d5ac2 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AFDIIiyOeM0HI59_YTIA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/20/26 6:35 PM, Guangshuo Li wrote:
> Each TSENS instance stores the same debugfs root and removes it during
> teardown. Removing one instance therefore removes the files of its
> peers, and subsequent removal operates on the same root again.
> 
> Own the root at driver initialization and exit. Each instance only
> removes its own directory, leaving the shared root to the driver.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 7c938f4837ab ("drivers: thermal: tsens: Add debugfs support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
