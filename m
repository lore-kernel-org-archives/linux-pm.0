Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119434;
	b=E+TaQWYu6Z/PBr+6tSqYEVM2e+mfTd80wxvGPIvJrpbqhFrj6GiJibtSt0R9VHO0WmlT
	 G6KMUeFeOBR/avRjC7Pv8c84AfmjkuwLZwV/nj/CWCAPZD7kdkm4hr7G5jz6P/CcwLZ/N
	 ZWwc1WuXQ1d+Dh/DrySIGE7PRkcX1pobLV2HOIYoEHN9zoEBDqklspki5H6M0RNVjC4Rm
	 FUnrUAkUlB7hfqqhpqZOqROyVjFOrpeENa6BNDlZ1lBh2L8l2Tn2n9GNqlNAKSw2cytsZ
	 TAkaxgwozNTWovugXt1U5MpMj4qv8Bxv3UnlzKaQMvNn9d7yxKUovtlwH4WXBtA5I/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
	b=sdXOESwNq69/TVAT7kX6TdpUx+lcYIFPTAQrf9kUEVOHhBj5a6QcJJDj4FnehqW9t+g2
	 ys5Qr+4KX1OVOYqmCYOAdcFm64rzn2BK7B3o3tSct08L+yNQzU5QXtXeX06q6dlvDlw4s
	 nmxiqiSKmOCc5+mrAGG/Yo1Yjf/soGGwz7+BoTsp4IkBrY4LIMm+D2v/snP3Cg9qTQexE
	 vo//r/gGyFabnXQUdqcnQ3p5rwqj9OwwLpKfG8fWmRoSf3mNXsoH6I547T/Z/dOv3WR4A
	 xig9KH4xr8p6QuLXNPJDHeP3lPROgEgs35sXZ2Drv8ZVseTRx5JA+mXjxyAJ9i8RKFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WjvzCdIi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j7QgOQFA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EDA606A325
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 10:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71EDA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WjvzCdIi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j7QgOQFA
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17jYA91044275
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 10:03:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=; b=WjvzCdIiCV3whJJw
	FKPU1qs0GvY/cF4MDSDTOTT1bqyBlItaEiZxm24fDckNw+nxxH+j4r3PJJt3kNxI
	RPz9UyMo5GZyq77IoaoZT8P2elwU0BxOCd2EruBol4suCVZ+YdaSNn6nPtkzGWIN
	8qi3GKO7zIE8pX+IRM89bm4fEF9q9EV7ltt4rfQvGUgqYdJ1IEXTGmKFa9gnJ5lE
	3qvFcHRrKNuJAKv8febwFqkKhaQjKWqC4yepbu/S9Ya3V9Nlhm6Yc4xMCu2AEgwE
	9qWd4sq+e4wWJiARmenTDdMlwa8A2VYmouJjj9uAQin48g7Mbxp+ZykX95qftHio
	u2IXaQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke324s7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 10:03:40 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so8036277b3a.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 02:03:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796119419; cv=none;
        d=google.com; s=arc-20260327;
        b=ekcE0228wXo6w1BE+8i690ZI2GSh5Z/Bmk0LESJBnCoqG9qZxBF+IxIhxKA1gSIrvN
         JmRBKdQlI1z4Fy+s2ZcjcKf0DEBhoewvV5r9JOOewyCdR6fRlmL/XisO/OxZxqetwSBu
         MFpkTarDgE2DgbOD5xfEltAi8u3Cpsf5R5wf6CmuWZnqg7H3ucaognTehzFwpIFaw/PX
         pIeFiZYDJB8Wn9VXITTJbtGYroEzZmryDZzwsTNCiHC4ikvFw5wLn/NtnHvSfjI1UuLJ
         tuGyxU5VutAmpNf4nlTfbwUSKqf3CaTal4IsnsJRV6O2EGsanEklx8WBvPTVwZV3NWyg
         N9+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
        fh=I6I8IxVwd9ih9uOuxES1pEERAilUx4tLFmM3kOyld1g=;
        b=eR92Ln24dNuvV3ihhRYZd9pWkzzipizSqP1kGIMu8pNFii3/ZW0dvM09SXrTmDVuNN
         ixpa2ONAd/AC2PkOG19N2Xi75w4JFSuEYGyi59vCIORh4aFDsDQ3k+gDsz+YylHl4LtK
         RDIDxv82WpKr5fIhCZOEgEMgAhPY+iiIN4WO2ytbEM2SjHbpR0FshyOVv+ybRY7t5CGt
         FC9X7aoBQU0n5ScXqdUrfg4bdJIDREqLKmBq935PzmnFZtkQU7IbVgn8RN3kyOAZK431
         noaEQA77PQ0Hvq5zCya8A4eUqAYFcQzFW2hFGwBoWr1uwWHfZwZ3bSvlGBONBOIU0wua
         PdsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119419; x=1796724219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
        b=j7QgOQFAPTENj/ylJBApPzSInw5B67RiS/dtYwYpBvDINN1uLDH4QU3EGzcDCpJkA9
         DlytUeysATPvzsmOY/EvPQCfj/+VyZNHtwHRbU2aA5sVBQOy2wUx0B8k5/UIYwVCdzFJ
         loVlxmyIl/FwNNQ9j0lRJ3EEzdJpAOLc+FxNVwm4DnueEB/GgDi7rVtYG1DdiDeGRbW/
         +PnXI1mGj8XZA1CaIePB7HqiscoSoMNEwPqKy4g8FMykUyA9pqug3GLITzU+Uu2KmguS
         t6Uoxl0PKJ2CRY4KU3cqnH8ep1RkJV2kPpK2LENEtd+sAGZqSssn2NFHG9WH7lpejI5g
         i7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119419; x=1796724219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J1CO9J15wDxPB1svVngJBPRX96acNtE5RWskusSmX0I=;
        b=D1VaEGuLKI67uF1avlqW2w1+yiGMBFqXveV+bFCQdn17ik/zhOo243Jw2qC3W/t63J
         RlMTUO5tSl+25l3fcd+eLzMWP1KHhSHDM2kdOoM7flfOGEl8W6tovgelRCv7V5aBfwI7
         CUgHIcbZqyUtcJk+cTXeGg9ANHFUJvuUbriqHFMgQqC+rBU7td6hnwV/cCvO26wpYvZE
         RZO41/Xr1uI8GnvUl92HIp06OsTiRMd9LEBwf1utjea9HCiUcPn38O4eKEj5ZoEMowUR
         FcAwDY2D7jjS56iPI/lmSbEUoELhKDHvq+tvqW1kNybwaoDgPDcr2XR61YEczhyheX7T
         BPGQ==
