Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998608;
	b=z5g+7eRw+gmK1wP8S4zEsWNsbyJ1PH8duuwq9dNuM3ZnzVngWhBEeec+pzKLJUHLXseu
	 tOX1yaj588TFsLyVYUBnYBaAhZj2YeZxYdX8L8+Qj246YQkOmbWqid7QpdmD+KHsR7giH
	 MTu+Mkiz+ucqTJqYZ4KBF/LJg+tz7ZLLPI69WeU4u72PmtocmYuaAk1DIwB/ZvZhes4Pw
	 BgJJAwQ3GSoDMXtQK8S44RSWLW+Z8DHlt9etNi3ufEmjrSA9xunRtEAwj2Yjo8mljdlFQ
	 oQQssJZxmvebxEH3t1/8brLvQDPynsXGdjtE4r6Bmosccwmrps997mN0++jWtxaIMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=;
	b=IwVrmeYfnMNd0V1Raez0vcPTxVGv4pBnkN3YPuQiKsoWX85+0h1fusxhTXhcaf6WwPd5
	 cpFUwOEEiNJ3940GOxFapN+CRaLa8XELtDpBN7kLR7zhrIN5aKcCvW6KvqOi9X/Rkz3Lp
	 idadqv06/TxPaxgFBaA8JwTj3yjiCh67hq+gCCfNEOqyzZEWpBb+qLfP2/v4Idv7QWvPH
	 DX8UWKCzDZ6pcmIfusnT3O/88Us0Hks0tVtR1wCd2s818T4xddUEtQ0QXwsKI9URwYaQC
	 VYEUOBER4k5vjQLDABKgAb3eIlJXCL7U3xc3572mR+ti9dn0qLHdFi5VDok6SaCOp2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDLjWuJU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/OWfCKZ";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C10C606A329
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C10C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mDLjWuJU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/OWfCKZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8po8l904612
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=; b=mDLjWuJUXcKk8dNI
	r542B2b+r4I9Xdmv2QgDU7MuTx0FDJ/H1ZrLFEooBna/H0RD4M25QVGj6qlFVWTE
	O9z2N+tLVjxy+kxEgzNzEJxlO8ZvxGzys7EB6rp37IMi1G49LQhC6BvoMAg8Jdd7
	D8hKgMsLJM9A5YsDjmPzZ2NlwF7eQhh4K/VijGRgw8drOMJ0Phtl8y4PGXtiFzkj
	DEuXOe/+Fp3gc5/zTjazG4+6LaLzMqJ5/CwhgN7gWjmAbWNcREqSDNZZBdU21Occ
	gmKHjRnfejCZTgzLypEtudJAe8m7HkJxc/qoE0nu3ZNkN7VPe5R77aBkqF6TJS7O
	u+U5Fw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpaqqf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:47 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-77f133855b9so27873137.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998606; x=1797603406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=;
        b=Y/OWfCKZjNg4yWVlH/LBuDkk6KSn2zAANxB4i2zMU/IYpZZGI3HAwsmCR9ke3YUXfh
         Zfje4mg1J3XeSprGbs6tb1UwZiDhw6uoNbMTQXlHgJIM49644HoYvbGSXcw0KPkuAbFJ
         kX628AZMwCzuosQCVAsKCVNWwFCMkLeKg5dh4rssSIOjiZqKT8XgIMo5GaGu/T5lmDJY
         oQpLD0FWBgKZFyskrnUmlAWj8jBHG8hdtuI7wTFbwK6c9IqUiR+SwG9LZ0gOc3dvbyQZ
         rGAGjaw4cRp5OvdOGXNbchND7Fw9yyzZANT3ZcjkQyWFs5vD9XQQHgEnonVwKpO51Dat
         zV4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998606; x=1797603406;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/ttTcPJiHeSyktwkomHL2TMRmV9KHEpJV0ZbfNa/Q0=;
        b=cyB8zvcD7S7eM6iAedbk+BP4WVZau+PA8kEnvbsmPFaP82A/Mu2Msvgo6ec8YvR4uG
         d2n/7g8+gzFVNKxK1HENPyVLNZRhUoTscPOX0SwuvyKnfqbGww/ZiKyD3IYwqqHudOaE
         iBAh28f7y6VwiLLg9I4dI9rqAOjTE2O4gusjUW27PkGeqFoR/k867n7JWlzhu5eGe8Q3
         RcxZmCskQ1UOi8T2fhQJ5xgoJT54jqiWsrUu4WTjt6KFbkk19EbCddJXIK4HzF8Ycx+I
         NT1Y3YseP+El31dQCcaIHTZuTCTCzdnDg159k83rDxGoXVeJhxpRownlP1J07OnGgD7v
         cUZQ==
