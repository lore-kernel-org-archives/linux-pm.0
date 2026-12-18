Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600062;
	b=r2m8hOarK8kGZjC7MbkUS7ryIgGA1Qglo+jo4Jn88bWYaq07cuKfXUTunQG25IDWF3y5
	 Dbl/QNyBdNa/hIKntzW05suNM7/MumRwpzq926Lr7zd4nZef7ZUIdOfhccmls4UjBCDvW
	 yy++vbh6nSIjORhqQlHRC9vzGjwiwgwsKl5luRNFLcq3nHbc1F6Cd1TVRpu2rceD0nnRL
	 QYV794hWigfM5vQWT+fjEaLOr0s7sWV1shQ96qhR1JQkz84e6lYe83iGIFS/dhpzyDznJ
	 lwSvOGcXfgxRrk3YDlKIbhwsLgea7j4tGnWocq1zbhew7ba6htvilN8qMCQtPeZ2JGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
	b=5CjORvgUvq6OJDhpUrJEOGlPUBl3xcRBhdvj1n7LzgzpdDdO7X3/v0Xoj/7H7umCzuFe
	 vYb7DFXogYIa9eX0Zwg0E0hSL8taUu5kvTEgCfJfeBUyqnBSGfLQxThoMMQgkIQKY/pSp
	 QfiK6EcmzB3X3i6DnSyme5Y1gJk78Wx+9I/BHSQTHxptaJjCZQynDB27zHgSf0fMRgSs+
	 6FoFSdnec7p7M/6xRnTNZtklKWQFwXXvpP2dPckYlBOvAYWF6oGwK5RqpGYDJzL6N4HSM
	 pfUr9qphQn1YXRyUeiwWXiJL5+LBHIVNT/6eIQprBRgQLkixnNZSUrmwponkiDw0NIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF01D606A33D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF01D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2PlX+Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cARHhT+x
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6YC2620400
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 13:21:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=; b=p2PlX+VeIaqGn4YX
	/6QsyPCMX7Sj4LmJJawSLvUImVC49CJ3NyFV7nuLJEINBUjWqj14Q33ZdyDX/RBF
	Ak3yu4N7PzcM+71jYB6GwN8D8EjD6SsKZ8I5JNcqLKHahp3o659mt61XTKcdvwk+
	APfpy4TTIXcEUfKndLFSOJlU4rDdJvuvL7Ae28ZHowG0FYIGCbVfzDCXdxUWrGFV
	bK5fXJPLq2C1YUJ7PZtGSqtdN2zk0KU+QX7ezVQhawwhPboA9xj+0UoMfgjAfusV
	cZoZsS/3O7D13xHT0CHXSFkO+v5qDBGkVNWYZ4w+xcKVT8vlcvHylRrjMCf3mmQY
	J/kJ+w==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abutm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 13:21:00 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso84877e0c.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 05:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600060; x=1798204860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=cARHhT+xblkLHG0slkR+eSkHnHbVND84n7WcLBo+Jcte7GJiCBupmxXek92kYVPCx8
         96/K6T53Y5nxtrNFkfIsPHW/KnX7vGi1f/hrjH6Suo47Wlyt4t5XRf0wrNISEZIDc4SZ
         xwTuUSJoB0bipoBD3gvQHH+F0+v/yAKQfFsVclsRQFyz1yAjJWyop7XNFKHqlel+1qh+
         IcnN89kO0SBbHSMA4EpYdzInCZbnOOa+vxReskLV590J8jTASNOwh599snMW8usLYO+q
         CcKUIu73iJl4O5a1qZlDxUkMGeYlzcVQDedH9Hq0KDFHXZn0rtPjlgqdhFb0lQ+f79L8
         1/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600060; x=1798204860;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoGMYMW1hkGBWDgTYFrEByOkwfI5GbTTrQ2BSHLOAv0=;
        b=h9O2WJ87ADYYHQUSBrr11dT/n6hoBnXvI+eyEu7OIgcu4DJ25HyWl2IQs7+7f363XO
         h38HM5wEoiXbIXQlf9vcCxzJkEMh1KvjVXPEGvnQ7MTB5g09FtlqNfPu+AcuzGtuOSme
         CsxlysI5DcFFDU3ss3r7NS/8L9YPdGPozz5tfGQz8TtdOIX/BfIU5E3HkF4UVyytIZ2D
         8JRQpFsAqzRoYQYjFZUNxAoTNRhNZmrhebjCOKtygo1k57SfFDbUcwLv5GrjMIagP/Ef
         3Ust30ukQJYZN9pv3UmkvBfXe+ahQzQB1oraA9KhmOJTL8+kLxZpEdprXUtS4bxW1Ofm
         H3uA==
