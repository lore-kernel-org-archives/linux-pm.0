Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453093;
	b=YR/6MJeAbhtkGCMkaHZEVu+W5FIeJAZBgysL60cZAriQg+/r3ovrqMA1SGHYLkVjcVxa
	 grlh7xnWjiA6b9sEpX0zGVotn3oQEumD1iMUlmG+CNDzNFkRVww0CRbDEwScDNhj0I/ky
	 AJXUFPXRWSYRRMGRq8bjAz2D5WVxUy02oFD26dAOvR5PYfRv/aoK4SbwwIFI4u5lTsNkf
	 +wRzyNe0X/trluzaLDKTyKHJsvK939CA0wg6ZEvfyxUZcldZSQcunTkYLKcpTCqrNfY8e
	 kCCM4Ldna6VUcfg5qgS86Ef/tVa05pm0rLdvNAJ6uj+yaANUrtTwAL3OoUhdPMhIm/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453093;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QcvRBQLRbGwHT79IQDruAfx1yaxI+MNX+bzLbHFEuk8=;
	b=ceolmG2dHq08VSrY+oY3kTQVh/oTM5AzWH/VM7LAe3gCMQNeKK47u9PbME8kPJCqCtO4
	 JMi1Ve8u7yEPZUdp4zNC4GrAcoMhfmSeGCgUeeweQCVDf3XkGVI593SE/jrZHDPPSumsu
	 ESwtXC6fWI+2hKCiWDJ7WQV+GZ68qQKLOGEicb1GLMlbX9WdKU0SDXoQ88bsGMWijrMuc
	 j0imV+VRhNX7JVbh+gV9MTco8g+YQMsA6fo3+/uLtJ1r0QNVFBEfwHku9vXC4eD41SGix
	 T5ocRZVYyIwTRM/qeDSDBYy9xO+cfaAZhN1cPXUxhiTEtdO5PwjYuC+jebrYKS5kSxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eG7VB3MK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E62606A6BA;
	Wed, 16 Dec 2026 20:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eG7VB3MK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797453093;
	b=GWVbqyR5SvBo8Dxts+Ya8mIemKbEwOz1WRKn45FgOnb11h7xR/ik2Xuq02QbfwjThQso
	 H3O9QgIO6b8qtgV3eXhkJgK6VoilDbmVlsrtJ/PUAFwY0bq1agyJGBGtSlkznnr/5Bl2l
	 CWTNFqkuk34xRMKaVsdBpb34LyYo671fISz7BgFUU6LfeJ9cSfLS2KfGR4FWn3BAcBJ6W
	 2G1Ij0vb33gIL0LH1SRZbyVa3A+PcXyja/TscRAjEjUWra+9Rf3HflGnL568XHYM9OeHi
	 7ScQxp7kTN5YKNO5zqok+aFEuJp+ZuFoIH82DQmXO+OKO576pkJv9KsvMjaWBi4/62g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797453093;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QcvRBQLRbGwHT79IQDruAfx1yaxI+MNX+bzLbHFEuk8=;
	b=YsbHYPsODPAr8rPASYfenbelbacO/CVlF4Y8pr4uU6xQveK2tRItSi3xFfJ88GTKo8JX
	 2SY66JTyPsqFahuZcBFiVS95S64SWpWSElDqWZonjJj9ZoiEJGOadPfejmPNjkqvxgd5T
	 yj0dSb5R/+RVEcINt2oOPOlnQfuf51iIGYAyWxlTXegT4pOylHeV5mCL4fPeQN4k0uvLK
	 btExTvfWHEPH2TG4s08fgO/X6l6xV9JqndnPdonJzaUbKCBfWWfOwsa4y3CHE2f5kC6XL
	 CJhC0N05JRcPPW3nZdtHCHerb/oLeKEGnyE6Rl+aheEU4JZaLLNGO+J/uURJaQoiP1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97ABD1F01569;
	Wed, 16 Dec 2026 20:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453093;
	bh=QcvRBQLRbGwHT79IQDruAfx1yaxI+MNX+bzLbHFEuk8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eG7VB3MKla108lkHMuprXkhxS6LxaHgxvx3u+Qp16XymzIS3vMVicRloxniRNo5C7
	 yHjaavrZZSSys/X4rX88nSbzdXhJdBYrbRes+3Th0vzaG2t7Knp2DXVKLEEg9v7X0r
	 1if2p5QknsKE148n9Y3/wlvSkkm8odP6kP8oAJjC1X4IBeduXWYujBswH6VuiA23xh
	 qHsc9TtA2uFRSeu9uaMwEYdIV3IL7LP/TjOOIjoY5KL7zOe49ecgKLDfjH0PeJPMA4
	 B/KyCUYY3muiie5UuULJ4B/XXhA0kBpT9Fu30WT01d40YymbNs28I2wzURiTf/ZxqG
	 vaYEdUSHhWybw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22679548E5;
	Wed, 16 Dec 2026 20:31:32 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Wed, 16 Dec 2026 22:31:14 +0200
