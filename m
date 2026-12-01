Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119554;
	b=Gh3ckr2w1CLASCdqUNdJJ+es6ly7b6AJZ4mJZS5mYNKzobpeL4CNO6mcE2ElTUBGvScf
	 aHSm4PrlDEE9hMIu2BTUMorxnMlnrkiVSG7d3UDbeq8Yk7DxSUcYdzW9ClryDt0NttPIl
	 kGvioNHHqitmrvo/exlAaMcGEMxaEXTecdvFuJAg0Bv2W3NSDSCEiTalGU15v+sj/U6sk
	 qREIbSWjx1Gmj72HSRAD7WjLjvYBkxu6fsYfBIbPHjYwZ2aQhqlbvkbEWfEO5tGBcneyG
	 Bh/nacvloorDI2QucCG9SSS9iN/ju5vyIlqgi8YuK5ccvsI6gPtBM5xT4xVkjpkh3FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119554;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
	b=OIqCWgcfYS644AUBfvtTvqAfSGKflMsg15CxYqULdTk/ZQRKtFMoagH+mGeQU2zeUsfk
	 sDH4QLtfq3jZc5ePfmAVv74zumGVjFs/OW05AO+k41cPfImLS8O5bfbGolPuW1QFZ/QfD
	 IrUEiR8VFLpfdY7g9EyHy5AcU6TV9/GjOGpcQveKSt1xKG68OaL50imyx7KJz7RctV4tY
	 Pb0tWHlXA0W2Hjbm3TI5Bpb+gGuUjQF+19oVHl6PajCN1OyuKNOakRppgkWmw4+v3PReT
	 UZg1nKkmfrBNCLCZrWldWxEWvt/l3chgSLGmgrsNTeAQdUEWvdgKLfA5ojes9/aWO6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ae74F0IU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XN+sUYJu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B014606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 10:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B014606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ae74F0IU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XN+sUYJu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nRWD1232400
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 10:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=; b=ae74F0IU0GMJsShd
	Td/RcFX49WcSvOD2UKlWk82xO28G8ogWu/s4zA99tWy/K59YlO+V2yCgHj4RiK+u
	zgleeh7nVyox4SjjQRmv/nJ5uwFR+EPSslsDNiHjeezH99i/uFeugjRDXBEg3N5/
	FDZuK5CBEN4lnk4PZjF3aUgsnLBFRJ82Eikx+mQPP0cC/+4tbHLlJNk3qKOucExc
	f5iCN5334Su7JEtGGp/gpJy6v1uZhCB1bYaefWogroFVNeZ4NYhvL+iy+Ezj5doX
	r8PGnruSNuWd0+IItVyTxujM+LIaYd8AaPCAV/BsCmQ/18VjvX7L7OxzXECJWaX7
	np7Lyw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgu2u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 10:05:53 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so11453400a91.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 02:05:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796119553; cv=none;
        d=google.com; s=arc-20260327;
        b=bUjdJHbyo+qIghmb/WgUzQfae/VxMqoWuYVyBjKqOTuzovcBuMMMs1DO39G5k/LznP
         IcuD7Fx6g25pJR6HDHrErs1NFhI5n1mdmQXYt8wXjKfy+/MIPuzN1ynzP/cNG+L2ftV2
         DbkF60+R6A0LIF20olIYZML4OixR1j1qxJ/DKOIwmXEPJev8Tuxte7Lbtmk+Y358fK2S
         wd4GawVz3yYsjO85zCcTLaC4MeAcCrpTzlzj+RIcBHhJxN8ApbnEB1oPDyfv6cfYALfE
         xwfDsXpJSLW5SLnr0FSz7uQmJJA5XP1H3BQAxozzAs/9xtc79JMB+0yrk1/x1P0aFAGR
         EIcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        fh=IjrIDH8VdUertDILuawKMLMNaXncnl+JBnfLv7Pa9fs=;
        b=pzpTfAgx38TSiXIc3m4KbXPLvw/No+evaBbtX0gwEl4/FB57fea7ggMrOmDzbIgFiz
         NFz1rm1OcSiZSQ6ikDKlqhLyb2mRBtzhLa6U+yRVfQjEexaTm8XNxYE3SWmwAXEOFNix
         ZzyCHfiO46Gg0dAtEBN1RDS26Awv6/VTeVpLp/zBi5YdV5luNS5EDGLMQ0KtPumcdItg
         PciZlIgEckh6BhlVyGSiKo7S1NYM5JmELswFSjGiHRb75TszhOO99saYdE7jrO+EDu+4
         iC7caCIZ2qyvJy2Aj+T1OAW4Wzjsl0O82LEVjul7a69qi+j063uFFceyO33R7xbcsuec
         5U9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119553; x=1796724353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        b=XN+sUYJullcrBsKZZWRQk6NN5xVKKIqcOd/ZLoRFYGjBrt8b1DQ2ORJ4NBKpvKhgio
         YN33GJQjnxF12VXphpslR8oNIqDvW98K+rdm7KAYjuwGk9T9EEipASaK8uUUFr4ErD5t
         E7W/V2uawOXIWGhOS586QO8AM4jtlFknPiTK9/Wn/Yb6yVmWEHeMhDx/xwhb6bkZcNa+
         1+HiLTbXpep/TWdP1iP4d8lutyhlj43CTSW6GfgEgDpuQt7EOHMmX1NxaIv+Vrbg7VU0
         g4gnwDSgabHmrxmst9S3cwTSTwLABNdpM9DeP3IP/7rhwQ0aYsiF4Wlb+Q4MI1rESXoV
         7tWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119553; x=1796724353;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT5QDsBFDmKHd2GMLPLr2UvyvFj5z29OKczGhSIgZkw=;
        b=M1F2HygoQvMsLOzxjmSw0IhuKbgCC4IKaF0qWG3pGNdHz3cWSuVdSrKrp8tgmHeieR
         YPCnYgNBQyGd3RCKL6nr3cNZ15S27BEghfocLeBaiPWAvaoAKkRVCTSq3/PP7BjG60bY
         RuO1l07p8UtYmaP9VtJL/eRxbXDM9A2xFC05Njy4IWHqgkQABbIeQJPcUfYNUJpuQMQT
         NSq/Ld3ZpEz9KQXygLbb+x0JHtMkxQOt8ro2RvEuboGbLA9ZZXdufYR9PnyKauEx/Q1C
         Za3byZXxt8Lrdo7tZdT1F9WlwocgSWHGuNVIWq0ooEJZMZpsGKDSEEFDgvzFcIPusV4p
         YNig==
