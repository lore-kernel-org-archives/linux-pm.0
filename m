Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161696;
	b=Dq3m6VGn41faiRtM5GSy3XOfRZhFmJDho6e/G+0r5UGrfjvSc83aIqX7XxrnHjn+ZtTS
	 IMYjyOmbpQU2/5Hp5EJDIUdVrfJToxdF0aLFlrKybffNfCsc3f8/DW1nEuYd/Tu0J7zM3
	 n1WhIz2L0UPvXPj0NJPlCVVdlDkI7XJ42BuIFTIWdiGx7Q+rGrQzTVxfgkawgN+CqiFpB
	 W3uyEFuaIskP9uXjs1mKCL1EJOt/Xre+L6FysMv0Bmutlgy6WlatPA3Mo0hdJlcfw4wlO
	 IugJXw8Ws7sC9b/6UBUP9fFBhQSjovXQ4TTvMbxDVL0fxDeun28mriHsoJQ4UYHQawA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qta+MLfr+aEG0neNldArliVmONFJWvLWZEwf7wA9wFM=;
	b=GVKwstLXGJ6KhTAYxIyplVthEONupwS3F4GFBE5XBg2xsCiFYfzgd7sQjE7YCOZWN55P
	 E+I4ZqLBbpBd/1Sxw9ZEeNMSeejgRVmgAuk7zPX5hr8uy6lcwl5OrrYGrdL7EoNbolTB3
	 c3q/l5rm148Uz8nLaX1HW76XrifHduhYKMQLuImxuODvNcLo/QupXtPrJq3vCigQMaBAv
	 wWeBSVNlb/YJ0yj9DIyQlUecR0wR5sohD/dNz2da6zVroDuPNbRi9rxBJ8sdGwRTMlXcM
	 NIR3mhwCRdTiyO8GOadRY+QU0o9naULGn4N0To34Q0tbrlsoXnukf690u7VcTBkzG+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/Vz75fC";
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00293606A33C
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00293606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/Vz75fC
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5552e47aa3so311141366b.3
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161693; x=1797766493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qta+MLfr+aEG0neNldArliVmONFJWvLWZEwf7wA9wFM=;
        b=v/Vz75fCdVlMFUR2wxFzlYsWlSJzFdD++HpoEdMmL8hnuxW5rdu+HrUmS81TvYhTn2
         1MV6oeOywmRQvQbSpPuhUVRevaGGasQZRNqFx46RI+Nd+SmevlEVBrHKGH8yaHb/u4P3
         Jk/uXl2YT5opY26lPNY0UpdQOQY59tkKjKPHA6hHIAszZjftEdBTjOgxjEYEEK7Yd02v
         qEwuiG/Hd6hiJMJEEA2TcuvAlWOoTCB6Cxm4KVirDe+inP7LCnALNuZkbtoZoOZusVuG
         Rc1biri2/toWOxzd/Zn4Y5/3YhDOvEJB3KBT/iQtlgudxDQPehYnqm0cotQ3KozObp1c
         VelA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161693; x=1797766493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qta+MLfr+aEG0neNldArliVmONFJWvLWZEwf7wA9wFM=;
        b=ftdfXxkX0dm58s1LCUMoTax78p4DtewxMgt9nD5/WW1+Ow3iJMv4GCA76JKvVAzsEL
         XYNisDw72JwZ1xH87iyiY3/1yXHP7tSXPx3K+R8YzUppgaIbnHqvjmZKsAkZlTXFVOKb
         3RG4TVgU993InzvGuk3e8btBiYQJZec8llwxFvIXUj8Z//sKKqsprrlojr17jx8KCR3s
         z+CCACIaPK3tESX7PTthYuZNbWWnFZyjEIoUEPTPu34KkUsoH1zSF3BzHkBaVZ+4U9BF
         jKxfD7icLGocRP5BKBozLFRP2RQuRb1IK031JmoelQ9te5LyN+kRi3CLwKmc/xGzDNeY
         pzzQ==
