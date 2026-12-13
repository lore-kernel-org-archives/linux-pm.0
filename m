Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175587;
	b=Z+auMcE8ZSc3kFM0g4ilBqaMklXk4YaeGEfnq6BoF0PIzAYFc88Jr5aWRx39bfiqgYPd
	 yr7k1qAWJztrInGVT0u57Oy2ekSdx/3Y/WWQ0iVjRE30jqpfMIvi6p4EgJgMbvdjL/fwv
	 JpEp1zcQaVE6IRuBj7xyvfaPGkLswz7mwpXKSqJufkTsftd/fTGVoYkoqieV6FBPyEElC
	 wCSEvF6ihJBQMlltUe0mN8isn9QLEpBiCGIt9bHugzfgbpEgeGGqhK8uHUYDcmxb813Wk
	 ZHBit+NVQcdJ8UfbIjGusxhU0udOT2duvzSxmiNWnvVft262WQljvEDBxLpLP5b0n3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175587;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YjFa1nm5UdVaB1mpks+SCudYw/9qyrWcfTYMtuCHZy8=;
	b=Mqt8S0WtBqpQCSM0Iwf0c6ZrXIecd7v+VheuVqljrvnGdmM8pnY8racpDCEBKbuvaxA6
	 4X99xkEJ5IfLVsfut5d8MnttR9lGyJ+3zFRkBbTffBbEGICAIwybIY62XRVafgGKOwT4p
	 EKYByaNuO4v/vE81pUySpAlTZWYaWLcLIszis8AdnoNqMLsL6wImcp0RNhHaq+mUHaKuK
	 IKuTO/lK5xKewYjq/NSK63v1mjL3Jmjrrwd8LAYVt2VYZdNAypKYLvHhShpvnXlgw+YyQ
	 4NhhbKR+Ez3eZPYq1HVxuob6bCa5o8tBXsJR/pyXshWQsVWTB5ahhB0PPS1a+I4A/MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5vIlY0S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC84606A69C;
	Sun, 13 Dec 2026 15:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5vIlY0S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797175587;
	b=p4+A0HxDV2Jc6JtZOQKgV1/CtiZJXq27OsrPgjvBHuWVL5SBtAnvckbztYC3COeRTALu
	 JSKbJqWnIAl6SOw9vmZ5plqYzzfftHvgdQUoCWGlNbU9qzPEAWC9NmVT5BDkHGRz+FJCF
	 uB5pIss+FTCVmAqMgn+M5YXXQ37AsZYJ22gTZfK21bGA6UIzjrGlVb/hgaxOVviKGnwVB
	 NBTvhFC35Wt1tOGgZSMYozG7//YGlLC4MUHbyXzBZO38IKEMNmHN99jjKf5Bg3Ay6Pwu6
	 +cwMdnQs+w/efgkF2HyKD4Jxe1HvTo7z+TZjFmg5ilm5PFSVht7wOgD+Nfjypi9Qcvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175587;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YjFa1nm5UdVaB1mpks+SCudYw/9qyrWcfTYMtuCHZy8=;
	b=yyTLnr5r0C/Wt3MzGY9xxhK2IZiivIktXVmhfhjuMfjRoDAbc3ELcb1AQAKpjUJ7ahuH
	 +GhvqPm0IC2gigiD8RjaRbs0GQWPpavGNqCMkfklWrma03OsetZQYIT/qNDnBx/yScSND
	 tYusEoIddpcTTKUhEoREwSX106jSEv7gw8KfPeJ0yPV1NBqurSDEJgT5n/81ZmH4Whd0F
	 uRmYxqzPY32TzdPUL18A+JYP73dQ/zvLWqc+0loY4x8NoLVRYXS2DO3nCkoKxOqZXEQkB
	 dBL5rS8smwiCeu8QEVJs5/JeX4xu39Jjm6TLdAKv8rnsvA4G0PTjDlRYx9mbJrTkInQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B44C91F01568;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175587;
	bh=YjFa1nm5UdVaB1mpks+SCudYw/9qyrWcfTYMtuCHZy8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G5vIlY0SKJkh8nhRbe+y0p5lzMjfNYbPS7SNa13C1wjYJWHIA6aA/7gdQ3DRGmPOm
	 cbbBXjBG75UAj1+MWrGtmFYBtPmdzPgx9SbqfVtNL/ctcb2b5eCRWZ5/OfAqMZCNlR
	 bzTxngEwEQ9QHeUbVDTcJWdzjACNAtkpVzucCGuruMbBppN27nfEBWwseuDH5zZ7ur
	 u90zvNl2QEmIfNUnbt35PqIdhpIwrjTv7+cwsKPU4Ho70jRqLFA+dC0GVBQovY60Cr
	 G41Bu6fPx+jPm1joWisjFO7XsEPTLmAPWRqi3mNT65jRopFoLSmLofu63QGib1h+FX
	 +Jgy4O9fvlyNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 43FAE5354B;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Sun, 13 Dec 2026 15:26:12 +0000