X-Forwarded-Encrypted: i=1; AL+hErFKujq85kYpywr4N9oUx2O4YtHebflW3Iobn2VGvLXiJuRCTyyg5GfhIyM3EGE3pe9NPNaaEBPUsg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8rHA+IVJCxuqT+3M7aRaPD42dtu9PClQN9jsYBZlXR80Nf+SZp
	5CFL2hPCFqEIcJJtOd19+QTXFenBRlvau4ZWU8iUGT2Nhipm7gSQJh1W7RgTBAe7fpQIFMWydT5
	Vn1t52uvt10pFpQgmbgL6zlrPuv7ocm9S/BNWL4NqAasJ4KrduWiPdaZ2gxd3N8xonMuwUz0xiV
	i2LhceqJgIOQbCmGXObCHQNEKbHDiSaue9FODA
X-Gm-Gg: AZFdTZcPR028iPOWdNOOSPAws0Njinqi2Ao9lj0raLw2nKpnCSMYb+JV/fMQb0ocnVv
	q4yRLcYmDhV9Vy2Vp8bs9nhLV/TXKsWoff64qMjl6H06EtzIlNoqLVXERFAjdtOrJEsv1DAnhZf
	1lizYrhrGT3X94MdlWOoYuWFetM3xNXzc+9O8Ixs9EXFO0fxw8PDu8IGLBLQ==
X-Received: by 2002:a05:6a00:124f:b0:8a6:8f27:d4d0 with SMTP id d2e1a72fcca58-8c8792b667dmr27545618b3a.3.1796119418826;
        Tue, 01 Dec 2026 02:03:38 -0800 (PST)
X-Received: by 2002:a05:6a00:124f:b0:8a6:8f27:d4d0 with SMTP id
 d2e1a72fcca58-8c8792b667dmr27545600b3a.3.1796119418279; Tue, 01 Dec 2026
 02:03:38 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127181958.113639-1-patrick.delaunay@foss.st.com> <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
