Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853442;
	b=m3bPKfYidzgjxuu7jhOLn4d8xhV6ts+H4cd4SloDahn2FbAaCdDkheiNk/1jT9UNbLXu
	 8A6zT9nFpK2VAG1wWRPIjJLyBK/2ZJw1YGkssBAL+ba80Y8BvWe/1Po1Ti5vis7YAspgG
	 j5yemQNlS84pMVlz8End8Wc5RdXO6BWNOtFEcPvHMDqWgLKZ3KZKnldSHWAksah49Edn3
	 IEPVg/hWEqZPD5JnOEo9vIG9EnwyLOhh/DhnlWXbD9Ny/OnWW8h+BuTV/Syar+jIGgUUE
	 uBBhOBniBLquqSFbEiG9k2Cs3oWJG6cYV7UCZMAYawzeTL5pU54R1T9E9sXx+ffFHNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853442;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pApqkToyliA9QUm9hFzC0gPDxYUzlg7rxS/QQ1bhEPY=;
	b=mL+d7rMjMQ/l8gwt7ZTz0yGSWZpqsQIl259XFGbu7T1KzAciUX+E4RFgSnZnDEVO52BS
	 EHpdA6j0wmymrP6nfS3CiV3Zs2IVsZq8dUxOgzwpGB6ia1zyKBvyrCGteW56cDy6gRNg1
	 jPNy55DOBRNIRAx+ww11iBh1roUsj1t5/wwTDg71BU0OvonFxDv2ca/2/zJelk+F7/QCE
	 8EyxIAMYcISde0FSeaZOdz8EfBm5NSVIpdraokNTv75ADjodm85lTn7PEbSKMHBNnn4e0
	 AFcFtdYec1/Pqh3lXeRg7VjYXZO+nNa/Gs8G1asXD61xCXRoShJn810IZGZgjvvo+AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=JA2cD6hb;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A601606A31A;
	Mon, 21 Dec 2026 11:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A601606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=JA2cD6hb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797853438; x=1798112638;
	bh=pApqkToyliA9QUm9hFzC0gPDxYUzlg7rxS/QQ1bhEPY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JA2cD6hbaZEnn2b+JTqBDi1vBfjTrq/CdFtaf4kCb61S/Kua0A4LNcC7xXJr0lQTb
	 9mWiOO+h7SVseaJWcesJt3w6P6VMHRosGQlZAUcxPhr+cnxsItSO7L34h5M7x95RcG
	 8iApMvL5EbfxcIRiIhH66XkQrOLDzAHd7cjb4GWdomDZki13+e5D0UvueUhvA8iezz
	 iGnQfzfTXwZ+td5YbMPP1pgS/dvnHJznFIP1y5bKWGvZHzQQfqWyyieevWVBXIxdJJ
	 lXSN1+zNBy2qfHVZ1CSkB5wJNk9E5J5YqbJEqzoE62Dnd7HZp/v/1zllSB/GcLiDWJ
	 1WEDPMJTWTn6A==
Date: Mon, 21 Dec 2026 11:43:51 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Ulf Hansson <ulfh@kernel.org>, mfd@lists.linux.dev, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>, linux-pm@vger.kernel.org
Subject: Re: [PATCH 3/3] pmdomain: mediatek: add mt6768 support
Message-ID: <CvvknyWU_lOe-UtlWPCs0RZiREBpCTSZ7pcuEDWfwe5Md4SVOLSPkji8ma8MSLIdtPvBZKysAMiz0CCaXIhb89ZqBd511qJxBvEkIKmd5sQ=@protonmail.com>
In-Reply-To: <9b703128-d239-40dc-89c8-6b979660106b@collabora.com>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com> <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com> <9b703128-d239-40dc-89c8-6b979660106b@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 12a1a246ef48df1bb8619c155b1176bd21f47dc7
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Angelo,

On Monday, December 21st, 2026 at 1:36 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 12/16/26 21:31, Roman Vivchar via B4 Relay wrote:
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > Add support for mt6768 SoC power domains. IFR (INFRA) and DPY (DDRPHY)
> > domains are not included since Linux must never touch them.
> >
>=20
> Is INFRA just a power domain with MTK_SCPD_ALWAYS_ON cap?

No, as far as I remember, even adding this power domain with this flag
or pd_ignore_unused would make the device hang. I think it's controlled
by SPM anyway, so linux shouldn't know about it.

