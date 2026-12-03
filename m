Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304591;
	b=M7/T+NKsJ3jcHECOf5ocaeHB3uPNs4BW9kmvxXiEPhpaZjwn/b+AQhGcTI92Qhuqj2n4
	 vn+mEgTYYpB8jQKnqA89KeNcRKio6yZhmE6OH+shV/BPss8sRUV7MCCSIJFNJYgaPXHK2
	 tLcM2eGMTuPL0EbU59imYj5/wJjjLXICwK0/dK6//miVUabNhzyy/oeQKcxLUwxO/n+06
	 VwoltVyaZXOPeNqUmiXIr43tGtVcIqWPGWQeIIsfaIxDFwnYqWf83pYUEk+tChWpEb2QB
	 sgdofvGZx2RAvmXz5ofXlY9PvRnMzAQzmubrZQpHdTUFeakS8fmA2xMR1/uCqbUDvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
	b=D/zVB6tcV7IZ5n+A/vu55yoFCK97FuRkPh1QYnRRDWqOqcjSy/1kTQj3u85anAiGr7oL
	 hBixXE16WSn6wXglJZV9Om/lQWVBNXRNnxg4I5bqMDgFMfsLB3BuzplR6dsUZwVLKWS5Y
	 iFJOBb8Wlwi2DeGUAs4SA9pXjCTHW1bDDAQX+RpEp0bJcfO8xLK3NS7tueWM955InfoZv
	 hUkAzVJgwu6BMj/njVaphVcMxt0uGwiA7AHv5g7PKgKs2/VLFvANTUpsQ5J6DUMqjPGmq
	 CWrRaMIdBc2i+qI1dJc0uk8IJI8yHlTw0H9Y203AeIYj06UO738g9xD0rBq6JodYAYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0Cpyu5c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdG0z1Vi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDD9606A333
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 13:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDD9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0Cpyu5c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdG0z1Vi
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGR5J757105
	for <linux-pm@vger.kernel.org>; Thu, 3 Dec 2026 13:29:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=; b=D0Cpyu5cYcUd4Xni
	TCjTkbn0/iDIczwwid+GrRoNy8qHS1U0pxjqMyfAh2nErCT8ljO4z16yE2nta37J
	pGEam/zEUkrxb2SSg6OZH4hnKohLbWdeEIfa+ciGat+CAMfcbRrhl0Xyrazt/A7J
	E51Z0Df5bZYBGiu5nIZiNrVU6ulSSMpI+7hmRu0VsyCDP6Ov1PmrBTlFXuNuzUVi
	Ovg7ruEwpNADo3yOu/4787ocWtxE1NLw6PtqDpQL+MbZMeBdsA7u/QCaoQ4Gi0I8
	0a2/IIzx0euooH9rjr6rWjIYqrWXKCjIooJtUcvcwJ2vDsEdF1k5bUXdXVUtpYYP
	F8i9tw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhuu1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 13:29:50 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso22918551cf.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 05:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304589; x=1796909389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
        b=DdG0z1Vi4aamcGFQJ/0I2Poo9V1Lf0Mw3yZ4azVFfwdltdwxhP/qsCgzVLwFxUkKH6
         aPC6a1URfbeTGNbHdxMKKjk/xaf/EhuX6EI4ss/oWrME6iUb2hcsNpUmYg+L9BEsZNq7
         tdCDO99bpnPj46194KSCRIiVGJ1FbH8ELnsjy4mwFgrhoQfjpIlsSft7PrseZxBGkfXl
         9fhguGGGYL2vlniq5OKVgPye9D1HGpUBx8kOoG5iEYdvIVptPeLCm3beedNWlMiha4eE
         sZOXGlTqEr9BShQ8CgmyHk2MNfuxCcx4ZrBSgen6co9XG160+0Kn0fWeGDgvqqdltG8R
         gaZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304589; x=1796909389;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
        b=XbtVGsu6EWg//rTWvXb6BFAzDunlW5CbPLv8+92uxcAYjzqrwGW3AXR5bqnUNUnEAN
         ZM0yCYIdQRl007fzxIrl94zq/CZZkldxw1nJI8EuNcsRTYsIMDSSXVe9+h8Llu0HGdmO
         JkTywGvnNqBU5Zbm+iYM65d6JlDfX8qOOHAEvNhD+UIwIEcynBSiJnSELP/3HpNSaJGW
         CrQrv//hhGnLM2FVOXZbnVxdKmTwqoO7n0HzaMzOQCngQWv8bpEQtpaxEmMF6hhhZ0Bm
         f0HTR1n+wYvSxg0nFUkPbsiPDQIfZce/U82GQLLM0eeShBEt6MSds9++XulyMumoM2GK
         8t5w==