X-Forwarded-Encrypted: i=1; AL+hErGNiLkQyFLVSVP9q8OI9/lLOsXORnHIYlx1iPfigCH0B9D6BRw5MTVgT1AzGVZ53YfwKpr71idh7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEvNnXZPMkiQHoIhqGst4AKOmOcapgHi0qx+wdEAnG6v7iPmGwk
	UrpkaJKvwFosWjMrfE65mRPHIB7wh49y83ZfnBWhTkS2QnqW2+vl+bPsFlxqfKUNpbC0PjmqiwL
	LOgzTbM798fu0KX0eCci9Ocfklob5lHwu9cx5Ab2RyaUq0EH3MX26rZvS9ywr6g==
X-Gm-Gg: AZFdTZeApSEq606MUQn2z4LlHGHJn+5Gm0CiqsjTbGGzSvzRYNWMD18jCaShHNYhEWB
	+zlqfcIW09NuhgGruX9wkSCcvN+A1wA25Q/IpjXs+a9dIvRKeWhWy2pOLCcbzWdBDk7Dmrfm+cZ
	XMuyIUw3VIbJjQCOQoLb1/1WqDCh7JatipAtICBwxUK5NgP0VX60O1y1o7Qd2+WT5Bpc68xi+XF
	Jn4Es/i5eymio9FZzH6SAdboepYdD/faMxMG8VuCjXEjMBVCI5/A+mR/YSEJENz5+GuFwDHf4bJ
	xqAQaqjWoxKBxyKqfMZOp58KKGEbSKC5aPg2logqK8qLSNFxOIYI2/IAy9v1FnrCfOFUcpZKlU7
	tIElTKjtKyzNp5xIPybJHiVexWoX/TH0c0xDoTrF5zVSdXEDcLtfwu0FEzw7DWFJYpZ1X3TUSx2
	kKwGm42w==
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786885e0c.5.1797600060215;
        Fri, 18 Dec 2026 05:21:00 -0800 (PST)
X-Received: by 2002:a05:6122:e004:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1bfb8ed05mr2786860e0c.5.1797600059679;
        Fri, 18 Dec 2026 05:20:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cadeb9sm267971466b.7.2026.12.18.05.20.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:20:58 -0800 (PST)
Message-ID: <b44270da-035a-4ac3-b589-ffc420f2c682@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:20:53 +0100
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
Subject: Re: [PATCH v3 23/23] arm64: dts: qcom: Add OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-23-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25333c cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=nBubgT0UH4RciWPBCZAA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX7Ewx3cOcymNK
 Od2VFCcNhl3nE56kWVg5sO7HyA9/naV2zf/QH7FRJbJ7P7kWVIWia7OJhtoDIpG5OGxkZXfpIJK
 2w6PGchoZJUF8I1AX88nS2UuGA739vY=
X-Proofpoint-GUID: 0GeclhOmWuhqsDhR6hcdNt8DgXeF5YMe
X-Proofpoint-ORIG-GUID: 0GeclhOmWuhqsDhR6hcdNt8DgXeF5YMe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX0NDhDQBgJ1ov
 3NU/J4SMV9SBGSnAw3e0Kyd+gya7f0D7H8wV6qvvdLJ5Rgy0Gfthm3gNXs9A9LLa00yg3GljDF6
 /Uvdxt7K97v5FNMujDNo31qaNVgDKhKPSqeglPmTPzm8JTJDbavBdl+vvIVrzmtcZpu7rSCC7lq
 k/iqfKVV0IGM7cfmvM/cf3izByS5MfWpxiZ9079jsaCX9+uAE6N7BjZCQmkA06gsMDURcQWdW/e
 L1k7RudbA8FIKsfg5Yh0zrK1Co1aGqLXigvoBYxrKzFe4kliBwoApCW8OZzGHJvNmZFAWKZc0QA
 FjfFFUaMhCAdPoe0bjzPnvZh75WOe3mCBR/R04YN7ylTGg+5oeBEwVPTPn4XDXz7PjPHT2IEuFE
 03xDNW9ESTXjaJsGBMuKBcsI7YbXPBtRFjDFTr8AIOCdwZGpSbl+ykD0DVVD9NaROKVDDGDrqjF
 kbMyUrwYlukPyzmktEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree for the OnePlus Nord CE 4 (CPH2613, codename benz)
> smartphone, which is based on the Camano/SM7550 SoC.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