X-Forwarded-Encrypted: i=1; AL+hErGV6mMj6FhA9D2Hoe+mhVlOOw7aYKe6CRkTYWvRgCekDOc1tAHS1J7F0mQsLxZHr5ZAs3e0EYewtw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+0aSBbWG6glqhSu2FYEupxLdTPbyxvt7+wmnH9O+6cMmJ8sbAh
	IKQYGM4rMZMDOsBIaSHYhmwDOaq7mUvtQjpSlHWaWxLoL3rdGQcG8oLP
X-Gm-Gg: AZFdTZcYcaM/U8VrWYn3ToeLsiSSi8zJr6/DRVL/Kp+jWjZZBSbJWSHPdkRcSQu6DV4
	z6hv29zMwTzbfn4f+FsE9IyJOWNJ8uCayJJQ+ivtStwvGgwbmYpg2dNXwe/Up4nbDoZzd1fsgVn
	67YnMJOAxeBNv7gbpAhmFSeHcHsla45iM3zuPWvDJWNnAORvNSQ3FQPE7XC8Xh3FPaiUZyt9HjH
	UeDG44sliE9igfsr9bJHONpAwXPrCKO2jCG0RS+ja7CU0+BDZLMDaH2tzrCuo7haM56qkFXAVqC
	Go1TNKbQBOSpt5HIxJJXPVNQ/mRbUXyWc6hbG5jaPRmh83BfFtz+AbNhP4VVFTt4tiuR+PoHyN/
	6v6GaUYBWmyLRHmYwisSYMoRpea6yFD8Zq2pBC9ZI38PkXgmaJJGJK+hykBZ2rSZBlrzOcgaSwd
	5nNkpKO8rXLs6Gs7oRduJKDOJhnGY7P5bXauMbBOnrxkj8r9SIRKoAmXUWrkQJ+KLFuSdJKHyWV
	fnjVkeZp6Tw7+bFTYJwsIJcV4MzVWt3dJKL+9izNM5Bg5o+DT5palrTnebNc1kX1oImekYunrRR
	lQUaQYA73Nc/iUXQadtCcmLWbg==
X-Received: by 2002:a17:907:d94:b0:c54:1824:8ee9 with SMTP id a640c23a62f3a-c55edb1aa34mr226172566b.14.1797161693381;
        Sun, 13 Dec 2026 03:34:53 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681413sm57931066b.12.2026.12.13.03.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:52 -0800 (PST)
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
Subject: [RFC PATCH 20/25] wifi: brcmax: add TX power control
Date: Sun, 13 Dec 2026 12:33:55 +0100
Message-ID: <20261213113411.2139181-21-wafgo01@gmail.com>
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

Use the hardware TX power loop of the PHY: TSSI to power table from
the board PA parameters, idle TSSI per channel and a per chain target
from the mac80211 power limit.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../wireless/broadcom/brcm80211/brcmax/tpc.c  | 457 ++++++++++++++++++
 1 file changed, 457 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c
