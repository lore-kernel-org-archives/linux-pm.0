Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304576;
	b=gIMC7fSU9UnFyxkxKE5OiWI9LuXq4tOvXPzJ7jHwESSbiERFp5NgZoLFret2khRyoXz7
	 UCS6SffBKVe3mEk4xQq+VwAGQ5ioOJ6CLDTnvSIAMqpxEA217+RQ5nrusdSFW1MqPtdCi
	 M3Xz5825os8W80yxfbdqvQtvoET6/W0R+7LeoXuO1LUAnsrk2j6xLOUUlgGMLWS1ccF5Q
	 us2TREBfQ+GMegY5CgAkxhLNkj7KjXpeB/LSY2rn7CzR3SkL5R9p2pd+7BrAUqT+YIJ0a
	 v3R7p1fZ7Bi3KMcE4/b8AZkDQDO1GHKfRGV4F1wrQGIEIewkC/f9ETJqzW7xaDQUGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
	b=R4sh7qvBXE4k6+rLvmjW0WyWfwxqP8mN5PzNwWaxGMYEVIi3MD5J0weyswvOgcmoNV9d
	 I+xlwNtUK1LpsPSy2eSYjdejoRBYvzCgxeDQWVEUfk248bsqV2xj6TVJ5St3XetvHEgG4
	 NMguCTDP0ixVnD7dO5YMsBV9AzAB4UZ7OtiP7WreyH4McTwm8+e2dAGWx1G3jcU721kfh
	 qOqEDd5IR1CC3WXN2n1B2qae4FiOO7MGaJ7xncBF/5FfaFsxmF6i+HpT0Tb8M6q2TMKKz
	 ti2XJbFWMCV/3k3NRMu7oOV6G70za8nDFPbTyUOiYhjENbYVJtRuRp4P3yMHej8Qs4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7C2p5KJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFKERHCO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BDC606A322
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 13:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BDC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7C2p5KJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFKERHCO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGZVu3485695
	for <linux-pm@vger.kernel.org>; Thu, 3 Dec 2026 13:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=; b=N7C2p5KJ+1Q6FpSw
	WH07QzcqTwh2CQ4xqvzeOQysJ2C+ri7TqUzI8dj4ac/2I8mWki61VepT5U/ZC/7U
	fqtcFZDUxrgtiBS1LRt0F0twlqz2o5QA1TmAoQZsyO9dUUJ4MNdGgYkkBZXTRU48
	mjP8XQuhT88cc0+eE01qeWpUOXUpJ4TZ3t+BmQPLMr0OTCHUubS3EbshV0uumhwa
	+GwzALr/dYakO8yL2Sb2K1NgtBLTFOcCPQNeRqgsnqFVfTVszF6ZcbvZ8+jzXnWF
	bkWXA37B06O4cDbN0yxXZVvNLeeQc8MuVc4Mt5Dm6/IjhxnUMpb6n4b5GPc2T63z
	37MKqg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41ngn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 13:29:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94965dfec53so159583985a.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 05:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304574; x=1796909374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
        b=GFKERHCO8an12gRuaD94k6kvNGyDe/27ezjM3iYGIMmf0c1GglgbotWcl6NX+B5/dx
         o9/l0yGHktcTt4rzLA95kySzavl9cgjcdxwt418PC9hBBAL5x5IbquXbIb4IsjyB0A5I
         QZHQjzrmL2aPBP0nbYyknmna1igiEVzeGX/IaltmJgMHMe7PG3eVUnuJGX0lZ01+8TyS
         mAwJqN9HTo68eeBPAQ0Q06lY30zDCdMgVYNrRJKlqeuTzhkhEB9+EdkjOLS4eDDJ720Q
         rvd/67sbYvYz/kDcZlIJzohhNniSAnbarwD3LB+lIqRxvTcg6xCS1uk0JySopz74gxns
         tQJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304574; x=1796909374;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bc4mC3X2+KGXEFki0btV9kgThVPsTtj5dbaTFRcg/ps=;
        b=tT9Xzq1I2O+MRPkKwzFz2+rr8CZUiex7MZTK1KeUC/zVeMfm4zId3YniQPgTmsBG+C
         R48a55hQNrhQtqbfDOJNhXNiJXPrV6/zL+cE1V+kGI4ynV+rk66knZVZu4JEsKFrjv2J
         HwD4tvoebhyHfooerb/atwM5B/qSuYez8rTcsZnVT91VjsJdOE3RhWH5SiIiTIEJYr20
         0h1diSZ2gm8XjPzMt71lKE0F8BUlgTnuKsiHQZtITk7c1gkRqkwHNMgTCkBBueyu+RKJ
         vPCPtUY7AZegTGfA0r9fr3LEk3RT1Fvuvut5deF5dLQohorqS0Vm+o27EUnUcpP0ud8y
         pd4A==
