Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308647;
	b=ZjGXoTWK9eQ2maJeKSl75nFFYIlJhPWL8qLbCrVicjegikEVBhZulvi0xhlYtJWX/AbI
	 hx62Nk9hb9Yi0Bg+6hJxyqU+B4dSlm+7TyLkymDG2cBxSY2qfFa+3HRrCv/IS7+KvEVcO
	 MrV4LMk+4PS2fbZlNvZz8h5K5GracUECl0GBfympmLM5xEO9AT3Ls5GuHlf43/gXvs4cA
	 yhbLtlOUKgWJqyg/CTs3AtSqefusImC8ih3oOq5yUf7dtXmLSWOZIJvE+FOEURjejEIuh
	 NpsrC6/qjKwS2UjprekiwWDgC6ngyDadaBeqrIj4z/OEVdfeQQRjf/Ewf6LVz/8gSRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308647;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jsGXWmP9SiIx6xqhRs/+VwA+KVY9w6inkV2I1s66ZjI=;
	b=ixM9j0/1YRimvnKiTse86w7Dxwj82VL/jOQP83j//Uh2t4JgcevReaOBHXNC/tu07GtG
	 VGZdcplkh7q8s4YJwtoZTn06HG8Il9fm7zvV+QXfzDMfUSDTmVGU4pvKBbux8MqLAnNJF
	 Pgw/8j/BYTAgVBt3bA3E+aeIqc6ndaHafPsfHPENAnZW3mSu2DTBvRZq1LcqY/LLiY2wZ
	 OaQDUfCgL03LUM93t3TOJUp+kvl8pwv8+XK3I/eZdQaY5SPgPmU4jC7wBFcbncRgsGKTL
	 nuxw+Hy/7lvrFqfDLltavVr6qAflVpv3sMxT2lulWa8zDO7VJ4gX85IL9/hN4XyY25g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CWabeG5E;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FFD606A684;
	Thu,  3 Dec 2026 14:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61FFD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CWabeG5E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796308643;
	bh=RxAG+1OWAosbh6A7xOCI1IE/lQvMSOiSrNd8hjK4ED4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CWabeG5EHHs8YLm56KH/5OsncF0O+iCEhn/I5nwykd3ov4q7eAj1AmZP+c+d9szdy
	 4mm4vcQQGFihwe3B34o5ynTDFEnaVwNpJRp4Xjf41CpgM7Wy0f+i1AwVzfjTgs0CMK
	 Z1IJXlzzZyzfjTCDj7KnS4ZYrflglCTxXlp5GPb3vm7MdVI0al2AOgWkqKMTpsW9iK
	 doI1M5PtmZ0p3A72P+PVnh9cc6DUsG6A7EQ0RKHqfrkym7WfOW9OIaeyBSdsJjDpfY
	 xwTP+8IQXFIx6ekCGYZgmb9kKL1UbXpElSgNqyKNtD6pszQrX6H9Hcj3oDg3dSUkS3
	 eXR3Kn+536kCw==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3107317E09D8;
	Thu, 03 Dec 2026 15:37:23 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Thu, 03 Dec 2026 15:37:12 +0100
Subject: [PATCH 2/2] pmdomain: mediatek: Add support for MT8196 Ethernet
 domains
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mt8196-net-pmdomain-v1-2-5a2afa7a2486@collabora.com>
References: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
In-Reply-To: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, kernel@collabora.com, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3570;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=RxAG+1OWAosbh6A7xOCI1IE/lQvMSOiSrNd8hjK4ED4=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEX6hMuK3ilVEAIK1adyV4zbxoMFiey6rSIkEG
 4wuuRohkFiJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxF+oQAKCRDT67WWa7mR
 lllxD/9P0El5n1lW/r+b8NAlSvwmAnrBbJp5aY9PaVpPjLD9G0uePVH228I46SFr0JitHWGLKYq
 I2UFaKnGeDso9hgzyjSvoLxOc8dsK5M0IypC4re9hansy+7m4XcNwlaN903vCOfsSFa4w87biEi
 JzXZqqZilaDTPRmzR2N4moCXKGw7gzWVyRzJol6YzdJQX+zkLiED2ArU/KLf7eIBYNaKIB/BCtn
 B16GWYOMkJ3Sg+T8TJ70ER+CDaCq7gxM9hSWtcBYYZuEvKS1ecSoUYBbA9ftVSOO/GwpXoSv/0U
 jepYNkl60SJo7i8SopuvmwXp3pQzG0suz9GWl3m/fPLWl0lv4FCAzAEsJUneVBTT6skJX6mUHZX
 BqNIW3YAYm2XWMGGYhRuvPmOkRe8cZpDOg8sosLuGBVM0ivl5Sf9IjtlUuDWJpqMSFJbLVPD18H
 YzIJpWHhFuoeiVP8EL/9qH132yP03q7TvR6WggTI5Sngbdo9ASLuBF3U8hwktqX7818Cl7r8vBM
 L2gdwOLg66Dc+ryE/ChrHcevUlTGzsALwjETyE7sm2Ilsv0wq60bAbwDCE6AI1uveJho7lwxbGf
 0KlnpLRjz+dlOQ7jrVS00dJMvmnMMdG+NAfi7KlBYFlzIFFe32RQSgvlRqWDqix7BtW4sXeujQy
 1CMU0Eh+aO//qUw==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196

