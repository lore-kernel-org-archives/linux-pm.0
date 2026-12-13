Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161696;
	b=GvOtf+vRGpeVve5Yjygd72QXwvPNQ1iEiAB/GlcM5TH1rveZnOoulqdor6ZdT2uLEjmG
	 jFZe1rXD4so21yhX/qZMhvUXU7l5+q5U0KOSrb32eD828esi08LlEIs5SgY7VRhaeZDBe
	 /HqC8380eaDQULmIkaP1QuRjNGIMY/Ld33XKq2C+M/yZrYkmv6AbMuBKk4cfRm4wXdHJL
	 husZUy0F1zId6adppohW+a8E3BrJH17GpluxBCdqxw3TYbpPu51ThGWdGw8sgNR+NwRQQ
	 bRPl3VFl+aczfV4A5GVbwXkMICuuPREbDquMrwdK/2T2aH4FQcaQlKCLj1QP+Fwaltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mUC6iLJIcJ3CbsPJr0yAGRv51PJy31d2XxYkZljL1JU=;
	b=liAQ2uFbvVey3ltd08tUugUC6VwVZAxrjSXkpCuEzkyuYJHKLleDhkdGXtIqXqGrNY1R
	 PNRhxo0AbB2cj+VC1TPiYGmUY8rdjn6k+Ke0fSIlPnmtoFdqRQVFDVAq4Imsam9AAMQYu
	 Nzl5AzjBY366xQGlXQteN8qLdXU8Q3YX7zkrCYNKXjSQyJZzNZVw0IrDEyoquD3DdpQ7M
	 lNUhKL9CcQ7Z4JXTjfmdRfGeGIymPWl6iaJAfBJdeUqaNT4GqBIDdcE2k1L57I+nQLQA9
	 iZtO9Yu0i5S7gUf0BgYqEi2d8W0pM4fi8JQu9b7TcICgwPvI6hOKUZRC+nsO7+CGkMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBNOYafT;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2612C60A382E
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2612C60A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBNOYafT
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5588e01920so324323266b.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161692; x=1797766492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mUC6iLJIcJ3CbsPJr0yAGRv51PJy31d2XxYkZljL1JU=;
        b=yBNOYafT1imBi7Xn7F/hj/0spj1xgV9JSH43mTvbyPQGw+JGfsZUqtzRHye5ZHu/K3
         0fOUS64h375KtMfUOlXOgaNPLrzW83c6b2ZTOxGoq8BElpZLjzAVJjvyrT+nNPWEu6T6
         OCEUGTnt8Nt2HZtjeRfiXGAP904hCWuJtmZ7nHDYnqMIh51VixjDRDwavrXKbq8dJ5q6
         vhBMPmaGuL1oy/L4he25J5PKHydVUZ6xLkM5/fhv57CTgjP/LyDojH3NfLpCFoP3XBmW
         mfhP8i3slYwUv9Isz2VQ6xirtIl5gbqQkssvcFny/5epX6WAjjSdfganP9DLF5vQlbH8
         lYQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161692; x=1797766492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mUC6iLJIcJ3CbsPJr0yAGRv51PJy31d2XxYkZljL1JU=;
        b=QzChAjuA0c5QwzH8F4U6uJkBBtB9RK7OQ0RxVXaTtGJeAKKmxQUDhtxtntHFpNycF7
         c1JBkRJGoDtBaQTVUdjGpqaGd6S5dBJXvPd+QadyqR/rcJGllhNwjVSu4LdW/hCycQZ9
         Y1LTUy0A+oeO6MSO4cQVsi+2SLTqijVvX7y+YAYOvXJ5aJSBwbTAAibTkwJpW0uIA9rD
         XtbgH3Ra82osh4qFaAFEygD+1V12CYKgAEjPIExJTPB4kEYvcve84WTfID3o/s6488/H
         IlbYoQk7eeDZMLxoN2qZfup2V36oJCt1tL0nGV+GiqPTJiW1n6tFme/2SNvGqIed5VN5
         Vz7w==
X-Forwarded-Encrypted: i=1; AL+hErFZD7ANNOY6bX+PGMraXhG6mgfwr9iLsL74I7F7et1WzD9Z+BBKhurI9mq5zie2RoWRJi2jSUvSRA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFv7budCbpbe4nrardSPqdcum81hyV8oGV8FgfspuknExXHPJM0
	saQD51itLUTWo/k0DhzIbgkrXXlT8GS3dBavi29Go9nG1Fe13x+O0VNr
X-Gm-Gg: AZFdTZeJjPBmm1OJbl/FBdd3uIjDHjCI9j4n9GcVwhzuvXogiBzf3GQ3P17I3veJUja
	VKVcCdbnOzpUuLp2GSBrC5iSn4Oe1BVQqpchCJyYDoHBcpCToxBfcS/u2WM+jqQcfrJJJ097xA8
	BNgjqavaR1eNfOz+5JV7f82W+gpHOZbXBwZMmnYOOez7k3yf3preM3UUDxjjmBjKGLWOjZWSp7g
	oxaDXJGbvnoF6h9cQAQr4aVU7PIRtmnpEE004RsnAF+pm/kTcKnsUv1eIGthWoCPaO9P/0vSfX8
	s7m7LJW75Tun5fByc8IDiZaXgnvw8DZmX37h5hD6NvQol5kIGGmg8uPZjSy9QITKeqe+bwC9gKb
	Xe5YXkypZ9fi/6MGP9NYBuBtmBBh0uXOIyy+jU+ka55n+OyDA/SKir+wFOz8U+m7BzKCGDkSX1+
	RcLeK+8rvltnrXhgFMW/Ns226QwBYUncCwjEVMbxSJ1whnjeaTM/4/FZcynRMOzEtdHfa2xfuRO
	Qpyah+TKlox7IvhSEGLVrz6Z2RIVXJXh6mf3IZ6MFlP4+79fbFz/Dv21QTqlFB8O24ZDCiIgtmU
	x0kBHZBx60oh7+KOUoq0JnUc8345L0r4rS2+WctlMiLxtbOIFwpQX19z1jwSidNSXnkkUMlF
X-Received: by 2002:a17:906:e114:10b0:c55:c0e1:ef2a with SMTP id a640c23a62f3a-c55e9765e7dmr155720866b.24.1797161692159;
        Sun, 13 Dec 2026 03:34:52 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm57499266b.66.2026.12.13.03.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:51 -0800 (PST)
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
Subject: [RFC PATCH 19/25] wifi: brcmax: add RX calibrations and noise measurement
Date: Sun, 13 Dec 2026 12:33:54 +0100
Message-ID: <20261213113411.2139181-20-wafgo01@gmail.com>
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

Add the AFE and DC offset cal, the RX IQ cal and the noise and RSSI
measurement of the ucode.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../wireless/broadcom/brcm80211/brcmax/cal.c  | 705 ++++++++++++++++++
 .../broadcom/brcm80211/brcmax/iqcal.c         | 396 ++++++++++
 .../broadcom/brcm80211/brcmax/noise.c         | 316 ++++++++
 3 files changed, 1417 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c