Subject: [PATCH 4/5] pmdomain: mediatek: Add support for MT6797
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-mt6797-power-domains-v1-4-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
In-Reply-To: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 linux-pm@vger.kernel.org, Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797175583; l=7824;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=huKEWqPSANBGTPsi6Q2AbcFqZ+fgmzpo9TDqsj76S0A=;
 b=5jit8VXCLkrXS0fBr5Z57kt+8q1mI8UFpVWdhM9vlay8/L23xr9rNcqtV9KCjgtAj1eE5/oDB
 h9b8rQkS9n9AlPyL864b3QpzAhzIqWSEmwV7tNLIPeJ/gpEPwfj8KOv
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Ben Grisdale <bengris32@protonmail.ch>

Define the MT6797 power domains for the mtk-pm-domains driver.

Compared to the legacy mtk-scpsys driver, this also adds the MFG and
MFG_COREx domains. The MFG_COREx domains have their SRAM power-down
bits in their own control registers, while their ACK bits, along with
the SRAM power-down and ACK bits for the main MFG domain, reside in a
shared MFG_SRAM_CON register.

The MFG domains are kept off by default because MFG and MFG_ASYNC
require the VGPU and GPU SRAM supplies, which are not yet supported
in the tree. Later patches will add MTK_SCPD_DOMAIN_SUPPLY to these
domains together with their regulators, but for now they are left
without it so that the driver can still probe on existing boards.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/pmdomain/mediatek/mt6797-pm-domains.h | 170 ++++++++++++++++++++++++++
 drivers/pmdomain/mediatek/mtk-pm-domains.c    |   5 +
 2 files changed, 175 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mt6797-pm-domains.h b/drivers/pmdomain/mediatek/mt6797-pm-domains.h
