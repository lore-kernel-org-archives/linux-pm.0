Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161691;
	b=x/Ek+fKi39j/tlLl/43YBt/31SZssmbcERpB78FBxT0XOZydAjVgfHO3VPcjxTy0hgPM
	 mtZ535fZBENWXsE0BqfZEnfY/gAlI6+WgQzhHuZ9kjcLtD0oQVUs4reyc2zuIUrM1LwLL
	 5ze+TDsD5X8fKt1vOwkcWyR8V03vgnlN1chfMWTWXEns4XNphSdqxSyEFzoZiG53mW/oI
	 wkSB4I8tytyBk1UzombVTjdKb8o4f5E3kkkWpoYS89UzA/Jgl8KRWdiqjrloY+UCl87Vk
	 e0MovENftR3ngTCk5kb6CsRo90f9xeawrlgydlhDMxZYB2raYNNPtKe0S7vetU/UifQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yvngs+L16UIZ6GGKb46/fWWPlvc/+3Ewfvo1oUQah6s=;
	b=m2Kq6BUNefDkTznYz2JdfbfLtIYgfpts2H+NO6WFXiRA7kxCQPrOw4mGIoFNuDUiPqNR
	 L16gjZwCH33stJEvDJQV+wiBoD7sFvsOPt83CvmG3psYd4cYbJO/OdPPCz32u4tPXzIdS
	 ljCVFjXlxB+hN0swvadHq+WuT8xy5TqYd01SG2vkoTR+zcwFNemCd+TgzFbogJ3QuHGWO
	 X+lkIB2loBTkOCfcteN/q9ItJgBDRy+90QQNosIcq/afvtD6Im0MTLWOsgRpgJ9BKjCWh
	 fTgzmmmEAtOQf7JMqmxrOKgakdLbWUBsprmAI90ee8Az4v7ulqhosuYdlZRs4PkODsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5LrWjJC;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A5260A6F4A
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A5260A6F4A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5LrWjJC
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5235be7be9so314104466b.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161688; x=1797766488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yvngs+L16UIZ6GGKb46/fWWPlvc/+3Ewfvo1oUQah6s=;
        b=Q5LrWjJCQ9deX5hYy0PrSaXmhr2Zsgxbz8YwmPb2I5n//0icb089V5W+eJSureUvQJ
         xztj0j3dkDcI/yPiNK6O/pvZ2g3ayDsSJkqvvvyqPM/e6JD/idP8mf9lp+AJgOQt74r9
         LlxS/NGTnPk+WU1zOS59pufQ30kDfuEWUXDib/nhaUS5XeKZ8eZx4QD1+hkBx5EisDPN
         L4dAdSkcCCdwHNnNUtk596CFn28S6+MnxtpfJJazG0LAjV38MN+N4VIwPnMfWRFguh/M
         TMGmG/zyZDLh0xd3+F4ZRVZrS0zEtqish5Taemb3eXSYAGxKtxeSl7ZWoc7HGqWsx9YO
         9RLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161688; x=1797766488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yvngs+L16UIZ6GGKb46/fWWPlvc/+3Ewfvo1oUQah6s=;
        b=LOqgLoswM2UWUkNYTzMS8cUWKWZt8AF1EgffLoPoWfhxaWRMdhIKtAverFcsYhaj92
         Ipry8hS8bxiTvQI1ig2WfzCF+iBnJWdKjcwo679E6a5TXuKuaGeukrmTxuBhPHt4IwZF
         z6vi9a11eX5T29r8240jn1qs05BW/26ktu9y49/NU29/alJIQ6VQxvGMlR5BM1czqTus
         pBdFW/hoCw4+UZwuItaJsX9MEu/YBsLhNnVpJX28BTvoYOlYJ2t8y7sVsk/lbk4JHG0b
         4ke3AhscM+jJj/jd0SRoH4D7wVo+T61nSXr3doZkwZgnnKH9TjThl1qstWHPKdwCe56H
         KIfA==
X-Forwarded-Encrypted: i=1; AL+hErH+jn5OM29ku1HNLBIcuPcPQw2b7nJ74Hhi9gY2rNQOWHKAOEFQIw83VhPzg5tcSeOh7v72qGAiiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHK1lwPmINTuthsIXNvc377HjJ5Z4r2zUWQkQGprYBTzmaYGFlH
	Hp5BuqkvkR+nCJsfcK9R2+89UCMjBJ7yMR1uVKXRkvh5m1ozxCqzxiaO
X-Gm-Gg: AZFdTZd471JdfVL7/nqQxC4I4/ArRfljR/C7cNzuheeQB9vqw1aTc2wTu6/k9NRSv1N
	yDfaBlKxT+xTsd/6E4BtVIExX5cz/h6ghJlWkYQPn60cI+DzzTbXYrBRP8pqmCTFfIuDir6iuOp
	R76eEzCZhoEu+ZK65LnctPQ3nfjbtXy3lzNgiznN4mJsP/xpIPAzE0Jax53w4ODUF2aWQqeYldK
	Q4P0BUwvqi17qfYlFWKlRHvVGuiTf/8XthmpKuE1y0L9+o4eNQlYa2SYwBnHb+JULv8hJseR9NN
	/dKQsDxVzMccGNWHHBBQIAI+EDAZscXIyQuekOYrt/2jVngN4vc9rPeoqbC0Aqj7LdnaSbWDOfL
	FwpnqWm1F48yAnh2N3soiAhi9T2k2JlHiB8382TuTpHo52/WDz5s6V5N5sSvfXnIba2XpYw3OLK
	Dxq80ANLCx0kYy7DrdJdgaZyIYKy7u/AiB3oK2kE8tj1v3ZWGMKbGbmBjAPPSx1at7WGCU4BM4o
	EaIzzuZ1lthlfzKWPSE98U9mQwwtktmTidE61fUYaPzs9J1IZa6A/+dqhajjlWNyn/GaX2hXfK8
	D6nIXqFwc1nig3Q8TrHFl9VUjg==
X-Received: by 2002:a17:907:2d11:b0:c50:564b:c63 with SMTP id a640c23a62f3a-c55ed8796a5mr231556266b.6.1797161687835;
        Sun, 13 Dec 2026 03:34:47 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b68ffsm57292266b.48.2026.12.13.03.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:47 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 18/25] wifi: brcmax: add PHY and 20704 radio init
Date: Sun, 13 Dec 2026 12:33:53 +0100
Message-ID: <20261213113411.2139181-19-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

