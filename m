Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180661;
	b=Viqon62Fga6c5irDHQ6kqB1UdT9tPA57MnkSLMb1tRXx5Y3n/3vvKriMN7sZDmSsKnv0
	 P7p1RLmcM9pLo4Sb2e91KBna/nZ4J3BW/pK8ShRIAdl3u5qwst1oNiu2Bxwy/ff0MiDoD
	 w+GycJtoC/Wr9Zbr3MBU1zfU8E6Nt2C8PSLdgK9dFBvC2QC7CTlZnL44FmG9zsOGUp9eb
	 UTSuh/hHMKTFPurO8z7e7roGI+6R5mCazd7EJHh5D/jhiJ1K9BjjrkDgnwfKA/Wp8oA9A
	 UP63OkHT7RLKXkvU/Ij5XC4DstOvUrgKFt/LG7Q3oNNfNrOUEgsFUrxXet2iZEHKRGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180661;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zl8uVcr6XV9cIGbVbgbqzvOduqs8ZyCkXAmGPBFnkJY=;
	b=bIB3xZyTTL2beIC9qJjhsEgvvZ/jb0BKaBItHq2NQfzyUjVBej4Zy3Sojl4O4Kj16592
	 3plIMbMCoR+m2O/24C15E2izG4XsTBn626NXilvW8odOVyW3q6XDfGoF7Wfo5OUTMtUJx
	 yXNiuc+pgWeRjy+ZjxxITWsQzPA6GRYENKFYy5AkKDeAMOZklOOvwW8trrjLOEJs8yUF/
	 ZQoepwrJOxKcY+ImLtsHqVCeFelZ0sxWwG97wpo/cy63ZlLjYrPZoAZquZJbxuE9p/0Vl
	 UUdeoyhEn91fZuJQPBaFAkznLVBgUu4JeA3iqLsb9CscMPtHbO5I3eaO2fX31JxpDOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDW1Ncfp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AEE606C7C6;
	Sun, 13 Dec 2026 16:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDW1Ncfp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180661;
	b=xuyuYYXPvqaWNzTH+GcgAwVzM28UUdfQZ4LnWOew4DeehTbA0b8xKr3u98vwXWcgCxbV
	 Lu7znQo5UcIObjEyDj5vmVAjgAmaK1LHs77wixlrDT9D64FlKPoYThWhB2xyTVMxJuuSb
	 6ZaA9Mu7qEBYunBn7BZaFBRKiieUlgiUKsOTR5NVDIKZop2wP06jM/IqB3i7kacwTjHCx
	 PiSAP1Z89ZXH1qYbWLgJQ6PL6fbSLpeufZIm9HXbYr1VDfXOhqMRY0X4H4uNLvi/EwSx7
	 YsiGYX8AwU+0zw9WdjSFEoyt6Ei37ukcDSKsCJoKaRgc2ym+57q7khJxYeK++vEP4/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180661;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zl8uVcr6XV9cIGbVbgbqzvOduqs8ZyCkXAmGPBFnkJY=;
	b=BAxD5UofoEus38yn4XPRNqvptSzxHwvngAzdhdbG/PjW0SMgBrx25G1gDtsLd2RaR2gZ
	 MNt76eD1+92PSQJg/P9DQwPT3xPPHEr5hESK33n/ZF+AYmjdrF3JplzIqW/dQLQ8meBfL
	 3/r35TvbnomQQR1G0Y1K0V7TdDDjafnd60s5zPyHFDTtGNJmEbNUD1P4rTgWRV0v0SrGR
	 gWq5B3FFxcw+zQibqZ6Vi6h8Myw27xldn2vdXZp2Ru4XR7B6WdFDnD3d/+LDKFFj5v/Vq
	 mNBt84I1aqSR5XdGG1dS5t2Pjwzq2wqCU2czfWsCR1oqXMohbY6s18mxPqphV29gDcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 992F21F01568;
	Sun, 13 Dec 2026 16:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180661;
	bh=zl8uVcr6XV9cIGbVbgbqzvOduqs8ZyCkXAmGPBFnkJY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DDW1NcfpJvIbsqDAxPCDrWMcSVwoQdaopFwp4htFhdJbXUAos4fovPvy0z/tQKQGS
	 O2pmUEVe5G3bDg8z7fSKIydJkow0cDdpDDk/32CUAmhq79/62pKpMTEmzzW8Fpr+LE
	 ZnPPSm5vA3YsEBPedjzQi5XyoQzPDKnzdc0ROkIiqh+snjncqK1pDUwcngUGlaSQ34
	 UPniuWTHhP7IXhekIG0twpNvW1bnTTmE0XVvGQQ7WK7h/6poFXFusx/r9EsWhaVWLs
	 FYBVpLiC7qy6EG0lizZErl6OnqP2JE/fH0EJDDjw6NVWFN0g9JSPlhARwD/u6C1CET
	 /asOsJPwdkl1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8F2B535E7;
	Sun, 13 Dec 2026 16:50:56 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:21:00 +0530
