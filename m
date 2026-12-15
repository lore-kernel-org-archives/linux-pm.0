Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326565;
	b=2n8nTH8WPXgBH2xvA3FWjKa5jau4i5K3kUYzD7jRtWchPG1rtcCIFcUyACAEZoudoRWS
	 c24xxPFhG7OV5LQkEawN2G/7daayCMDxxpWkBPvCJKqvOXAft3upoR32utyirNfDit3Ir
	 crNpHlaWDAhdXEKXa3pPfcA4RBQpVpV4dtGHBUSHjBxp41wNZwoJjYGJd2KSfjovYC91J
	 K1gntlgSIfDmw2kkyYoaLDzaFvrgn0Jil68KOpLGD/oXYrELBeDagmdTgK+j0T6fBqysQ
	 x6iFtsXvHJehhXBRqjPZRdZvWhjd8RLX1Y4/gZ+97g39lkESxG0r5Dmf4hl2j7IizIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
	b=BIJfHyztbaFkShnC+2uCUSyizQQJINkP6kHJDgDqq7XPCTSUZS7XMNfDA5oEhi1zbvFQ
	 a7z1Q2dUEtr4zRAAP5pw/paFbeh0Rta3qKvLZJ8V6vkMOmc69lsPwtyx4MkPDZyb+pWb8
	 4CRAiLxhGFh8afzoiQCve0OZy0MAPTJ5SC/rbTCVhUngXG8xHyLFx9vxglmWpM1vh5RTQ
	 6DJzctsGmQy3zcqwncZLAGppYzX8EdvQw92ggVCI2Ip1BUeewyKU2VOiYYq0jS7gIqIWT
	 +YrkHKn2v6JkxkLZ/z5m5lCVM3c/em1EV8AWVC+E+/Fb0QcMQGz5Vv8vuw7P3VxFtgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCEh1Llu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777A7606A329
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777A7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCEh1Llu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53qXf145788
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:22:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=; b=m5ZavCdseQiIYqJh
	nFCea/S1Fgo+ZfYl6PvjwQBAP+O+i8d5eChIcP3sNc9pDIIZiznSBfiYbr/JFkbc
	Jz/9BpWGMcXhzv8ES1fO1WIi/2pXq5QOceZlGL66Qz+j1Wqmnn2tSBh+s27BucNf
	XHEkOk3dHKQWe3Y9oBTdK/ehWOPuwWNH+pezDTKpSi4++WzlMNs46qRpfN8ZoALq
	/G9Loj9ISpQYJfyzOrK4HPydeLBIvnjeHPyDtmsi4f2zBzdgJJsdCLxobiLDOwC2
	N193fviIzbAazXgiDN5MCronhrMGdsYgMCY7zXnrr3xjdWxZw3cdg+H5fjDsCldl
	Mndy/Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh0yg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:22:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b04f29e19so15170185a.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326563; x=1797931363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=PCEh1LluY0z8OfwYpxdoJW9p6xfbWHzW7f+M4DP4rJkQ4mGrEmFe4WZVziT5BqN4Y9
         x4ppSB23VfXh1P6tJ2aBaRhah0XrnPdPxsdl2xbIP5l2JuNQpqGXecCFhEKPIOy7DL48
         vVrh7i/ZFKzeYktVGHT8VIUBHDhgTGVboreYpHKXOnsoEC9KDQAUeW4f3nuXW5feKORH
         FU8Yzx03yq9Fvytwpi4OVhOr3z/yhBZk2JpH5kkXYcxjnPcfoDgL28jOKvhSjqqqtZIa
         0QoToE8ye5bsuPZSePRWTTT6lYH3OQVzAYVxSs5PReJGDmQH62LywFI2gnuvCzRJmLTo
         LxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326563; x=1797931363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=e8DWHYd/zYKfxo8kqokoS5uInk0zsBCBqOQoBIxYwOoPc0p/L8E8S6cucp/6fcbutV
         VwHhE7WLnLyUtfTDnehA27ADAN2O7Oe3eAUqPR+IMRFg/sTKxoDvNH/+300HslJdh7f1
         r+a0Q3Dn8pczL9KLNtU8dCv+AOxeYNCv0M14a+7HxZC71nFRrKamPG+USO/54gTW3lms
         XSSksfZzwiJMbfhwUeU5ZaDGP26Dbg+9oSwkvppfTb0Ab8+vK9eOUpKjH9gdir90O2Md
         q4y4pW3rNrJcbs0v9sy+toAsk8RRcIYHlvi5WBfUgmcyLEvLTSsYGT78i/14N/lXWWAu
         xjeQ==