>=20
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> > ---
> >   drivers/pmdomain/mediatek/mt6768-pm-domains.h | 265 +++++++++++++++++=
+++++++++
> >   drivers/pmdomain/mediatek/mtk-pm-domains.c    |   5 +
> >   2 files changed, 270 insertions(+)
> >
> > diff --git a/drivers/pmdomain/mediatek/mt6768-pm-domains.h b/drivers/pm=
domain/mediatek/mt6768-pm-domains.h
> > new file mode 100644
> > index 000000000000..f147fc33d418
> > --- /dev/null
> > +++ b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
> > @@ -0,0 +1,265 @@
> > +/* SPDX-License-Identifier: GPL-2.0-only */
> > +
> > +#ifndef __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
> > +#define __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
> > +
> > +#include <dt-bindings/power/mediatek,mt6768-power-controller.h>
> > +#include <linux/soc/mediatek/infracfg.h>
> > +#include "mtk-pm-domains.h"
> > +
> > +/* Bus protection masks */
> > +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP1=09BIT(7)
> > +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP2=09(BIT(3) | BIT(4))
> > +#define MT6768_TOP_AXI_PROT_EN_1_MD1_STEP2=09BIT(6)
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP1=09BIT(13)
> > +#define MT6768_TOP_AXI_PROT_EN_1_CONN_STEP1=09BIT(18)
> > +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP2=09(BIT(14) | BIT(16))
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP1=09(BIT(19) | BIT(20) | BIT(3=
0) | BIT(31))
> > +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP2=09(BIT(16) | BIT(17))
> > +#define MT6768_TOP_AXI_PROT_EN_MM_STEP3=09=09(BIT(10) | BIT(11))
> > +#define MT6768_TOP_AXI_PROT_EN_MM_STEP4=09=09(BIT(1) | BIT(2))
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP1=09BIT(25)
> > +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP2=09(BIT(21) | BIT(22))
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_1_ISP_STEP1=09BIT(20)
> > +#define MT6768_SMI_COMMON_CLAMP_ISP=09=09BIT(2)
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_1_CAM_STEP1=09(BIT(19) | BIT(21))
> > +#define MT6768_TOP_AXI_PROT_EN_CAM_STEP2=09BIT(20)
> > +#define MT6768_SMI_COMMON_CLAMP_CAM=09=09BIT(3)
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_1_VENC_STEP1=09BIT(31)
> > +#define MT6768_SMI_COMMON_CLAMP_VENC=09=09BIT(4)
> > +
> > +#define MT6768_TOP_AXI_PROT_EN_1_VDEC_STEP1=09BIT(30)
> > +#define MT6768_SMI_COMMON_CLAMP_VDEC=09=09BIT(1)
> > +
> > +static enum scpsys_bus_prot_block scpsys_bus_prot_blocks_mt6768[] =3D =
{
> > +=09BUS_PROT_BLOCK_INFRA, BUS_PROT_BLOCK_SMI
> > +};
> > +
> > +static const struct scpsys_domain_data scpsys_domain_data_mt6768[] =3D=
 {
> > +=09[MT6768_POWER_DOMAIN_MD1] =3D {
> > +=09=09.name =3D "md1",
> > +=09=09.sta_mask =3D PWR_STATUS_MD1,
> > +=09=09.ctl_offs =3D 0x320,
> > +=09=09.ext_buck_iso_offs =3D 0x398,
> > +=09=09.ext_buck_iso_mask =3D BIT(0),
> > +=09=09.pwr_sta_offs =3D 0x180,
> > +=09=09.pwr_sta2nd_offs =3D 0x184,
> > +=09=09.sram_pdn_bits =3D 0,
> > +=09=09.sram_pdn_ack_bits =3D 0,
>=20
> Those zero values can be simply omitted (so just remove both sram_pdn_bit=
s,
> sram_pdn_ack_bits).
>=20
> Now, if there is no SRAM power setting, are you sure that the MD1 and CON=
N domains
> should really use the generic power sequence?

Conn.. I think so. It works fine here. Modem was correctly flagged by
sashiko. I will fix it in v2.

> That's a bit strange... and also, this SoC is modern enough that *may* ac=
tually
> enable the modem power domain through a secure call - are you sure that t=
here's
> no SMC for that?

mt6768 is kind of weird, it's not really modern, but they just keep
recycling it. Please take a look at DT series [1], which says that all
users must install custom TF-A (which has relaxed devapc) and U-Boot.
This is the best approach to avoid in-kernel hacks with 4.14-era TF-A
on these devices.

[1] https://lore.kernel.org/linux-mediatek/20261126-6768-init-v1-0-abc364a2=
447e@protonmail.com/=20

Best regards,
Roman