X-Forwarded-Encrypted: i=1; AL+hErFVCZAUFbZ5Dv8YmaDaprCiNnSpOA1yE/qRxsxsLwrzYaLPTEh21cmyAMiTv/YUH1f2BoCJxg8RCw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+8t+nqEILdQmKRxN8GWUCdHHz32JpQ5gijJbLkRr1RRNEKRh1n
	v8k24XdS+Q1pd3oBBQzrB4iSuqO87TCzL9icsAu2JHv6lwczWCGFZqxgRp4QHM0W1S5jXS2Lxbq
	1O2aOwsjSDcN4oM/77C78rZHQVujUBsPS5teKICkpMtzAVRj7raF05sj8xGYdnWPU0sKd0H1lu+
	5RVp7DsNhJfxRKSGkOAOiUZahaX0ml3NpvInJe
X-Gm-Gg: AZFdTZfBD4xhxtWl1tOxSL5pJCwP5LwsgjOPfFjxK6AUkD4GoPPSZbvD5gEGymCbxHV
	7lE5prX1RwgzsOKIOnZKFYWBhLKSy5O/zUC6/A8dVPJNJhjoE6c+2cS/GADDNQ9LVqdu11WfywG
	3nyPdsZ02bakRSyyIuIi2sdY17MXiWa7+XDDlR7p2ih8ixPPGkkUWHKZ4X+A==
X-Received: by 2002:a17:90b:4a4f:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b41c8e0c68mr25156807a91.7.1796119552940;
        Tue, 01 Dec 2026 02:05:52 -0800 (PST)
X-Received: by 2002:a17:90b:4a4f:b0:3a0:cca0:4a8c with SMTP id
 98e67ed59e1d1-3b41c8e0c68mr25156795a91.7.1796119552468; Tue, 01 Dec 2026
 02:05:52 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127181958.113639-1-patrick.delaunay@foss.st.com> <20261127191823.v2.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