new file mode 100644
index 000000000000..8062a444d77a
--- /dev/null
+++ b/drivers/pmdomain/mediatek/mt6797-pm-domains.h
@@ -0,0 +1,170 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2026 Ben Grisdale <bengris32@protonmail.ch>
+ */
+
+#ifndef __SOC_MEDIATEK_MT6797_PM_DOMAINS_H
+#define __SOC_MEDIATEK_MT6797_PM_DOMAINS_H
+
+#include "mtk-pm-domains.h"
+#include <dt-bindings/power/mt6797-power.h>
+
+#define MT6797_SPM_PWR_STATUS		0x0180
+#define MT6797_SPM_PWR_STATUS_2ND	0x0184
+
+#define MT6797_SPM_VDE_PWR_CON		0x0300
+#define MT6797_SPM_VEN_PWR_CON		0x0304
+#define MT6797_SPM_ISP_PWR_CON		0x0308
+#define MT6797_SPM_DIS_PWR_CON		0x030c
+#define MT6797_SPM_MJC_PWR_CON		0x0310
+#define MT6797_SPM_AUDIO_PWR_CON	0x0314
+#define MT6797_SPM_MFG_ASYNC_PWR_CON	0x0334
+#define MT6797_SPM_MFG_PWR_CON		0x0338
+#define MT6797_SPM_MFG_SRAM_CON		0x033c
+#define MT6797_SPM_MFG_CORE0_PWR_CON	0x0340
+#define MT6797_SPM_MFG_CORE1_PWR_CON	0x0344
+#define MT6797_SPM_MFG_CORE2_PWR_CON	0x0348
+#define MT6797_SPM_MFG_CORE3_PWR_CON	0x034c
+
+/*
+ * MT6797 power domain support
+ */
+static enum scpsys_bus_prot_block scpsys_bus_prot_blocks_mt6797[] = {
+	BUS_PROT_BLOCK_INFRA
+};
+
+static const struct scpsys_domain_data scpsys_domain_data_mt6797[] = {
+	[MT6797_POWER_DOMAIN_VDEC] = {
+		.name = "vdec",
+		.sta_mask = BIT(7),
+		.ctl_offs = MT6797_SPM_VDE_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(8, 8),
+		.sram_pdn_ack_bits = GENMASK(12, 12),
+	},
+	[MT6797_POWER_DOMAIN_VENC] = {
+		.name = "venc",
+		.sta_mask = BIT(21),
+		.ctl_offs = MT6797_SPM_VEN_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(11, 8),
+		.sram_pdn_ack_bits = GENMASK(15, 12),
+	},
+	[MT6797_POWER_DOMAIN_ISP] = {
+		.name = "isp",
+		.sta_mask = BIT(5),
+		.ctl_offs = MT6797_SPM_ISP_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(9, 8),
+		.sram_pdn_ack_bits = GENMASK(13, 12),
+	},
+	[MT6797_POWER_DOMAIN_MM] = {
+		.name = "mm",
+		.sta_mask = BIT(3),
+		.ctl_offs = MT6797_SPM_DIS_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(8, 8),
+		.sram_pdn_ack_bits = GENMASK(12, 12),
+		.bp_cfg = {
+			BUS_PROT_INFRA_UPDATE_TOPAXI(MT8173_TOP_AXI_PROT_EN_MM_M0 |
+						     MT8173_TOP_AXI_PROT_EN_MM_M1),
+		},
+	},
+	[MT6797_POWER_DOMAIN_AUDIO] = {
+		.name = "audio",
+		.sta_mask = BIT(24),
+		.ctl_offs = MT6797_SPM_AUDIO_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(11, 8),
+		.sram_pdn_ack_bits = GENMASK(15, 12),
+	},
+	[MT6797_POWER_DOMAIN_MFG_ASYNC] = {
+		.name = "mfg_async",
+		.sta_mask = BIT(13),
+		.ctl_offs = MT6797_SPM_MFG_ASYNC_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = 0,
+		.sram_pdn_ack_bits = 0,
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6797_POWER_DOMAIN_MFG] = {
+		.name = "mfg",
+		.sta_mask = BIT(12),
+		.ctl_offs = MT6797_SPM_MFG_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(1, 0),
+		.sram_pdn_ack_bits = GENMASK(17, 16),
+		.sram_pdn_offs = MT6797_SPM_MFG_SRAM_CON,
+		.sram_pdn_ack_offs = MT6797_SPM_MFG_SRAM_CON,
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6797_POWER_DOMAIN_MFG_CORE0] = {
+		.name = "mfg_core0",
+		.sta_mask = BIT(11),
+		.ctl_offs = MT6797_SPM_MFG_CORE0_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(8, 8),
+		.sram_pdn_ack_bits = GENMASK(20, 20),
+		.sram_pdn_ack_offs = MT6797_SPM_MFG_SRAM_CON,
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6797_POWER_DOMAIN_MFG_CORE1] = {
+		.name = "mfg_core1",
+		.sta_mask = BIT(10),
+		.ctl_offs = MT6797_SPM_MFG_CORE1_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(8, 8),
+		.sram_pdn_ack_bits = GENMASK(21, 21),
+		.sram_pdn_ack_offs = MT6797_SPM_MFG_SRAM_CON,
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6797_POWER_DOMAIN_MFG_CORE2] = {
+		.name = "mfg_core2",
+		.sta_mask = BIT(9),
+		.ctl_offs = MT6797_SPM_MFG_CORE2_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(8, 8),
+		.sram_pdn_ack_bits = GENMASK(22, 22),
+		.sram_pdn_ack_offs = MT6797_SPM_MFG_SRAM_CON,
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6797_POWER_DOMAIN_MFG_CORE3] = {
+		.name = "mfg_core3",
+		.sta_mask = BIT(8),
+		.ctl_offs = MT6797_SPM_MFG_CORE3_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(8, 8),
+		.sram_pdn_ack_bits = GENMASK(23, 23),
+		.sram_pdn_ack_offs = MT6797_SPM_MFG_SRAM_CON,
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6797_POWER_DOMAIN_MJC] = {
+		.name = "mjc",
+		.sta_mask = BIT(20),
+		.ctl_offs = MT6797_SPM_MJC_PWR_CON,
+		.pwr_sta_offs = MT6797_SPM_PWR_STATUS,
+		.pwr_sta2nd_offs = MT6797_SPM_PWR_STATUS_2ND,
+		.sram_pdn_bits = GENMASK(8, 8),
+		.sram_pdn_ack_bits = GENMASK(12, 12),
+	},
+};
+
+static const struct scpsys_soc_data mt6797_scpsys_data = {
+	.domains_data = scpsys_domain_data_mt6797,
+	.num_domains = ARRAY_SIZE(scpsys_domain_data_mt6797),
+	.bus_prot_blocks = scpsys_bus_prot_blocks_mt6797,
+	.num_bus_prot_blocks = ARRAY_SIZE(scpsys_bus_prot_blocks_mt6797),
+};
+
+#endif /* __SOC_MEDIATEK_MT6797_PM_DOMAINS_H */
diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index 034c9c2e99c9..11c858167b91 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -20,6 +20,7 @@
 
 #include "mt6735-pm-domains.h"
 #include "mt6795-pm-domains.h"
+#include "mt6797-pm-domains.h"
 #include "mt6858-pm-domains.h"
 #include "mt6893-pm-domains.h"
 #include "mt8167-pm-domains.h"
@@ -1293,6 +1294,10 @@ static const struct of_device_id scpsys_of_match[] = {
 		.compatible = "mediatek,mt6795-power-controller",
 		.data = &mt6795_scpsys_data,
 	},
+	{
+		.compatible = "mediatek,mt6797-power-controller",
+		.data = &mt6797_scpsys_data,
+	},
 	{
 		.compatible = "mediatek,mt6858-power-controller",
 		.data = &mt6858_scpsys_data,

-- 
2.56.0


