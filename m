Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490519;
	b=auWrG5uGLP9g7qYnGgw8vheMCMUK3X9fypByY7jGD9yYSVwlhQkAh9GB1rPqTxAxFdvl
	 kurOsZPvLSEgbNFP2+sndj+hjcj0o1lhFQQGBqKoc0JtZeXWVC6Jd/mJIYHJgpT3my+jQ
	 nxWDJC9FZBjYeLwerdEzFBEylPNOGNnfVFHYSFDLPm4dX0GnCCU4LXOANDPsDOHv8J3PW
	 NQf9t6zT/yHc4NyigDUa2HU8O3umHeg9DKvs9Od9z2kDi9Ww5vPMxXh6RdWXuQzVtEcHU
	 zHvs53yyEzDNnIgiOuKTpSDamHVG4dx4apnAkJsCqX2iiZHeW3X7G1bvPTO858JoXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490519;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=4BPlI2jIZ0hIcQnPCBa+uCS4U/UQrWFF0bv735blmNw=;
	b=zX1p2jyWWUBgXC4hr9/R4uZKL39mHCzDPdd4SfpThhe+ggo4QLUk/0LtLAApbpfrxIbB
	 LGFgW3N0yLx2e40ZVB5qUj1xp3vJ/a8LtfP3EeWJ16OlpICo1IBUbn06rPkuQC+GRbc/V
	 mzo7nw8FG06f1Vq1qdExggSS4I7AmnyRvwRoeVEi3e2Pw6aHzvqvFLKodEaqFbQADPA0W
	 s6dCuj5lWyxV8IV52+tOx4HNuKJfAheKW3bwpuU88aMTXYZkbmNZQRC4DX+IASMNXe0/z
	 RyIDzcEgoXlbAHE3ghp65Mvc8BwbGmpnepHa3PBKrSqSBDBpWtKrmS+iCCuJgYD3VwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=KFbdqEZi;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388BE606A31F;
	Mon, 28 Dec 2026 20:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=KFbdqEZi
