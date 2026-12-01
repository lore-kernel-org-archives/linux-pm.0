Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114197;
	b=PupJWOs1Y2eFVqacgmAtBraDbXWuUCST+Nlr0DtjQ4oXwNKH+pPWLqguHzVbjCZTEIut
	 IG3Qy1PQIQQ6Y4j4FN+T2EoKBIF7EmwRUsNBY2o6aoXlST7tpZSxCaUef8wYOcoK0twJs
	 gz0rxjnssD/78652vWc+GLL2eNL4hoY18igZ9WWLCM8V53v1ljxOF/5Tluy1rmfDMNZqb
	 RRC0xJZZ9CwZQFArTCp7g0AEnuGwPyYhIhYha+8fG3U2hI6CZYn5k4iQfUsN1P35CwGJn
	 vPycB1Xdz6fcjGRnkG9gYKxMOkJHKR/FESVVyZW/RZKtLPPimDBj5v4WpTRuxFAS9Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
	b=xT/bXT0ali+2CBemMMQGGRbQHgqGU9eq1vLnC1mB8ITb1T8hOx6tXz3939lbhehWGFf6
	 z7ZwC62XcKsxnznrmBBUAPnWsQoMHyUE36NBH0C02Go9GgD3RuRF1ldzPbKp0FDd+mcYu
	 xkMmOEeCZ9aDBz3c2MlPLv3w1W+HoxpU4m+hLuP3UCJu0kWN6UwRJUgAMT+9x9CIkaEc7
	 xBuFGHZ+37h/t18njtBNaKhHgogeURdw8Z5/GE612G65uVF3HO8bg3V0CQStpnWTIMJZb
	 +fO3cQocdSVusZ79rpgeGzOdg7GZ/p2RRCLzFFoJbJe7Fjv2R0O8WgiPIdv7pBM7CGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkLpUUv+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWXAJMcQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B32F606A33F
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 08:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B32F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkLpUUv+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWXAJMcQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157Qu13936100
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 08:36:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=; b=JkLpUUv+XzI7zVkt
	tF+av1CsD1nlkRV+SJmnxOXMTLgbdctveOK0HgQx/im32/0qbE6utiA++l6AGoOO
	VPrDO5kJU/vUSfztvK/v4zSFXYodXEEXI8dGYIGrd9MNV3WREKnUNpAj3jPLmJQS
	kYHx63PqU8mo8/dOlK5y0iGtdR2OtA6lA0iXmNxyNHIUdAaGvl9n4eiVCfID2s1v
	PzdeuJDC4z2ZVwP1XGoGrYiyDQJcw20p/AGH/yh/kDviOqtpb0EPpH0BTZkpMdUT
	9Jv1sfh+CBx4cTabIJhxfbrB/hlgT3Trpj/nXgT4ZH/8Jy/KZjCqBxRzo0gWSfnH
	CSPHDQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth0tbh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 08:36:36 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3f3e256e8so10510105a91.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 00:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114196; cv=none;
        d=google.com; s=arc-20260327;
        b=NzDufXML+fB0zLqU+2UItfX+2Qrb4sZeG1ttQQpDoH9z+da33dPCGRHyURxI18aL6p
         QojYGwn9OykWrzmLA7HKQ69J5MGGvP9ASK6izWzQTgAfgq25eukyTVcwhHw6Y+y7Avj8
         INlevIzAMVg1tG6SxqDXNG0ts5WZ1tntEf9r5Jk+xKtOS5P7HVkTwhJcPsrUfYQzIZpV
         aZVnOZL33sI27YnZDdsXQPXZar5mz4WjVdn8Be3kZhDQFzHQn9Lo58VHTDj5ZD9zPb9T
         v8ITE8ctXseOCUdsjC17znpW6bQ4LtOIbWSXSKrCkE/Z1eT1dg8oa4b1mpaWiNymh/A8
         NlyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        fh=rEms1OGCxgkOLUXrGjHeZskKYk8zYcZgUDTwlflH9dI=;
        b=kLBS04GN4COpve5aE9yrnOLDLB3UDOaQkY4SwuUsw0J0g/TL3SYx4Qeyaes6RioDb2
         +sUZGgvuq5v/Zc7JygZmcI1sgNGvV0wsa4hIHGte+p5027HZ/M1KVw7l95a0Mhso3PUy
         DiyjCbq1oZXgVerY0WYFQ9VTIz3opnvRKX8OCATQFyRwAvznR4WDfaT8OPEVicPAZ/oB
         5fKXzi3QyL7p6T4jwCEcl1MCXKx2sw5hUj8QwKiNfKANvHEuBhLYYM68E1lAHOSzNDXP
         BdPUhXP7ytmUuFcmtESW6T33OJ3BWG8a8bSL6nxssTY0DYfmPCJAgHjFPu/uKNtuL7g4
         HOtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114196; x=1796718996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=iWXAJMcQ5HLyfrLnK1jYErTJc+CB59QTSDfTJcpgvgF+sRGUxb7POgztfRKmPMuNzp
         HcpHgKmVvSOXEe9IXDAL4Y9nigia0h7e+vk4IaWMkH0ZwDaR+cvZG6LO/CDr4q//vaL7
         0hgLZ5Z8+PnpXGP5jETaaYrTOfHvBT+7ZvgT0tWtz5jfB43l6TguqTekHIj9MMNJCDQV
         UVvRmj22lobRLDCV+xlZorKD3U3Yi2VvfFSzeO0fH9zXfdjPKXm1H2f7iP+Rk/hiPUtO
         0paIVBffp2yGkeb/812bK/v5Izfu5oXhYijtZsnhAhXcAidqeKD+SWrFmOT7jIuoGHZ7
         TVRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114196; x=1796718996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbJbtdkE9HvCSHrE6hxBXNy7cXxXFZusxD5vDAq0zEQ=;
        b=Y8DFZW332/CbcQql8CzA0N5zLmX6ssl+di6kVW42RzvSPku+Y2Czx2uYAY22b7wCDH
         Uz7SqiiNTMTnXmojv/0ISNcfzkmPTeDmz3bnx9xzFXRtupcP35Dfgm7E3/PRDnjpV+tJ
         Qn0QRm0PnJE9JgR3XssfAzfj/Lb1IxR1aE/TcjckDWr3DkJ052DjNLaodPaDpY+4htH+
         YhRfbfrpAIsEb6dfLoz8MtzWHJdxd3p8WKjZlHljzmsJdn06OBDqc0IHfyhmzMNrfseI
         okzXNpiD3AsHsMOZ1Gt3BTtoSVAbkUp8bsRJv4SHl15ptvzEC4tsmcZSd4Ie6it8V9z2
         QsZw==