X-Forwarded-Encrypted: i=1; AL+hErFDZeob3+UGOM3Ybj3bENRwH6dhLupv7QllCp22+sNRo6SPkEmDWk7KCaa8xC8n2MA42q7UGyFpzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq4wr6blHhY9ogs4HTZOEIALZtfvrvHb0/ug0uxDc+HJr9la4H
	Eh0Tbsz50Apzwf1yKgGsR+NOPNB2qeegH3NgFniRG/59+H81pbTS+mfixAqcNRPanTo8ACQEkTr
	4M8cY1KZTX/J7bPGHsoR0KOoeiglM2m+E8YjUdnEVJ0YEiCK3JOUMe+JdI7zpAw==
X-Gm-Gg: AZFdTZfPoNUTkaUoyhAl6/63CMB/8hj7NcGLMMqn0LVwllp8ecmyXW3bv4nUuiIXJfy
	I0gca4W/6gG5N5YyECmNBA8jYXgJSoChYF0abZa19nlGMYwWZyTXqHLDV8c0OA/V3jDmh2fAiG0
	g4vq05NHEjm/tBRi6yUBy4UVgEX4J6DIbbob6r/7/er7SL/VjWVX/gYCAjROtHAMmLGDiOFks8n
	GUHPBxC8qulLWF4Svy7Vlef/qO4ZhA2AMc8wm8tmucvstT+rmk1r+Mi7+5tZMY5E0L8mihmlgaz
	KoBwj43KEfASc+nDb5GUeAS3+AFmPaOEj2oO6cp/n45VGvF6rK1VUfPhXV3XvEavPmQslZ71uPs
	8z0/1ON2Ek/bUnFh5jODxsWRVvKBpyFw4lqu1y8qlJg+CB4U2DOVA0/Yt04tESVQk7ZpoQ2E=
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2143340e0c.0.1796998606348;
        Fri, 11 Dec 2026 06:16:46 -0800 (PST)
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2143308e0c.0.1796998605822;
        Fri, 11 Dec 2026 06:16:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656629sm87032466b.7.2026.12.11.06.16.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:16:45 -0800 (PST)
Message-ID: <fabd106e-34d3-49ee-aff5-b4d3c4ff4460@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:16:42 +0100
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
Subject: Re: [PATCH] interconnect: qcom: sc8180x: Mark MM0 BCM keepalive
To: Val Packett <val@packett.cool>, Georgi Djakov <djakov@kernel.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116133610.990456-2-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116133610.990456-2-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX/bIxEP6Gte1W
 FoUSWwgygKVPzxRXGG5a6pyC1YjOwanCbbieNoBjZXZA1yOCHuupR4ASgVoSJzQwub5xdia1WHI
 SZl0mD3+2moMt1bE3FUxcAvfw4voeG0=
X-Proofpoint-GUID: YpKLWzy7kV8RqWy4DmC-pEPXGbrKKm_z
X-Proofpoint-ORIG-GUID: YpKLWzy7kV8RqWy4DmC-pEPXGbrKKm_z
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c05cf cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=_-rhhg58FMnexRTHFW4A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXwS1Grg0UPo4a
 0uhBSeLenlullTBtaSa2KaMjdW7CmB517NwIoZJq/EbZHcIKUxQtOhptgOHuD4qTA4WGe14BG4+
 A/9sP45UILMyUZRfuUIYaMebndHs24XAoS4YXy7cM5BW0WQT99r87gkT247VkyigaJA7g33RmeE
 2lsJkRsMd+n7ZYByaFBV0UY7kHfBvqJDZ5wWg/yuUQOJx11vScLWKX6/884T73cHWuCpQdxZ7yO
 /eRozZnCO0VIoMmaDq5W71KrIBd9cjTI5w7eXBVWLQ8BOGwLezj5/bMPqBMPOi5fc6ftEs6k3x3
 7e589jozRVYG2gYbB5x7vbae0Pk0IlYPef3WvYAA5Nqkc9TmrIoYzGMsA9LTLKl0R0uCorY3bsF
 AKTf1qSabvHwn6Exn76yE78IbLMSvZEz8N/XBNBiziHy15V0Ywry1DP3aBqcOF4pPi8exArgNW2
 f9nuWaNII9OHrQ5N1NA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/16/26 2:29 PM, Val Packett wrote:
> The MM0 BCM needs to be up at all times, otherwise (especially after
> enabling camss support) on some boot attempts AOSS can hang:
> 
> qcom_rpmh TCS=0 [ctrlr-sts:BUSY amc-mode:0x1010000 irq-sts:WAITING]
> qcom_rpmh         CMD=3 [addr=0x50084(BCM/MM0) data=0x600001df resp-required sts=triggered+sent-to-aoss] (..)
> qcom_rpmh HW IRQ 37 is NOT PENDING at GIC
> qcom_rpmh Completion is not done
> qcom_rpmh ERROR: Accelerator(s) at AOSS did not respond
> 
> SM8250, SM8350, SC7280, etc. all use keepalive on MM0 so this seems
> like the right solution.

8150 would probably be better to quote given the lineage, but
yeah lacking any other data I think it's right

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