X-Forwarded-Encrypted: i=1; AL+hErHLEOSIl82K9o/QifdcqJECrhOF7WFjlVNpA1GWD1ewIhIgHiIyuA4lt/gmIaI5zug/xy26z+hfDA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/rxZJpdjTpRFmNzs03g2lRxbS62W4fBQvSBbWt9qWb1/1kRONf
	ZYUD0VZfivcUvctRX4uf6Eesb78F6ZDIHn2a/9S8HLwhNz/ie53NqxQwzJOrr3uZQKRry0Pr39s
	8TxQ78C1bLvQ7NyP9WJq9V8J0o31cgzORsDmMDH7YsK/HrIkOQpmuUdQU1s5cDQ==
X-Gm-Gg: AZFdTZfID8nBe6n6SqOlnodLq4DhcGVuBtCRVl2LEcYHMLrgQCuDaAZsQwnG+6HVX3u
	T3X2LjxCs8JDXwEQrbehJdrdzQUhGfrD9Cxy0WKSrh4Lmxj9wKpiwUGONb1EdnxnQuphs5PHa41
	4IRvsIjO9+3/MSoJ0gvismzg8pdxmXTzJXBxR1pKmZdmzT8kbatWPMU/kiRGzPR4YFVubsQXWnV
	EylkOCzby3945YXRjcMenHV8dq5rmquI31NDl9UYOC7BSVYQixH8gBf3jzRanc4f2lukMlNx3LL
	11W95C2oTODCUIQk69PtkDBNuHruun9m4enMgA/spaILd7EXEytffNCjmMGXewqQkAlO9nFuxFv
	mYBxWSvKXIz2XLbFMOq4TEMEOFOXM3E50x6rbBFNqRRmBunSSShIaUGSg84ffQK8XTeZjBg==
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr24981591cf.3.1796304589338;
        Thu, 03 Dec 2026 05:29:49 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr24981191cf.3.1796304588852;
        Thu, 03 Dec 2026 05:29:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1468977466b.29.2026.12.03.05.29.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:48 -0800 (PST)
Message-ID: <a58a2278-c682-45cd-93ab-af2b970d7b8c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:44 +0100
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
Subject: Re: [PATCH v27 10/10] arm64: dts: qcom: Add psci reboot-modes for
 talos boards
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Song Xue <quic_songxue@quicinc.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-10-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-10-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXz7DsLx6GZ4DT
 jbMK5yN4L/89V3zf1gH4q1WH6152DpBeRwVyplQIKirq/k0ChvNf1oL2Vv03nkOrYAZHGX8sdt8
 PKvouFWhBsh4JzapK0P1EQNaiFDnTP0O0TeDwTr71M624Kkb0C2QJHAnkGPdSIHNGhZA8owSXRx
 mCzXDt3a0X/ME98AD/f1sKnCFHvTJE4fdAuJ+RUQl9Whws/dSs1HhrA6LGHjDEkQag2uGhY6T6H
 LQzdOcZHCeX7wUQJrAoY67JVDQQQZ9lDylhrI4zSaprC1ho87ajXRi11Uo3u4rEH8dKtsZLL8z0
 7kOG5vBzFEA924EgaUogvif006DCrH2Fr/7w2A+6Sk9tDL/6vh497F11eCn8GNOqwpcM1e8L/jC
 5ptdFggou/mX/tWNGFyFZILILZYALOuGOgCmxWmIWwbwhlZ4af1bAyycDkIIkrbUrOfNbQyyb5L
 2dIZJkzvd+vUUzamL+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX3KoHMASJ0TQW
 8ylaMUXNzyKGmIH39dWH9CmNfjbZ/ggi0heqqw9nvrjvpIevUje5DNvH3ojwF+vWKvct9ibJTLi
 BkIw5DqZ7sVOyRZStOg7c9dmDTLS9zo=
X-Proofpoint-GUID: HLWPTrAfjl-Y1_For2lpj-MmpnW9TQv1
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b116ece cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=gQIYao0s7bsbNDOa_IgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: HLWPTrAfjl-Y1_For2lpj-MmpnW9TQv1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcs615-ride, for use by the
> psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via the
>   Firehose protocol.
> 
>   Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Song Xue <quic_songxue@quicinc.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