X-Forwarded-Encrypted: i=1; AL+hErHNz416KpiStzt+NENmiKqiFYgf9DmF24fEPnidNQq7iNd6mneUBtMnwFX6KtEG+Hj0OY8OJap/ZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZJoZcuNuw9qNZAHXu5lm4NWU+oM5ELUkYWvVXS5fC4KMTQM20
	een1Ij6ABJa2LnegRqUl4wLzvuLamghn55edk7n+Osxz8dMP687cuG+J/SCE3L6IWrgsnaGNqNz
	kkZjaz9J/9htHCPR6oq4m1ohRI2qrYgzinB1m3qJDhvdyrYOa7L5aKHBcQKb0if3Nme7sU/hc5h
	XMAfudQ4Ovxo8dYYGBybEvcv04eINWFPh6qMrC
X-Gm-Gg: AZFdTZfhRnJ7sF2u935gNKavOGfERDbo2WDrY+ibQoQsrQV1JQkge2siIjg8cMv7pbE
	CwjapUA40fbs0SOmtKMP6Q+SoNiisLQPqS40EsXhrTewz6++wZOTnWvwqK0HTvCXO8HUzuGCvdS
	VyR3ypNH0urfdHRxQ1LE+8cGiJvV7kMr5YFXSfWroCuRO8zvQR3DdLuOJ6wg==
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b41c8fe261mr36257135a91.15.1796114195812;
        Tue, 01 Dec 2026 00:36:35 -0800 (PST)
X-Received: by 2002:a17:90b:5287:b0:3b0:d35d:bb86 with SMTP id
 98e67ed59e1d1-3b41c8fe261mr36257112a91.15.1796114195334; Tue, 01 Dec 2026
 00:36:35 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com> <20261120-zx29usb-v1-3-b0433258e51b@gmail.com>
 <CAPx+jO_zuvcNnBWqUKJHJ246xEDb=FbN6FYKcrN+p6ERmjg2tQ@mail.gmail.com> <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