new file mode 100644
index 000000000000..2029b3900e52
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/tpc.c
@@ -0,0 +1,457 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * TX power control like the vendor: the hardware loop picks the TX gain index
+ * per frame, so that the power it estimates from the TSSI meets the target.
+ * The est-power table comes from the board PA parameters (firmware section
+ * PAPARAMS), the idle TSSI is measured at every channel set. Without the
+ * section the gain index stays fixed (phy_ac.c).
+ *
+ * PAPARAMS, signed 16 bit: per core pa2ga, pa2g40a, pa2g20ccka (a, b, c, d
+ * each), per core pa5ga, pa5g40a, pa5g80a (5 subbands of a, b, c, d each),
+ * then the antenna gain in qdB for 2.4 and 5 GHz.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/unaligned.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define PA_2G(c, curve)		(((c) * 3 + (curve)) * 4)
+#define PA_5G(c, curve, sb)	(24 + ((c) * 3 + (curve)) * 20 + (sb) * 4)
+#define PA_AG(band5g)		(144 + (band5g))
+
+#define TBL_ESTPWR(c)		((c) ? 0x60 : 0x40)
+#define TBL_TPC_71		0x71
+#define TBL_IQLOCAL		0x32
+#define ESTPWR_N		128
+#define TPC71_N			64
+
+#define BRCMAX_TPC_MAX		114	/* board limit maxp*, 28.5 dBm */
+#define BRCMAX_TPC_MIN		20	/* 5 dBm */
+#define BRCMAX_NCHAIN_QDB	12	/* two TX chains: 3 dB */
+
+/* per core registers: core 1 at +0x200, also in the radio */
+#define CORE(r, c)		((r) + 0x200 * (c))
+#define ACPHY_TPC_IDX(c)	CORE(0x640, c)
+#define  TPC_IDX_CUR		GENMASK(14, 8)
+#define ACPHY_TPC_BASE(c)	CORE(0x644, c)
+#define  TPC_BASE_IDX		GENMASK(6, 0)
+#define ACPHY_TPC_IDLE(c)	CORE(0x645, c)
+#define ACPHY_TPC_TARGET(c)	CORE(0x646, c)
+#define ACPHY_TPC_TSSI(c)	CORE(0x648, c)
+#define ACPHY_TPC_IDLE2(c)	CORE(0x64c, c)
+#define ACPHY_TPC_IDLE3(c)	CORE(0x6b6, c)
+#define ACPHY_TSSI_TRIG(c)	CORE(0x6b4, c)
+#define ACPHY_TXPWR_OVR(c)	CORE(0x678, c)
+#define  TXPWR_OVR_IDX		BIT(2)
+#define ACPHY_TPC_SET		BIT(14)
+#define ACPHY_TPC_LATCH		BIT(12)
+#define TSSI_MASK		GENMASK(9, 0)
+
+#define ACPHY_STALL_FORCE	BIT(0)
+
+static const s16 *brcmax_pa(struct brcmax *bx)
+{
+	return (const s16 *)bx->fw[BRCMAX_FW_PAPARAMS].data;
+}
+
+static s16 brcmax_pa_get(struct brcmax *bx, unsigned int i)
+{
+	return get_unaligned_le16(brcmax_pa(bx) + i);
+}
+
+/* subband of the PA parameters from the center frequency, re/m17-tpc.md */
+static unsigned int brcmax_pa_subband(u32 fc)
+{
+	if (fc < 5250)
+		return 0;
+	if (fc < 5500)
+		return 1;
+	if (fc < 5600)
+		return 2;
+	if (fc < 5745)
+		return 3;
+	return 4;
+}
+
+/* est power in qdBm at LUT index i, vendor fit type 0 */
+static u8 brcmax_estpwr(s32 a, s32 b, s32 c, s32 d, s32 i)
+{
+	s32 est = ((i * b) / 2 + (a << 7) + (i * i * c) / 128 +
+		   (i * d) / (i - 128)) >> 13;
+
+	return clamp(est, 0, 127);
+}
+
+/* tables 0x40 / 0x60: three curves per entry, as vendor pwr_setup_srom12 */
+static void brcmax_tpc_lut(struct brcmax *bx, u16 cs)
+{
+	bool g5 = cs & CS_BAND_5G;
+	unsigned int sb = 0, c, k, i, base[3];
+	u32 fc = 5000 + 5 * FIELD_GET(CS_CHAN, cs);
+	u32 e;
+
+	if (g5)
+		sb = brcmax_pa_subband(fc);
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		for (k = 0; k < 3; k++)
+			base[k] = g5 ? PA_5G(c, k, sb) : PA_2G(c, k);
+		for (i = 0; i < ESTPWR_N; i++) {
+			e = 0;
+			for (k = 0; k < 3; k++)
+				e |= brcmax_estpwr(brcmax_pa_get(bx, base[k]),
+						   brcmax_pa_get(bx, base[k] + 1),
+						   brcmax_pa_get(bx, base[k] + 2),
+						   brcmax_pa_get(bx, base[k] + 3),
+						   i) << (8 * k);
+			brcmax_tbl_write(bx, TBL_ESTPWR(c), i, 32, e);
+		}
+	}
+	for (i = 0; i < TPC71_N; i++)
+		brcmax_tbl_write(bx, TBL_TPC_71, i, 32, 0);
+}
+
+/* vendor txpwrctrl_enable_acphy() without the saved index handling */
+static void brcmax_tpc_on(struct brcmax *bx, bool on)
+{
+	unsigned int c;
+
+	brcmax_phy_mod(bx, ACPHY_TXPWRCTRL, TXPWRCTRL_EN,
+		       on ? TXPWRCTRL_EN : 0);
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_phy_mod(bx, ACPHY_TXPWR_OVR(c), TXPWR_OVR_IDX,
+			       on ? 0 : TXPWR_OVR_IDX);
+}
+
+/* TSSI path in PHY and radio, vendor tssi_loopback_path_setup(pi, 0) */
+static void brcmax_tssi_path(struct brcmax *bx, bool g5)
+{
+	unsigned int c;
+
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		brcmax_phy_mod(bx, 0x72, BIT(2), BIT(2));
+		brcmax_phy_mod(bx, 0x72, BIT(2), 0);
+		brcmax_phy_mod(bx, 0x168, BIT(2), 0);
+		brcmax_phy_mod(bx, 0x1a5, 0xc, 0);
+		brcmax_phy_mod(bx, 0x1a5, BIT(0), BIT(0));
+		brcmax_phy_mod(bx, CORE(0x727, c), BIT(2), BIT(2));
+		brcmax_phy_mod(bx, CORE(0x73c, c), BIT(4), 0);
+		brcmax_phy_mod(bx, CORE(0x727, c), BIT(2), 0);
+	}
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		brcmax_radio_mod(bx, CORE(0x63, c), 0x1, 0x1);
+		brcmax_radio_mod(bx, CORE(0x5a, c), 0xf0, g5 ? 0x30 : 0x10);
+		brcmax_radio_mod(bx, CORE(0x5a, c), 0x4, 0x4);
+		brcmax_radio_mod(bx, CORE(0x5a, c), 0x1, 0);
+		brcmax_radio_mod(bx, CORE(0x60, c), 0x3c0, 0);
+		brcmax_radio_mod(bx, CORE(0x5a, c), 0x2, 0);
+		brcmax_radio_mod(bx, CORE(0x60, c), 0x2, 0);
+		brcmax_radio_mod(bx, CORE(0x60, c), 0x1, 0x1);
+		brcmax_radio_mod(bx, CORE(0x52, c), 0x2, 0x2);
+		brcmax_radio_mod(bx, CORE(0x51, c), 0x70, 0x20);
+		brcmax_radio_mod(bx, CORE(0x52, c), 0x1, 0x1);
+		brcmax_radio_mod(bx, CORE(0x51, c), 0x1, 0x1);
+		brcmax_radio_mod(bx, CORE(0x50, c), 0x2, 0x2);
+		brcmax_radio_mod(bx, CORE(0x4e, c), 0x1, 0x1);
+		brcmax_radio_mod(bx, CORE(0x50, c), 0x4, 0);
+		brcmax_radio_mod(bx, CORE(0x4e, c), 0x700, 0x700);
+		brcmax_radio_mod(bx, CORE(0x50, c), 0x1, 0);
+		brcmax_radio_write(bx, CORE(0x4f, c), 0);
+		brcmax_radio_mod(bx, CORE(0x50, c), 0x8, 0x8);
+		brcmax_radio_mod(bx, CORE(0x4e, c), 0xe, 0x4);
+		brcmax_radio_mod(bx, CORE(0x5a, c), 0x300, 0);
+		brcmax_radio_mod(bx, CORE(0x5b, c), 0x3, 0x3);
+		brcmax_radio_mod(bx, CORE(0x5d, c), 0xf, 0x7);
+		brcmax_radio_mod(bx, CORE(0x61, c), 0x8, 0);
+		brcmax_radio_mod(bx, CORE(0x63, c), 0x2, 0x2);
+		brcmax_radio_mod(bx, CORE(0x61, c), 0x4, 0x4);
+		brcmax_radio_mod(bx, CORE(0x61, c), 0x2, 0);
+		brcmax_radio_mod(bx, CORE(0x61, c), 0x1, 0x1);
+		brcmax_radio_mod(bx, CORE(0x62, c), 0xfc0, 0x500);
+		brcmax_radio_mod(bx, CORE(0x62, c), 0x3f, 0x14);
+		brcmax_radio_mod(bx, CORE(0x44, c), 0xf0, 0);
+	}
+}
+
+static void brcmax_tbl_write_stalled(struct brcmax *bx, u16 id, u16 off,
+				     u16 val)
+{
+	u16 stall = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, ACPHY_STALL_DIS);
+	brcmax_tbl_write(bx, id, off, 16, val);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, stall);
+}
+
+/* one ADC reset pulse on both cores, vendor pulse_adc_reset_acphy() */
+static void brcmax_adc_reset(struct brcmax *bx)
+{
+	static const struct { u16 reg, bits; } p[] = {
+		{ 0x739, 0x80 }, { 0x73a, 0x80 }, { 0x725, 0x204 },
+	};
+	u16 save[BRCMAX_NCORES][ARRAY_SIZE(p)];
+	unsigned int c, i;
+
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		for (i = 0; i < ARRAY_SIZE(p); i++) {
+			save[c][i] = brcmax_phy_read(bx, CORE(p[i].reg, c));
+			brcmax_phy_write(bx, CORE(p[i].reg, c),
+					 save[c][i] | p[i].bits);
+		}
+	udelay(1);
+	for (c = BRCMAX_NCORES; c-- > 0;)
+		for (i = ARRAY_SIZE(p); i-- > 0;)
+			brcmax_phy_write(bx, CORE(p[i].reg, c), save[c][i]);
+	udelay(1);
+}
+
+/* mean of 8 TSSI samples of core c, signed, vendor poll_samps_acphy() */
+static s16 brcmax_tssi_poll(struct brcmax *bx, unsigned int c)
+{
+	int i, sum = 0;
+	u16 old, v, s;
+
+	brcmax_adc_reset(bx);
+	usleep_range(100, 150);
+	for (i = 0; i < 8; i++) {
+		old = brcmax_phy_read(bx, 0x395) & BIT(2);
+		brcmax_phy_mod(bx, 0x395, BIT(2), BIT(2));
+		v = brcmax_phy_read(bx, 0x393);
+		brcmax_phy_write(bx, 0x394, (16 + c) | 0x100);
+		brcmax_phy_write(bx, 0x393, v | 0x8000);
+		brcmax_phy_mod(bx, ACPHY_TSSI_TRIG(c), BIT(0), BIT(0));
+		usleep_range(50, 60);
+		brcmax_phy_mod(bx, ACPHY_TSSI_TRIG(c), BIT(0), 0);
+		s = brcmax_phy_read(bx, ACPHY_TPC_TSSI(c)) & TSSI_MASK;
+		brcmax_phy_mod(bx, 0x395, BIT(2), old);
+		sum += sign_extend32(s, 9);
+	}
+	return sum >> 3;
+}
+
+/* low rate ADC mode of rev 51, vendor low_rate_adc_enable_acphy() */
+static void brcmax_low_rate_adc(struct brcmax *bx, bool on)
+{
+	static const u16 regs[] = { 0x1632, 0x1653, 0x1832, 0x1853 };
+	unsigned int i;
+
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_FORCE,
+		       ACPHY_STALL_FORCE);
+	for (i = 0; i < ARRAY_SIZE(regs); i++)
+		brcmax_phy_mod(bx, regs[i], BIT(0), on ? BIT(0) : 0);
+	brcmax_phy_mod(bx, 0x175, BIT(12), on ? BIT(12) : 0);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_FORCE, 0);
+}
+
+/* vendor radio20704_afe_div_ratio(1) */
+static void brcmax_afe_div(struct brcmax *bx, unsigned int bw)
+{
+	static const u16 ab[3][2] = {
+		{ 0x3000, 0x6000 }, { 0x1800, 0x3000 }, { 0x1000, 0x2000 },
+	};
+	unsigned int c;
+	u16 o88, o02;
+
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		o88 = brcmax_radio_read(bx, CORE(0x88, c));
+		o02 = brcmax_radio_read(bx, CORE(0x02, c));
+		brcmax_radio_mod(bx, CORE(0x02, c), BIT(0), 0);
+		brcmax_radio_mod(bx, CORE(0x94, c), 0x3f8, 0x10);
+		brcmax_radio_mod(bx, CORE(0x94, c), 0xfc00, ab[bw][0]);
+		brcmax_radio_mod(bx, CORE(0x93, c), 0x3f8, 0x10);
+		brcmax_radio_mod(bx, CORE(0x93, c), 0xfc00, ab[bw][1]);
+		brcmax_radio_write(bx, CORE(0x88, c), o88 | 0x78);
+		brcmax_radio_write(bx, CORE(0x02, c), o02);
+	}
+}
+
+/* Idle TSSI of core c with a zero tone, vendor poll_samps_WAR_acphy() */
+static int brcmax_idle_tssi_core(struct brcmax *bx, unsigned int c,
+				 unsigned int bw, s16 *idle)
+{
+	static const u16 sreg[] = { 0x747, 0x732, 0x733, 0x734, 0x722, 0x727,
+				    0x73c };
+	static const u16 rreg[] = { 0x88, 0x94, 0x93 };
+	u16 s19e, s40f, s394, s393;
+	u16 bbm[BRCMAX_NCORES][2], sv[BRCMAX_NCORES][ARRAY_SIZE(sreg)];
+	u16 rv[BRCMAX_NCORES][ARRAY_SIZE(rreg)];
+	unsigned int k, i;
+	int ret;
+
+	s19e = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+	s40f = brcmax_phy_read(bx, 0x40f);
+	s394 = brcmax_phy_read(bx, 0x394);
+	s393 = brcmax_phy_read(bx, 0x393);
+	brcmax_phy_mod(bx, 0x40f, BIT(9), 0);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, ACPHY_STALL_DIS);
+	for (k = 0; k < BRCMAX_NCORES; k++) {
+		bbm[k][0] = brcmax_tbl_read(bx, TBL_IQLOCAL, 0x63 + 4 * k, 16);
+		bbm[k][1] = brcmax_tbl_read(bx, TBL_IQLOCAL, 0x73 + 4 * k, 16);
+		for (i = 0; i < ARRAY_SIZE(sreg); i++)
+			sv[k][i] = brcmax_phy_read(bx, CORE(sreg[i], k));
+	}
+	brcmax_low_rate_adc(bx, false);
+	brcmax_phy_mod(bx, 0x72, BIT(2), BIT(2));
+	for (k = 0; k < BRCMAX_NCORES; k++)
+		for (i = 0; i < ARRAY_SIZE(rreg); i++)
+			rv[k][i] = brcmax_radio_read(bx, CORE(rreg[i], k));
+	brcmax_afe_div(bx, bw);
+	brcmax_resetcca(bx);
+	for (k = 0; k < BRCMAX_NCORES; k++) {
+		brcmax_phy_write(bx, CORE(0x732, k), 0);
+		brcmax_phy_write(bx, CORE(0x733, k), 0);
+		brcmax_phy_write(bx, CORE(0x747, k), 0);
+		brcmax_phy_mod(bx, CORE(0x734, k), 0x38, 0);
+		brcmax_phy_mod(bx, CORE(0x722, k), BIT(0), BIT(0));
+		brcmax_phy_mod(bx, CORE(0x722, k), BIT(3), BIT(3));
+		brcmax_tbl_write_stalled(bx, TBL_IQLOCAL, 0x63 + 4 * k, 0);
+		brcmax_tbl_write_stalled(bx, TBL_IQLOCAL, 0x73 + 4 * k, 0);
+	}
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS,
+		       s19e & ACPHY_STALL_DIS);
+	usleep_range(100, 150);
+
+	/* zero tone (bbmult is 0), vendor tx_tone_acphy(2000 kHz, max_val 0) */
+	ret = brcmax_tx_tone(bx, 2000, 0);
+	if (!ret) {
+		usleep_range(100, 150);
+		*idle = brcmax_tssi_poll(bx, c);
+		ret = brcmax_tx_tone_stop(bx);
+	}
+
+	brcmax_low_rate_adc(bx, true);
+	for (k = 0; k < BRCMAX_NCORES; k++)
+		for (i = 0; i < ARRAY_SIZE(rreg); i++)
+			brcmax_radio_write(bx, CORE(rreg[i], k), rv[k][i]);
+	brcmax_phy_mod(bx, 0x72, BIT(2), 0);
+	brcmax_resetcca(bx);
+	for (k = 0; k < BRCMAX_NCORES; k++) {
+		for (i = 0; i < ARRAY_SIZE(sreg); i++)
+			brcmax_phy_write(bx, CORE(sreg[i], k), sv[k][i]);
+		brcmax_tbl_write_stalled(bx, TBL_IQLOCAL, 0x63 + 4 * k,
+					 bbm[k][0]);
+		brcmax_tbl_write_stalled(bx, TBL_IQLOCAL, 0x73 + 4 * k,
+					 bbm[k][1]);
+	}
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, ACPHY_STALL_DIS);
+	brcmax_phy_write(bx, 0x394, s394);
+	brcmax_phy_write(bx, 0x393, s393);
+	brcmax_phy_mod(bx, 0x40f, BIT(9), s40f & BIT(9));
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS,
+		       s19e & ACPHY_STALL_DIS);
+	return ret;
+}
+
+/* vendor txpwrctrl_idle_tssi_meas_acphy() */
+static int brcmax_idle_tssi(struct brcmax *bx, u16 cs)
+{
+	unsigned int c, bw = FIELD_GET(CS_BW, cs) - 2;
+	bool g5 = cs & CS_BAND_5G;
+	u16 o5ab, o1aa, o401, v;
+	int ret = 0;
+	s16 idle;
+
+	brcmax_stay_in_cs(bx, true);
+	brcmax_phy_mod(bx, 0x7ce, BIT(7), BIT(7));
+	brcmax_phy_mod(bx, 0x9ce, BIT(7), BIT(7));
+	o5ab = brcmax_phy_read(bx, 0x5ab);
+	brcmax_phy_mod(bx, 0x5ab, BIT(14) | BIT(15), BIT(14) | BIT(15));
+	brcmax_tssi_path(bx, g5);
+	brcmax_phy_mod(bx, 0x1a5, BIT(0), BIT(0));
+	o1aa = brcmax_phy_read(bx, 0x1aa);
+	v = brcmax_phy_read(bx, 0x1a5);
+	brcmax_phy_mod(bx, 0x1aa, 0x6000, ((v >> 2) & 3) << 13);
+	brcmax_phy_write(bx, 0x5ab, o5ab);
+	o401 = brcmax_phy_read(bx, 0x401);
+	brcmax_phy_mod(bx, 0x401, 0xf00f, 0x3003);
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		ret = brcmax_idle_tssi_core(bx, c, bw, &idle);
+		if (ret)
+			break;
+		bx->idle_tssi[c] = idle;
+		brcmax_phy_mod(bx, ACPHY_TPC_IDLE(c), TSSI_MASK, idle & TSSI_MASK);
+		brcmax_phy_mod(bx, ACPHY_TPC_IDLE2(c), TSSI_MASK,
+			       idle & TSSI_MASK);
+		brcmax_phy_mod(bx, ACPHY_TPC_IDLE3(c), TSSI_MASK,
+			       idle & TSSI_MASK);
+	}
+	brcmax_phy_write(bx, 0x401, o401);
+	brcmax_phy_mod(bx, 0x1a5, BIT(0), 0);
+	brcmax_phy_write(bx, 0x1aa, o1aa);
+	brcmax_phy_mod(bx, 0x7ce, BIT(7), 0);
+	brcmax_phy_mod(bx, 0x9ce, BIT(7), 0);
+	brcmax_stay_in_cs(bx, false);
+	return ret;
+}
+
+/* start index of the loop, vendor txpwrctrl_set_baseindex() */
+static void brcmax_tpc_base(struct brcmax *bx, unsigned int c, u16 idx)
+{
+	u16 o70 = brcmax_phy_read(bx, ACPHY_TXPWRCTRL);
+	u16 ctl = brcmax_r16(bx, D11_PHY_CTL);
+
+	brcmax_phy_mod(bx, ACPHY_TPC_BASE(c), TPC_BASE_IDX, idx);
+	brcmax_w16(bx, D11_PHY_CTL, ctl | PHY_CTL_FORCE_CLK);
+	brcmax_phy_mod(bx, ACPHY_TXPWRCTRL,
+		       BIT(15) | ACPHY_TPC_SET | ACPHY_TPC_LATCH,
+		       ACPHY_TPC_SET | ACPHY_TPC_LATCH);
+	udelay(2);
+	brcmax_phy_mod(bx, ACPHY_TXPWRCTRL, ACPHY_TPC_LATCH, 0);
+	brcmax_phy_write(bx, ACPHY_TXPWRCTRL, o70);
+	brcmax_w16(bx, D11_PHY_CTL, ctl);
+}
+
+/*
+ * bx->lock held. Per chain target in qdBm from the mac80211 limit (EIRP,
+ * dBm): minus the antenna gain and 3 dB for the two chains.
+ */
+void brcmax_tpc_target(struct brcmax *bx)
+{
+	unsigned int c;
+	int t;
+
+	lockdep_assert_held(&bx->lock);
+	if (!bx->tpc_on)
+		return;
+	t = 4 * bx->txpower - bx->tpc_ag - BRCMAX_NCHAIN_QDB;
+	t = clamp(t, BRCMAX_TPC_MIN, BRCMAX_TPC_MAX);
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_phy_mod(bx, ACPHY_TPC_TARGET(c), 0xff, t);
+	bx->tpc_target = t;
+}
+
+/*
+ * bx->lock held, MAC suspended. Hardware loop for chanspec cs, after the
+ * fixed gain entry for index idx is set. Without PA parameters the fixed
+ * gain stays.
+ */
+void brcmax_tpc_chanspec(struct brcmax *bx, u16 cs, u16 idx)
+{
+	unsigned int c;
+
+	lockdep_assert_held(&bx->lock);
+	bx->tpc_on = false;
+	if (!brcmax_pa(bx))
+		return;
+	bx->tpc_ag = brcmax_pa_get(bx, PA_AG(!!(cs & CS_BAND_5G)));
+	brcmax_tpc_on(bx, false);
+	brcmax_tpc_lut(bx, cs);
+	if (brcmax_idle_tssi(bx, cs)) {
+		dev_warn(&bx->core->dev, "no idle TSSI, fixed TX gain\n");
+		return;
+	}
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_tpc_base(bx, c, idx);
+	bx->tpc_on = true;
+	brcmax_tpc_target(bx);
+	brcmax_tssi_path(bx, cs & CS_BAND_5G);
+	brcmax_tpc_on(bx, true);
+}
+
+/* current gain index of core c, for debugfs */
+u16 brcmax_tpc_index(struct brcmax *bx, unsigned int c)
+{
+	return FIELD_GET(TPC_IDX_CUR, brcmax_phy_read(bx, ACPHY_TPC_IDX(c)));
+}
-- 
2.56.1