new file mode 100644
index 000000000000..f3360bc37497
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/cal.c
@@ -0,0 +1,705 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * RX init for AC PHY rev 51: RF sequencer, carrier search hold, AFE cal
+ * and DC cal (idac and DC offset loops).
+ *
+ * The register setup of the cals is in the firmware file (SEQ_RX_S0/S1).
+ * Mark ops split it into parts; the cal starts, pulses and polls between
+ * the parts are done here.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/iopoll.h>
+#include <linux/lockdep.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define ACPHY_BBCONFIG		0x001
+#define  BBCONFIG_RESETCCA	BIT(14)
+#define ACPHY_CLASSIFIER	0x140
+#define  CLASSIFIER_SEL		GENMASK(2, 0)
+#define ACPHY_RXCORE_CLS	0x160
+#define  RXCORE_CLS_MASK	GENMASK(3, 0)
+#define ACPHY_DCC_CTL		0x164
+#define  DCC_START		BIT(15)
+#define ACPHY_DCC_MISC		0x180
+#define  DCC_MISC_IDACC_OK	BIT(14)
+#define ACPHY_CRS_HOLD		0x339
+#define ACPHY_RFSEQ_MODE	0x400
+#define  RFSEQ_MODE_OVR		(BIT(1) | BIT(0))
+#define ACPHY_CORE_MASK		0x401
+#define  CORE_MASK_RX		GENMASK(7, 4)
+#define ACPHY_RFSEQ_TRIG	0x402
+#define ACPHY_RFSEQ_STATUS	0x403
+
+/* per core registers, core 1 is core 0 + 0x200 (PHY and radio) */
+#define CORE_OFS(c)		((c) * 0x200)
+#define ACPHY_CRS_CTL(c)	(0x6d4 + CORE_OFS(c))
+#define ACPHY_DCC_EN(c)		(0x745 + CORE_OFS(c))
+#define ACPHY_IDACC_CTL(c)	(0x754 + CORE_OFS(c))
+#define ACPHY_IDACC_ST0(c)	(0x759 + CORE_OFS(c))
+#define ACPHY_IDACC_ST1(c)	(0x75a + CORE_OFS(c))
+#define ACPHY_ELNA_DC0(c)	(0x75b + CORE_OFS(c))
+#define ACPHY_DCC_BW(c)		(0x7c1 + CORE_OFS(c))
+#define ACPHY_DCC_CFG(c)	(0x7c7 + CORE_OFS(c))
+#define ACPHY_DCOE_CTL(c)	(0x7cd + CORE_OFS(c))
+#define ACPHY_DCC_SEL(c)	(0x7ce + CORE_OFS(c))
+#define ACPHY_DCC_TBL_CTL(c)	(0x7cf + CORE_OFS(c))
+#define  DCC_TBL_WR_DIS		BIT(12)
+#define ACPHY_ELNA_DC1(c)	(0x7fb + CORE_OFS(c))
+#define ACPHY_DCOE_ST(c, i)	(0x1760 + CORE_OFS(c) + (i))
+#define ACPHY_ELNA_GAIN(c)	(0x1766 + CORE_OFS(c))
+#define ACPHY_DCC_TBL(c, n)	(0x140 + 0x20 * (c) + (n))
+
+#define RADIO_AFE_CTL(c)	(0x0a2 + CORE_OFS(c))
+#define RADIO_AFE_CFG(c)	(0x0a3 + CORE_OFS(c))
+#define RADIO_AFE_CLK(c)	(0x0a5 + CORE_OFS(c))
+#define RADIO_AFE_ST(c)		(0x0c0 + CORE_OFS(c))
+#define RADIO_LNA_DC(c)		(0x1f1 + CORE_OFS(c))
+#define RADIO_TIA_DC(c)		(0x1f2 + CORE_OFS(c))
+#define RADIO_TIA_DC2(c)	(0x1f6 + CORE_OFS(c))
+
+#define BRCMAX_TBL_IQLOCAL	0x32
+#define BRCMAX_RFSEQ_TRIES	20000		/* 10 us each, as vendor */
+#define BRCMAX_AFECAL_TRIES	10
+#define BRCMAX_AFECAL_POLLS	400		/* 10 us each, as vendor */
+#define BRCMAX_DCC_TRIES	7
+#define BRCMAX_DCC_WAIT		300		/* us, 20/40 MHz */
+#define BRCMAX_DCC_WAIT_80	700
+
+/* parts of SEQ_RX_S0/S1, between the mark ops */
+enum {
+	RX_AFE_HEAD = 1,	/* after resetcca */
+	RX_AFE_CORE0,		/* after RX2TX, bbmult 0, cache save */
+	RX_AFE_CORE1,
+	RX_AFE_TAIL,		/* after TX2RX: txdac, overrides off */
+	RX_DC_INIT,		/* phy_ac_dccal_init */
+	RX_DC_TIA,		/* init_tia, DC cal head */
+	RX_DC_HEAD0,
+	RX_DC_HEAD1,
+	RX_DC_DIG0,		/* digcorr_init core 0 */
+	RX_DC_DIG0_B,
+	RX_DC_DIG1,
+	RX_DC_DIG1_B,
+	RX_DC_TAIL,		/* bwspecific, presets */
+};
+
+static const struct brcmax_fw_sect *brcmax_rx_seq(struct brcmax *bx)
+{
+	return &bx->fw[bx->slice ? BRCMAX_FW_SEQ_RX_S1 : BRCMAX_FW_SEQ_RX_S0];
+}
+
+static int brcmax_rx_part(struct brcmax *bx, unsigned int part)
+{
+	return brcmax_seq_run_part(bx, brcmax_rx_seq(bx), part);
+}
+
+static void brcmax_phy_pulse(struct brcmax *bx, u16 reg, u16 bit)
+{
+	brcmax_phy_mod(bx, reg, bit, bit);
+	brcmax_phy_mod(bx, reg, bit, 0);
+}
+
+static const struct {
+	u16 trig;
+	u16 done;
+	const char *name;
+} brcmax_rfseq_cmd[] = {
+	[BRCMAX_RFSEQ_RX2TX] = { BIT(0), BIT(0), "rx2tx" },
+	[BRCMAX_RFSEQ_TX2RX] = { BIT(1), BIT(1), "tx2rx" },
+	[BRCMAX_RFSEQ_RESET2RX] = { BIT(5), BIT(5), "reset2rx" },
+};
+
+int brcmax_rfseq(struct brcmax *bx, enum brcmax_rfseq cmd)
+{
+	u16 mode, stall, ctl, v;
+	int ret;
+
+	lockdep_assert_held(&bx->lock);
+	if (cmd >= ARRAY_SIZE(brcmax_rfseq_cmd))
+		return -EINVAL;
+
+	mode = brcmax_phy_read(bx, ACPHY_RFSEQ_MODE);
+	stall = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+	ctl = brcmax_r16(bx, D11_PHY_CTL);
+
+	brcmax_w16(bx, D11_PHY_CTL, PHY_CTL_CLK_EN | PHY_CTL_FORCE_CLK);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS | BIT(0),
+		       ACPHY_STALL_DIS | BIT(0));
+	udelay(1);
+	brcmax_phy_mod(bx, ACPHY_RFSEQ_MODE, RFSEQ_MODE_OVR, RFSEQ_MODE_OVR);
+	brcmax_phy_mod(bx, ACPHY_RFSEQ_TRIG, brcmax_rfseq_cmd[cmd].trig,
+		       brcmax_rfseq_cmd[cmd].trig);
+	ret = read_poll_timeout_atomic(brcmax_phy_read, v,
+				       !(v & brcmax_rfseq_cmd[cmd].done), 10,
+				       10 * BRCMAX_RFSEQ_TRIES, false, bx,
+				       ACPHY_RFSEQ_STATUS);
+
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS | BIT(0), stall);
+	udelay(1);
+	brcmax_w16(bx, D11_PHY_CTL, ctl);
+	brcmax_phy_write(bx, ACPHY_RFSEQ_MODE, mode);
+
+	if (ret) {
+		dev_err(&bx->core->dev, "rfseq %s timed out, status %#x\n",
+			brcmax_rfseq_cmd[cmd].name, v);
+		return -EIO;
+	}
+	return 0;
+}
+
+void brcmax_resetcca(struct brcmax *bx)
+{
+	u16 ctl;
+
+	lockdep_assert_held(&bx->lock);
+	ctl = brcmax_r16(bx, D11_PHY_CTL);
+	if (!(ctl & PHY_CTL_CLK_EN))
+		udelay(1);
+	udelay(1);
+	brcmax_w16(bx, D11_PHY_CTL, PHY_CTL_CLK_EN | PHY_CTL_FORCE_CLK);
+	udelay(1);
+	brcmax_phy_mod(bx, ACPHY_BBCONFIG, BBCONFIG_RESETCCA,
+		       BBCONFIG_RESETCCA);
+	udelay(1);
+	brcmax_phy_mod(bx, ACPHY_BBCONFIG, BBCONFIG_RESETCCA, 0);
+	fsleep(10);
+	brcmax_w16(bx, D11_PHY_CTL, PHY_CTL_CLK_EN);
+	udelay(2);
+	brcmax_w16(bx, D11_PHY_CTL, ctl);
+	brcmax_phy_mod(bx, ACPHY_RFSEQ_MODE, BIT(1), 0);
+}
+
+/* OFDM carrier sense enables of both cores */
+static const u16 brcmax_ofdm_crs[] = {
+	0x167d, 0x167c, 0x167f, 0x167e, 0x187d, 0x187c, 0x187f, 0x187e,
+};
+
+/* Hold the PHY in carrier search during cals, nests like the vendor driver */
+void brcmax_stay_in_cs(struct brcmax *bx, bool on)
+{
+	unsigned int i, c;
+
+	lockdep_assert_held(&bx->lock);
+	if (on) {
+		if (bx->cs_count++)
+			return;
+	} else {
+		if (WARN_ON_ONCE(!bx->cs_count) || --bx->cs_count)
+			return;
+	}
+
+	brcmax_phy_mod(bx, ACPHY_CLASSIFIER, CLASSIFIER_SEL,
+		       on ? 4 : bx->slice ? 6 : 7);
+	for (i = 0; i < ARRAY_SIZE(brcmax_ofdm_crs); i++)
+		brcmax_phy_mod(bx, brcmax_ofdm_crs[i], BIT(4), on ? 0 : BIT(4));
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_phy_mod(bx, ACPHY_CRS_CTL(c), BIT(14),
+			       on ? BIT(14) : 0);
+	if (on) {
+		bx->cs_save = brcmax_phy_read(bx, ACPHY_CRS_HOLD);
+		brcmax_phy_write(bx, ACPHY_CRS_HOLD, 0);
+	} else {
+		brcmax_phy_write(bx, ACPHY_CRS_HOLD, bx->cs_save);
+	}
+}
+
+/* RF control and AFE overrides in RX state (all off but the RX defaults) */
+static const struct {
+	u16 reg;
+	u16 val;
+} brcmax_rfctrl_rx_ovr[] = {
+	{ 0x720, 0 }, { 0x721, 0 }, { 0x725, 0x241 }, { 0x726, 0 },
+	{ 0x728, 0x80 }, { 0x729, 0 }, { 0x739, 0x1 }, { 0x73a, 0x88 },
+	{ 0x73e, 0 }, { 0x747, 0xc67f },
+};
+
+void brcmax_rfctrl_rx(struct brcmax *bx)
+{
+	unsigned int i, c;
+
+	lockdep_assert_held(&bx->lock);
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		for (i = 0; i < ARRAY_SIZE(brcmax_rfctrl_rx_ovr); i++)
+			brcmax_phy_write(bx, brcmax_rfctrl_rx_ovr[i].reg +
+					 CORE_OFS(c),
+					 brcmax_rfctrl_rx_ovr[i].val);
+}
+
+/* TX baseband multiplier of each core, iqlocal table */
+static const u16 brcmax_bbmult_off[BRCMAX_NCORES][2] = {
+	{ 0x63, 0x73 }, { 0x67, 0x77 },
+};
+
+/* radio registers the AFE cal setup changes (reg cache id 6) */
+static const u16 brcmax_afecal_save[] = { 0xc2, 0x9f, 0x4c, 0x4d };
+
+/* Start the AFE cal of one core and wait for its done bits */
+static int brcmax_afecal_core(struct brcmax *bx, unsigned int c)
+{
+	unsigned int t, p;
+	u16 st = 0;
+
+	for (t = 0; t < BRCMAX_AFECAL_TRIES; t++) {
+		if (t) {
+			/* redo the clock setup, like the vendor driver */
+			brcmax_radio_mod(bx, RADIO_AFE_CFG(c), BIT(8), 0);
+			brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(3), 0);
+			brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(2), 0);
+			brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(9), 0);
+			brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(7), 0);
+			fsleep(100);
+			brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(9), BIT(9));
+			brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(7), BIT(7));
+			fsleep(100);
+			brcmax_radio_mod(bx, RADIO_AFE_CLK(c), 0x180, 0x180);
+			brcmax_radio_mod(bx, RADIO_AFE_CLK(c), 0x18, 0x18);
+			udelay(1);
+		}
+		brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(3), BIT(3));
+		brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(2), BIT(2));
+		udelay(5);
+		for (p = 0; p <= BRCMAX_AFECAL_POLLS; p++) {
+			if (p)
+				usleep_range(10, 20);
+			st = brcmax_radio_read(bx, RADIO_AFE_ST(c));
+			if ((st & 0x6) == 0x6)
+				goto done;
+		}
+	}
+	/* the vendor driver marks the core and goes on */
+	brcmax_radio_mod(bx, RADIO_AFE_CFG(c), BIT(9), BIT(9));
+	dev_err(&bx->core->dev, "AFE cal core %u timed out, status %#x\n",
+		c, st);
+	st = 0;
+done:
+	if (st)
+		brcmax_radio_mod(bx, RADIO_AFE_CFG(c), BIT(9), 0);
+	brcmax_radio_mod(bx, RADIO_AFE_CFG(c), BIT(8), BIT(8));
+	brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(1), 0);
+	brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(3), 0);
+	brcmax_radio_mod(bx, RADIO_AFE_CTL(c), BIT(2), 0);
+	return st ? 0 : -ETIMEDOUT;
+}
+
+/*
+ * The cal runs in RX2TX state; the TX baseband multiplier is 0 before
+ * that, so nothing is sent. -ETIMEDOUT: a core did not finish (the vendor goes
+ * on), other errors are hard ones (e.g. -EIO from a stuck RFSeq).
+ */
+int brcmax_afecal(struct brcmax *bx)
+{
+	u16 bbmult[BRCMAX_NCORES][2];
+	u16 cache[BRCMAX_NCORES][ARRAY_SIZE(brcmax_afecal_save)];
+	unsigned int c, i;
+	int ret, back, err = 0;
+
+	lockdep_assert_held(&bx->lock);
+	brcmax_resetcca(bx);
+	ret = brcmax_rx_part(bx, RX_AFE_HEAD);
+	if (ret)
+		return ret;
+
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		for (i = 0; i < 2; i++) {
+			bbmult[c][i] = brcmax_tbl_read(bx, BRCMAX_TBL_IQLOCAL,
+						       brcmax_bbmult_off[c][i],
+						       16);
+			brcmax_tbl_write(bx, BRCMAX_TBL_IQLOCAL,
+					 brcmax_bbmult_off[c][i], 16, 0);
+		}
+	ret = brcmax_rfseq(bx, BRCMAX_RFSEQ_RX2TX);
+	if (!ret) {
+		for (c = 0; c < BRCMAX_NCORES; c++)
+			for (i = 0; i < ARRAY_SIZE(brcmax_afecal_save); i++)
+				cache[c][i] = brcmax_radio_read(bx, CORE_OFS(c) +
+								brcmax_afecal_save[i]);
+
+		for (c = 0; c < BRCMAX_NCORES && !ret; c++) {
+			ret = brcmax_rx_part(bx, RX_AFE_CORE0 + c);
+			if (!ret)
+				err = brcmax_afecal_core(bx, c) ?: err;
+		}
+
+		for (c = 0; c < BRCMAX_NCORES; c++)
+			for (i = 0; i < ARRAY_SIZE(brcmax_afecal_save); i++)
+				brcmax_radio_write(bx, CORE_OFS(c) +
+						   brcmax_afecal_save[i],
+						   cache[c][i]);
+	}
+
+	/* back to RX also after a failed RX2TX; if that fails, TX stays off */
+	back = brcmax_rfseq(bx, BRCMAX_RFSEQ_TX2RX);
+	if (back)
+		return ret ?: back;
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		for (i = 0; i < 2; i++)
+			brcmax_tbl_write(bx, BRCMAX_TBL_IQLOCAL,
+					 brcmax_bbmult_off[c][i], 16,
+					 bbmult[c][i]);
+	if (ret)
+		return ret;
+	ret = brcmax_rx_part(bx, RX_AFE_TAIL);
+	return ret ?: err;
+}
+
+/*
+ * Clear the DC cal tables (idac 0x141, dcoe 0x142, digital correction
+ * 0x149) inside their write window. digcorr also clears 0x149.
+ */
+static void brcmax_dcc_tbl_clear(struct brcmax *bx, unsigned int c,
+				 bool digcorr)
+{
+	static const u8 len[] = { [1] = 0x24, [2] = 0x18, [9] = 0x18 };
+	unsigned int n, i;
+
+	brcmax_phy_mod(bx, ACPHY_DCC_TBL_CTL(c), DCC_TBL_WR_DIS, 0);
+	for (n = 1; n < ARRAY_SIZE(len); n++) {
+		if (!len[n] || (n == 9 && !digcorr))
+			continue;
+		for (i = 0; i < len[n]; i++)
+			brcmax_tbl_write(bx, ACPHY_DCC_TBL(c, n), i, 32, 0);
+	}
+	brcmax_phy_mod(bx, ACPHY_DCC_TBL_CTL(c), DCC_TBL_WR_DIS,
+		       DCC_TBL_WR_DIS);
+}
+
+static void brcmax_dcc_start(struct brcmax *bx)
+{
+	brcmax_phy_mod(bx, ACPHY_DCC_CTL, DCC_START, DCC_START);
+	fsleep(10);
+	brcmax_phy_mod(bx, ACPHY_DCC_CTL, DCC_START, 0);
+	fsleep(bx->bw == BRCMAX_BW_80 ? BRCMAX_DCC_WAIT_80 : BRCMAX_DCC_WAIT);
+}
+
+static bool brcmax_idacc_done(struct brcmax *bx, unsigned int c)
+{
+	return brcmax_phy_read(bx, ACPHY_IDACC_ST0(c)) == 0xffff &&
+	       (brcmax_phy_read(bx, ACPHY_IDACC_ST1(c)) & 0xff) == 0xff;
+}
+
+static bool brcmax_dcoe_done(struct brcmax *bx, unsigned int c)
+{
+	return brcmax_phy_read(bx, ACPHY_DCOE_ST(c, 0)) == 0xffff &&
+	       brcmax_phy_read(bx, ACPHY_DCOE_ST(c, 1)) == 0xffff &&
+	       brcmax_phy_read(bx, ACPHY_DCOE_ST(c, 2)) == 0xf;
+}
+
+/* idac cal: up to 7 runs until all cores report done */
+static int brcmax_dcc_idacc(struct brcmax *bx)
+{
+	unsigned int c, t, done = 0;
+
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		brcmax_phy_mod(bx, ACPHY_IDACC_CTL(c), BIT(4), BIT(4));
+		brcmax_phy_mod(bx, ACPHY_DCC_SEL(c), BIT(0), 0);
+	}
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		brcmax_phy_mod(bx, ACPHY_DCC_EN(c), BIT(2), BIT(2));
+		brcmax_phy_mod(bx, ACPHY_DCC_EN(c), BIT(0), BIT(0));
+		brcmax_phy_mod(bx, ACPHY_DCC_CFG(c), BIT(15), 0);
+	}
+	for (t = 0; t < BRCMAX_DCC_TRIES && done < BRCMAX_NCORES; t++) {
+		for (c = 0; c < BRCMAX_NCORES; c++)
+			brcmax_phy_pulse(bx, ACPHY_IDACC_CTL(c), BIT(0));
+		brcmax_dcc_start(bx);
+		for (c = 0, done = 0; c < BRCMAX_NCORES; c++) {
+			if (brcmax_idacc_done(bx, c))
+				done++;
+			else if (t == BRCMAX_DCC_TRIES - 1)
+				brcmax_phy_mod(bx, ACPHY_DCC_MISC,
+					       DCC_MISC_IDACC_OK, 0);
+		}
+	}
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_phy_mod(bx, ACPHY_DCC_SEL(c), BIT(0), BIT(0));
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_phy_mod(bx, ACPHY_DCC_EN(c), BIT(0), 0);
+
+	if (done < BRCMAX_NCORES) {
+		dev_warn(&bx->core->dev, "idac cal not done: %#x %#x / %#x %#x\n",
+			 brcmax_phy_read(bx, ACPHY_IDACC_ST0(0)),
+			 brcmax_phy_read(bx, ACPHY_IDACC_ST1(0)),
+			 brcmax_phy_read(bx, ACPHY_IDACC_ST0(1)),
+			 brcmax_phy_read(bx, ACPHY_IDACC_ST1(1)));
+		return -ETIMEDOUT;
+	}
+	return 0;
+}
+
+/* DC offset estimation: up to 7 runs until all cores report done */
+static int brcmax_dcc_dcoe(struct brcmax *bx)
+{
+	unsigned int c, t, done = 0;
+
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		brcmax_phy_mod(bx, ACPHY_IDACC_CTL(c), BIT(4), 0);
+		brcmax_phy_mod(bx, ACPHY_DCC_SEL(c), BIT(0), BIT(0));
+	}
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		/* 5 GHz only */
+		if (bx->slice) {
+			brcmax_radio_mod(bx, RADIO_LNA_DC(c), BIT(11), 0);
+			brcmax_radio_mod(bx, RADIO_TIA_DC2(c), BIT(12),
+					 BIT(12));
+		}
+		brcmax_radio_mod(bx, RADIO_TIA_DC(c), BIT(11), 0);
+		brcmax_phy_mod(bx, ACPHY_DCC_EN(c), BIT(2), BIT(2));
+		brcmax_phy_mod(bx, ACPHY_DCC_EN(c), BIT(0), BIT(0));
+		brcmax_phy_mod(bx, ACPHY_DCC_CFG(c), BIT(15), 0);
+	}
+	for (t = 0; t < BRCMAX_DCC_TRIES && done < BRCMAX_NCORES; t++) {
+		for (c = 0; c < BRCMAX_NCORES; c++)
+			brcmax_phy_pulse(bx, ACPHY_DCOE_CTL(c), BIT(15));
+		brcmax_dcc_start(bx);
+		for (c = 0, done = 0; c < BRCMAX_NCORES; c++) {
+			if (brcmax_dcoe_done(bx, c))
+				done++;
+			else if (t == BRCMAX_DCC_TRIES - 1)
+				brcmax_phy_mod(bx, ACPHY_DCC_MISC,
+					       DCC_MISC_IDACC_OK, 0);
+		}
+	}
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_phy_mod(bx, ACPHY_IDACC_CTL(c), BIT(4), BIT(4));
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		brcmax_radio_mod(bx, RADIO_TIA_DC2(c), BIT(12), 0);
+		brcmax_radio_mod(bx, RADIO_TIA_DC(c), BIT(11), BIT(11));
+		brcmax_phy_mod(bx, ACPHY_DCC_EN(c), BIT(0), 0);
+	}
+
+	if (done < BRCMAX_NCORES) {
+		dev_warn(&bx->core->dev, "DC offset cal not done: %#x %#x %#x / %#x %#x %#x\n",
+			 brcmax_phy_read(bx, ACPHY_DCOE_ST(0, 0)),
+			 brcmax_phy_read(bx, ACPHY_DCOE_ST(0, 1)),
+			 brcmax_phy_read(bx, ACPHY_DCOE_ST(0, 2)),
+			 brcmax_phy_read(bx, ACPHY_DCOE_ST(1, 0)),
+			 brcmax_phy_read(bx, ACPHY_DCOE_ST(1, 1)),
+			 brcmax_phy_read(bx, ACPHY_DCOE_ST(1, 2)));
+		return -ETIMEDOUT;
+	}
+	return 0;
+}
+
+/*
+ * DC cal init and DC cal. A loop that does not finish is only reported,
+ * the vendor also goes on then; the return value is -ETIMEDOUT in that case.
+ * Order like the vendor driver: idacc, dcoe, eLNA preset, idacc.
+ */
+int brcmax_dccal(struct brcmax *bx)
+{
+	unsigned int c;
+	int ret, err;
+	u16 stall;
+
+	lockdep_assert_held(&bx->lock);
+	ret = brcmax_rx_part(bx, RX_DC_INIT);
+	if (ret)
+		return ret;
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_dcc_tbl_clear(bx, c, false);
+
+	stall = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+	ret = brcmax_rx_part(bx, RX_DC_TIA);
+	if (ret)
+		goto out_stall;
+	brcmax_stay_in_cs(bx, true);
+
+	for (c = 0; c < BRCMAX_NCORES && !ret; c++) {
+		ret = brcmax_rx_part(bx, RX_DC_HEAD0 + c);
+		brcmax_phy_pulse(bx, ACPHY_IDACC_CTL(c), BIT(0));
+		brcmax_phy_pulse(bx, ACPHY_DCOE_CTL(c), BIT(15));
+	}
+	for (c = 0; c < BRCMAX_NCORES && !ret; c++) {
+		ret = brcmax_rx_part(bx, RX_DC_DIG0 + 2 * c);
+		if (ret)
+			break;
+		brcmax_phy_pulse(bx, ACPHY_DCOE_CTL(c), BIT(15));
+		ret = brcmax_rx_part(bx, RX_DC_DIG0_B + 2 * c);
+		brcmax_phy_pulse(bx, ACPHY_IDACC_CTL(c), BIT(0));
+		brcmax_dcc_tbl_clear(bx, c, true);
+	}
+	ret = ret ?: brcmax_rx_part(bx, RX_DC_TAIL);
+	if (ret)
+		goto out;
+
+	err = brcmax_dcc_idacc(bx);
+	err = brcmax_dcc_dcoe(bx) ?: err;
+	/* both slices have an external LNA */
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		brcmax_phy_write(bx, ACPHY_ELNA_DC1(c), 0xe001);
+		brcmax_phy_write(bx, ACPHY_ELNA_DC0(c), 0xe001);
+		brcmax_phy_mod(bx, ACPHY_ELNA_GAIN(c), 0x7000, 0x1000);
+		brcmax_radio_mod(bx, RADIO_TIA_DC(c), BIT(11), BIT(11));
+	}
+	err = brcmax_dcc_idacc(bx) ?: err;
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		brcmax_phy_mod(bx, ACPHY_DCC_CFG(c), BIT(15), BIT(15));
+		brcmax_phy_mod(bx, ACPHY_IDACC_CTL(c), BIT(4), BIT(4));
+		brcmax_phy_mod(bx, ACPHY_DCC_SEL(c), BIT(0), BIT(0));
+		/* the cal runs with the 20 MHz value, like the vendor driver */
+		if (bx->bw == BRCMAX_BW_80)
+			brcmax_phy_mod(bx, ACPHY_DCC_BW(c), 0xff, 0x96);
+	}
+	ret = err;
+out:
+	brcmax_stay_in_cs(bx, false);
+out_stall:
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, BIT(0), stall);
+	return ret;
+}
+
+/*
+ * Enable all RX cores. The 2.4 GHz dump comes from the vendor driver in
+ * RX chain power save (core 0 only); it calibrates with all cores.
+ */
+static void brcmax_rxcore_all(struct brcmax *bx)
+{
+	u16 mask = GENMASK(BRCMAX_NCORES - 1, 0);
+
+	brcmax_phy_mod(bx, ACPHY_RXCORE_CLS, RXCORE_CLS_MASK, mask);
+	brcmax_phy_mod(bx, ACPHY_CORE_MASK, CORE_MASK_RX,
+		       FIELD_PREP(CORE_MASK_RX, mask));
+}
+
+/* RX path init after the PHY state is loaded, in vendor order */
+int brcmax_rx_init(struct brcmax *bx)
+{
+	struct device *dev = &bx->core->dev;
+	int ret;
+
+	lockdep_assert_held(&bx->lock);
+	brcmax_rxcore_all(bx);
+	brcmax_rfctrl_rx(bx);
+	brcmax_stay_in_cs(bx, true);
+
+	ret = brcmax_afecal(bx);
+	if (ret == -ETIMEDOUT)
+		dev_warn(dev, "AFE cal incomplete, going on\n");
+	else if (ret)
+		goto out;
+	ret = brcmax_dccal(bx);
+	if (ret == -ETIMEDOUT)
+		dev_warn(dev, "DC cal incomplete, going on\n");
+	else if (ret)
+		goto out;
+
+	brcmax_resetcca(bx);
+	ret = brcmax_rfseq(bx, BRCMAX_RFSEQ_RESET2RX);
+out:
+	brcmax_stay_in_cs(bx, false);
+	return ret;
+}
+
+/*
+ * Core-to-core sync with DAC clock sync, like the vendor driver
+ * phy_ac_chanmgr_core2core_sync_setup(). Without it the TX FIFO
+ * never starts and no RF goes out.
+ */
+#define ACPHY_C2C_SYNC		0x173
+#define ACPHY_C2C_16B		0x16b
+#define ACPHY_C2C_46A		0x46a
+#define ACPHY_TXFARROW_CTL(c)	(0x601 + 0x200 * (c))
+#define ACPHY_C2C_725(c)	(0x725 + 0x200 * (c))
+#define ACPHY_C2C_739(c)	(0x739 + 0x200 * (c))
+#define ACPHY_C2C_73A(c)	(0x73a + 0x200 * (c))
+#define ACPHY_AFE_OVR(c)	(0x73e + 0x200 * (c))
+#define RADIO_DAC_CLK		0x88
+#define RADIO_DAC_SYNC		0x1f5
+
+static int brcmax_c2c_dac(struct brcmax *bx, bool en)
+{
+	u16 save[BRCMAX_NCORES];
+	int c, ret;
+
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		save[c] = brcmax_phy_read(bx, ACPHY_AFE_OVR(c)) &
+			  (BIT(5) | BIT(12));
+		brcmax_phy_mod(bx, ACPHY_AFE_OVR(c),
+			       BIT(12) | BIT(5) | BIT(6) | BIT(7) | BIT(10),
+			       BIT(12) | BIT(7) | BIT(10));
+	}
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		u16 r = 0x200 * c;
+
+		if (!en) {
+			brcmax_radio_mod(bx, r + RADIO_DAC_CLK, BIT(1), 0);
+			brcmax_radio_mod(bx, r + RADIO_DAC_SYNC, BIT(13), 0);
+			brcmax_radio_mod(bx, r + RADIO_DAC_CLK, BIT(8), 0);
+			brcmax_radio_mod(bx, r + RADIO_DAC_SYNC, BIT(11), 0);
+			brcmax_radio_mod(bx, r + RADIO_DAC_CLK, BIT(10), 0);
+			brcmax_radio_mod(bx, r + RADIO_DAC_SYNC, BIT(7), 0);
+			continue;
+		}
+		brcmax_radio_mod(bx, r + RADIO_DAC_SYNC, BIT(11), BIT(11));
+		brcmax_radio_mod(bx, r + RADIO_DAC_CLK, BIT(8), BIT(8));
+		ret = brcmax_rfseq(bx, BRCMAX_RFSEQ_RX2TX);
+		fsleep(10);
+		ret = ret ?: brcmax_rfseq(bx, BRCMAX_RFSEQ_TX2RX);
+		if (ret)
+			return ret;
+		brcmax_radio_mod(bx, r + RADIO_DAC_SYNC, BIT(7), 0);
+		brcmax_radio_mod(bx, r + RADIO_DAC_CLK, BIT(10), BIT(10));
+		brcmax_radio_mod(bx, r + RADIO_DAC_SYNC, BIT(13), BIT(13));
+		brcmax_radio_mod(bx, r + RADIO_DAC_CLK, BIT(1), BIT(1));
+	}
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_phy_mod(bx, ACPHY_AFE_OVR(c),
+			       BIT(5) | BIT(12) | BIT(6) | BIT(7) | BIT(10),
+			       save[c]);
+	return 0;
+}
+
+static int brcmax_c2c_setup(struct brcmax *bx, bool en)
+{
+	u16 b725 = BIT(0) | BIT(9) | BIT(6), b601 = BIT(8) | BIT(10) | BIT(11);
+	u16 b173 = BIT(4) | BIT(5) | BIT(7) | BIT(10) | BIT(9);
+	int c, ret;
+
+	for (c = 0; c < BRCMAX_NCORES && en; c++) {
+		brcmax_phy_mod(bx, ACPHY_C2C_739(c), BIT(0), BIT(0));
+		brcmax_phy_mod(bx, ACPHY_C2C_73A(c), BIT(7) | BIT(3),
+			       BIT(7) | BIT(3));
+	}
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_phy_mod(bx, ACPHY_C2C_725(c), b725, en ? b725 : 0);
+	if (en) {
+		for (c = 0; c < BRCMAX_NCORES; c++)
+			brcmax_phy_write(bx, ACPHY_AFE_OVR(c), 0x1c00);
+		ret = brcmax_c2c_dac(bx, true);
+		if (ret)
+			return ret;
+		for (c = 0; c < BRCMAX_NCORES; c++)
+			brcmax_phy_write(bx, ACPHY_AFE_OVR(c), 0);
+		brcmax_phy_mod(bx, ACPHY_C2C_16B, 0x1e0, 0x20);
+	}
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_phy_mod(bx, ACPHY_TXFARROW_CTL(c), b601, en ? b601 : 0);
+	brcmax_phy_mod(bx, ACPHY_C2C_SYNC, b173 | BIT(11), en ? b173 : 0);
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		brcmax_phy_mod(bx, ACPHY_TXFARROW_CTL(c), BIT(12) | BIT(7),
+			       en ? 0 : BIT(12) | BIT(7));
+	brcmax_phy_mod(bx, ACPHY_C2C_SYNC, BIT(6), en ? BIT(6) : 0);
+	brcmax_phy_mod(bx, ACPHY_C2C_46A, 0x1e, 0x1e);
+	if (!en) {
+		u16 v = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+
+		brcmax_phy_mod(bx, ACPHY_STALL_CTL, BIT(1), BIT(1));
+		brcmax_resetcca(bx);
+		brcmax_phy_mod(bx, ACPHY_STALL_CTL, BIT(1), v & BIT(1));
+		ret = brcmax_c2c_dac(bx, false);
+		if (ret)
+			return ret;
+		brcmax_phy_mod(bx, ACPHY_C2C_16B, 0x1e0, 0);
+	}
+	return 0;
+}
+
+/* bx->lock held, MAC suspended or off */
+int brcmax_c2c_sync(struct brcmax *bx)
+{
+	lockdep_assert_held(&bx->lock);
+	return brcmax_c2c_setup(bx, false) ?: brcmax_c2c_setup(bx, true);
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c
new file mode 100644
index 000000000000..e86035e2b315
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c
@@ -0,0 +1,396 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * TX tone from the sample play buffer and RX IQ calibration.
+ *
+ * The RX IQ cal loops a +-1 MHz tone back from TX to RX inside the radio,
+ * measures the I/Q power and correlation with rx_iq_est and writes the
+ * amplitude/phase correction of each core.
+ */
+
+#include <linux/cordic.h>
+#include <linux/delay.h>
+#include <linux/iopoll.h>
+#include <linux/lockdep.h>
+#include <linux/math64.h>
+#include <linux/slab.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define ACPHY_RFSEQ_MODE	0x400
+#define ACPHY_RFSEQ_STATUS	0x403
+#define ACPHY_TX_CTL		0x40f
+#define ACPHY_SPB_CTL		0x460
+#define  SPB_START		BIT(0)
+#define  SPB_STOP		BIT(1)
+#define  SPB_EN			BIT(9)
+#define ACPHY_SPB_LOOPS		0x461
+#define ACPHY_SPB_WAIT		0x462
+#define ACPHY_SPB_DEPTH		0x463
+#define ACPHY_SPB_STATUS	0x464
+#define ACPHY_SPB_MODE		0x471
+#define ACPHY_MAC_PLAY		0x382
+#define ACPHY_RXIQ_A(c)		(0x6a0 + (c) * 0x200)
+#define ACPHY_RXIQ_B(c)		(0x6a1 + (c) * 0x200)
+
+#define BRCMAX_TBL_SAMPLE	0x0e
+#define BRCMAX_TBL_IQLOCAL	0x32
+#define BRCMAX_SAMPLE_MAX	512
+#define BRCMAX_TONE_FS		40		/* MHz, sample play rate */
+#define BRCMAX_IQCAL_FREQ	1000		/* kHz */
+#define BRCMAX_TONE_AMP_MAX	181		/* vendor cal amplitude */
+#define BRCMAX_IQCAL_NSAMP	0x4000
+#define BRCMAX_IQCAL_SNR	10	/* min. tone/noise power per tone */
+#define BRCMAX_IQCAL_IMB	4	/* max. ratio of the +f/-f power */
+#define BRCMAX_IQCAL_MAX	256		/* +-25 % of 1 << 10 */
+
+/* parts of SEQ_IQ_S0/S1, between the mark ops */
+enum brcmax_iqcal_part {
+	BRCMAX_IQ_PHY,		/* RF control overrides, PHY stalled */
+	BRCMAX_IQ_RADIO,	/* radio loopback setup */
+	BRCMAX_IQ_COEF,		/* RX IQ coefficients 0 and FDIQI off */
+	BRCMAX_IQ_NPARTS,
+};
+
+struct brcmax_iqcal_save {
+	const struct brcmax_fw_sect *seq;
+	u16 *val;			/* one per op of seq */
+	unsigned int parts;		/* parts of seq done */
+	u16 txiqlo[2][2];
+	u16 stall, txctl;
+};
+
+/* Number of samples for a whole number of tone periods, 0 if none fits */
+static unsigned int brcmax_tone_nsamp(int freq_khz)
+{
+	unsigned int f = abs(freq_khz), fs = BRCMAX_TONE_FS * 1000, k, kmax;
+
+	if (!f)
+		return BRCMAX_TONE_FS;
+	kmax = (f << 9) / fs;
+	for (k = 1; k <= kmax; k++)
+		if (!(k * fs % f))
+			return k * fs / f;
+	return 0;
+}
+
+static int brcmax_tone_load(struct brcmax *bx, int freq_khz, u16 amp)
+{
+	unsigned int n, i;
+	u32 *buf;
+
+	n = brcmax_tone_nsamp(freq_khz);
+	if (!n || n > BRCMAX_SAMPLE_MAX)
+		return 0;
+	buf = kmalloc_array(n, sizeof(*buf), GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	for (i = 0; i < n; i++) {
+		s64 deg = div_s64((s64)360 * freq_khz * i,
+				  BRCMAX_TONE_FS * 1000);
+		struct cordic_iq iq = cordic_calc_iq(deg % 360);
+		s32 si = CORDIC_FLOAT(iq.i * amp);
+		s32 sq = CORDIC_FLOAT(iq.q * amp);
+
+		buf[i] = (sq & 0x3ff) << 10 | (si & 0x3ff);
+	}
+	for (i = 0; i < n; i++)
+		brcmax_tbl_write(bx, BRCMAX_TBL_SAMPLE, i, 32, buf[i]);
+	kfree(buf);
+	return n;
+}
+
+/*
+ * Loop a tone from the sample play buffer, like the vendor tx_tone (not MAC
+ * based). It runs until brcmax_tx_tone_stop(), the caller has to stop it
+ * within BRCMAX_TONE_MS_MAX.
+ */
+int brcmax_tx_tone(struct brcmax *bx, int freq_khz, u16 amp)
+{
+	u16 stall, mode, v;
+	int n, ret;
+
+	lockdep_assert_held(&bx->lock);
+	if (bx->tone_on)
+		return -EBUSY;
+	if (amp > BRCMAX_TONE_AMP_MAX ||
+	    abs(freq_khz) >= BRCMAX_TONE_FS * 1000 / 2)
+		return -EINVAL;
+
+	bx->tone_pwrctl = brcmax_phy_read(bx, ACPHY_TXPWRCTRL);
+	brcmax_phy_mod(bx, ACPHY_TXPWRCTRL, TXPWRCTRL_EN, 0);
+	n = brcmax_tone_load(bx, freq_khz, amp);
+	if (n <= 0) {
+		brcmax_phy_write(bx, ACPHY_TXPWRCTRL, bx->tone_pwrctl);
+		return n ?: -EINVAL;
+	}
+
+	brcmax_stay_in_cs(bx, true);
+	stall = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, ACPHY_STALL_DIS);
+	if (brcmax_phy_read(bx, ACPHY_SPB_CTL) & SPB_EN) {
+		brcmax_phy_mod(bx, ACPHY_SPB_CTL, SPB_STOP, SPB_STOP);
+		usleep_range(10, 20);
+	}
+	brcmax_phy_mod(bx, ACPHY_SPB_CTL, SPB_EN, SPB_EN);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, stall);
+
+	brcmax_phy_mod(bx, ACPHY_SPB_MODE, BIT(0), 0);
+	brcmax_phy_write(bx, ACPHY_SPB_DEPTH, n - 1);
+	brcmax_phy_write(bx, ACPHY_SPB_LOOPS, 0xffff);
+	brcmax_phy_write(bx, ACPHY_SPB_WAIT, 0x3c);
+
+	mode = brcmax_phy_read(bx, ACPHY_RFSEQ_MODE);
+	brcmax_phy_mod(bx, ACPHY_RFSEQ_MODE, BIT(0), BIT(0));
+	if (brcmax_phy_read(bx, ACPHY_MAC_PLAY) & BIT(15)) {
+		brcmax_phy_mod(bx, ACPHY_MAC_PLAY, GENMASK(15, 14), 0);
+		usleep_range(20, 40);
+	}
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, ACPHY_STALL_DIS);
+	brcmax_phy_mod(bx, ACPHY_SPB_CTL, SPB_START, SPB_START);
+	ret = read_poll_timeout_atomic(brcmax_phy_read, v, !(v & BIT(0)), 10,
+				       1000, false, bx, ACPHY_RFSEQ_STATUS);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, stall);
+	brcmax_phy_write(bx, ACPHY_RFSEQ_MODE, mode);
+	brcmax_stay_in_cs(bx, false);
+
+	bx->tone_on = true;
+	if (ret) {
+		dev_err(&bx->core->dev, "tone: rx2tx timed out\n");
+		brcmax_tx_tone_stop(bx);
+		return -EIO;
+	}
+	return 0;
+}
+
+static int brcmax_tone_wait_idle(struct brcmax *bx)
+{
+	u16 st;
+
+	return read_poll_timeout_atomic(brcmax_phy_read, st, !(st & 7), 10,
+					1000, false, bx, ACPHY_SPB_STATUS);
+}
+
+/* tone_on stays set if the sample play does not stop */
+int brcmax_tx_tone_stop(struct brcmax *bx)
+{
+	u16 stall, st;
+	int ret;
+
+	lockdep_assert_held(&bx->lock);
+	if (!bx->tone_on)
+		return 0;
+
+	st = brcmax_phy_read(bx, ACPHY_SPB_STATUS);
+	stall = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+	if (st & BIT(0)) {
+		brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS,
+			       ACPHY_STALL_DIS);
+		brcmax_phy_mod(bx, ACPHY_SPB_CTL, SPB_STOP, SPB_STOP);
+		brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, stall);
+	} else if (st & BIT(1)) {
+		brcmax_phy_mod(bx, ACPHY_MAC_PLAY, BIT(15), 0);
+	}
+	ret = brcmax_tone_wait_idle(bx);
+
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, ACPHY_STALL_DIS);
+	brcmax_phy_mod(bx, ACPHY_SPB_CTL, SPB_EN, 0);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, stall);
+	/* the enable bit off should stop it in any case */
+	if (ret)
+		ret = brcmax_tone_wait_idle(bx);
+	if (ret) {
+		dev_err(&bx->core->dev, "tone: stop timed out (%#x)\n",
+			brcmax_phy_read(bx, ACPHY_SPB_STATUS));
+		return ret;
+	}
+	brcmax_resetcca(bx);
+	brcmax_phy_write(bx, ACPHY_TXPWRCTRL, bx->tone_pwrctl);
+	bx->tone_on = false;
+	return 0;
+}
+
+static const struct brcmax_fw_sect *brcmax_iqcal_seq(struct brcmax *bx)
+{
+	return &bx->fw[bx->slice ? BRCMAX_FW_SEQ_IQ_S1 : BRCMAX_FW_SEQ_IQ_S0];
+}
+
+/*
+ * Every register of the lists is saved before the write, so the restore
+ * gives back the exact state, also the RX IQ coefficients.
+ */
+static int brcmax_iqcal_setup(struct brcmax *bx, struct brcmax_iqcal_save *s)
+{
+	unsigned int i, j;
+	int ret;
+
+	for (i = 0; i < 2; i++)
+		for (j = 0; j < 2; j++) {
+			s->txiqlo[i][j] = brcmax_tbl_read(bx, BRCMAX_TBL_IQLOCAL,
+							  0x60 + 4 * i + j, 16);
+			brcmax_tbl_write(bx, BRCMAX_TBL_IQLOCAL,
+					 0x60 + 4 * i + j, 16, 0);
+		}
+
+	s->stall = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+	s->txctl = brcmax_phy_read(bx, ACPHY_TX_CTL);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, ACPHY_STALL_DIS);
+	brcmax_phy_mod(bx, ACPHY_TX_CTL, BIT(9), 0);
+	ret = brcmax_seq_run_save(bx, s->seq, BRCMAX_IQ_PHY, s->val);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, 0);
+	for (s->parts = 0; !ret; ) {
+		s->parts++;
+		if (s->parts == BRCMAX_IQ_NPARTS)
+			break;
+		ret = brcmax_seq_run_save(bx, s->seq, s->parts, s->val);
+	}
+	return ret;
+}
+
+/* with keep_coef the coefficients and FDIQI part is not undone */
+static void brcmax_iqcal_restore(struct brcmax *bx,
+				 const struct brcmax_iqcal_save *s,
+				 bool keep_coef)
+{
+	unsigned int i, j;
+
+	if (s->parts > BRCMAX_IQ_COEF && !keep_coef)
+		brcmax_seq_undo_part(bx, s->seq, BRCMAX_IQ_COEF, s->val);
+	if (s->parts > BRCMAX_IQ_RADIO)
+		brcmax_seq_undo_part(bx, s->seq, BRCMAX_IQ_RADIO, s->val);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS, ACPHY_STALL_DIS);
+	if (s->parts > BRCMAX_IQ_PHY)
+		brcmax_seq_undo_part(bx, s->seq, BRCMAX_IQ_PHY, s->val);
+	brcmax_phy_write(bx, ACPHY_TX_CTL, s->txctl);
+	brcmax_phy_write(bx, ACPHY_STALL_CTL, s->stall);
+
+	for (i = 0; i < 2; i++)
+		for (j = 0; j < 2; j++)
+			brcmax_tbl_write(bx, BRCMAX_TBL_IQLOCAL,
+					 0x60 + 4 * i + j, 16, s->txiqlo[i][j]);
+}
+
+/*
+ * Correction from the averaged estimates, in 1 << 10 units:
+ * a = -iq / ii, b = sqrt(qq / ii - a^2) - 1
+ */
+static int brcmax_iq_coeffs(struct device *dev, unsigned int c, s64 iq,
+			    u64 ii, u64 qq, s16 *a, s16 *b)
+{
+	s64 sa, sb, t;
+
+	if (ii < 1000 || qq < 1000) {
+		dev_warn(dev, "rxiqcal: core %u: no signal (%llu %llu)\n",
+			 c, ii, qq);
+		return -EIO;
+	}
+	sa = div64_s64(-iq * 1024 + (iq < 0 ? ii / 2 : -(s64)ii / 2), ii);
+	t = div64_u64(qq << 20, ii) - sa * sa;
+	sb = t > 0 ? (s64)int_sqrt64(t) - 1024 : -1024;
+	if (abs(sa) > BRCMAX_IQCAL_MAX || abs(sb) > BRCMAX_IQCAL_MAX) {
+		dev_warn(dev, "rxiqcal: core %u: a %lld b %lld out of range\n",
+			 c, sa, sb);
+		return -ERANGE;
+	}
+	*a = sa;
+	*b = sb;
+	return 0;
+}
+
+/* tone power of each core and frequency against the noise floor */
+static int brcmax_iqcal_check(struct device *dev, u64 floor,
+			      const u64 pwr[2], unsigned int c)
+{
+	u64 lo = min(pwr[0], pwr[1]), hi = max(pwr[0], pwr[1]);
+
+	if (!floor) {
+		dev_dbg(dev, "rxiqcal: core %u: no noise, ADC dead?\n", c);
+		return -EIO;
+	}
+	if (lo < BRCMAX_IQCAL_SNR * floor || hi > BRCMAX_IQCAL_IMB * lo) {
+		dev_dbg(dev, "rxiqcal: core %u: no tone (%llu %llu / %llu)\n",
+			c, pwr[0], pwr[1], floor);
+		return -EIO;
+	}
+	return 0;
+}
+
+/*
+ * MAC suspended. On any error the PHY and radio are as before, also the
+ * old RX IQ coefficients.
+ */
+int brcmax_rxiqcal(struct brcmax *bx)
+{
+	static const int freq[] = { BRCMAX_IQCAL_FREQ, -BRCMAX_IQCAL_FREQ };
+	struct brcmax_iq_est est[BRCMAX_NCORES];
+	struct device *dev = &bx->core->dev;
+	struct brcmax_iqcal_save *s;
+	s64 iq[BRCMAX_NCORES] = {};
+	u64 ii[BRCMAX_NCORES] = {}, qq[BRCMAX_NCORES] = {};
+	u64 floor[BRCMAX_NCORES], pwr[BRCMAX_NCORES][ARRAY_SIZE(freq)];
+	s16 a[BRCMAX_NCORES], b[BRCMAX_NCORES];
+	unsigned int f, c;
+	int ret, err;
+
+	lockdep_assert_held(&bx->lock);
+	if (bx->tone_on)
+		return -EBUSY;
+	s = kzalloc_obj(*s);
+	if (!s)
+		return -ENOMEM;
+	s->seq = brcmax_iqcal_seq(bx);
+	s->val = kcalloc(s->seq->len / BRCMAX_OP_LEN, sizeof(*s->val),
+			 GFP_KERNEL);
+	if (!s->val) {
+		kfree(s);
+		return -ENOMEM;
+	}
+
+	brcmax_stay_in_cs(bx, true);
+	brcmax_resetcca(bx);
+	ret = brcmax_iqcal_setup(bx, s);
+	if (!ret)
+		ret = brcmax_rx_iq_est_raw(bx, BRCMAX_IQCAL_NSAMP, est);
+	for (c = 0; c < BRCMAX_NCORES && !ret; c++)
+		floor[c] = (u64)est[c].ii + est[c].qq;
+
+	for (f = 0; f < ARRAY_SIZE(freq) && !ret; f++) {
+		ret = brcmax_tx_tone(bx, freq[f], BRCMAX_TONE_AMP_MAX);
+		if (ret)
+			break;
+		ret = brcmax_rx_iq_est_raw(bx, BRCMAX_IQCAL_NSAMP, est);
+		err = brcmax_tx_tone_stop(bx);
+		ret = ret ?: err;
+		for (c = 0; c < BRCMAX_NCORES && !ret; c++) {
+			dev_dbg(dev, "rxiqcal: %d kHz core %u: iq %d ii %u qq %u\n",
+				freq[f], c, est[c].iq, est[c].ii, est[c].qq);
+			iq[c] += est[c].iq;
+			ii[c] += est[c].ii;
+			qq[c] += est[c].qq;
+			pwr[c][f] = (u64)est[c].ii + est[c].qq;
+		}
+	}
+	/* without a clear tone the estimate is only noise */
+	for (c = 0; c < BRCMAX_NCORES && !ret; c++)
+		ret = brcmax_iqcal_check(dev, floor[c], pwr[c], c);
+	for (c = 0; c < BRCMAX_NCORES && !ret; c++)
+		ret = brcmax_iq_coeffs(dev, c, iq[c], ii[c], qq[c], &a[c],
+				       &b[c]);
+
+	brcmax_iqcal_restore(bx, s, !ret);
+	if (!ret) {
+		for (c = 0; c < BRCMAX_NCORES; c++) {
+			brcmax_phy_write(bx, ACPHY_RXIQ_A(c), a[c] & 0x3ff);
+			brcmax_phy_write(bx, ACPHY_RXIQ_B(c), b[c] & 0x3ff);
+			dev_dbg(dev, "rxiqcal: core %u: a %d b %d\n", c, a[c],
+				b[c]);
+		}
+	}
+	ret = brcmax_rfseq(bx, BRCMAX_RFSEQ_RESET2RX) ?: ret;
+	brcmax_resetcca(bx);
+	brcmax_stay_in_cs(bx, false);
+	kfree(s->val);
+	kfree(s);
+	return ret;
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c
new file mode 100644
index 000000000000..d046bb551aaa
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/noise.c
@@ -0,0 +1,316 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Noise and RSSI measurement.
+ *
+ * Noise: the ucode measures the noise power on MCMD_BG_NOISE and raises
+ * MI_BG_NOISE when the result is in SHM. RSSI: the PHY IQ estimator
+ * (rx_iq_est) gives the I and Q power per core over a number of samples.
+ */
+
+#include <linux/delay.h>
+#include <linux/iopoll.h>
+#include <linux/lockdep.h>
+#include <linux/log2.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define ACPHY_IQEST_CTL		0x270
+#define  IQEST_START		BIT(0)
+#define  IQEST_MODE		BIT(1)
+#define ACPHY_IQEST_WAIT	0x271
+#define  IQEST_WAIT		GENMASK(9, 0)
+#define ACPHY_IQEST_NSAMP	0x272
+
+#define CORE_OFS(c)		((c) * 0x200)
+#define ACPHY_IQEST_IQ(c)	(0x6c0 + CORE_OFS(c))	/* lo, hi */
+#define ACPHY_IQEST_IPWR(c)	(0x6c2 + CORE_OFS(c))
+#define ACPHY_IQEST_QPWR(c)	(0x6c4 + CORE_OFS(c))
+#define ACPHY_ADC_OVR0(c)	(0x725 + CORE_OFS(c))
+#define ACPHY_ADC_CTL0(c)	(0x739 + CORE_OFS(c))
+#define ACPHY_ADC_CTL1(c)	(0x73a + CORE_OFS(c))
+
+/* noise result: per core a 32 bit power sum, flags in the top bits */
+#define M_NOISE_BASE		0x3b0
+#define M_NOISE_WORDS		6
+#define M_NOISE_LO(c)		(M_NOISE_BASE + 4 * (c))
+#define M_NOISE_HI(c)		(M_NOISE_BASE + 4 * (c) + 2)
+#define  NOISE_HI_FLAGS		GENMASK(15, 14)
+#define  NOISE_HI_CORE0		BIT(15)	/* result is the core 0 value */
+#define  NOISE_HI_OTHER		BIT(14)	/* the vendor keeps these apart */
+
+/* guessed MACSTAT counters (brcmsmac layout), SHM 0xe0 + 2 * index */
+#define M_MACSTAT_RXSTRT	0x110
+#define M_MACSTAT_RXBEACONOBSS	0x132
+
+#define BRCMAX_NOISE_SAMPLES	8		/* the vendor averages 8 */
+#define BRCMAX_NOISE_BUDGET	1000		/* ms for all samples */
+#define BRCMAX_NOISE_GAP	2000		/* us after a dropped one */
+#define BRCMAX_NOISE_UNSET	(-101)
+#define BRCMAX_PWR_OFS		115		/* 51 + 64, gain 0 */
+#define BRCMAX_IQEST_NSAMP	1024		/* vendor: 1 << 10 */
+#define BRCMAX_IQEST_WAIT	32
+#define BRCMAX_RSSI_N		32
+
+/* board NVRAM values, later nvram.c */
+struct brcmax_board_rx {
+	s8 rxgainerr[BRCMAX_NCORES];
+};
+
+static const struct brcmax_board_rx brcmax_board_rx[] = {
+	{ .rxgainerr = { 0, 0 } },	/* 2ga */
+	{ .rxgainerr = { 0, 0 } },	/* 5ga */
+};
+
+/* 10 * log10 in steps of about 1 dB, like the vendor math_cmplx_computedB */
+static int brcmax_db(u32 x)
+{
+	int msb, b1, b2;
+
+	if (x <= 1)
+		return 0;
+	msb = ilog2(x);
+	b1 = (x >> (msb - 1)) & 1;
+	b2 = msb > 1 ? (x >> (msb - 2)) & 1 : 0;
+	return 3 * msb + 2 * b1 + b2;
+}
+
+static int brcmax_pwr_dbm(struct brcmax *bx, unsigned int c, u32 pwr)
+{
+	return brcmax_db(pwr) - BRCMAX_PWR_OFS -
+	       brcmax_board_rx[bx->slice].rxgainerr[c];
+}
+
+void brcmax_noise_irq(struct brcmax *bx)
+{
+	complete(&bx->noise_done);
+}
+
+/*
+ * One ucode measurement, like the vendor: the result is the core 0 value if
+ * flag bit 15 is set, else the highest core value. Results with bit 14
+ * set or with all sums 0 are not used (-ENODATA).
+ */
+static int brcmax_noise_one(struct brcmax *bx, unsigned long timeout,
+			    int dbm[BRCMAX_NCORES], int *res)
+{
+	u16 lo[BRCMAX_NCORES], hi[BRCMAX_NCORES];
+	unsigned int c;
+	u16 flags;
+	u32 val;
+
+	reinit_completion(&bx->noise_done);
+	for (c = 0; c < M_NOISE_WORDS; c++)
+		brcmax_shm_write(bx, OBJADDR_SHM, M_NOISE_BASE + 2 * c, 0);
+	brcmax_w32(bx, D11_MACCOMMAND, MCMD_BG_NOISE);
+	if (!wait_for_completion_timeout(&bx->noise_done, timeout))
+		return -ETIMEDOUT;
+
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		lo[c] = brcmax_shm_read(bx, OBJADDR_SHM, M_NOISE_LO(c));
+		hi[c] = brcmax_shm_read(bx, OBJADDR_SHM, M_NOISE_HI(c));
+	}
+	dev_dbg(&bx->core->dev, "noise shm %04x %04x %04x %04x\n",
+		lo[0], hi[0], lo[1], hi[1]);
+	flags = hi[0] & NOISE_HI_FLAGS;
+	hi[0] &= ~NOISE_HI_FLAGS;
+	if (flags & NOISE_HI_OTHER)
+		return -ENODATA;
+
+	*res = BRCMAX_NOISE_UNSET;
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		val = lo[c] | (u32)hi[c] << 16;
+		/* vendor: sum of 512 samples, rounded */
+		dbm[c] = val ? brcmax_pwr_dbm(bx, c, (val >> 9) +
+					      ((val >> 8) & 1)) :
+			       BRCMAX_NOISE_UNSET;
+		*res = max(*res, dbm[c]);
+	}
+	if (flags & NOISE_HI_CORE0)
+		*res = dbm[0];
+	return *res == BRCMAX_NOISE_UNSET ? -ENODATA : 0;
+}
+
+/*
+ * Up to 8 usable ucode measurements in 1 s. noise is the truncated mean of
+ * the results, like the vendor ring for "wl noise"; core[] are the means
+ * per core.
+ */
+int brcmax_noise_sample(struct brcmax *bx, s8 core[BRCMAX_NCORES], s8 *noise)
+{
+	unsigned long end = jiffies + msecs_to_jiffies(BRCMAX_NOISE_BUDGET);
+	int sum[BRCMAX_NCORES] = {}, n[BRCMAX_NCORES] = {};
+	int dbm[BRCMAX_NCORES];
+	int res, nres = 0, sres = 0;
+	int c, ret = 0;
+
+	lockdep_assert_held(&bx->lock);
+	if (!(bx->maccontrol & MCTL_EN_MAC) || !(bx->intmask & MI_BG_NOISE))
+		return -ENETDOWN;
+
+	while (nres < BRCMAX_NOISE_SAMPLES) {
+		long left = (long)(end - jiffies);
+
+		if (left <= 0)
+			break;
+		ret = brcmax_noise_one(bx, left, dbm, &res);
+		if (ret == -ENODATA) {
+			usleep_range(BRCMAX_NOISE_GAP, 2 * BRCMAX_NOISE_GAP);
+			continue;
+		}
+		if (ret)
+			break;
+		sres += res;
+		nres++;
+		for (c = 0; c < BRCMAX_NCORES; c++) {
+			if (dbm[c] == BRCMAX_NOISE_UNSET)
+				continue;
+			sum[c] += dbm[c];
+			n[c]++;
+		}
+	}
+	if (!nres)
+		return ret ?: -ENODATA;
+
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		core[c] = n[c] ? sum[c] / n[c] : BRCMAX_NOISE_UNSET;
+	*noise = sres / nres;
+	return 0;
+}
+
+static void brcmax_pulse_adc_reset(struct brcmax *bx)
+{
+	u16 save[BRCMAX_NCORES][3];
+	int c;
+
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		save[c][0] = brcmax_phy_read(bx, ACPHY_ADC_CTL0(c));
+		brcmax_phy_write(bx, ACPHY_ADC_CTL0(c), save[c][0] | BIT(7));
+		save[c][1] = brcmax_phy_read(bx, ACPHY_ADC_CTL1(c));
+		brcmax_phy_write(bx, ACPHY_ADC_CTL1(c), save[c][1] | BIT(7));
+		save[c][2] = brcmax_phy_read(bx, ACPHY_ADC_OVR0(c));
+		brcmax_phy_write(bx, ACPHY_ADC_OVR0(c), save[c][2] | 0x204);
+	}
+	udelay(1);
+	for (c = BRCMAX_NCORES - 1; c >= 0; c--) {
+		brcmax_phy_write(bx, ACPHY_ADC_OVR0(c), save[c][2]);
+		brcmax_phy_write(bx, ACPHY_ADC_CTL1(c), save[c][1]);
+		brcmax_phy_write(bx, ACPHY_ADC_CTL0(c), save[c][0]);
+	}
+	udelay(1);
+}
+
+static u32 brcmax_phy_read32(struct brcmax *bx, u16 reg)
+{
+	return brcmax_phy_read(bx, reg) |
+	       (u32)brcmax_phy_read(bx, reg + 1) << 16;
+}
+
+/* Raw I/Q power and correlation sums per core; MAC suspended */
+int brcmax_rx_iq_est_raw(struct brcmax *bx, u16 nsamp,
+			 struct brcmax_iq_est est[BRCMAX_NCORES])
+{
+	u16 ctl, wait, ns, stall, v;
+	int c, ret;
+
+	lockdep_assert_held(&bx->lock);
+	if (!nsamp)
+		return -EINVAL;
+
+	ctl = brcmax_phy_read(bx, ACPHY_IQEST_CTL);
+	wait = brcmax_phy_read(bx, ACPHY_IQEST_WAIT);
+	ns = brcmax_phy_read(bx, ACPHY_IQEST_NSAMP);
+
+	brcmax_pulse_adc_reset(bx);
+	brcmax_phy_write(bx, ACPHY_IQEST_NSAMP, nsamp);
+	brcmax_phy_mod(bx, ACPHY_IQEST_WAIT, IQEST_WAIT, BRCMAX_IQEST_WAIT);
+	brcmax_phy_mod(bx, ACPHY_IQEST_CTL, IQEST_MODE, 0);
+
+	stall = brcmax_phy_read(bx, ACPHY_STALL_CTL);
+	brcmax_phy_write(bx, ACPHY_STALL_CTL, stall | ACPHY_STALL_DIS);
+	brcmax_phy_mod(bx, ACPHY_IQEST_CTL, IQEST_START, IQEST_START);
+	brcmax_phy_mod(bx, ACPHY_STALL_CTL, ACPHY_STALL_DIS,
+		       stall & ACPHY_STALL_DIS);
+
+	ret = read_poll_timeout(brcmax_phy_read, v, !(v & IQEST_START), 10,
+				10000, false, bx, ACPHY_IQEST_CTL);
+	if (!ret) {
+		for (c = 0; c < BRCMAX_NCORES; c++) {
+			est[c].iq = brcmax_phy_read32(bx, ACPHY_IQEST_IQ(c));
+			est[c].ii = brcmax_phy_read32(bx, ACPHY_IQEST_IPWR(c));
+			est[c].qq = brcmax_phy_read32(bx, ACPHY_IQEST_QPWR(c));
+		}
+	}
+
+	brcmax_phy_write(bx, ACPHY_IQEST_NSAMP, ns);
+	brcmax_phy_write(bx, ACPHY_IQEST_WAIT, wait);
+	brcmax_phy_write(bx, ACPHY_IQEST_CTL, ctl & ~IQEST_START);
+	return ret;
+}
+
+/* pwr[c] = (I + Q power) / nsamp; MAC suspended */
+int brcmax_rx_iq_est(struct brcmax *bx, u16 nsamp, u32 pwr[BRCMAX_NCORES])
+{
+	struct brcmax_iq_est est[BRCMAX_NCORES];
+	int c, ret;
+
+	ret = brcmax_rx_iq_est_raw(bx, nsamp, est);
+	if (ret)
+		return ret;
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		pwr[c] = (est[c].ii + est[c].qq) / nsamp;
+	return 0;
+}
+
+/*
+ * 32 estimates per core in carrier search (init gain, like the ucode noise
+ * measurement). avg is the linear mean in dBm, max the strongest single
+ * estimate. The MACSTAT counters are the increase since the last call.
+ */
+int brcmax_rssi_get(struct brcmax *bx, struct brcmax_rssi *r)
+{
+	u32 pwr[BRCMAX_NCORES], max[BRCMAX_NCORES] = {};
+	u64 sum[BRCMAX_NCORES] = {};
+	bool enabled;
+	u16 strt, bcn;
+	int i, c, ret;
+
+	lockdep_assert_held(&bx->lock);
+	enabled = bx->maccontrol & MCTL_EN_MAC;
+	if (enabled) {
+		ret = brcmax_mac_suspend(bx);
+		if (ret)
+			return ret;
+	}
+
+	brcmax_stay_in_cs(bx, true);
+	for (i = 0, ret = 0; i < BRCMAX_RSSI_N && !ret; i++) {
+		ret = brcmax_rx_iq_est(bx, BRCMAX_IQEST_NSAMP, pwr);
+		for (c = 0; c < BRCMAX_NCORES && !ret; c++) {
+			sum[c] += pwr[c];
+			max[c] = max(max[c], pwr[c]);
+		}
+	}
+	brcmax_stay_in_cs(bx, false);
+
+	if (enabled) {
+		int err = brcmax_mac_enable(bx);
+
+		ret = ret ?: err;
+	}
+	if (ret)
+		return ret;
+
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		r->avg[c] = brcmax_pwr_dbm(bx, c,
+					   div_u64(sum[c], BRCMAX_RSSI_N));
+		r->max[c] = brcmax_pwr_dbm(bx, c, max[c]);
+	}
+	strt = brcmax_shm_read(bx, OBJADDR_SHM, M_MACSTAT_RXSTRT);
+	bcn = brcmax_shm_read(bx, OBJADDR_SHM, M_MACSTAT_RXBEACONOBSS);
+	r->rxstrt = (u16)(strt - bx->macstat_rxstrt);
+	r->rxbeaconobss = (u16)(bcn - bx->macstat_rxbeaconobss);
+	bx->macstat_rxstrt = strt;
+	bx->macstat_rxbeaconobss = bcn;
+	return 0;
+}
-- 
2.56.1

