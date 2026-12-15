Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326603;
	b=tRgcrlOtNq6yvqDT5Did7IlUKrrzNgwgGRoWQj5FCbtlkU6CxMTn9CouHZ8EzV//yHxT
	 Y6LfgTGB1zMfU9vtfchRH7wINstnbTwlQD9vbg1a/cvprQtxExlCLAjc2aSo++trVoadB
	 lMJaGgbdtguqvHvsxym3NboBk+ouGuBe15uxvTxY2X+9Yu6ysa27dtBw/DNCI1tJk3u58
	 KCkSprbkXZYgVmdeLEwioOZ0ynrk0mOFextgBl11sY9s+FZQWKcSk/b4XMfK0zD7QFvl5
	 +2r4bv44yas73Hz2KoFYqgozkW4Nd7EyeijTKa6XBoB4dGxR3xxCnWIoIhHLadtSoog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
	b=Y4ruQ4jOfOXqBp3BCN2kil/P8U8yNvIW16eIrdFVHgn1/uw/s0VhfMjgk9+Cq0G3pmHI
	 7EjgCTNVeVGmkhivPsy7kMuNM9pkkXe7Ed6rWWktfnWdSSa3gyD/MaKm1gwt01+7s/mic
	 kO30bTBnHCxAdGPzCri7k/zYXgzoL47tyGUBNTLYglBrwwjfbUZAdK7qMwgcmx5fN5PLk
	 4Ou+KZDLcxqwfUXiF8ZTsRjOloRH0qRRHEDybiNZzLyrypgZHLO0b/CGkpddVAam9YNaQ
	 pvTNrt2ye3MsnneAdRY7kij2eIskmAHy4KEi/8qk3OXQWT32KQmCHfKOSjPOj4QN4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Hv/pub8L";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C11606A324
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C11606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KGpKj+lo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hv/pub8L
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8vtJf2170139
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=; b=KGpKj+loEElJQSeD
	W0WyPJ6UK/kc3/KSy1Xd0IgY7HV+5L4NN6D8bkdk7CgY4e/06Pwri8kWZdLL0/2W
	PO1nEwrEdlKBi1wnxGGK0KRGAzMOGb0+i1BUmmJIpi9imonZmnhCre8QglySjfR7
	YGc/zxqimMFuse/67bGskhaq1X4KDyHfVY7pCKe9VcGCF/x5YU4tbZfS5kmbXAM6
	l3sQkpYw4A7IyIM84ciMH+wrItXICw9NdhePv/s5Q2i3mffIwq7TeG5mO20h4h92
	qLiwlisD3Y+uPYerI8KBTuCW9/hQ6dRdqqr6EgYPY6hydQikRWr1eb4TgFFzV1p2
	R/AUfQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9gqm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:23:21 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so685601cf.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326601; x=1797931401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=Hv/pub8LVTAkKq7D7F74B7J5FSbIM8ZWNmiWzIs/xJwUlSgw66GMJBRdbRSZc4uFKu
         Bb1cqFyLOCM0Lqc8Vxgk+RRCNvvCN/Yq7SLVEEm8T0pu1RPU8uN5i9D8s1VDkC97U8Mv
         W1a4PST3i1X4yjkVxKfSC7ZahZbFWE8pktHMYmq3yMKPdtchW7lrSemzbktna1F22zRz
         UpnqvVGN+oHLKXpxE+JlJQXYIqMM8N4VuqPPzYiVqhR7Ooat/gQErKv9jq+ptmPtNalY
         VEAle3wGASG6aEDa4DugCwHIL2iLppuefurMHjaH6JD3EHpUyoHX02MfqhPxUKAY1caw
         44hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326601; x=1797931401;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqVdZzkp8mXYw5+gyQCYceX7uXL1tHdW+A9V7KgomVA=;
        b=AJ855UVrki3lhhHB+J+qUHC4KHAd/KrMkpyBVUfRghrDXlfxpA4EWOe0eImZr8V7NZ
         cKIlOw7thZc15ejO1xHEcc/rU3JA6Nt2MVY7VH5YlizD2VK793XrKxKxBP7yqTEPEzei
         OP6FOhdojvyRijX07VpWeoz01qyicZlQMPaa+HUVlpGnN3EeoXTVsYM/tdaRAdfeuRk2
         UwJAPT3OdAQPDcA6TFsqLYT4y6QbXVM87JZCPece5AJWNmQVkdyVGOuf+pblz+lDkKDO
         xHbKj3Cqe0XHuCDbMY1aYHNAsY0RSQpWWPTRKwGgHw7cAkLm/brCRU8NvT7he9OorJ3k
         iJsw==