Received: from abreu (ip-095-090-242-213.vkd79.pools.vodafone-ip.de [95.90.242.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 081C04C2C90B5E;
	Mon, 28 Dec 2026 21:41:22 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Ulf Hansson <ulfh@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Tinghan Shen <tinghan.shen@mediatek.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pmdomain: mediatek: scpsys: Remove MT8173 support
Date: Mon, 28 Dec 2026 21:41:14 +0100
Message-ID: <20261228204116.444691-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798490482; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=4BPlI2jIZ0hIcQnPCBa+uCS4U/UQrWFF0bv735blmNw=; 
	b=KFbdqEZiuJZT7X1LT+CUqlpXWl2SOqar0K1OBQLoNRfxuzo5Kgyj6khTq9ItYij1noNLgQqlcQqR
	teVfp9SJQ6ryOFloDoD8x0eTL9X+xp3vX2xs1GeHtOrN/V7b72ur3+cEY5KysVIQ2CpMs5rc2ER+lR
	Z2uFuE/ZMuyd8t8QfCwcjWT1gsPP/eQea+w7OkllU0IO0jv4C7zp0qoG104vwcxbJIyRVJGUdX9xEr
	AM4IVQmh/2X5NPYWnKpkbaubfAMRbHOseaMY1e16oKeeERWwe/6GeJQj//95oKw1jmHMQ1m1YG0+j5
	A3KcUme1vAskthMSMCCFRYspSRA2G1wQ==

On MT8173 devices, for example the Acer Chromebook R13 (elm), Linux logs
the error below on each boot:

    mtk-scpsys 10006000.syscon: Cannot find infracfg controller: -19

Since commit 8b6562644df9 ("arm64: dts: mediatek: Add mt8173 power domain
controller") in Linux 5.11, the power domains are described by the child
node `mediatek,mt8173-power-controller`, which mtk-pm-domains drives.
Commit d3dfd4688574 ("arm64: dts: mediatek: Update mt81xx scpsys node to
align with dt-bindings") added the compatible `mediatek,mt8173-scpsys`
to the parent node again, but the node does not have the properties of
the legacy binding. So, the legacy driver binds to it, and its probe
always fails. The power domains work, and only the message is wrong.

The legacy binding does not list MT8173 anymore either. Remove the
support from the legacy driver, as suggested by AngeloGioacchino.

Boot-tested on the Acer Chromebook R13 (elm) as backport on Linux 6.12.123:
the messages are gone, and all power domains are still registered.

Suggested-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Link: https://lore.kernel.org/all/ae8f3014-0260-4e22-91e1-77d61e2c2d09@collabora.com/
Fixes: d3dfd4688574 ("arm64: dts: mediatek: Update mt81xx scpsys node to align with dt-bindings")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Assisted by Claude Code, claude-opus-5-6.
    
 drivers/pmdomain/mediatek/mtk-scpsys.c | 129 +------------------------
 1 file changed, 3 insertions(+), 126 deletions(-)

diff --git a/drivers/pmdomain/mediatek/mtk-scpsys.c b/drivers/pmdomain/mediatek/mtk-scpsys.c
index 51723d3b07751..8e47655c0a59c 100644
--- a/drivers/pmdomain/mediatek/mtk-scpsys.c
+++ b/drivers/pmdomain/mediatek/mtk-scpsys.c
@@ -18,7 +18,6 @@
 #include <dt-bindings/power/mt6797-power.h>
 #include <dt-bindings/power/mt7622-power.h>
 #include <dt-bindings/power/mt7623a-power.h>
-#include <dt-bindings/power/mt8173-power.h>
 
 #define MTK_POLL_DELAY_US   10
 #define MTK_POLL_TIMEOUT    USEC_PER_SEC
@@ -33,14 +32,11 @@
 #define SPM_ISP_PWR_CON			0x0238
 #define SPM_DIS_PWR_CON			0x023c
 #define SPM_CONN_PWR_CON		0x0280
-#define SPM_VEN2_PWR_CON		0x0298
-#define SPM_AUDIO_PWR_CON		0x029c	/* MT8173, MT2712 */
+#define SPM_AUDIO_PWR_CON		0x029c	/* MT2712 */
 #define SPM_BDP_PWR_CON			0x029c	/* MT2701 */
 #define SPM_ETH_PWR_CON			0x02a0
 #define SPM_HIF_PWR_CON			0x02a4
 #define SPM_IFR_MSC_PWR_CON		0x02a8
-#define SPM_MFG_2D_PWR_CON		0x02c0
-#define SPM_MFG_ASYNC_PWR_CON		0x02c4
 #define SPM_USB_PWR_CON			0x02cc
 #define SPM_USB2_PWR_CON		0x02d4	/* MT2712 */
 #define SPM_ETHSYS_PWR_CON		0x02e0	/* MT7622 */
@@ -67,12 +63,9 @@
 #define PWR_STATUS_HIF			BIT(16)
 #define PWR_STATUS_IFR_MSC		BIT(17)
 #define PWR_STATUS_USB2			BIT(19)	/* MT2712 */
-#define PWR_STATUS_VENC_LT		BIT(20)
 #define PWR_STATUS_VENC			BIT(21)
-#define PWR_STATUS_MFG_2D		BIT(22)	/* MT8173 */
-#define PWR_STATUS_MFG_ASYNC		BIT(23)	/* MT8173 */
-#define PWR_STATUS_AUDIO		BIT(24)	/* MT8173, MT2712 */
-#define PWR_STATUS_USB			BIT(25)	/* MT8173, MT2712 */
+#define PWR_STATUS_AUDIO		BIT(24)	/* MT2712, MT7622 */
+#define PWR_STATUS_USB			BIT(25)	/* MT2712 */
 #define PWR_STATUS_ETHSYS		BIT(24)	/* MT7622 */
 #define PWR_STATUS_HIF0			BIT(25)	/* MT7622 */
 #define PWR_STATUS_HIF1			BIT(26)	/* MT7622 */
@@ -83,7 +76,6 @@ enum clk_id {
 	CLK_MM,
 	CLK_MFG,
 	CLK_VENC,
-	CLK_VENC_LT,
 	CLK_ETHIF,
 	CLK_VDEC,
 	CLK_HIFSEL,
@@ -97,7 +89,6 @@ static const char * const clk_names[] = {
 	"mm",
 	"mfg",
 	"venc",
-	"venc_lt",
 	"ethif",
 	"vdec",
 	"hif_sel",
@@ -918,105 +909,6 @@ static const struct scp_domain_data scp_domain_data_mt7623a[] = {
 	},
 };
 
-/*
- * MT8173 power domain support
- */
-
-static const struct scp_domain_data scp_domain_data_mt8173[] = {
-	[MT8173_POWER_DOMAIN_VDEC] = {
-		.name = "vdec",
-		.sta_mask = PWR_STATUS_VDEC,
-		.ctl_offs = SPM_VDE_PWR_CON,
-		.sram_pdn_bits = GENMASK(11, 8),
-		.sram_pdn_ack_bits = GENMASK(12, 12),
-		.clk_id = {CLK_MM},
-	},
-	[MT8173_POWER_DOMAIN_VENC] = {
-		.name = "venc",
-		.sta_mask = PWR_STATUS_VENC,
-		.ctl_offs = SPM_VEN_PWR_CON,
-		.sram_pdn_bits = GENMASK(11, 8),
-		.sram_pdn_ack_bits = GENMASK(15, 12),
-		.clk_id = {CLK_MM, CLK_VENC},
-	},
-	[MT8173_POWER_DOMAIN_ISP] = {
-		.name = "isp",
-		.sta_mask = PWR_STATUS_ISP,
-		.ctl_offs = SPM_ISP_PWR_CON,
-		.sram_pdn_bits = GENMASK(11, 8),
-		.sram_pdn_ack_bits = GENMASK(13, 12),
-		.clk_id = {CLK_MM},
-	},
-	[MT8173_POWER_DOMAIN_MM] = {
-		.name = "mm",
-		.sta_mask = PWR_STATUS_DISP,
-		.ctl_offs = SPM_DIS_PWR_CON,
-		.sram_pdn_bits = GENMASK(11, 8),
-		.sram_pdn_ack_bits = GENMASK(12, 12),
-		.clk_id = {CLK_MM},
-		.bus_prot_mask = MT8173_TOP_AXI_PROT_EN_MM_M0 |
-			MT8173_TOP_AXI_PROT_EN_MM_M1,
-	},
-	[MT8173_POWER_DOMAIN_VENC_LT] = {
-		.name = "venc_lt",
-		.sta_mask = PWR_STATUS_VENC_LT,
-		.ctl_offs = SPM_VEN2_PWR_CON,
-		.sram_pdn_bits = GENMASK(11, 8),
-		.sram_pdn_ack_bits = GENMASK(15, 12),
-		.clk_id = {CLK_MM, CLK_VENC_LT},
-	},
-	[MT8173_POWER_DOMAIN_AUDIO] = {
-		.name = "audio",
-		.sta_mask = PWR_STATUS_AUDIO,
-		.ctl_offs = SPM_AUDIO_PWR_CON,
-		.sram_pdn_bits = GENMASK(11, 8),
-		.sram_pdn_ack_bits = GENMASK(15, 12),
-		.clk_id = {CLK_NONE},
-	},
-	[MT8173_POWER_DOMAIN_USB] = {
-		.name = "usb",
-		.sta_mask = PWR_STATUS_USB,
-		.ctl_offs = SPM_USB_PWR_CON,
-		.sram_pdn_bits = GENMASK(11, 8),
-		.sram_pdn_ack_bits = GENMASK(15, 12),
-		.clk_id = {CLK_NONE},
-		.caps = MTK_SCPD_ACTIVE_WAKEUP,
-	},
-	[MT8173_POWER_DOMAIN_MFG_ASYNC] = {
-		.name = "mfg_async",
-		.sta_mask = PWR_STATUS_MFG_ASYNC,
-		.ctl_offs = SPM_MFG_ASYNC_PWR_CON,
-		.sram_pdn_bits = GENMASK(11, 8),
-		.sram_pdn_ack_bits = 0,
-		.clk_id = {CLK_MFG},
-	},
-	[MT8173_POWER_DOMAIN_MFG_2D] = {
-		.name = "mfg_2d",
-		.sta_mask = PWR_STATUS_MFG_2D,
-		.ctl_offs = SPM_MFG_2D_PWR_CON,
-		.sram_pdn_bits = GENMASK(11, 8),
-		.sram_pdn_ack_bits = GENMASK(13, 12),
-		.clk_id = {CLK_NONE},
-	},
-	[MT8173_POWER_DOMAIN_MFG] = {
-		.name = "mfg",
-		.sta_mask = PWR_STATUS_MFG,
-		.ctl_offs = SPM_MFG_PWR_CON,
-		.sram_pdn_bits = GENMASK(13, 8),
-		.sram_pdn_ack_bits = GENMASK(21, 16),
-		.clk_id = {CLK_NONE},
-		.bus_prot_mask = MT8173_TOP_AXI_PROT_EN_MFG_S |
-			MT8173_TOP_AXI_PROT_EN_MFG_M0 |
-			MT8173_TOP_AXI_PROT_EN_MFG_M1 |
-			MT8173_TOP_AXI_PROT_EN_MFG_SNOOP_OUT,
-	},
-};
-
-static const struct scp_subdomain scp_subdomain_mt8173[] = {
-	{MT8173_POWER_DOMAIN_MFG_ASYNC, MT8173_POWER_DOMAIN_MFG_2D},
-	{MT8173_POWER_DOMAIN_MFG_2D, MT8173_POWER_DOMAIN_MFG},
-};
-
 static const struct scp_soc_data mt2701_data = {
 	.domains = scp_domain_data_mt2701,
 	.num_domains = ARRAY_SIZE(scp_domain_data_mt2701),
@@ -1082,18 +974,6 @@ static const struct scp_soc_data mt7629_data = {
 	.bus_prot_reg_update = true,
 };
 
-static const struct scp_soc_data mt8173_data = {
-	.domains = scp_domain_data_mt8173,
-	.num_domains = ARRAY_SIZE(scp_domain_data_mt8173),
-	.subdomains = scp_subdomain_mt8173,
-	.num_subdomains = ARRAY_SIZE(scp_subdomain_mt8173),
-	.regs = {
-		.pwr_sta_offs = SPM_PWR_STATUS,
-		.pwr_sta2nd_offs = SPM_PWR_STATUS_2ND
-	},
-	.bus_prot_reg_update = true,
-};
-
 /*
  * scpsys driver init
  */
@@ -1117,9 +997,6 @@ static const struct of_device_id of_scpsys_match_tbl[] = {
 	}, {
 		.compatible = "mediatek,mt7629-scpsys",
 		.data = &mt7629_data,
-	}, {
-		.compatible = "mediatek,mt8173-scpsys",
-		.data = &mt8173_data,
 	}, {
 		/* sentinel */
 	}

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