In-Reply-To: <20261127191823.v2.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:05:40 +0100
X-Gm-Features: Aa3M54ouNjmFGwqbr-il9mQFyUpzEfm7rSpJHoAxgr5h3UgKvyXdEYu8F5MvuDg
Message-ID: <CAPx+jO-=eRP0EpVMSEoNchh6mTOXSb+jdAN4Obm2cmDO_VAQ=A@mail.gmail.com>
Subject: Re: [PATCH v2 1/7] dt-bindings: power: st: add STM32MP PM domain
To: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: pSSheLogqrVkmShzfgh_EY2aeRM2tEc6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX59FL3mn6gAAf
 IdpAy95noWpsTEq4uH8WpFDacx6/cQ084awKknI3vCP209S5sA59J2Nz4/iGS79ehCJPQA25Rwm
 M3kEn/AfV8mDH3i3pbJn0TWf0UYH25F2Hjy7sEbtcG0+r9S3KfD/OBs9K2mAPcTWF2/FpqfClOP
 LZ/Sqgf5cveGmj5WuagADAMSfsMhNrEVNaJC7Es1VonBu562J7cF+lXQcx+M5RMsAxX90WTy2i2
 hqJfzegaMhJob3JGc/jrNILUSDE460/WzgJksBvXtaROztf7h7D3j2fXT0sSBZMH0mSYtf91M4P
 K45Q9Ku9I5e+Yk9J7qWq9jjf78DABdriKV1ECmTTSnqrygB6NT/QYaiufpzrWrRaikJ7t4K9JzA
 jn1rpsUlJETG0jab/6OCb4NBJJcTJafCUbVdBqAOCNA1tC/wIbgtitujXTzY6TMKIZYOJfDoFC8
 bRrFsNbNOhWaVNHgTUg==
X-Proofpoint-ORIG-GUID: pSSheLogqrVkmShzfgh_EY2aeRM2tEc6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX6OxIIbX5UiOe
 4zG8Av2WczCCk4AugXR2Fv9J+/uZi5B10GUW7EGG1CN+cW/HvD1G+JzWr9h0QFsh/1h3tRd20ak
 h5rYrFXyvRprBvymVgQfpuUIMhMrjEw=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e9c01 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=gEfo2CItAAAA:8 a=8b9GpE9nAAAA:8
 a=AigpRn4E1MYvACxCfkoA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On Fri, Nov 27, 2026 at 7:20=E2=80=AFPM Patrick Delaunay
<patrick.delaunay@foss.st.com> wrote:
>
> Document the STM32MP D1 functional-dependency power domain.
>
> Some peripherals assigned to CPU1 rely on RCC clocks that are available
> only while the Cortex-A35 cluster is active. Model this dependency as
> a child of the PSCI cluster domain, which represents the PWR CPU domain
> powered from VDD_CPU.
>
> The D1 domain does not control a separate power switch. Device wakeup
> routing is handled separately through EXTI1 and the retention power
> domain.
>
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

For the record, this looks good to me. Let's see what the DT maintainers th=
ink.

Kind regards
Uffe

> ---
>
> Changes in v2:
> - update commit message
> - update binding description
> - move additionalProperties after required
> - rename "power-domain-d1" to generic name "power-controller"
> - remove "generic" in binding title
>
>  .../bindings/power/st,stm32mp-pm-domain.yaml  | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/st,stm32mp-pm=
-domain.yaml
>
> diff --git a/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain=
.yaml b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> new file mode 100644
> index 000000000000..b4118e1e5a38
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> @@ -0,0 +1,48 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/power/st,stm32mp-pm-domain.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: STM32MP power domain
> +
> +maintainers:
> +  - Patrick Delaunay <patrick.delaunay@foss.st.com>
> +
> +allOf:
> +  - $ref: /schemas/power/power-domain.yaml#
> +
> +description: |
> +  The STM32MP SoCs contain a D1 domain for PWR and RCC, which defines th=
e
> +  devices assigned by RIFSC to CPU1, the Cortex A cluster powered by VDD=
_CPU.
> +  the devices in this domain are functional and clocked by RCC only when=
 the
> +  cluster domain is active, not in Idle state. The devices in this domai=
n are
> +  not powered by VDD_CPU and are wake-up capable in Stop1 low power mode=
s.
> +
> +  This power domain node represents this dependency (see PWR table
> +  "Functionalities depending on system operating mode").
> +
> +properties:
> +  compatible:
> +    const: st,stm32mp-pm-domain
> +
> +  '#power-domain-cells':
> +    const: 0
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - '#power-domain-cells'
> +  - power-domains
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    power-controller {
> +      compatible =3D "st,stm32mp-pm-domain";
> +      #power-domain-cells =3D <0>;
> +      power-domains =3D <&cluster_pd>;
> +    };
> --
> 2.43.0
>