In-Reply-To: <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:03:27 +0100
X-Gm-Features: Aa3M54qZHFwVAe8Vzh2jpQRJ1ntXmAvjeftblj02Efk53ohqvLs4wixDj2mqhSA
Message-ID: <CAPx+jO-Dqw94c5xbT3f10bcwS5pzzsNcsT7RU43KCmp=STpDhQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/7] pmdomain: st: add STM32MP power domain
To: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Rt4l1VLLh1Grgk5DeKKjWndhqD3rx6re
X-Proofpoint-GUID: Rt4l1VLLh1Grgk5DeKKjWndhqD3rx6re
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfXyqaKuZPTYgE/
 6XyffXfVUmt9/CPOwBvbgQ+lGixhZunjTnou8wcNwHxoYBUp1SCy8JzmdqSSrCvQO9arbE3qPle
 bzSZ2oYUTG9I03HHCffDuVSrQ7Yg90F4DuQfDdxrhxvwqJXgExnQ/eC2LMQv/JP9pC8guC/LxaR
 GPMjLM0eUWxWcFyRJYlHHrwG0XfRMtFvdTETKBZvLXyqhGrHZhzEtGZoDGJ6XgA035MOkDxg/04
 rtCOM0mACDqc5+hAkUs5A2XP+/C5f84TEcc5edCX2vPmdq3gjlXvFDUyES5oSwQ53R99zpHSPHH
 XPtqSQXYrS5i2MD2ieStp88HoE/+iuZc1b0Yo3jB+Xaxj/WSH3OZhIFE82xuJfuGm3FJMaTMXSR
 qKH2NxLUhyoWwR26jyvEaAnpvcTY+MblrnvGBICPRHFSR4QrDwM3rRCdR6+nxOW8c3Y9iPBTiKn
 5v5mQdgMGO+k1gK1hEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX2gdPL1qMv047
 X1dUF65BxwJl7krjAozPoiuhpSsv9+rtYdXF6qfWOlHIY779EWSm+pPLMLBNpMJv3uhtp3rpYT8
 qwPUMIePiPFXVx6KCmVEcpsaNyygylk=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e9b7c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=8b9GpE9nAAAA:8 a=SRIYwMtUNH451uaLisIA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039

On Fri, Nov 27, 2026 at 7:20=E2=80=AFPM Patrick Delaunay
<patrick.delaunay@foss.st.com> wrote:
>
> Register the STM32MP D1 functional-dependency domain as a generic
> power domain below the PSCI cluster domain.
>
> Devices attached to D1 require the cluster to remain active while they
> need their RCC clocks. D1 has no hardware power-switch operations and
> does not propagate active-wakeup constraints; wakeup routing is handled
> separately by EXTI1 and the retention domain.
>
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> ---
>
> Changes in v2:
> - update commit message
>
>  drivers/pmdomain/st/Kconfig             |  14 +++
>  drivers/pmdomain/st/Makefile            |   1 +
>  drivers/pmdomain/st/stm32mp-pm-domain.c | 128 ++++++++++++++++++++++++
>  3 files changed, 143 insertions(+)
>  create mode 100644 drivers/pmdomain/st/stm32mp-pm-domain.c
>
> diff --git a/drivers/pmdomain/st/Kconfig b/drivers/pmdomain/st/Kconfig
> index a77a70211f61..da8a54d44158 100644
> --- a/drivers/pmdomain/st/Kconfig
> +++ b/drivers/pmdomain/st/Kconfig
> @@ -1,4 +1,18 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> +
> +config STM32MP_PM_DOMAIN
> +       tristate "STM32MP PM domain"
> +       depends on ARCH_STM32 || COMPILE_TEST
> +       select PM_GENERIC_DOMAINS
> +       default y
> +       help
> +         Enable support for the STM32MP Power Management (PM) domain dri=
ver.
> +         This driver implements a generic PM domain for STM32MP SoCs, al=
lowing
> +         the kernel to manage power domains for various hardware blocks =
using
> +         the generic power management framework. It is typically used to
> +         control the power state of devices and peripherals on STM32MP
> +         platforms. If unsure, say Y.
> +
>  config UX500_PM_DOMAIN
>         bool "ST-Ericsson ux500 Power Domain"
>         depends on ARCH_U8500 || COMPILE_TEST
> diff --git a/drivers/pmdomain/st/Makefile b/drivers/pmdomain/st/Makefile
> index 6d8b617eb834..0e8131b7fe9d 100644
> --- a/drivers/pmdomain/st/Makefile
> +++ b/drivers/pmdomain/st/Makefile
> @@ -1,2 +1,3 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> +obj-$(CONFIG_STM32MP_PM_DOMAIN)                +=3D stm32mp-pm-domain.o
>  obj-$(CONFIG_UX500_PM_DOMAIN)          +=3D ste-ux500-pm-domain.o
> diff --git a/drivers/pmdomain/st/stm32mp-pm-domain.c b/drivers/pmdomain/s=
t/stm32mp-pm-domain.c
> new file mode 100644
> index 000000000000..1a6393840f56
> --- /dev/null
> +++ b/drivers/pmdomain/st/stm32mp-pm-domain.c
> @@ -0,0 +1,128 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Implements PM domain using the generic PM domain for STM32MP SoC.
> + *
> + * Copyright (C) STMicroelectronics 2026
> + * Author(s): Patrick Delaunay <patrick.delaunay@foss.st.com>
> + */
> +
> +#include <linux/device.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_domain.h>
> +#include <linux/pm_runtime.h>
> +
> +struct stm32mp_pm_subdomain_link {
> +       struct generic_pm_domain *domain;
> +       struct generic_pm_domain *subdomain;
> +};
> +
> +static void stm32mp_pm_domain_genpd_remove(void *data)
> +{
> +       struct generic_pm_domain *genpd =3D data;
> +
> +       pm_genpd_remove(genpd);
> +}
> +
> +static void stm32mp_pm_domain_release_subdomain(void *data)
> +{
> +       struct stm32mp_pm_subdomain_link *link =3D data;
> +
> +       pm_genpd_remove_subdomain(link->domain, link->subdomain);
> +}
> +
> +static void stm32mp_pm_domain_release_genpd_provider(void *data)
> +{
> +       struct device_node *np =3D data;
> +
> +       of_genpd_del_provider(np);
> +}
> +
> +static int stm32mp_pm_domain_probe(struct platform_device *pdev)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       struct device_node *np =3D dev->of_node;
> +       struct generic_pm_domain *pd;
> +       struct stm32mp_pm_subdomain_link *link;
> +       int ret;
> +
> +       if (!np)
> +               return -ENODEV;
> +
> +       /* The OF node must specify us as a power-domain provider. */
> +       if (!of_property_present(np, "#power-domain-cells")) {
> +               dev_warn(dev, "%pOF lacks #power-domain-cells\n", np);
> +               return 0;
> +       }
> +
> +       pd =3D devm_kzalloc(dev, sizeof(*pd), GFP_KERNEL);
> +       if (!pd)
> +               return -ENOMEM;
> +
> +       pd->name =3D dev_name(dev);
> +
> +       /*
> +        * Domain based only on PM clk framework, no GENPD_FLAG_ACTIVE_WA=
KEUP
> +        * support, the wake-up path is handled by interrupt driver with =
its
> +        * power domain. GENPD_FLAG_NO_STAY_ON as domain no required sync=
 state,
> +        * domain allow low power modes even if devices are not probed
> +        */
> +       pd->flags =3D GENPD_FLAG_PM_CLK | GENPD_FLAG_IRQ_SAFE | GENPD_FLA=
G_NO_STAY_ON;