Add support for the Ethernet-related power domains (MAC & both HSGMII
PHYs) of the MT8196 SoC.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/pmdomain/mediatek/mt8196-pm-domains.h | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mt8196-pm-domains.h b/drivers/pmdomain/mediatek/mt8196-pm-domains.h
index d704c9fa93374..e8d4a6c5bf705 100644
--- a/drivers/pmdomain/mediatek/mt8196-pm-domains.h
+++ b/drivers/pmdomain/mediatek/mt8196-pm-domains.h
@@ -30,6 +30,7 @@
 #define MT8196_SPM_BUS_PROTECT_CON_CLR		0xe0
 #define MT8196_SPM_BUS_PROTECT_RDY		0x208
  #define MT8196_SPM_PROT_EN_BUS_CONN		BIT(1)
+ #define MT8196_SPM_PROT_EN_BUS_PERI_ETHER	BIT(5)
  #define MT8196_SPM_PROT_EN_BUS_SSUSB_DP_PHY_P0	BIT(6)
  #define MT8196_SPM_PROT_EN_BUS_SSUSB_P0	BIT(7)
  #define MT8196_SPM_PROT_EN_BUS_SSUSB_P1	BIT(8)
@@ -47,6 +48,13 @@
  #define MT8196_SPM_PROT_EN_BUS_ADSP_AO		BIT(23)
  #define MT8196_SPM_PROT_EN_BUS_MM_PROC		BIT(24)
 
+/* HSGMII BUS_PROTECT registers */
+#define MT8196_HSGMII_BUS_PROTECT_CON_SET	0xe8
+#define MT8196_HSGMII_BUS_PROTECT_CON_CLR	0xec
+#define MT8196_HSGMII_BUS_PROTECT_RDY		0x20c
+ #define MT8196_HSGMII_PROT_EN_BUS_HSGMII0	BIT(14)
+ #define MT8196_HSGMII_PROT_EN_BUS_HSGMII1	BIT(15)
+
 /* PWR_CON registers */
 #define MT8196_PWR_ACK				BIT(30)
 #define MT8196_PWR_ACK_2ND			BIT(31)
@@ -94,6 +102,24 @@ static const struct scpsys_domain_data scpsys_domain_data_mt8196[] = {
 		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
 		.rtff_type = SCPSYS_RTFF_TYPE_GENERIC,
 	},
+	[MT8196_POWER_DOMAIN_PERI_ETHER] = {
+		.name = "peri-ether",
+		.sta_mask = MT8196_PWR_ACK,
+		.sta2nd_mask = MT8196_PWR_ACK_2ND,
+		.ctl_offs = 0xe14,
+		.pwr_sta_offs = 0xe14,
+		.pwr_sta2nd_offs = 0xe14,
+		.sram_pdn_bits = BIT(8),
+		.sram_pdn_ack_bits = BIT(12),
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(SPM, MT8196_SPM_PROT_EN_BUS_PERI_ETHER,
+					MT8196_SPM_BUS_PROTECT_CON_SET,
+					MT8196_SPM_BUS_PROTECT_CON_CLR,
+					MT8196_SPM_BUS_PROTECT_RDY),
+		},
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+		.rtff_type = SCPSYS_RTFF_TYPE_GENERIC,
+	},
 	[MT8196_POWER_DOMAIN_SSUSB_DP_PHY_P0] = {
 		.name = "ssusb-dp-phy-p0",
 		.sta_mask = MT8196_PWR_ACK,
@@ -343,6 +369,38 @@ static const struct scpsys_domain_data scpsys_domain_data_mt8196[] = {
 		.caps = MTK_SCPD_ALWAYS_ON,
 		.rtff_type = SCPSYS_RTFF_TYPE_GENERIC,
 	},
+	[MT8196_POWER_DOMAIN_HSGMII0] = {
+		.name = "hsgmii0",
+		.sta_mask = MT8196_PWR_ACK,
+		.sta2nd_mask = MT8196_PWR_ACK_2ND,
+		.ctl_offs = 0xe94,
+		.pwr_sta_offs = 0xe94,
+		.pwr_sta2nd_offs = 0xe94,
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(SPM, MT8196_HSGMII_PROT_EN_BUS_HSGMII0,
+					MT8196_HSGMII_BUS_PROTECT_CON_SET,
+					MT8196_HSGMII_BUS_PROTECT_CON_CLR,
+					MT8196_HSGMII_BUS_PROTECT_RDY),
+		},
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+		.rtff_type = SCPSYS_RTFF_TYPE_GENERIC,
+	},
+	[MT8196_POWER_DOMAIN_HSGMII1] = {
+		.name = "hsgmii1",
+		.sta_mask = MT8196_PWR_ACK,
+		.sta2nd_mask = MT8196_PWR_ACK_2ND,
+		.ctl_offs = 0xe98,
+		.pwr_sta_offs = 0xe98,
+		.pwr_sta2nd_offs = 0xe98,
+		.bp_cfg = {
+			BUS_PROT_WR_IGN(SPM, MT8196_HSGMII_PROT_EN_BUS_HSGMII1,
+					MT8196_HSGMII_BUS_PROTECT_CON_SET,
+					MT8196_HSGMII_BUS_PROTECT_CON_CLR,
+					MT8196_HSGMII_BUS_PROTECT_RDY),
+		},
+		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
+		.rtff_type = SCPSYS_RTFF_TYPE_GENERIC,
+	},
 };
 
 static const struct scpsys_hwv_domain_data scpsys_hwv_domain_data_mt8196[] = {

-- 
2.53.0

