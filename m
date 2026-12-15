Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326770;
	b=DYV3jgifBuPwqX5QS8VlVACaWKDoNucoN3LxKKf89z58RIaWiY6Zf7OV7Np0xO81kaSq
	 2/cWRl00sxripOBYPOscQ+ERZs81z3K6Y0/IMdzZJHpxWHOjwW+yGbOjl4FmH3sSa2w5X
	 7V+inrFj+D6trU+kTwGF9KA/QMIQ5s6BSN43mzQSdeN/8PEMlWkYZTuEM2wKCGhd+CRNN
	 qJiJb3YmaTeCQBli7RhWSEL07Uy8lzy+oxIYSqHbMY+O8bYiYocvAFSbFbskB7SN3iVGu
	 vBW+B+WnWf0nawFtWMtUQoAXEKABxJz81w9afyJJT9N4eHNH+EDAQjH3Q9ZNlTIJFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
	b=CQdhjJmPFENdhcMH6zosfCVI0kcQOVp8bavGXTTs5LohKHlWex0irLjGR1J7lvzbYqz9
	 O1SdvOSlpwtVmNy+IYFdH/xGMw0z94gosNDSMWUnOl9fOuXn/fLs4lxmSZu2GmEmJRrrr
	 YlZjs6ZB+1rg8rEYsL+MPoFYVGoRAIGk1CnMrcmV0md1dXImRyIyUIa0UQT9o4C8WCcW0
	 8NvNRryhAEeT4BBdkhMiD3d6PHjWGKZ91bewW/crApqfzbr3FOsjKn+50YdBLsyPVcpP/
	 llFepoqXNfcXjgKPs+sPs4li2WR3hAecgOspuYrUu9jB1ASHJsWhTs6lWL0H/mfhy/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcmToxpf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E99606A326
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E99606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oDVtXbQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcmToxpf
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF98WXU2932543
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=; b=oDVtXbQeoM0oblOl
	hNn7CDwqGNcBWBteRISW+TiBJs6ItqIK5WT82wZa3Ryf/r2sWMmBtMxmUOnzeIRp
	Kb42b8FcrJUPWcdCmTSkLSmqO4UEyVo7UyFV2uMpDX3k9+isXekwhnuIFENpGBcl
	BUTK659c5MAPujyKTGxsKsw/3GVOYcuUbtIAJgQAdCAhy9716l6ZvpKeiEdA/WxN
	gU/98ymm5OeQRdIu0VcgZkqvuZr5fTdW37Pmt2uL5W4J/ht21xzhDAvrKCaS2357
	IYGIPJBpGbQkNW7v7qjW3MBk17ozraN0aBbKYv8VLXrAPCleLUsq5sddlVbOyrwM
	KFb9dA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51cvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:08 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602cdecf95so549231cf.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326768; x=1797931568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=DcmToxpftiUs/lmQTNgiBt0P51dVXkpHQm4p5nVaX/hdMS9PXh4MaQyhHYRGsFATRR
         9Nv1qG+OcsFh0ry0r8Iz5QaXgzaj+/em1e4HcjzNQi0UHu7N58iohpiCwZtfpiGuTfLr
         o36dPFe9J6hm7NTWNemEujBKXxdRUiWTammozs/1VI/1bfN+fJqCvaMWb18gUqcMR1Ql
         ea+DPMXMSOr+iexzX8n/zW1X1sxtlWrdx5LH2+PVKOUu2ht4TOQZCtbHW/HEeqs0loPQ
         UUOpz4tMh7VrVzHXKywP11s/rsTBL4Qnaek1M5SumTtNPaS6wZOAyuGrxJ5CTN4Joe6F
         oO0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326768; x=1797931568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbZiMknil0+IYc9LUCqi5cIkvtPUhI9UZTRV5lHmC/A=;
        b=1++D8UdaQsD5MNZTV0YwYZpa3dwFJCit43M/DB0XOjbBdn1Pf5NrYW+wiQTLTs+L1x
         uFPktky2dEp/G8cSr7PY8W7Bb91ds5QDAAfqfVeqHjDop0pJLqtRnFkmuDn/JnDQVfNA
         dwNGr0z2908NiWoRsm3gLDOzJNnuZ07r1z6PwigsnpgkYR4AzEhuf3Z2Yd5e2U12GjWj
         PY2KnLlG4oQvllfy4HcUwJLgqXg4p3hXQw/5SALGYij4DXe/Va1a8tCBEHwMXcuofhKI
         EI8JvA8CZ7+cT2yIh8MiVI9vqGQtE1osEiQyw5ok9so5JPmOTNTO2nQcO+paDyvsfGdv
         KjwQ==