X-Forwarded-Encrypted: i=1; AL+hErGo8Pm/mMusKVm4++0wN5Ju52Y/VM+ZOUTTVO0f54uNhsKmMeNUcPlhWBUs5aYqDpL6tFgvjWz8og==@vger.kernel.org
X-Gm-Message-State: APuU4Z/sflAqFye4OAGEQOZXZfDa3Sonm53FGrSJfnZAD+jgZxD81lad
	UaBHSVTXyPP5IDKiFnnWPSkhfXoQi1i7LYeW9o63aRqnmyM1nez8NFXEhjJmtPHNzEsUkQ9iyeD
	jsrC5eaGlhygkoof8AOvoUq8n0nIpNwgUKLPJLOqUFgsfonYu1N8qGixsMfCWEQ==
X-Gm-Gg: AZFdTZeqHnzoynEg/mZuTac/mgvILCzKU4stJQNnk/4Qd0Rs51E6KnljhBTqkbF6GM9
	SeMNJO/5etxr5BxUPiQo1pMHRzj+l2HKzs6TGx9epjq8QH8tdNQQt7TCHjHf3jrXgDqvPbjMZgo
	0a58Kfc5cHBEUfIi0/7yPywrpPFl9RobLN1q6ukcPTR1E0SpM/JFlGN2lymwN38dyF6EgQqSIY9
	uSKN8gID7Rm57guURZzWtcnbB+qzgUB8Kjnbrf0j5gKBVETsbQARtYV1xybgMZiRmnb8pHy7PGr
	ik8Xv4Kztu/fwi+4397wZzJgz9rTU2ANCpN/20XZYAw8Q6j5dq+ecOQ5oTwBKofGxI/bOGSfD5Z
	fKMk4/qDijhhURcegMGgCXvam9Epi+nIxztPZuj5Y2O6iJUGKEsV61kYmIyi/q+88AxYPQCo=
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256140985a.0.1797326562568;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256139185a.0.1797326562050;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm515430a12.5.2026.12.15.01.22.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:40 -0800 (PST)
Message-ID: <49bab2fe-c887-4df2-9449-4ebb1f7018b6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:22:37 +0100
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
Subject: Re: [PATCH 04/10] arm64: dts: qcom: pmi8998: Add fuel gauge node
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
 <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2aBAUI-o-OGy6DBuRuZzopP-PzPd5arP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX0657tGhXx9Ja
 OdmJpR/5kWz7W6DC3tc6Gyjg7/btAElv0ITlOsDgvBgtOyqnxFyEAQqLcrJvOQb2Rzvw0tpbeKg
 831F/e9Devv1BmFyQThHN4Rv48YVJU9sFKRdYGAERn05HbGO1hSZPjXIiY8yANzL4qHhVOultlt
 UyapergbIPCwOiEb8P+wPOPbZy2nRIbSCKWWDwBRKBd8ezuLIhsLcL8AizMaaeao1dz8rNCHWbm
 Lb8p90ItR0xi+Bpc/o89ID51F/tzgWOtNJuMaLpgrw2x+bzCAoWPSyTP2jEgmB3tqzXMUCX2O3o
 KuAUtXAisM0a2BOFSEnBaUQ2xYjqtX1HgbDDxMXr3iqX49y4bjBkPMwuDnZJ5QLURk0dHBk0ziE
 tUK+mcZ8ljx3pgpC6HH5CpZUnJEvulTsPD9dYhQbRbRpxrEd5DgE3hiMtsv0CrJkQhuvhOIHYqd
 AfBGm3bnbtfyWXxSNYA==
X-Proofpoint-ORIG-GUID: 2aBAUI-o-OGy6DBuRuZzopP-PzPd5arP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX9wyfoAkD9YcU
 qC1BwIq+NM7KqKb0mXofDGpW+3o3no1e29AxfwjwCdKz30tvLgJlvS29dkqir9cMqkToIHm65qX
 1FP92T5wtXZnU7dxmn59I7uwUUjZyOs=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2106e3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=6EoV70mRT6BXGxSURMQA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add the full Gen3 fuel gauge node (fuel-gauge@4000) to PMI8998 including
> BATT_SOC, BATT_INFO, MEM_IF, and DMA0-DMA2 register regions, all 16
> hardware interrupts, and the RRADC batt-id IIO channel.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  arch/arm64/boot/dts/qcom/pmi8998.dtsi | 38 +++++++++++++++++++++++++++++++++++
>  1 file changed, 38 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmi8998.dtsi b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> index c2e09179b1770..08002e18e4685 100644
> --- a/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> @@ -33,16 +33,54 @@ pmi8998_charger: charger@1000 {
>  
>  		pmi8998_vbus: usb-vbus-regulator@1100 {
>  			compatible = "qcom,pmi8998-vbus-reg";
>  			reg = <0x1100>;
>  
>  			status = "disabled";
>  		};
>  
> +		pmi8998_fg: fuel-gauge@4000 {
> +			compatible = "qcom,pmi8998-fg";
> +			reg = <0x4000>, <0x4100>, <0x4400>,
> +			      <0x4800>, <0x4900>, <0x4a00>;
> +			reg-names = "batt-soc", "batt-info", "mem-if",
> +				    "dma0", "dma1", "dma2";

1 a line please, also below

Konrad