Subject: [PATCH 3/3] pmdomain: mediatek: add mt6768 support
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
Message-Id: <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
In-Reply-To: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>, 
 linux-pm@vger.kernel.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797453089; l=10409;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=Qrnb4BQ27gZWk7x4uq1h25oHEaM/QuNl904VKkztyGA=;
 b=jk1CpPcdMOl5c5aotTcwGbZErp+hC/YTTtCh0tzMBl7MSbV8Equ8JqSxKCB0hyB1QmnTlE0kE
 vAR1S42fNpmCmYMP5lPpJlBsIu33doOSAYzAf+RTqy7+rhrsRmTvP6u
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

Add support for mt6768 SoC power domains. IFR (INFRA) and DPY (DDRPHY)
domains are not included since Linux must never touch them.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 drivers/pmdomain/mediatek/mt6768-pm-domains.h | 265 ++++++++++++++++++++++++++
 drivers/pmdomain/mediatek/mtk-pm-domains.c    |   5 +
 2 files changed, 270 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mt6768-pm-domains.h b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
new file mode 100644
index 000000000000..f147fc33d418
--- /dev/null
+++ b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
@@ -0,0 +1,265 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
+#define __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
+
+#include <dt-bindings/power/mediatek,mt6768-power-controller.h>
+#include <linux/soc/mediatek/infracfg.h>
+#include "mtk-pm-domains.h"
+
+/* Bus protection masks */
+#define MT6768_TOP_AXI_PROT_EN_MD1_STEP1	BIT(7)
+#define MT6768_TOP_AXI_PROT_EN_MD1_STEP2	(BIT(3) | BIT(4))
+#define MT6768_TOP_AXI_PROT_EN_1_MD1_STEP2	BIT(6)
+
+#define MT6768_TOP_AXI_PROT_EN_CONN_STEP1	BIT(13)
+#define MT6768_TOP_AXI_PROT_EN_1_CONN_STEP1	BIT(18)
+#define MT6768_TOP_AXI_PROT_EN_CONN_STEP2	(BIT(14) | BIT(16))
+
+#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP1	(BIT(19) | BIT(20) | BIT(30) | BIT(31))
+#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP2	(BIT(16) | BIT(17))
+#define MT6768_TOP_AXI_PROT_EN_MM_STEP3		(BIT(10) | BIT(11))
+#define MT6768_TOP_AXI_PROT_EN_MM_STEP4		(BIT(1) | BIT(2))
+
+#define MT6768_TOP_AXI_PROT_EN_MFG_STEP1	BIT(25)
+#define MT6768_TOP_AXI_PROT_EN_MFG_STEP2	(BIT(21) | BIT(22))
+
+#define MT6768_TOP_AXI_PROT_EN_1_ISP_STEP1	BIT(20)
+#define MT6768_SMI_COMMON_CLAMP_ISP		BIT(2)
+
+#define MT6768_TOP_AXI_PROT_EN_1_CAM_STEP1	(BIT(19) | BIT(21))
+#define MT6768_TOP_AXI_PROT_EN_CAM_STEP2	BIT(20)
+#define MT6768_SMI_COMMON_CLAMP_CAM		BIT(3)
+
+#define MT6768_TOP_AXI_PROT_EN_1_VENC_STEP1	BIT(31)
+#define MT6768_SMI_COMMON_CLAMP_VENC		BIT(4)
+
+#define MT6768_TOP_AXI_PROT_EN_1_VDEC_STEP1	BIT(30)
+#define MT6768_SMI_COMMON_CLAMP_VDEC		BIT(1)
+
+static enum scpsys_bus_prot_block scpsys_bus_prot_blocks_mt6768[] = {
+	BUS_PROT_BLOCK_INFRA, BUS_PROT_BLOCK_SMI
+};
+
+static const struct scpsys_domain_data scpsys_domain_data_mt6768[] = {
+	[MT6768_POWER_DOMAIN_MD1] = {
+		.name = "md1",
+		.sta_mask = PWR_STATUS_MD1,
+		.ctl_offs = 0x320,
+		.ext_buck_iso_offs = 0x398,
+		.ext_buck_iso_mask = BIT(0),
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = 0,
+		.sram_pdn_ack_bits = 0,
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MD1_STEP1,
+					MT8183_TOP_AXI_PROT_EN_SET,
+					MT8183_TOP_AXI_PROT_EN_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1),
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MD1_STEP2,
+					MT8183_TOP_AXI_PROT_EN_SET,
+					MT8183_TOP_AXI_PROT_EN_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1),
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_MD1_STEP2,
+					MT8183_TOP_AXI_PROT_EN_1_SET,
+					MT8183_TOP_AXI_PROT_EN_1_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1_1),
+		},
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF | MTK_SCPD_EXT_BUCK_ISO,
+	},
+	[MT6768_POWER_DOMAIN_CONN] = {
+		.name = "conn",
+		.sta_mask = PWR_STATUS_CONN,
+		.ctl_offs = 0x32c,
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = 0,
+		.sram_pdn_ack_bits = 0,
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_CONN_STEP1,
+					MT8183_TOP_AXI_PROT_EN_SET,
+					MT8183_TOP_AXI_PROT_EN_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1),
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_CONN_STEP1,
+					MT8183_TOP_AXI_PROT_EN_1_SET,
+					MT8183_TOP_AXI_PROT_EN_1_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1_1),
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_CONN_STEP2,
+					MT8183_TOP_AXI_PROT_EN_SET,
+					MT8183_TOP_AXI_PROT_EN_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1),
+		},
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6768_POWER_DOMAIN_MM] = {
+		.name = "mm",
+		.sta_mask = BIT(5),
+		.ctl_offs = 0x30c,
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = BIT(8),
+		.sram_pdn_ack_bits = BIT(12),
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_MM_STEP1,
+					MT8183_TOP_AXI_PROT_EN_1_SET,
+					MT8183_TOP_AXI_PROT_EN_1_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1_1),
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_MM_STEP2,
+					MT8183_TOP_AXI_PROT_EN_1_SET,
+					MT8183_TOP_AXI_PROT_EN_1_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1_1),
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MM_STEP3,
+					MT8183_TOP_AXI_PROT_EN_SET,
+					MT8183_TOP_AXI_PROT_EN_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1),
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MM_STEP4,
+					MT8183_TOP_AXI_PROT_EN_SET,
+					MT8183_TOP_AXI_PROT_EN_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1),
+		},
+	},
+	[MT6768_POWER_DOMAIN_ISP] = {
+		.name = "isp",
+		.sta_mask = BIT(6),
+		.ctl_offs = 0x308,
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = BIT(8),
+		.sram_pdn_ack_bits = BIT(12),
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_ISP_STEP1,
+					MT8183_TOP_AXI_PROT_EN_1_SET,
+					MT8183_TOP_AXI_PROT_EN_1_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1_1),
+			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_ISP,
+				    MT8183_SMI_COMMON_CLAMP_EN_SET,
+				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
+				    MT8183_SMI_COMMON_CLAMP_EN),
+		},
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6768_POWER_DOMAIN_CAM] = {
+		.name = "cam",
+		.sta_mask = BIT(7),
+		.ctl_offs = 0x344,
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = GENMASK(9, 8),
+		.sram_pdn_ack_bits = GENMASK(13, 12),
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_CAM_STEP1,
+					MT8183_TOP_AXI_PROT_EN_1_SET,
+					MT8183_TOP_AXI_PROT_EN_1_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1_1),
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_CAM_STEP2,
+					MT8183_TOP_AXI_PROT_EN_SET,
+					MT8183_TOP_AXI_PROT_EN_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1),
+			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_CAM,
+				    MT8183_SMI_COMMON_CLAMP_EN_SET,
+				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
+				    MT8183_SMI_COMMON_CLAMP_EN),
+		},
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6768_POWER_DOMAIN_VDEC] = {
+		.name = "vdec",
+		.sta_mask = BIT(8),
+		.ctl_offs = 0x370,
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = BIT(8),
+		.sram_pdn_ack_bits = BIT(12),
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_VDEC_STEP1,
+					MT8183_TOP_AXI_PROT_EN_1_SET,
+					MT8183_TOP_AXI_PROT_EN_1_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1_1),
+			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_VDEC,
+				    MT8183_SMI_COMMON_CLAMP_EN_SET,
+				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
+				    MT8183_SMI_COMMON_CLAMP_EN),
+		},
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6768_POWER_DOMAIN_VENC] = {
+		.name = "venc",
+		.sta_mask = BIT(9),
+		.ctl_offs = 0x304,
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = BIT(8),
+		.sram_pdn_ack_bits = BIT(12),
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_VENC_STEP1,
+					MT8183_TOP_AXI_PROT_EN_1_SET,
+					MT8183_TOP_AXI_PROT_EN_1_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1_1),
+			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_VENC,
+				    MT8183_SMI_COMMON_CLAMP_EN_SET,
+				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
+				    MT8183_SMI_COMMON_CLAMP_EN),
+		},
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6768_POWER_DOMAIN_MFG] = {
+		.name = "mfg",
+		.sta_mask = BIT(11),
+		.ctl_offs = 0x338,
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = BIT(8),
+		.sram_pdn_ack_bits = BIT(12),
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MFG_STEP1,
+					MT8183_TOP_AXI_PROT_EN_SET,
+					MT8183_TOP_AXI_PROT_EN_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1),
+			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MFG_STEP2,
+					MT8183_TOP_AXI_PROT_EN_SET,
+					MT8183_TOP_AXI_PROT_EN_CLR,
+					MT8183_TOP_AXI_PROT_EN_STA1),
+		},
+		.caps = MTK_SCPD_DOMAIN_SUPPLY | MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6768_POWER_DOMAIN_MFG_CORE0] = {
+		.name = "mfg_core0",
+		.sta_mask = BIT(12),
+		.ctl_offs = 0x34c,
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = BIT(8),
+		.sram_pdn_ack_bits = BIT(12),
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6768_POWER_DOMAIN_MFG_CORE1] = {
+		.name = "mfg_core1",
+		.sta_mask = BIT(13),
+		.ctl_offs = 0x310,
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = BIT(8),
+		.sram_pdn_ack_bits = BIT(12),
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+	[MT6768_POWER_DOMAIN_MFG_ASYNC] = {
+		.name = "mfg_async",
+		.sta_mask = BIT(14),
+		.ctl_offs = 0x334,
+		.pwr_sta_offs = 0x180,
+		.pwr_sta2nd_offs = 0x184,
+		.sram_pdn_bits = 0,
+		.sram_pdn_ack_bits = 0,
+		.caps = MTK_SCPD_DOMAIN_SUPPLY | MTK_SCPD_KEEP_DEFAULT_OFF,
+	},
+};
+
+static const struct scpsys_soc_data mt6768_scpsys_data = {
+	.domains_data = scpsys_domain_data_mt6768,
+	.num_domains = ARRAY_SIZE(scpsys_domain_data_mt6768),
+	.bus_prot_blocks = scpsys_bus_prot_blocks_mt6768,
+	.num_bus_prot_blocks = ARRAY_SIZE(scpsys_bus_prot_blocks_mt6768),
+};
+
+#endif /* __SOC_MEDIATEK_MT6768_PM_DOMAINS_H */
diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index 6ec77ed0dd66..8a544f583f89 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -19,6 +19,7 @@
 #include <linux/soc/mediatek/mtk_sip_svc.h>
 
 #include "mt6735-pm-domains.h"
+#include "mt6768-pm-domains.h"
 #include "mt6795-pm-domains.h"
 #include "mt6858-pm-domains.h"
 #include "mt6893-pm-domains.h"
@@ -1285,6 +1286,10 @@ static const struct of_device_id scpsys_of_match[] = {
 		.compatible = "mediatek,mt6735-power-controller",
 		.data = &mt6735_scpsys_data,
 	},
+	{
+		.compatible = "mediatek,mt6768-power-controller",
+		.data = &mt6768_scpsys_data,
+	},
 	{
 		.compatible = "mediatek,mt6795-power-controller",
 		.data = &mt6795_scpsys_data,

-- 
2.56.1