X-Forwarded-Encrypted: i=1; AL+hErE6E7lbETqFtuwKi2agO8Oqs7+uDPE7ksBzLA7e865t6rZyNV8feXylyYtB/7BGyOUDt6GIUjO6nA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Yl4f/tWbNfKKvKBkw7hqv5E4RK0AohPi/7nFb2RQxe0FqjMos
	V6gurvyIyaLc0Iavnho0yi5aBNJ3//3hOG9pFwJbQ65w64uAfNk5GUNR41kk0ofi2zq50hpHOSB
	grmO766IauJ81GT5PfjipNS2j9nLhmdLE5PFf2v09IKiSz5QNl1RI+16Z9qu/g2lHQUpb4Q==
X-Gm-Gg: AZFdTZcKC2i87wNyiKqr18xuj4QNh0+T3YjBDm5G8ipZzCTC0JZ7xcLry+n9eAU5vIz
	LER5PcR9lHcnrnYa+/NX2RR3Xg5r0CIERmMNuTzXGXqrQD/tIRKXEkFNXvd9g2LW2yHA9eVn5u/
	P4OGXkyA/BRmwSlv11pND6PrQFDS6UUNfOQtm39V1VfVzVjVuVvoNdYN237K7jLSVcKQ2K+zY4S
	hI0w64crt0LzrjxVRvsdtyBAcY0qgkm2R+I9NMurfUwilXYM+++ED0IQeFwCJ00fR4tvgYx1A5p
	5BVqBqLclCIME09TohZJTdzbML/+XvpzrX6X8XgkcVzV5dvxO8F4EHMD57x6wO4tDnhD2Iyca21
	6mSCbZtrU+9DPGTaGc983eu69DIIWpwcsN1br7464IXN/0EWOMHavTIN/Zq4Mjc9O29scWhw=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461481cf.5.1797326767761;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30461161cf.5.1797326767151;
        Tue, 15 Dec 2026 01:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:06 -0800 (PST)
Message-ID: <3911ea27-6e56-463c-9d91-08d316a45ebf@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:04 +0100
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
Subject: Re: [PATCH 07/10] arm64: dts: qcom: sdm845-shift-axolotl: Enable fuel
 gauge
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
 <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2107b0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=PRGuVaguvd1y0CeYFeAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX2Hqcz/78SwZm
 Q6qLHLP2GZANtz9cq+tIylaEzhZRQ4jw8OrhYUBD14kC/OlTmZcdpWqMWb6Jk+IJgnEltTplBUz
 hJjuX+4KQyNsm+YmY2RYMN5XdCRbZoxe5N51s8qeJYo6kgoMyHBeSoh4uPx2NYRCcDcdFySKeNm
 PyvlRP5uMqD/uuuOaTuYcuah4Szv5KvzOF83rAnlN4bHhYJ6EZ27FCAZHx8BS0POFUFfVyU6lrX
 OSO3JIN6QqcrolKa6PEORwRwxSWzVFfbGtwMufZy/ChZUuJHc9yDWsj5CBYE2/UcKjE510KviZz
 58TtiNEtT3X8A4UpiMQxX0uD0CG4EYoVIPE3LYviFX+548NrvyetzjPT0UbLgWNpyqQzAkz39Ar
 brWCAkR8xY/mVmNhsY1fTXQWcCcsYPA70TL0jq0OgDNtMbGzB9p1dyOVATLDfBH4RleRIlgxLQD
 PepKT4JKkR+8cPhkQYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX0wCGG9dYuNKT
 JH09iZkz3nDbycKgUX1Q3iYakhmNa2/fefpHGUO6WjS1M4QBEmS+iuclEUywitZgRmbm4JsiXzv
 LjJkvMZLvDGlWl4oVqduM2hhMYR2Avk=
X-Proofpoint-ORIG-GUID: pHKrwIcRN8W9bzI_1n2czD6VF5t25UO-
X-Proofpoint-GUID: pHKrwIcRN8W9bzI_1n2czD6VF5t25UO-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on SHIFT6mq (axolotl) with its battery NTC
> thermistor coefficients and populate charge termination current and JEITA
> temperature ranges in the simple-battery node.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