X-Forwarded-Encrypted: i=1; AL+hErEjQTKCoMUV1PZvynZeTvQPibqoc15Pg8FbqyZ4/Y/0GrlU5CqeD6IUWZ/TCwGimgtJb5qTPlTszw==@vger.kernel.org
X-Gm-Message-State: APuU4Z89XgtGKmI/M2dKaYiknOlviDTvvSdFp0GjzHjYZNFRHov/IFQ0
	y2pSt4n17Wh5JOwPpZXpoy98eeiy9LzkKzAaFCvuIyc8y4vForqE1QTI4qdIfUqrm/gZ28A4GdE
	TYBjJHnTGRyeyt5OtKuQLCMY7z6GOiJ5LZMkDuyck4/0O43IDHGBEvuTEo9vYOg==
X-Gm-Gg: AZFdTZdGkZvtLxDypWD1rldWChmf6bXjBmKDo8b+L/0fKYWr38WNteJ/RUVwT2kKwOf
	Ev5nzh1prTQ3+bb23MDTPpMv7/C2crDb3hbjH20wBHbz6Xr52+Ixky3K6f1C/u6yoHP+N9vUfE5
	sGCaLCdNEgH7eUhmifsowOIXa3u/FkpYbJPJq9GzCFg+2rDX6WVbo7LVGB10wk9vhg4eBQWxGLn
	e7hCaXNUL6sGAIKBHDwdBLSpmv5Dqmu0WnxLDo38djYQ/6UbGeqLQMyJHL+2oZgxzMZQHWK9z8Z
	0KM3uU0/D+r/azFl1x51GoquBl1M/aNg/sKtLG9eiY1SY5VAy3Kvk7Qf/2cqlakuXIG7iPCEZfC
	AQBbaB6UMvLb3FwfJDICJscK4A5UrW9GkE9HY8h9uOOKfjbiHhyJsVKQD/whbQ4EC9OvFaQ==
X-Received: by 2002:a05:620a:1230:b0:939:8148:1e3d with SMTP id af79cd13be357-94a745a86b8mr286768685a.2.1796304573757;
        Thu, 03 Dec 2026 05:29:33 -0800 (PST)
X-Received: by 2002:a05:620a:1230:b0:939:8148:1e3d with SMTP id af79cd13be357-94a745a86b8mr286763385a.2.1796304573154;
        Thu, 03 Dec 2026 05:29:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:32 -0800 (PST)
Message-ID: <2d098e6f-fff8-446d-ad97-586cccddf70d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:28 +0100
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
Subject: Re: [PATCH v27 08/10] arm64: dts: qcom: Add psci reboot-modes for
 lemans boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-8-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-8-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b116ebe cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX2aQqVGln5jr1
 BMAk6HWhgHnSOqyNtq7xzpvZ7kpnK4ZuUzHDfE/H7QaeLLFibBb4qRuopsXSGlmIaThHD/iiUxl
 yXGmNHEzXVsbuqazznX7FXjrhjmgF77HhLbflbuo/AtfSs9nhVZ3LktA6z15iUwtIvEvuRG3JH4
 7LfeOJpCLrqEY6BJXAewVNE1t2OBe5uGN4pRomCO7n/GZwm7zK9u3jvzQxwZjhKCNdDKICEt8Ns
 aQZNjdspLq48VRm/QZDxQpDA4J1wi2cunj2+yf30syjIQESajovfZch8qmT4UNWKmriGbObWFRr
 3CvlcIbzzd69PRMiN757A9ed9ex5o+ZPDkChWSSq2hbHRByktjqebsxGfmzeVwOUjD1ew4x0QiR
 eMz9fkqbZZtXu1i4GpbgMNj/WvTYHV6kosqpry8OVv0AOWrdUrpwhMhhW4v/CwGC1LM+uqHb2oz
 pCV7w68ugJ8AvNtYRcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXy3VC9xS3nEYx
 4A/yuBK3NFZm9N+79bbe3dWBrEUTadE0xwgOCOiU5qROZ66wbwVyAS/pInmtfDqQ/Djc7BFLOUU
 ouc0CIg3fNobiBaCAGQudm82uIdgUqU=
X-Proofpoint-GUID: 61Sil182Sr8-FMFwpeDBXn74yigokgRa
X-Proofpoint-ORIG-GUID: 61Sil182Sr8-FMFwpeDBXn74yigokgRa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for lemans-evk and
> lemans-ride-common(sa8775p-ride, sa8775p-ride-r3, qcs9100-ride,
> qcs9100-ride-r3) for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