X-Forwarded-Encrypted: i=1; AL+hErFTYHmeeRTb4LeiU8CM6PMO9ARLStwIV8UyAqrLsLs78n7wnMALUnodMJOnPKRE3WQjEbMu6Q76DQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/5Uedr9VjiUCHwoYedsaO/U0Le9R2ggnfIMdC23rXk7ELIbIlo
	/km5ycCOfC0eomS3hjSRwBhGH/8vHsWLcsgDfau8v5rsCvb7uQSXInYSeOCdV27tt8bGsEXuzyy
	6z8bcECTIhGOxRc2fQangBcJ/fihdD9laiw9vVJcVJBWHoe+i63NYn21e2eIoZw==
X-Gm-Gg: AZFdTZcNrx6UMpcwpRNUlGqAQt2ETPcwPbB7UF8yAJk81XLCWawV69ITf9CxcY21gqz
	nlJQ53r1beytYSO9z+k2xeHOhIZ+QniXELR/fzAygyiHZvuX4mZ7uTkqTDi+izHkDk6gRrV7jpC
	5tj3+/LluI6VWXEh7TrMpsXLddfShAPk6Sk3slrimZ8aDz4mKvlTGjdaIbklS8slWRlpH00rPZG
	psRHHNAIr88shGw4L1s/yqkCCUTqu0qWGCHc/K0J/0SpIbPI727lIAwj5U98rtDOMlybKTKLWNl
	9f7IKYVLcPHC3CGk8d67NKmijTg8di5zHCU8xTvxxLrMsWxG9bFuF8izHmtbcUGoHa5YoQchupF
	WT8c8yWueOM5R6MDwCJcgsrm7qhdZPcTijNaIsfspCvyUuRlaUZDz69Q0AwgrRgnMnF0+FXU=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30376111cf.5.1797326600748;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30375781cf.5.1797326600227;
        Tue, 15 Dec 2026 01:23:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892d14sm36801866b.55.2026.12.15.01.23.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:23:19 -0800 (PST)
Message-ID: <f955a731-45e4-4bb8-8fb3-2ec5b04e676a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:23:17 +0100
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
Subject: Re: [PATCH 06/10] arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable
 fuel gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX3HbOXxsMVhW4
 5U3Oad7zb78IBQIAAqEYcxK1+38fnB5P7bMqMfkWxRtgb++h1ADvikEOlyR/YwrRPCjRF5pCkpg
 BFWsKFXrYx/QWynVE+lY9nV2RlZIrY0=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b210709 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=69U_lPUpYA5-crLnOr4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: PcBqnU2jNoKkM-A1KJX7tti4j_myDmr7
X-Proofpoint-GUID: PcBqnU2jNoKkM-A1KJX7tti4j_myDmr7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX33oRRe78NLr2
 f+o0v+/Hj3jKpVgcXmQKj4xrp7Vo4TKwyyIwhzpgKVvyNxKii5tBH61lUJh+XRa8i7fWKVqq9DG
 RoSM1Df4/l3CdaD4bnst6C6U9siqdlzj/dsTpDDDU5ecYb5cJDdk9KcbdR1cxYKm0BGKH21fz9i
 1RKZfRsZdg3WXo+jnOP6Wgw52NyT5nUGJyUaX1OORC3AA+UxM7dNrCY4ZexAnDzcExH/TFIAbM3
 xjbyhHE5GX/umeLJH8pneKp8QogSIiZO1bqVhN/UZCqb+lq5fqYc77w54ibuesuWdsXABVmBtCC
 KJ/doISUmg8QuQBVmSgKSlHhqSJMVpJhtiNyHX3h0cFl+XEdHm3objzdDP7bQt9TEW5npSzvFRV
 WiHX11D2IW43H0akn6xjtkLQDzlUOgYr1zGSfric8EM0Qx0WQezbLEeURfe8Khu1LjSBMm+dt/+
 ujHSgdYvsHo+1e08XtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Xiaomi Pocophone F1 (beryllium),
> configure parallel SMB current sensing, and populate charge termination
> current and JEITA temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