Subject: [PATCH v2 09/12] phy: mediatek: xsphy: Add a BC1.2 detection
 submode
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
Message-Id: <20261213-aries-mt6375-v2-9-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, 
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180652; l=2394;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=083R/TkZUuoI+NB1gFPORXnGv1mXM15QFBIlchxiwiE=;
 b=2sw7OzR1r9CIPiT9V/bjlQN5zQDSjN00C/lW2WaNFoFgNlSklN75LSsoc6wnV7lOvD90Cs50W
 EUZwdpDSUgrDSnleXNqXn3Olj0SEGU7tyNhxIysrZgXKRK124eaq5D0
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

USB charger detection (BC1.2) is done by a detector outside the PHY on
some boards, e.g. in the Type-C port controller of the MediaTek MT6375,
and the USB2 PHY has to hand its D+ and D- lines over to it during the
detection.

Add a PHY_USB_DEVICE_BC12 submode of PHY_MODE_USB_DEVICE for that, and
implement it in the XS-PHY by enabling the BC1.1 switch of the USB2
port. It only routes the lines and leaves the role signals alone. The
lines go back to the transceiver when the PHY is next set to host or
device mode; OTG mode, used while the controller has no role, leaves
them with the detector.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/phy/mediatek/phy-mtk-xsphy.c | 16 ++++++++++++++++
 include/linux/phy/phy.h              |  3 +++
 2 files changed, 19 insertions(+)

diff --git a/drivers/phy/mediatek/phy-mtk-xsphy.c b/drivers/phy/mediatek/phy-mtk-xsphy.c
index 4c2db497a8f8..d9407fdce0e2 100644
--- a/drivers/phy/mediatek/phy-mtk-xsphy.c
+++ b/drivers/phy/mediatek/phy-mtk-xsphy.c
@@ -471,6 +471,15 @@ static int mtk_phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
 	struct mtk_xsphy *xsphy = dev_get_drvdata(phy->dev.parent);
 	int ret;
 
+	if (mode == PHY_MODE_USB_DEVICE && submode == PHY_USB_DEVICE_BC12) {
+		if (inst->type != PHY_TYPE_USB2)
+			return -EINVAL;
+
+		mtk_phy_set_bits(inst->port_base + XSP_USBPHYACR6,
+				 P2A6_RG_BC11_SW_EN);
+		return 0;
+	}
+
 	if (inst->type != PHY_TYPE_USB2)
 		return 0;
 
@@ -478,6 +487,13 @@ static int mtk_phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
 	if (ret)
 		return ret;
 
+	/*
+	 * D+/D- stay with the BC1.2 detector until a role needs them, without
+	 * one (OTG mode) there is no data path to give them back to.
+	 */
+	if (mode != PHY_MODE_USB_OTG)
+		mtk_phy_clear_bits(inst->port_base + XSP_USBPHYACR6,
+				   P2A6_RG_BC11_SW_EN);
 	u2_phy_instance_set_mode(xsphy, inst, mode);
 
 	return 0;
diff --git a/include/linux/phy/phy.h b/include/linux/phy/phy.h
index 8de60875a481..1c576c4e761d 100644
--- a/include/linux/phy/phy.h
+++ b/include/linux/phy/phy.h
@@ -51,6 +51,9 @@ enum phy_mode {
 	PHY_MODE_TBT,
 };
 
+/* Submode of PHY_MODE_USB_DEVICE that routes D+/D- to the BC1.2 detector. */
+#define PHY_USB_DEVICE_BC12	1
+
 enum phy_media {
 	PHY_MEDIA_DEFAULT,
 	PHY_MEDIA_SR,

-- 
2.56.1