Add PHY, table and radio access, the radio power-on with R-Cal, RC-Cal
and VCO cal, and the chanspec setup inside one band.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../wireless/broadcom/brcm80211/brcmax/phy.c  | 176 +++++
 .../broadcom/brcm80211/brcmax/phy_ac.c        | 321 +++++++++
 .../broadcom/brcm80211/brcmax/radio20704.c    | 636 ++++++++++++++++++
 3 files changed, 1133 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/radio20704.c

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c
new file mode 100644
index 000000000000..05ae8af6a643
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/phy.c
@@ -0,0 +1,176 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/lockdep.h>
+#include <linux/unaligned.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+/*
+ * PHY, radio and table access goes through address/data register pairs,
+ * so the caller holds bx->lock.
+ */
+
+void brcmax_phy_write(struct brcmax *bx, u16 reg, u16 val)
+{
+	lockdep_assert_held(&bx->lock);
+	brcmax_w32(bx, D11_PHYREGADDR, (u32)val << 16 | reg);
+}
+
+u16 brcmax_phy_read(struct brcmax *bx, u16 reg)
+{
+	lockdep_assert_held(&bx->lock);
+	brcmax_w16(bx, D11_PHYREGADDR, reg);
+	return brcmax_r16(bx, D11_PHYREGDATA);
+}
+
+void brcmax_phy_mod(struct brcmax *bx, u16 reg, u16 mask, u16 val)
+{
+	u16 v;
+
+	lockdep_assert_held(&bx->lock);
+	brcmax_w16(bx, D11_PHYREGADDR, reg);
+	v = brcmax_r16(bx, D11_PHYREGDATA);
+	brcmax_w16(bx, D11_PHYREGDATA, (v & ~mask) | (val & mask));
+}
+
+/* Radio addresses are absolute: core 1 is core 0 + 0x200, PLL 0x800-0x9ff */
+u16 brcmax_radio_read(struct brcmax *bx, u16 reg)
+{
+	lockdep_assert_held(&bx->lock);
+	brcmax_w16(bx, D11_RADIOREGADDR, reg);
+	return brcmax_r16(bx, D11_RADIOREGDATA);
+}
+
+void brcmax_radio_write(struct brcmax *bx, u16 reg, u16 val)
+{
+	lockdep_assert_held(&bx->lock);
+	brcmax_w16(bx, D11_RADIOREGADDR, reg);
+	brcmax_w16(bx, D11_RADIOREGDATA, val);
+}
+
+void brcmax_radio_mod(struct brcmax *bx, u16 reg, u16 mask, u16 val)
+{
+	u16 v;
+
+	lockdep_assert_held(&bx->lock);
+	brcmax_w16(bx, D11_RADIOREGADDR, reg);
+	v = brcmax_r16(bx, D11_RADIOREGDATA);
+	brcmax_w16(bx, D11_RADIOREGDATA, (v & ~mask) | (val & mask));
+}
+
+bool brcmax_tbl_width_ok(u8 width)
+{
+	return width == 8 || width == 16 || width == 32 || width == 48 ||
+	       width == 64;
+}
+
+/* Table access needs the PHY stalls disabled; returns the old state */
+static bool brcmax_tbl_begin(struct brcmax *bx, u16 id, u16 off)
+{
+	bool stalled = brcmax_phy_read(bx, ACPHY_STALL_CTL) & ACPHY_STALL_DIS;
+
+	if (!stalled)
+		brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS,
+			       ACPHY_STALL_DIS);
+	brcmax_phy_write(bx, ACPHY_TBL_ID, id);
+	brcmax_phy_write(bx, ACPHY_TBL_OFFSET, off);
+	return stalled;
+}
+
+static void brcmax_tbl_end(struct brcmax *bx, bool stalled)
+{
+	if (!stalled)
+		brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, 0);
+}
+
+u64 brcmax_tbl_read(struct brcmax *bx, u16 id, u16 off, u8 width)
+{
+	bool stalled;
+	u64 v;
+
+	lockdep_assert_held(&bx->lock);
+	if (WARN_ON_ONCE(!brcmax_tbl_width_ok(width)))
+		return 0;
+
+	stalled = brcmax_tbl_begin(bx, id, off);
+	switch (width) {
+	case 8:
+		v = brcmax_phy_read(bx, ACPHY_TBL_DATA_LO) & 0xff;
+		break;
+	case 16:
+		v = brcmax_phy_read(bx, ACPHY_TBL_DATA_LO);
+		break;
+	case 32:
+		v = brcmax_phy_read(bx, ACPHY_TBL_DATA_LO);
+		v |= (u32)brcmax_phy_read(bx, ACPHY_TBL_DATA_HI) << 16;
+		break;
+	default:
+		/* the next words follow on the data register */
+		v = brcmax_phy_read(bx, ACPHY_TBL_DATA_WIDE);
+		v |= (u64)brcmax_r16(bx, D11_PHYREGDATA) << 16;
+		v |= (u64)brcmax_r16(bx, D11_PHYREGDATA) << 32;
+		if (width == 64)
+			v |= (u64)brcmax_r16(bx, D11_PHYREGDATA) << 48;
+		break;
+	}
+	brcmax_tbl_end(bx, stalled);
+	return v;
+}
+
+void brcmax_tbl_write(struct brcmax *bx, u16 id, u16 off, u8 width, u64 val)
+{
+	bool stalled;
+
+	lockdep_assert_held(&bx->lock);
+	if (WARN_ON_ONCE(!brcmax_tbl_width_ok(width)))
+		return;
+
+	stalled = brcmax_tbl_begin(bx, id, off);
+	switch (width) {
+	case 8:
+		brcmax_phy_write(bx, ACPHY_TBL_DATA_LO, val & 0xff);
+		break;
+	case 16:
+		brcmax_phy_write(bx, ACPHY_TBL_DATA_LO, val);
+		break;
+	case 32:
+		/* high word first */
+		brcmax_phy_write(bx, ACPHY_TBL_DATA_HI, val >> 16);
+		brcmax_phy_write(bx, ACPHY_TBL_DATA_LO, val);
+		break;
+	default:
+		brcmax_phy_write(bx, ACPHY_TBL_DATA_WIDE, val);
+		brcmax_w16(bx, D11_PHYREGDATA, val >> 16);
+		brcmax_w16(bx, D11_PHYREGDATA, val >> 32);
+		if (width == 64)
+			brcmax_w16(bx, D11_PHYREGDATA, val >> 48);
+		break;
+	}
+	brcmax_tbl_end(bx, stalled);
+}
+
+void brcmax_smc_download(struct brcmax *bx)
+{
+	const struct brcmax_fw_sect *s = &bx->fw[BRCMAX_FW_SMC];
+	size_t i;
+	u16 v;
+
+	lockdep_assert_held(&bx->lock);
+	brcmax_phy_write(bx, ACPHY_SMC_CTL1, 0);
+
+	v = brcmax_r16(bx, D11_PHY_CTL);
+	brcmax_w16(bx, D11_PHY_CTL, v | PHY_CTL_SMC_PULSE);
+	brcmax_w16(bx, D11_PHY_CTL, v & ~PHY_CTL_SMC_PULSE);
+
+	/* 48 bit entries, three little endian 16 bit words */
+	for (i = 0; i + 6 <= s->len; i += 6)
+		brcmax_tbl_write(bx, ACPHY_TBL_SMC, i / 6, 48,
+				 get_unaligned_le32(s->data + i) |
+				 (u64)get_unaligned_le16(s->data + i + 4) << 32);
+
+	brcmax_phy_mod(bx, ACPHY_SMC_CTL0, 0x8000, 0x8000);
+	brcmax_phy_mod(bx, ACPHY_SMC_CTL2, 0x2, 0x2);
+	brcmax_phy_mod(bx, ACPHY_SMC_CTL1, 0x1, 0x1);
+	brcmax_phy_mod(bx, ACPHY_SMC_CTL1, 0x2, 0x2);
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c
new file mode 100644
index 000000000000..bab026a4fbcb
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/phy_ac.c
@@ -0,0 +1,321 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * AC PHY rev 51 init for the two d11 slices of BCM47622.
+ *
+ * The PHY state for one channel per slice comes from the firmware file
+ * (SEQ_TBL, SEQ_S0/SEQ_S1). The radio cals run natively, before the state
+ * is written, and their results are put back after it. Other channels of
+ * the same band and bandwidth are set with brcmax_set_chanspec().
+ */
+
+#include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/math64.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define PHYVER_REV		GENMASK(7, 0)
+#define PHYVER_TYPE		GENMASK(11, 8)
+#define BRCMAX_PHY_TYPE		0xd
+#define BRCMAX_PHY_REV		51
+
+#define RADIO_REV		0x000
+#define RADIO_ID		0x001
+#define BRCMAX_RADIO_ID		0x50e0		/* 20704 */
+#define BRCMAX_RADIO_REV	3		/* only rev tested */
+
+int brcmax_phy_attach(struct brcmax *bx)
+{
+	struct device *dev = &bx->core->dev;
+	u16 ver;
+
+	switch (bx->core->addr) {
+	case BRCMAX_SLICE0_ADDR:
+		bx->slice = 0;
+		break;
+	case BRCMAX_SLICE1_ADDR:
+		bx->slice = 1;
+		break;
+	default:
+		dev_err(dev, "unknown slice at %#x\n", bx->core->addr);
+		return -ENODEV;
+	}
+
+	ver = brcmax_r16(bx, D11_PHYVERSION);
+	if (FIELD_GET(PHYVER_TYPE, ver) != BRCMAX_PHY_TYPE ||
+	    FIELD_GET(PHYVER_REV, ver) != BRCMAX_PHY_REV) {
+		dev_err(dev, "PHY version %#x not supported\n", ver);
+		return -ENODEV;
+	}
+
+	bx->radio_id = brcmax_radio_read(bx, RADIO_ID);
+	bx->radio_rev = brcmax_radio_read(bx, RADIO_REV);
+	if (bx->radio_id != BRCMAX_RADIO_ID ||
+	    bx->radio_rev != BRCMAX_RADIO_REV) {
+		dev_err(dev, "radio %#x rev %u not supported\n",
+			bx->radio_id, bx->radio_rev);
+		return -ENODEV;
+	}
+	return 0;
+}
+
+static u32 brcmax_cs_freq(u16 cs)
+{
+	return (cs & CS_BAND_5G ? 5000 : 2407) + 5 * FIELD_GET(CS_CHAN, cs);
+}
+
+/*
+ * No TX power control yet: hardware loop off and a fixed entry of the TX
+ * gain table, like the vendor wlc_phy_txpwr_by_index_acphy(). The loop needs
+ * idle TSSI and est-power tables we do not set up; without them it drives
+ * the gain to the maximum. One step is about 0.5 dB, higher index = less
+ * power. The indexes are those the vendor loop settles at: 50 on 2.4 GHz,
+ * 44 on 5 GHz channel 36. Above 5.5 GHz the vendor starts 16 steps higher.
+ */
+static u16 brcmax_txgain_idx(u16 cs)
+{
+	if (!(cs & CS_BAND_5G))
+		return 50;
+	return brcmax_cs_freq(cs) <= 5499 ? 44 : 60;
+}
+
+#define BRCMAX_TBL_TXGAIN	0x70
+#define BRCMAX_TBL_RFSEQ	0x07
+#define BRCMAX_TBL_IQLOCAL	0x32
+#define ACPHY_TXPWR_OVR(c)	(0x678 + 0x200 * (c))
+#define  TXPWR_OVR_IDX		BIT(2)
+
+static int brcmax_txgain_fixed(struct brcmax *bx,
+			       const struct brcmax_fw_sect *st, u16 cs)
+{
+	u16 idx = brcmax_txgain_idx(cs);
+	u16 stall, rad0, g;
+	unsigned int c;
+	u64 e;
+	int ret;
+
+	ret = brcmax_seq_find_tbl(st, BRCMAX_TBL_TXGAIN, idx, &e);
+	if (ret)
+		return ret;
+	rad0 = e >> 8;
+	g = (rad0 >> 4) & 7;
+
+	brcmax_phy_mod(bx, ACPHY_TXPWRCTRL, TXPWRCTRL_EN, 0);
+	stall = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, ACPHY_STALL_DIS);
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		brcmax_phy_mod(bx, ACPHY_TXPWR_OVR(c), TXPWR_OVR_IDX,
+			       TXPWR_OVR_IDX);
+		brcmax_tbl_write(bx, BRCMAX_TBL_RFSEQ, 0x100 + c, 16, rad0);
+		brcmax_tbl_write(bx, BRCMAX_TBL_RFSEQ, 0x103 + c, 16,
+				 (e >> 24) & 0xffff);
+		brcmax_tbl_write(bx, BRCMAX_TBL_RFSEQ, 0x106 + c, 16,
+				 (e >> 40) & 0xff);
+		brcmax_tbl_write(bx, BRCMAX_TBL_RFSEQ, 0x17e + 16 * c, 16,
+				 g | g << 3 | g << 6);
+		brcmax_tbl_write(bx, BRCMAX_TBL_IQLOCAL, 0x63 + 4 * c, 16,
+				 e & 0xff);
+		brcmax_tbl_write(bx, BRCMAX_TBL_IQLOCAL, 0x73 + 4 * c, 16,
+				 e & 0xff);
+	}
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, stall);
+	return 0;
+}
+
+int brcmax_phy_init(struct brcmax *bx)
+{
+	const struct brcmax_fw_sect *st =
+		&bx->fw[bx->bw == BRCMAX_BW_80 ? BRCMAX_FW_SEQ_S1_80 :
+			bx->slice ? BRCMAX_FW_SEQ_S1 : BRCMAX_FW_SEQ_S0];
+	const struct brcmax_fw_sect *tbl = &bx->fw[BRCMAX_FW_SEQ_TBL];
+	int ret;
+
+	ret = brcmax_radio_pwron(bx) ?: brcmax_radio_rccal(bx);
+	if (ret)
+		return ret;
+	brcmax_radio_pll_pu(bx);
+
+	ret = brcmax_seq_run(bx, tbl->data, tbl->len) ?:
+	      brcmax_seq_run(bx, st->data, st->len);
+	if (ret)
+		return ret;
+	brcmax_radio_cal_apply(bx);
+
+	/* let the PLL settle after the new state, like the vendor driver */
+	msleep(20);
+	ret = brcmax_radio_vcocal(bx);
+	if (ret)
+		return ret;
+
+	ret = brcmax_rx_init(bx) ?: brcmax_c2c_sync(bx);
+	if (ret)
+		return ret;
+
+	ret = brcmax_txgain_fixed(bx, st, bx->chanspec);
+	if (ret)
+		return ret;
+	brcmax_tpc_chanspec(bx, bx->chanspec, brcmax_txgain_idx(bx->chanspec));
+
+	dev_info(&bx->core->dev,
+		 "PHY rev %u radio %#x rev %u, slice %u, chanspec %#x, rcal %#x rccal %#x, VCO cal done, RX ready\n",
+		 BRCMAX_PHY_REV, bx->radio_id, bx->radio_rev, bx->slice,
+		 bx->chanspec, bx->rcal, bx->rccal);
+	return 0;
+}
+
+/* PHY values of one chanspec, from vendor chanspec_setup_cmn() and friends */
+struct brcmax_chanval {
+	u16 rx_lo, rx_hi, rx_div;	/* RX farrow */
+	u16 tx_lo, tx_hi;		/* TX farrow */
+	u16 sfo[6];			/* 0x371..0x376 */
+	u16 tdsfo;			/* 0x1278 */
+};
+
+static void brcmax_chan_calc(u16 cs, struct brcmax_chanval *p)
+{
+	/* index: bw, + 4 on 5 GHz */
+	static const u8 tx_rate[8] = { 96, 48, 32, 16, 192, 96, 64, 28 };
+	static const u8 rx_rate[8] = { 96, 48, 28, 14, 192, 96, 64, 32 };
+	unsigned int bwi = FIELD_GET(CS_BW, cs) - 2, i;
+	unsigned int idx = bwi + (cs & CS_BAND_5G ? 4 : 0);
+	u32 fc = brcmax_cs_freq(cs), bw = 20 << bwi, x, f, a;
+	u64 y;
+
+	p->rx_div = rx_rate[idx] * bw;
+	x = (u32)div_u64((u64)fc << 25, p->rx_div) - 0x2000000 + 1;
+	p->rx_lo = (x >> 1) & 0xffff;
+	p->rx_hi = (x >> 17) & 0xff;
+
+	/* board NVRAM dacdiv10_2g = 1: lower DAC rate at 2.4 GHz 20 MHz */
+	a = idx ? tx_rate[idx] : 80;
+	y = (div_u64(((u64)bw << 27) * a, fc) + 1) >> 1;
+	p->tx_lo = (y >> 3) & 0xffff;
+	p->tx_hi = ((y >> 19) & 0xff) | ((y & 7) << 8);
+
+	for (i = 0; i < 3; i++) {
+		f = fc + 10 - 10 * i;
+		p->sfo[i] = (f * 4 + 5) / 10;
+		p->sfo[i + 3] = ((5 << 20) / f + 1) >> 1;
+	}
+
+	f = (p->rx_hi << 16 | p->rx_lo) + 0x1000000;
+	p->tdsfo = ((div_u64(1ULL << 39, f) + 1) >> 1) & 0x7fff;
+	if (bwi == BRCMAX_BW_80)
+		p->tdsfo |= BIT(15);
+}
+
+#define ACPHY_TXPWRCTRL_RST	BIT(12)
+#define ACPHY_RXFARROW_LO(c)	(0x19a + 7 * (c))
+#define ACPHY_RXFARROW_HI(c)	(0x19b + 7 * (c))
+#define ACPHY_RXFARROW_DIV(c)	(0x19c + 7 * (c))
+/* two TX farrow pairs per core: +4, cores at +0x200 */
+#define ACPHY_TXFARROW_HI(c, i)	(0x602 + 0x200 * (c) + 4 * (i))
+#define ACPHY_TXFARROW_LO(c, i)	(0x603 + 0x200 * (c) + 4 * (i))
+#define ACPHY_TXFARROW_CFG(c)	(0x601 + 0x200 * (c))
+#define ACPHY_SFO(i)		(0x371 + (i))
+#define ACPHY_CHAN_NUM		0x107d
+#define ACPHY_SB_CTL		0x30f
+#define  SB_CTL_SB		GENMASK(15, 14)
+#define ACPHY_BW40_CTL		0x164
+#define  BW40_CTL_UPPER		BIT(4)
+
+static void brcmax_phy_chan(struct brcmax *bx, u16 cs)
+{
+	unsigned int bwi = FIELD_GET(CS_BW, cs) - 2, sb = FIELD_GET(CS_SB, cs);
+	struct brcmax_chanval p;
+	unsigned int c, i;
+
+	brcmax_chan_calc(cs, &p);
+	brcmax_phy_mod(bx, ACPHY_TXPWRCTRL, ACPHY_TXPWRCTRL_RST,
+		       ACPHY_TXPWRCTRL_RST);
+	brcmax_phy_mod(bx, ACPHY_TXPWRCTRL, ACPHY_TXPWRCTRL_RST, 0);
+	brcmax_phy_write(bx, ACPHY_CHAN_NUM, FIELD_GET(CS_CHAN, cs));
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		brcmax_phy_write(bx, ACPHY_RXFARROW_LO(c), p.rx_lo);
+		brcmax_phy_write(bx, ACPHY_RXFARROW_HI(c), p.rx_hi);
+		brcmax_phy_write(bx, ACPHY_RXFARROW_DIV(c), p.rx_div);
+		for (i = 0; i < 2; i++) {
+			brcmax_phy_write(bx, ACPHY_TXFARROW_HI(c, i), p.tx_hi);
+			brcmax_phy_write(bx, ACPHY_TXFARROW_LO(c, i), p.tx_lo);
+		}
+		brcmax_phy_mod(bx, ACPHY_TXFARROW_CFG(c), BIT(0), BIT(0));
+	}
+	for (i = 0; i < ARRAY_SIZE(p.sfo); i++)
+		brcmax_phy_write(bx, ACPHY_SFO(i), p.sfo[i]);
+	brcmax_phy_mod(bx, ACPHY_SB_CTL, SB_CTL_SB,
+		       FIELD_PREP(SB_CTL_SB, bwi ? sb : 0));
+	brcmax_phy_mod(bx, ACPHY_BW40_CTL, BW40_CTL_UPPER,
+		       bwi == BRCMAX_BW_40 && sb ? BW40_CTL_UPPER : 0);
+	brcmax_phy_write(bx, ACPHY_TDSFO, p.tdsfo);
+}
+
+/*
+ * Change the channel inside the band and bandwidth of the slice, like
+ * vendor wlc_phy_chanspec_set_acphy() without bw or band change: no PHY
+ * reset and no replay, only the channel dependent values, then VCO cal
+ * and DC cal.
+ */
+int brcmax_set_chanspec(struct brcmax *bx, u16 cs)
+{
+	const struct brcmax_fw_sect *st =
+		&bx->fw[bx->bw == BRCMAX_BW_80 ? BRCMAX_FW_SEQ_S1_80 :
+			bx->slice ? BRCMAX_FW_SEQ_S1 : BRCMAX_FW_SEQ_S0];
+	bool enabled = bx->maccontrol & MCTL_EN_MAC;
+	u16 stall;
+	int ret, err;
+
+	lockdep_assert_held(&bx->lock);
+	if (cs == bx->chanspec)
+		return 0;
+	if (FIELD_GET(CS_BW, cs) != bx->bw + 2 ||
+	    !(cs & CS_BAND_5G) != !bx->slice)
+		return -EINVAL;
+	if (enabled) {
+		ret = brcmax_mac_suspend(bx);
+		if (ret)
+			return ret;
+	}
+
+	stall = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, BIT(0), BIT(0));
+	brcmax_stay_in_cs(bx, true);
+	brcmax_resetcca(bx);
+
+	ret = brcmax_radio_tune(bx, FIELD_GET(CS_CHAN, cs),
+				brcmax_cs_freq(cs));
+	if (ret)
+		goto out;
+	ret = brcmax_radio_vcocal(bx);
+	if (ret)
+		goto out;
+	brcmax_phy_chan(bx, cs);
+
+	brcmax_resetcca(bx);
+	ret = brcmax_dccal(bx);
+	if (ret == -ETIMEDOUT) {
+		dev_warn(&bx->core->dev, "DC cal incomplete, going on\n");
+		ret = 0;
+	}
+	if (ret)
+		goto out;
+	brcmax_resetcca(bx);
+	ret = brcmax_rfseq(bx, BRCMAX_RFSEQ_RESET2RX) ?: brcmax_c2c_sync(bx) ?:
+	      brcmax_txgain_fixed(bx, st, cs);
+	if (ret)
+		goto out;
+	brcmax_tpc_chanspec(bx, cs, brcmax_txgain_idx(cs));
+
+	bx->chanspec = cs;
+	brcmax_tx_chanspec(bx);
+out:
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, BIT(0), stall);
+	brcmax_stay_in_cs(bx, false);
+	if (enabled) {
+		err = brcmax_mac_enable(bx);
+		ret = ret ?: err;
+	}
+	if (!ret)
+		brcmax_tx_rate63(bx);
+	return ret;
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/radio20704.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/radio20704.c
new file mode 100644
index 000000000000..2d5ea1cfa639
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/radio20704.c
@@ -0,0 +1,636 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * 20704 radio of BCM47622: power-on, R-Cal, RC-Cal and VCO-Cal.
+ * Radio addresses are absolute: core 0 at 0x000, core 1 at 0x200,
+ * PLL and common blocks at 0x800.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/iopoll.h>
+#include <linux/math64.h>
+#include <linux/unaligned.h>
+
+#include "brcmax.h"
+
+#define R_CORE1			0x200
+
+#define R_RC_CODE0		0x049
+#define R_RC_CODE1		0x04a
+#define R_PU_CORE		0x056
+#define R_LOGEN_CORE		0x06a
+#define R_RC_CODE2		0x085
+#define R_TIA_CFG		0x0a3
+#define R_LOGEN_CFG0		0x1f1
+#define R_LOGEN_CFG1		0x1f2
+#define R_RCAL_CORE0		0x231
+#define R_RCCAL_CFG0		0x2ee
+#define R_RCCAL_CFG1		0x2ef
+#define R_RCCAL_CFG2		0x2f0
+#define R_RCCAL_CNT0		0x2f2
+#define R_RCCAL_STAT		0x2f3
+#define R_RCCAL_CNT1		0x2f4
+#define R_RCAL_CORE1		0x3e9
+#define R_BG_CFG0		0x80d
+#define R_BG_CFG1		0x80e
+#define R_BG_CFG2		0x80f
+#define R_BG_TRIM		0x812
+#define R_RCAL_CFG		0x813
+#define R_BG_OVR		0x815
+#define R_PLL_CFG0		0x818
+#define R_PLL_CFG1		0x825
+#define R_PLL_CFG2		0x827
+#define R_PLL_CFG3		0x829
+#define R_VCOCAL_START		0x82a
+#define R_PLL_CFG4		0x831
+#define R_PLL_CFG5		0x833
+#define R_PLL_CFG6		0x837
+#define R_RCAL_VAL1		0x83c
+#define R_RCAL_VAL0		0x83d
+#define R_PLL_PU		0x83e
+#define R_VCOCAL_DONE		0x840
+#define R_VCOCAL_CFG0		0x841
+#define R_VCOCAL_CFG1		0x84f
+#define R_VCOCAL_CFG2		0x85c
+#define R_PMU_VAL		0x87a
+#define R_PMU_OP		0x87b
+#define R_RCAL			0x87c
+#define R_PMU_STAT		0x882
+#define R_XTAL_CFG		0x884
+#define R_LOGEN_SEL0		0x88a
+#define R_PMU_CFG		0x88b
+#define R_LOGEN_SEL1		0x88c
+#define R_LOGEN_SEL2		0x9f6
+#define R_CLK_OVR		0x9f9
+#define R_XTAL_OVR		0x9fa
+
+#define RCAL_DONE		BIT(1)
+#define RCAL_CODE		GENMASK(7, 2)
+#define RCAL_DEFAULT		0x32
+#define PMU_PU_DONE		BIT(6)
+#define PMU_PU_VAL		GENMASK(5, 0)
+#define RCCAL_DEFAULT		0x10a4
+#define RCCAL_MIN		0x800		/* measured 0x1142-0x11a4 */
+#define RCCAL_MAX		0x2000
+#define RCCAL_CNT		GENMASK(12, 0)
+
+/* 47622 crystal, see hndpmu.c of the vendor GPL tree */
+#define BRCMAX_XTAL_HZ		50000000
+
+static void rset(struct brcmax *bx, u16 reg, u16 bits)
+{
+	brcmax_radio_mod(bx, reg, bits, bits);
+}
+
+static void rclr(struct brcmax *bx, u16 reg, u16 bits)
+{
+	brcmax_radio_mod(bx, reg, bits, 0);
+}
+
+/* PHY side of the radio power-on, around the radio defaults. */
+static void brcmax_radio_pwron_phy_pre(struct brcmax *bx)
+{
+	brcmax_phy_write(bx, 0x4728, 0);
+	brcmax_phy_write(bx, 0x4720, 0x3ff);
+	brcmax_phy_write(bx, 0x415, 0);
+	brcmax_phy_write(bx, 0x40e, 0);
+	brcmax_phy_write(bx, 0x40c, 0x2000);
+	brcmax_phy_write(bx, 0x408, 0);
+	brcmax_phy_write(bx, 0x417, 0);
+	brcmax_phy_write(bx, 0x416, 0xd);
+	brcmax_phy_write(bx, 0x408, 7);
+	fsleep(1000);
+	brcmax_phy_write(bx, 0x408, 6);
+}
+
+static void brcmax_radio_pwron_phy_post(struct brcmax *bx)
+{
+	brcmax_phy_write(bx, 0x417, 0xd);
+	brcmax_phy_write(bx, 0x408, 2);
+	brcmax_phy_write(bx, 0x4728, 0x180);
+	fsleep(1000);
+	brcmax_phy_write(bx, 0x417, 4);
+	brcmax_phy_write(bx, 0x4728, 0x80);
+	brcmax_phy_write(bx, 0x4720, 0x180);
+}
+
+/* LOGEN mode 0: both cores, normal (non-split) mode. */
+static void brcmax_radio_logen_mode(struct brcmax *bx)
+{
+	unsigned int c;
+
+	rset(bx, R_LOGEN_SEL1, BIT(2));
+	rset(bx, R_LOGEN_SEL2, BIT(14));
+	rset(bx, R_LOGEN_SEL0, BIT(0) | BIT(8) | BIT(1));
+	rclr(bx, R_LOGEN_SEL0, BIT(2));
+	for (c = 0; c < 2; c++) {
+		rset(bx, R_LOGEN_CFG0 + c * R_CORE1,
+		     BIT(14) | BIT(15) | BIT(1) | BIT(13));
+		rset(bx, R_LOGEN_CFG1 + c * R_CORE1,
+		     BIT(0) | BIT(6) | BIT(11) | BIT(12));
+	}
+}
+
+static void brcmax_radio_rcal_set(struct brcmax *bx, u16 code)
+{
+	brcmax_radio_mod(bx, R_RCAL_VAL0, 0x7f, code);
+	rclr(bx, R_BG_OVR, BIT(3));
+	brcmax_radio_mod(bx, R_RCAL_VAL1, 0x3f, code);
+	rset(bx, R_BG_OVR, BIT(4));
+}
+
+static void brcmax_radio_rcal(struct brcmax *bx)
+{
+	u16 v, code = RCAL_DEFAULT;
+	int ret;
+
+	rclr(bx, R_CLK_OVR, BIT(13));
+	rset(bx, R_CLK_OVR, BIT(13));
+	rset(bx, R_CLK_OVR, BIT(14));
+	rset(bx, R_RCAL_CORE0, BIT(8));
+	rset(bx, R_RCAL_CORE1, BIT(0));
+	rset(bx, R_RCAL_CFG, BIT(7));
+	rset(bx, R_RCAL, BIT(0));
+
+	ret = read_poll_timeout(brcmax_radio_read, v, v & RCAL_DONE, 1000,
+				100000, true, bx, R_RCAL);
+	if (ret) {
+		dev_warn(&bx->core->dev, "R-Cal timeout, use default\n");
+	} else {
+		code = FIELD_GET(RCAL_CODE, v);
+		if (code < 2 || code > 60)
+			code = RCAL_DEFAULT;
+	}
+	bx->rcal = code;
+	brcmax_radio_rcal_set(bx, code);
+
+	rclr(bx, R_RCAL_CORE0, BIT(8));
+	rclr(bx, R_RCAL_CORE1, BIT(0));
+	rclr(bx, R_RCAL_CFG, BIT(7));
+	rclr(bx, R_RCAL, BIT(0));
+	rclr(bx, R_CLK_OVR, BIT(14));
+	rclr(bx, R_CLK_OVR, BIT(13));
+}
+
+/*
+ * Radio power-on: defaults from the firmware file, band gap and PMU
+ * power-up, then R-Cal.
+ */
+int brcmax_radio_pwron(struct brcmax *bx)
+{
+	const struct brcmax_fw_sect *s = &bx->fw[BRCMAX_FW_SEQ_PWRON];
+	unsigned int c;
+	u16 v;
+	int ret;
+
+	brcmax_radio_pwron_phy_pre(bx);
+	ret = brcmax_seq_run(bx, s->data, s->len);
+	if (ret)
+		return ret;
+	brcmax_radio_mod(bx, R_PMU_CFG, 0x3f, 1);
+	brcmax_radio_logen_mode(bx);
+	for (c = 0; c < 2; c++) {
+		rset(bx, R_LOGEN_CFG1 + c * R_CORE1, BIT(5) | BIT(9));
+		rset(bx, R_TIA_CFG + c * R_CORE1, BIT(15));
+	}
+	brcmax_radio_pwron_phy_post(bx);
+
+	rset(bx, R_XTAL_CFG, BIT(3));
+	rset(bx, R_XTAL_OVR, BIT(8));
+	brcmax_radio_mod(bx, R_XTAL_OVR, 0x1e00, 0x1000);
+	udelay(1);
+
+	brcmax_radio_mod(bx, R_BG_CFG1, 0xfc0, 0);
+	brcmax_radio_mod(bx, R_BG_CFG1, 0x3, 1);
+	rclr(bx, R_BG_CFG0, 0x7ff);
+	brcmax_radio_mod(bx, R_BG_CFG2, 0x3, 0);
+	brcmax_radio_mod(bx, R_BG_CFG2, 0x300, 0x100);
+
+	rset(bx, R_CLK_OVR, BIT(13));
+	rset(bx, R_CLK_OVR, BIT(14));
+	brcmax_radio_rcal_set(bx, RCAL_DEFAULT);
+	rclr(bx, R_CLK_OVR, BIT(14));
+	rclr(bx, R_CLK_OVR, BIT(13));
+	brcmax_radio_mod(bx, R_PMU_CFG, 0x3f, 1);
+	rset(bx, R_CLK_OVR, BIT(13));
+
+	rclr(bx, R_PMU_OP, BIT(6) | BIT(3));
+	rset(bx, R_PMU_OP, BIT(1) | BIT(5));
+	rset(bx, R_BG_OVR, BIT(6));
+	fsleep(30);
+	rset(bx, R_BG_TRIM, BIT(14));
+	rclr(bx, R_BG_TRIM, BIT(14));
+	fsleep(30);
+	rset(bx, R_PMU_OP, BIT(0));
+	fsleep(25);
+
+	ret = read_poll_timeout(brcmax_radio_read, v, v & PMU_PU_DONE, 100,
+				10000, false, bx, R_PMU_STAT);
+	if (!ret)
+		brcmax_radio_mod(bx, R_PMU_VAL, PMU_PU_VAL, v & PMU_PU_VAL);
+	else
+		dev_warn(&bx->core->dev, "radio PU timeout (%#x)\n", v);
+	for (c = 0; c < 2; c++) {
+		rset(bx, R_PU_CORE + c * R_CORE1, BIT(0));
+		rset(bx, R_LOGEN_CORE + c * R_CORE1, BIT(7));
+	}
+
+	rset(bx, R_PMU_OP, BIT(6) | BIT(3));
+	rclr(bx, R_PMU_OP, BIT(1) | BIT(0));
+	brcmax_radio_rcal(bx);
+	return 0;
+}
+
+static s32 rccal_cnt(struct brcmax *bx, u16 reg)
+{
+	return sign_extend32(brcmax_radio_read(bx, reg) & RCCAL_CNT, 12);
+}
+
+/*
+ * One RC-Cal run. @cfg: 0x2ee[15:8], @ref: 0x2ef[12:0], @mode: 0x2f0[6:4].
+ * Gives the counter difference in @diff.
+ */
+static int brcmax_rccal_run(struct brcmax *bx, u16 cfg, u16 ref, u16 mode,
+			    s32 *diff)
+{
+	u16 v;
+	int ret;
+
+	brcmax_radio_mod(bx, R_RCCAL_CFG0, 0x30, 0x10);
+	brcmax_radio_mod(bx, R_RCCAL_CFG2, 0x70, mode << 4);
+	brcmax_radio_mod(bx, R_RCCAL_CFG0, 0xff00, cfg << 8);
+	brcmax_radio_mod(bx, R_RCCAL_CFG1, 0x1fff, ref);
+
+	rclr(bx, R_RCCAL_CFG2, BIT(0));
+	udelay(1);
+	rset(bx, R_RCCAL_CFG2, BIT(0));
+	fsleep(35);
+	rclr(bx, R_RCCAL_CFG0, BIT(0));
+	rset(bx, R_RCCAL_CFG0, BIT(0));
+
+	ret = read_poll_timeout(brcmax_radio_read, v, v & BIT(0), 100,
+				1000000, true, bx, R_RCCAL_STAT);
+	rclr(bx, R_RCCAL_CFG0, BIT(0));
+	if (!ret)
+		*diff = rccal_cnt(bx, R_RCCAL_CNT0) - rccal_cnt(bx, R_RCCAL_CNT1);
+	rclr(bx, R_RCCAL_CFG2, BIT(0));
+	return ret;
+}
+
+int brcmax_radio_rccal(struct brcmax *bx)
+{
+	const unsigned int xtal = BRCMAX_XTAL_HZ >> 12;
+	struct device *dev = &bx->core->dev;
+	unsigned int c;
+	u32 code = 0;
+	s32 diff;
+	int ret;
+
+	rset(bx, R_CLK_OVR, BIT(13));
+	ret = brcmax_rccal_run(bx, 0x1c, 0x22d, 4, &diff);
+	if (ret) {
+		rclr(bx, R_CLK_OVR, BIT(13));
+		dev_err(dev, "RC-Cal timeout\n");
+		return ret;
+	}
+	if (diff > 0)
+		code = 0x12430 * diff / xtal;
+	if (code < RCCAL_MIN || code > RCCAL_MAX) {
+		dev_warn(dev, "RC-Cal code %#x (diff %d) out of range, use %#x\n",
+			 code, diff, RCCAL_DEFAULT);
+		code = RCCAL_DEFAULT;
+	}
+	bx->rccal = code;
+	/* second run sets up the filter cal like the vendor, result unused */
+	if (brcmax_rccal_run(bx, 0x40, 0x10a, 1, &diff))
+		dev_warn(dev, "RC-Cal 2 timeout\n");
+
+	for (c = 0; c < 2; c++) {
+		brcmax_radio_write(bx, R_RC_CODE2 + c * R_CORE1, bx->rccal);
+		brcmax_radio_write(bx, R_RC_CODE0 + c * R_CORE1, bx->rccal);
+		brcmax_radio_write(bx, R_RC_CODE1 + c * R_CORE1, bx->rccal);
+	}
+	rclr(bx, R_CLK_OVR, BIT(13));
+	return 0;
+}
+
+/* PLL and LDO power-up bits after the cals. */
+void brcmax_radio_pll_pu(struct brcmax *bx)
+{
+	rset(bx, R_PLL_PU, BIT(5));
+	rset(bx, R_PLL_PU, BIT(4));
+	rset(bx, R_PLL_CFG6, BIT(5));
+	rset(bx, R_PLL_CFG6, BIT(4));
+	rset(bx, R_PLL_PU, BIT(10) | BIT(8) | BIT(9) | BIT(7));
+	rset(bx, R_PLL_CFG0, BIT(13));
+	rset(bx, R_PLL_CFG3, BIT(3) | BIT(1) | BIT(4));
+	rset(bx, R_PLL_CFG2, BIT(4));
+	rset(bx, R_PLL_CFG3, 0x1e00);
+	rset(bx, R_PLL_CFG4, BIT(3));
+	rset(bx, R_PLL_CFG1, BIT(0));
+	rset(bx, R_PLL_CFG5, BIT(2));
+	rset(bx, R_LOGEN_SEL2, BIT(15));
+}
+
+/* Restore the native cal results after the PHY state replay. */
+void brcmax_radio_cal_apply(struct brcmax *bx)
+{
+	unsigned int c;
+
+	rset(bx, R_CLK_OVR, BIT(13));
+	rset(bx, R_CLK_OVR, BIT(14));
+	brcmax_radio_rcal_set(bx, bx->rcal);
+	rclr(bx, R_CLK_OVR, BIT(14));
+	rclr(bx, R_CLK_OVR, BIT(13));
+	for (c = 0; c < 2; c++) {
+		brcmax_radio_write(bx, R_RC_CODE2 + c * R_CORE1, bx->rccal);
+		brcmax_radio_write(bx, R_RC_CODE0 + c * R_CORE1, bx->rccal);
+		brcmax_radio_write(bx, R_RC_CODE1 + c * R_CORE1, bx->rccal);
+	}
+}
+
+int brcmax_radio_vcocal(struct brcmax *bx)
+{
+	u16 v;
+	int ret;
+
+	rset(bx, R_CLK_OVR, BIT(15));
+	rset(bx, R_VCOCAL_CFG0, 0x300);
+	rclr(bx, R_VCOCAL_CFG1, 0x7ff);
+	rset(bx, R_VCOCAL_CFG2, BIT(0));
+	rset(bx, R_VCOCAL_CFG0, 0xc41);
+	rclr(bx, R_VCOCAL_CFG0, BIT(7));
+	fsleep(10);
+	rset(bx, R_VCOCAL_CFG0, BIT(7));
+	rclr(bx, R_VCOCAL_START, BIT(0));
+	fsleep(10);
+	rset(bx, R_VCOCAL_START, BIT(0));
+
+	ret = read_poll_timeout(brcmax_radio_read, v, v & BIT(0), 10, 1000,
+				true, bx, R_VCOCAL_DONE);
+
+	rclr(bx, R_VCOCAL_CFG2, BIT(0));
+	rset(bx, R_PLL_PU, BIT(6));
+	/*
+	 * The vendor driver starts the cal once more here and does not wait.
+	 * Done drops with the start bit and comes back after about 20 us, the
+	 * VCO codes are not valid before that. Waiting here with the clock
+	 * override on leaves a different PHY state, so do not wait.
+	 */
+	rclr(bx, R_VCOCAL_START, BIT(0));
+	rset(bx, R_VCOCAL_START, BIT(0));
+	rclr(bx, R_CLK_OVR, BIT(15));
+	if (ret)
+		dev_err(&bx->core->dev, "VCO cal timeout\n");
+	return ret;
+}
+
+/* PLL fields of one LO frequency, port of vendor wlc_phy_radio20704_pll_tune */
+enum {
+	PLL_81B_HI, PLL_81B_LO, PLL_81E, PLL_81F, PLL_821_HI, PLL_821_LO,
+	PLL_822_HI, PLL_822_LO, PLL_823, PLL_826_HI, PLL_826_LO, PLL_845,
+	PLL_847, PLL_848, PLL_849, PLL_84A, PLL_84B, PLL_84C, PLL_84D,
+	PLL_854, PLL_85A, PLL_NUM,
+};
+
+/* fixed-point helpers of the vendor math library */
+static u64 fp_mul(u64 a, u64 b, int nf1, int nf2, int nfr)
+{
+	int s = nf1 + nf2 - nfr;
+	u64 p = a * b;
+
+	return s ? (p + (1ULL << (s - 1))) >> s : p;
+}
+
+static u32 fp_div(u64 num, u32 den, int nfn, int nfd, int *nf)
+{
+	int s = min_t(u8, (u8)((64 - fls64(num)) - 1 - (32 - fls(den))),
+		      (u8)(nfd - nfn + 31));
+
+	*nf = (u8)(s + nfn - nfd);
+	return s < 64 ? (u32)div_u64(num << s, den) : 0;
+}
+
+static u32 fp_rnd32(u32 x, int n)
+{
+	if (n >= 32)
+		return 0;
+	return n ? (u32)(x + (1U << (n - 1))) >> n : x;
+}
+
+static u32 fp_divr(u64 num, u32 den, int nfn, int nfd, int k)
+{
+	int nf;
+	u32 q = fp_div(num, den, nfn, nfd, &nf);
+
+	return fp_rnd32(q, (u8)(nf - k));
+}
+
+/* (x - off) / den, clamped to 0..255 */
+static u16 fp_cd(s64 x, u32 den)
+{
+	int nf;
+	u32 q, v;
+
+	if (x < 1)
+		return 0;
+	q = fp_div(x, den, 16, 16, &nf);
+	v = fp_rnd32(q, nf);
+	if (v & BIT(31))
+		return 0;
+	return min(v, 255U);
+}
+
+static const u16 pll_lo_2g[] = { 2427, 2432, 2447, 2452, 2457, 2462, 2467, 2484 };
+static const u16 pll_lo_5g[] = { 4945, 5180, 5320, 5500, 5540, 5550, 5560, 5570,
+				 5580, 5620, 5630 };
+
+static bool pll_in(const u16 *l, unsigned int n, u32 f)
+{
+	while (n--)
+		if (l[n] == f)
+			return true;
+	return false;
+}
+
+#define PLL_XTAL	(50U << 24)	/* Q24 MHz */
+#define PLL_LBW		700
+
+/* returns the 0x9f6 bit 13 value */
+static bool brcmax_pll_calc(u32 freq, u16 *v)
+{
+	static const struct { u32 vco; u16 a, b; } kv[] = {
+		{ 0x64000000, 0xce4, 0xde4 }, { 0x6a400000, 0xaf0, 0xbf0 },
+		{ 0x70800000, 0x79e, 0x89e }, { 0x76c00000, 0x514, 0x614 },
+		{ 0x7d000000, 0x2ee, 0x3ee }, { ~0U, 0x190, 0x290 },
+	};
+	u32 k, vco, ref2, ndiv, t, a, x, v13, base, sl, l, q, r, z, dd, h;
+	u64 m, s, bc, d, g, aa;
+	unsigned int i;
+	bool b13;
+	int nf;
+
+	if (freq < 3000) {
+		b13 = !pll_in(pll_lo_2g, ARRAY_SIZE(pll_lo_2g), freq);
+		k = b13 ? 0xc0000000 : 0xaaaaaaaa;
+	} else {
+		b13 = pll_in(pll_lo_5g, ARRAY_SIZE(pll_lo_5g), freq);
+		k = b13 ? 0x60000000 : 0x55555555;
+	}
+	vco = fp_mul(freq, k, 0, 31, 19);
+	ref2 = PLL_XTAL << 1;
+	ndiv = fp_divr(vco, ref2, 19, 24, 21);
+	v[PLL_81E] = ndiv >> 16;
+	v[PLL_81F] = ndiv & 0xffff;
+
+	q = fp_div(freq, vco, 0, 19, &nf);
+	t = q >> (u8)(nf - 16);
+	a = fp_mul((u32)(t << 1), PLL_XTAL, 16, 24, 16);
+	v[PLL_847] = ((a - 1 + BIT(16)) >> 16) & 0xffff;
+	x = fp_divr(v[PLL_847], a, 0, 16, 16) - 0x10000;
+	v13 = (((u64)(u32)(x << 13)) + BIT(15)) >> 16 & 0xffff;
+	v[PLL_848] = v13;
+
+	for (i = 0; vco >= kv[i].vco; i++)
+		;
+	v[PLL_84C] = kv[i].a;
+	v[PLL_84D] = kv[i].b;
+
+	v[PLL_84A] = 0x3ce;
+	v[PLL_84B] = 50;
+	v[PLL_85A] = 40;
+	if (freq <= 3000) {
+		base = 2442;
+		v[PLL_854] = 3;
+		v[PLL_84A] = 0x3d9;
+		v[PLL_84B] = 39;
+		v[PLL_85A] = b13 ? 25 : 40;
+	} else if (freq <= 5249) {
+		base = 5070;
+		v[PLL_854] = 5;
+	} else if (freq <= 5499) {
+		base = 5370;
+		v[PLL_854] = 5;
+	} else {
+		base = 5700;
+		v[PLL_854] = 8;
+	}
+	v[PLL_849] = (base + (((((u64)base * v13) << 3) + BIT(15)) >> 16)) & 0xffff;
+	v[PLL_845] = freq;
+
+	/* loop filter */
+	aa = fp_mul(0x8f3060d2, PLL_LBW, 30, 0, 20);
+	bc = (u32)(fp_mul(0x225247cb, 9, 32, 0, 26) +
+		   fp_mul(0x45ec80c7, 1, 32, 0, 26));
+	d = (u32)fp_mul(0x2f4b6b, vco, 32, 19, 26);
+	g = (u32)fp_mul(d, (u32)fp_mul(d, d, 26, 26, 26), 26, 26, 26);
+	g = (u32)fp_mul(g, bc, 26, 26, 26);
+	h = fp_divr(ndiv, g, 21, 26, 16);
+	sl = fp_mul((u32)fp_mul(h, PLL_LBW, 16, 0, 16), 0x9d3e9d, 16, 32, 16);
+	sl = min(sl, 0x28000U);
+	l = fp_divr(fp_mul(0x9999999a, aa, 30, 20, 20), sl, 20, 16, 16);
+	m = fp_mul(l, h, 16, 16, 16);
+	q = fp_divr(fp_mul(sl, 1000000000, 16, 0, 0),
+		    (u32)fp_mul(h, (u32)fp_mul(aa, aa, 20, 20, 8), 16, 8, 8),
+		    0, 8, 16);
+	r = fp_divr(q, 9, 16, 0, 16);
+	s = fp_mul(m, 0x12000, 16, 16, 16);
+	v[PLL_823] = fp_cd((s64)(m - 0x1012e14), 0x11935c3);
+	v[PLL_826_LO] = fp_cd((s64)((s << 3) - 0x1012e14), 0x11935c3);
+	v[PLL_826_HI] = fp_cd((s64)(s - 0x1012e14), 0x11935c3);
+	v[PLL_821_HI] = fp_cd((s64)r - 0x3430c, 0x810d);
+	v[PLL_821_LO] = fp_cd((s64)fp_divr(q, 20, 16, 0, 16) - 0x7d1f9, 0x37b3);
+	z = fp_divr(q, 40, 16, 0, 16);
+	v[PLL_822_HI] = fp_cd((s64)z - 0x3e34d, 0x1c50);
+	v[PLL_822_LO] = fp_cd((s64)(z >> 1) - 0x1c3d0, 0xe2d);
+	dd = (u32)(fp_mul(0x1cfd2f, (u32)fp_mul(sl, sl, 16, 16, 16), 16, 16, 16) -
+		   0xd26b1 + fp_mul(0x6477333, sl, 16, 16, 16));
+	v[PLL_81B_LO] = (s32)dd < 0 ? 0 : min(fp_rnd32(dd, 22), 127U);
+	v[PLL_81B_HI] = min(fp_rnd32((u32)fp_mul((u32)fp_mul(0x10000, ref2, 16, 24, 16),
+						 0x147ae, 16, 16, 16), 16), 255U);
+	return b13;
+}
+
+static const struct {
+	u16 reg, mask;
+	u8 idx;
+} brcmax_pll_fields[] = {
+	{ 0x81b, 0xff00, PLL_81B_HI }, { 0x81b, 0x00fe, PLL_81B_LO },
+	{ 0x81e, 0xffff, PLL_81E }, { 0x81f, 0xffff, PLL_81F },
+	{ 0x821, 0xff00, PLL_821_HI }, { 0x821, 0x00ff, PLL_821_LO },
+	{ 0x822, 0xff00, PLL_822_HI }, { 0x822, 0x00ff, PLL_822_LO },
+	{ 0x823, 0x00ff, PLL_823 }, { 0x824, 0x00ff, PLL_823 },
+	{ 0x826, 0xff00, PLL_826_HI }, { 0x826, 0x00ff, PLL_826_LO },
+	{ 0x845, 0x1fff, PLL_845 }, { 0x847, 0x01ff, PLL_847 },
+	{ 0x848, 0x03ff, PLL_848 }, { 0x849, 0x3fff, PLL_849 },
+	{ 0x84a, 0x03ff, PLL_84A }, { 0x84b, 0x03ff, PLL_84B },
+	{ 0x84c, 0x0fff, PLL_84C }, { 0x84d, 0x0fff, PLL_84D },
+	{ 0x854, 0x003f, PLL_854 }, { 0x85a, 0x7fc0, PLL_85A },
+};
+
+/*
+ * Radio fields of the tune table bytes, the order differs per band. On
+ * 2.4 GHz the vendor clears 0x1c6/0x3c6 bits 6:3 again later (0 in all vendor
+ * dumps), so these two bytes are not used there (mask 0).
+ */
+static const struct {
+	u16 reg, mask;
+} brcmax_tune_fields[2][11] = {
+	{
+		{ 0x9f5, 0x000f }, { 0x06e, 0xf000 }, { 0x26e, 0xf000 },
+		{ 0x1f4, 0x000f }, { 0x3f4, 0x000f }, { 0x02d, 0x000f },
+		{ 0x22d, 0x000f }, { 0x1c6, 0 }, { 0x3c6, 0 },
+		{ 0x073, 0x0006 }, { 0x273, 0x0006 },
+	}, {
+		{ 0x9f5, 0x000f }, { 0x1f4, 0x000f }, { 0x3f4, 0x000f },
+		{ 0x06e, 0xf000 }, { 0x26e, 0xf000 }, { 0x073, 0x0006 },
+		{ 0x273, 0x0006 }, { 0x02d, 0x000f }, { 0x22d, 0x000f },
+		{ 0x1c6, 0x0078 }, { 0x3c6, 0x0078 },
+	},
+};
+
+#define R_PLL_LOMODE		0x9f6
+#define R_PLL_TUNE_EN		0x9fa
+
+static void rfield(struct brcmax *bx, u16 reg, u16 mask, u16 val)
+{
+	brcmax_radio_mod(bx, reg, mask, (val << __ffs(mask)) & mask);
+}
+
+/*
+ * Tune the radio to the center channel ch (freq in MHz): fields from the
+ * tune table of the firmware, then the PLL. A VCO cal must follow.
+ */
+int brcmax_radio_tune(struct brcmax *bx, unsigned int ch, u32 freq)
+{
+	const struct brcmax_fw_sect *t = &bx->fw[BRCMAX_FW_CHAN_S0 + bx->slice];
+	const u8 *e = NULL;
+	u16 v[PLL_NUM];
+	unsigned int i;
+	size_t off;
+	bool b13;
+
+	for (off = 0; off + BRCMAX_CHAN_LEN <= t->len; off += BRCMAX_CHAN_LEN)
+		if (get_unaligned_le16(t->data + off) == ch &&
+		    get_unaligned_le16(t->data + off + 2) == freq) {
+			e = t->data + off + 4;
+			break;
+		}
+	if (!e)
+		return -EINVAL;
+
+	for (i = 0; i < ARRAY_SIZE(brcmax_tune_fields[0]); i++)
+		if (brcmax_tune_fields[bx->slice][i].mask)
+			rfield(bx, brcmax_tune_fields[bx->slice][i].reg,
+			       brcmax_tune_fields[bx->slice][i].mask, e[i]);
+
+	b13 = brcmax_pll_calc(freq, v);
+	rset(bx, R_PLL_TUNE_EN, BIT(8));
+	rclr(bx, R_VCOCAL_START, BIT(2));
+	rfield(bx, R_PLL_LOMODE, BIT(13), b13);
+	for (i = 0; i < ARRAY_SIZE(brcmax_pll_fields); i++)
+		rfield(bx, brcmax_pll_fields[i].reg, brcmax_pll_fields[i].mask,
+		       v[brcmax_pll_fields[i].idx]);
+	rset(bx, R_PLL_LOMODE, BIT(14) | BIT(15));
+	return 0;
+}
-- 
2.56.1