In-Reply-To: <qBBdBMwWSaK2Eq9RGMmPfg@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:36:24 +0100
X-Gm-Features: Aa3M54qZCp23OmPo4t32xjWJdJKFa4uUaaXXh1cJPFf2BmV1k5GPCJlVqOBSdug
Message-ID: <CAPx+jO-TqJzaamp+d8mEyKKYKP3a_qyXimh=GTRzTPRyR9Ok6Q@mail.gmail.com>
Subject: Re: [PATCH 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
To: =?UTF-8?Q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
        Navid Ghahremani <ghahramani.navid@gmail.com>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 7IDaKKIodys9fuyn6XoxrUxlfPsECXb6
X-Proofpoint-GUID: 7IDaKKIodys9fuyn6XoxrUxlfPsECXb6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX3PmT600MeKLP
 LbA7sfzquvCobg/V8naUzggXKKCqBeMsC/TPsICDwwqfRuHRu5/V1Zil+3QbaJcVs7H5qNbO24Q
 bcaeXSudyZAmhRdyUfSKMkNIMztbF+o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX7RjMwEc44XFo
 7FfT8j1yu5hFsRenqi7ASGkuO4O3rlzoYArUtQfQ4QenlY7aWfdGj/Vzxbkkb0BUXd/aAa+jULZ
 eVhqsyegN6Jxv0vCcKbYZSPyFMNApM2qYs/E3Mmxp7OLeh6jYqKDxCHNIPK4+dv87u5erzNmgjS
 zyEFLib8uajdwyiFef72zDC0O5OEBI6AYSIxeIn0vVGbL6EBx8o1kMbv+QfOqPVMMjP4H2ifWE+
 uWWbpKnJkXZZoFk6Wt5B2kOrPT1ohPbE6R2JK3uYE1ugTAIqHjwGHZrAObTp3ZT6/wsqJCQl8ul
 sbxVdYcAtoGQjzTQ+tRIx8KY1k7ErxKXfM5SuTBp3VFeylzqXOh/mMmqt5I1oVEjKt3KxBQXDZM
 vDhfP6M/0Qou8E9IbpCSVl2Aj8jHXRXzFjE24jx9sGWx1zeRGfYd1zEKsrZQJm5nyho0HCpdoLn
 2dB5xN1XTkYTXhLcs2A==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e8714 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=BqzBqfVobp0Nmh0kSMIA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010034

On Thu, Nov 26, 2026 at 7:09=E2=80=AFPM Stefan D=C3=B6singer
<stefandoesinger@gmail.com> wrote:
>
> Hi Ulf,
>
> Thanks for the review!
>
> Am Donnerstag, 26. November 2026, 15:26:20 Ostafrikanische Zeit schrieb U=
lf
> Hansson:
> > This doesn't belong in this particular driver, but rather in the genpd
> > core. In fact, we have a proposed patch [1] that is being discussed;
> > but the bigger question is if we need genpd provider drivers to be
> > removable at all.
> >
> > What is your use case for this?
>
> It's extrapolated from the clock system maintainer's request to keep clk
> drivers buildable as modules. The pmdomain is even less critical than clk=
 and
> can easily be unloaded and reloaded, even though I don't see much practic=
al
> application.
>
> I see the following options, in order of preference:
>
> 1) Simply remove the device_link_add() call from the driver and add a lin=
e to
> the patch description that this is deliberate to maybe shut up Sashiko.
>

I suggest to start with that and consider a fix/improvement on top.

> 2) Set .suppress_bind_attrs =3D true and make the option bool.
>
> Note that the MFD parent is tristate and unbindable, but that should be o=
k as
> the pmdomain consumers target its own node.
>
> .suppress_bind_attrs =3D true combined with tristate isn't going to help.=
 Unlike
> the phy subsystem, pmdomain doesn't hold a reference to the driver, so yo=
u can
> rmmod the pmdomain driver while there are active consumers.

Yeah, we need to manage module_init/exit as well, to prevent the
module from being unloaded.

On the other hand, if there really is a use case for this, perhaps we
should accept the patch that is for discussion [1]. If you think it
makes sense, please reply to that patch.

Kind regards
Uffe

[1]
https://lore.kernel.org/all/20261112-01-pm-device-link-v1-1-8932e0862378@ke=
rnel.org/