Do we really need to use all these flags? I can see that the
GENPD_FLAG_NO_STAY_ON makes sense, but can you elaborate on why the
rest are needed here?

> +
> +       ret =3D pm_genpd_init(pd, NULL, false);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to init power doma=
in\n");
> +
> +       ret =3D devm_add_action_or_reset(dev, stm32mp_pm_domain_genpd_rem=
ove, pd);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add action\n");
> +
> +       link =3D devm_kzalloc(dev, sizeof(*link), GFP_KERNEL);
> +       if (!link)
> +               return -ENOMEM;
> +       link->domain =3D pd_to_genpd(dev->pm_domain);
> +       link->subdomain =3D pd;
> +
> +       ret =3D pm_genpd_add_subdomain(link->domain, link->subdomain);

Rather than using pm_genpd_add_subdomain(), I prefer if we could use
of_genpd_add_subdomain() for cases like this.

> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add subdomain\n=
");
> +
> +       ret =3D devm_add_action_or_reset(dev, stm32mp_pm_domain_release_s=
ubdomain, link);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add action\n");
> +
> +       ret =3D of_genpd_add_provider_simple(np, pd);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add power domai=
n provider\n");
> +
> +       ret =3D devm_add_action_or_reset(dev, stm32mp_pm_domain_release_g=
enpd_provider, np);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to add action\n");
> +
> +       ret =3D devm_pm_runtime_enable(dev);

Instead of enabling runtime PM, I suggest we call
dev_pm_domain_detach() here instead.

> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to enable pm-runti=
me\n");
> +
> +       return 0;
> +}
> +
> +static const struct of_device_id stm32mp_pm_domain_matches[] =3D {
> +       { .compatible =3D "st,stm32mp-pm-domain", },
> +       { }
> +};
> +MODULE_DEVICE_TABLE(of, stm32mp_pm_domain_matches);
> +
> +static struct platform_driver stm32mp_pm_domain_driver =3D {
> +       .driver =3D {
> +               .name =3D "stm32mp_pm_domain",
> +               .of_match_table =3D stm32mp_pm_domain_matches,
> +       },
> +       .probe  =3D stm32mp_pm_domain_probe,
> +};
> +
> +module_platform_driver(stm32mp_pm_domain_driver);
> +
> +MODULE_AUTHOR("Patrick Delaunay <patrick.delaunay@foss.st.com>");
> +MODULE_DESCRIPTION("ST STM32MP power domain driver");
> +MODULE_LICENSE("GPL");
> --
> 2.43.0
>

Kind regards
Uffe
