Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161700;
	b=J4cLVzJJu4Xmv/cfXEarmeL++s6Iy2/mrTgGGPp1kVSvpq5/o17rx5aCXduNt7RcEtx+
	 YPyB/xKEWGqmEQll3fcBN9Hhq6R6EWd8AgQrei/Oge1RH59z6MuF4BbaF417eA7WZRZRM
	 6/yG31Gu9h8o1IuDuQYNYjcQGB3pQOLqHHZt4lu2F6o++/DnAdmgQSqcgvPuGtWqUEH78
	 7Fql5WgnM2XW6CnUfusE5bQdEYL+VXj8tW2UwrXVj193XjjUbGPwNYm1F3lWKwtV0WyCG
	 MVTglCu979O4VKC0Og7i4qkfhGcF+LEhl6A3DK8VqmxU5Wnav18JQXJuNKkx8PyMQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=omGEbBluw//vbqWPnMeY2j7oy1AZcSVnKCfk7AyATHc=;
	b=hLuX17drmkagmagc29LF7Q9A3uyDFqAWhKQbuttXqS5Rqdx5c6DcPPsyaR73IS/Z+LK1
	 Zk2CEtdXW844987KFWhgWybi3Oz/Uuhmr70CpW1m6HyOU7FYBKAJ17NCWAX+L7sHyIAR+
	 zb9/QFJk0H/kNmiObkzjY7rEcnBaJxiIDC65CiigeFp8qn67W5cAezDaFz0bl6TKq2TS9
	 XFJ/CXbSs4j99PbqgDahMYs2OHbgiFN1y/KwxDoT8vOcbHFHHiF25ZIXf3EYwjDIcKjh9
	 XL8vOae2vdloGsGSUl6VUzuqYCuYAx+t7deohBnwSaoAg08Y+utGkifhgFidw7S1saA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0wiazSs;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E17360A6F75
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E17360A6F75
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0wiazSs
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso2795499a12.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161698; x=1797766498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omGEbBluw//vbqWPnMeY2j7oy1AZcSVnKCfk7AyATHc=;
        b=p0wiazSs9fujetwUTrqhaDPdTrrfIq92Os9H/etAEGOqYuGBKjNh0p9Bdovi36C3QK
         wJ3LLqVVHdbaFQRfChd+/HSmZUlxq7lWDorUUfX0yLLxj6rQu7vS9Ill+ROMVdfrNUye
         H/aIIa566vkhuMdilel17UCT+pSyRhRfGDoSypPiyhTD/dUX06Eb3d+yFeK03dwJmqMG
         eH9qDScj7wOmGANdpg37+L/Rd7ju5s222Apln6EMLJNpwp/ikooGrGrXe9xWPuWK+YG7
         PvDAGia9MArfVYtO6kDEIUy+EhwxZCGqCZwWHWP+XFsOBvyUrBrFZn7QF7xU5/sliZir
         ovLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161698; x=1797766498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=omGEbBluw//vbqWPnMeY2j7oy1AZcSVnKCfk7AyATHc=;
        b=FLZTZOkqFBueEbg+1o//hjNzxQiC/YoYHZIy39XPJolbPYOqUuCJlzifMk5FZ3IXv+
         NmPnGLqAAkohBS7d+XtUqkfHd66eytQDvIKfkQyLPxKb8q90TP4lo9ivmJd9CkmsVU5b
         fA8ir08XCoEUwjjiw3CViZWtUCHKpjqkohnvRu5Q16+f2N3x2gbvio4ZwDzgxq1sRBcl
         8Dtfxx921aoprkFukDKS2K7dD2mjmOj0s/x9y+IY60qvAZiFe1sRo/L1KeD58Ivdt0Su
         n3UBY4rcHiHMfXd+PmgnLJRz91uuSR2wggMsu4bPw/sRVFYVV9ZjdpAso+8D+0YVke12
         CIxw==
X-Forwarded-Encrypted: i=1; AL+hErFDvFb1XZaj938uIzsJF203FPZS7g0BPAf5sG6FIY6x1w0SVt9AJ/joYeHbO/GZ4bKe14d80s6BOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5SfNan6NwR6dQanmbmW3fYoTySDn4vWzms3YhSCqK7PNN0EBV
	Z5swZhylHUWfCZbMpgNckClc576M3uohysXUu/3hJL+xnNDEW+Qg7NMB
X-Gm-Gg: AZFdTZcd7amERtv+noXatybPkCZezmiAJq2mXL2HqBzFCeIOgSRB4laVW3nTirsSXKW
	OaXhiLkiA7numFJnW/yX8J1chJpB5BJXrosgngQOtNJfrrEKfF+fhpEWAEqo/KZnsqXXlMLBxH4
	gOM+KLd1i8cKWIIMZeRYRnQk1obYvN3pEcQf7Gw4dMxAUZc7mFcOE8GwFVb22P+tA0LQ7FRh+Ra
	Qa103LmZZExGV7L/h+91/kTUSNd88Vr3tEl8HCfMBAh0kFY9ztJ19XiTovuCoL+Zj4uUyM55ocr
	DaBIWejM+wXMlbmwaE1eu3vpUEVs/g0CHZZ8mw/HTxr4AOSpjo25HiUrF069lq2y/BkY7eARHgK
	ntCLYF4PoXthVGLlY78Sam37y9b/8ZOyR7h+rTe954twQjKi4HQZehzi7hTY/wa0aWBeqhUkF21
	3evo3B5bAnhwD+yo9NeFgsKdEPRmU+PlGMAFKx1CyoIcjTasR3rgFiEPxyf+C7Z5fiw28W2GEam
	aGRma7bZyIrxrZEf+N6YByDfzMu6kHIOfnwb0CPQDEeesbCVMoGF2Ynti5RdHgW3lX8OmK4w70X
	ztpIEDg454lGBsWnNsEij3AwWw==
X-Received: by 2002:a05:6402:28c9:b0:6b8:7d2b:4dcb with SMTP id 4fb4d7f45d1cf-6c3c58f10a8mr1519575a12.14.1797161697387;
        Sun, 13 Dec 2026 03:34:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c407a2dbf0sm1028073a12.0.2026.12.13.03.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:56 -0800 (PST)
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
Subject: [RFC PATCH 23/25] wifi: brcmax: add TX path and rate entries
Date: Sun, 13 Dec 2026 12:33:58 +0100
Message-ID: <20261213113411.2139181-24-wafgo01@gmail.com>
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

Add TX with one fifo per access category, A-MPDU in the ucode and the
per station rate and link entries for minstrel_ht (HT, VHT and HE-SU
rates).

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../wireless/broadcom/brcm80211/brcmax/rate.c | 552 ++++++++++
 .../wireless/broadcom/brcm80211/brcmax/tx.c   | 987 ++++++++++++++++++
 2 files changed, 1539 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c
new file mode 100644
index 000000000000..cbf66f968796
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/rate.c
@@ -0,0 +1,552 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Rate entries for stations. Each station has two entries in the rate
+ * memory, one for the rates of mac80211 rate control and one for its
+ * probe frames. An entry holds up to four rate blocks. The ucode starts
+ * with block 0 and falls back to the next block after the short fallback
+ * limit, up to the block marked as last.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/unaligned.h>
+#include <net/mac80211.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define RB_RTS_OFDM		BIT(0)
+#define RB_LAST			BIT(5)
+#define RB_RTS_RATE		GENMASK(11, 8)
+
+#define PC0_FT			GENMASK(2, 0)
+#define  FT_CCK			0
+#define  FT_OFDM		1
+#define  FT_HT			2
+#define  FT_VHT			3
+#define  FT_HE			4	/* bits 4:3 = 0: HE-SU */
+#define PC0_40			0x0040	/* always set by vendor */
+#define PC0_SHORTPRE		BIT(7)
+#define PC0_RATE		GENMASK(14, 8)
+#define PC2_CORES		0x0003
+
+#define HTSIG1_CBW40		BIT(7)
+#define HTSIG3_FIXED		0x07	/* smoothing, not sounding, reserved */
+#define HTSIG3_SGI		BIT(7)
+#define VHTA1_BW		GENMASK(1, 0)
+#define VHTA1_FIXED		(BIT(2) | BIT(23))
+#define VHTA1_GID_AP		(63 << 4)
+#define VHTA1_NSTS		GENMASK(12, 10)
+#define VHTA2_SGI		BIT(0)
+/* HE-SU SIG-A of an AP in PLCP bytes 0..5, as vendor wlc_compute_he_plcp */
+#define HESIGA0_FIXED		0x03	/* HE-SU, beam change, DL */
+#define HESIGA0_MCS		GENMASK(6, 3)
+#define HESIGA1_FIXED		0x40	/* reserved bit */
+#define HESIGA2_BW		GENMASK(4, 3)
+#define HESIGA2_GI		GENMASK(6, 5)
+#define HESIGA2_NSTS0		BIT(7)
+#define HESIGA3_FIXED		0xfc	/* TXOP unspecified */
+#define HESIGA4_FIXED		0x01
+#define HESIGA4_LDPC		BIT(1)
+#define HESIGA5_FIXED		0x01
+#define HE_GI_2LTF_08		1
+#define HE_GI_2LTF_16		2
+#define VHTA2_MCS		GENMASK(7, 4)
+#define VHTA2_FIXED		BIT(9)
+
+#define PWR_UNUSED		0x7e	/* other bandwidths */
+#define BWFB_NONE		3	/* no dynamic bandwidth fallback */
+
+/* link entry */
+#define LE_BSS_ADD		BIT(5)	/* in byte 0, first write only */
+#define LE_VALID		BIT(7)	/* byte 1 */
+#define LE_AID_VALID		BIT(15)
+#define LE_KEY			4	/* le16: CCMP key of the link */
+#define LE_BW			6	/* byte: bandwidth of the station */
+#define LE_BW_MASK		GENMASK(4, 3)
+
+/* MAC request to the PSMx, parameters in SHMX */
+#define M_MACREQ_CMD		0x1c0
+#define  MACREQ_DONE		BIT(1)
+#define  MACREQ_CMD_UPD		1
+#define  MACREQ_CMD_ADD		9
+#define M_MACREQ_TYPE		0x1c2
+#define  MACREQ_TYPE_UPD	0
+#define  MACREQ_TYPE_ADD	7
+#define M_MACREQ_NPARAM		0x1c6
+#define M_MACREQ_PARAM		0x1c8
+#define M_LINK_UPD		0xf6	/* SHMX, set after a link write */
+
+#define OFDM_6M			0xb
+#define CCK_1M			10
+
+static u8 brcmax_ofdm_code(u16 bitrate)
+{
+	static const struct {
+		u16 bitrate;
+		u8 code;
+	} t[] = {
+		{ 60, 0xb }, { 90, 0xf }, { 120, 0xa }, { 180, 0xe },
+		{ 240, 0x9 }, { 360, 0xd }, { 480, 0x8 }, { 540, 0xc },
+	};
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(t); i++)
+		if (t[i].bitrate == bitrate)
+			return t[i].code;
+	return 0;
+}
+
+/* power backoff in 0.5 dB steps; vendor: 6M 0, 1M 2.5 dB */
+static u8 brcmax_mcs_backoff(unsigned int mcs)
+{
+	static const u8 t[10] = { 0, 0, 0, 2, 2, 4, 4, 6, 8, 8 };
+
+	return t[min(mcs, 9U)];
+}
+
+/*
+ * HE-SU with the MCS, NSS and bw of a VHT rate from minstrel_ht. 2xLTF with
+ * 0.8 us GI for SGI, else 1.6 us. The vendor driver uses LDPC above 20 MHz.
+ */
+static void brcmax_he_plcp(struct brcmax *bx, int mcs, int nss, u8 bw,
+			   bool sgi, u8 *b)
+{
+	b[2] = HESIGA0_FIXED | FIELD_PREP(HESIGA0_MCS, mcs);
+	b[3] = HESIGA1_FIXED | bx->he_color;
+	b[4] = FIELD_PREP(HESIGA2_BW, bw) |
+	       FIELD_PREP(HESIGA2_GI, sgi ? HE_GI_2LTF_08 : HE_GI_2LTF_16) |
+	       ((nss - 1) & 1 ? HESIGA2_NSTS0 : 0);
+	b[5] = HESIGA3_FIXED | (nss - 1) >> 1;
+	b[6] = HESIGA4_FIXED | (bw != BRCMAX_BW_20 ? HESIGA4_LDPC : 0);
+	b[7] = HESIGA5_FIXED;
+}
+
+/* one 32 byte rate block; false if the rate is not supported */
+static bool brcmax_rate_block(struct brcmax *bx,
+			      const struct ieee80211_tx_rate *r, bool he, u8 *b)
+{
+	u16 pc0, flags;
+	u8 p, code, bw;
+	u32 a1, a2;
+	int mcs, nss;
+
+	memset(b, 0, BRCMAX_RATE_BLK);
+	if (r->flags & IEEE80211_TX_RC_80_MHZ_WIDTH)
+		bw = BRCMAX_BW_80;
+	else if (r->flags & IEEE80211_TX_RC_40_MHZ_WIDTH)
+		bw = BRCMAX_BW_40;
+	else
+		bw = BRCMAX_BW_20;
+	if (r->flags & IEEE80211_TX_RC_VHT_MCS) {
+		mcs = ieee80211_rate_get_vht_mcs(r);
+		nss = ieee80211_rate_get_vht_nss(r);
+		if (mcs > 9 || nss < 1 || nss > BRCMAX_NCORES)
+			return false;
+		if (he) {
+			brcmax_he_plcp(bx, mcs, nss, bw,
+				       r->flags & IEEE80211_TX_RC_SHORT_GI, b);
+			pc0 = FT_HE | FIELD_PREP(PC0_RATE, (nss - 1) << 4 | mcs);
+			p = brcmax_mcs_backoff(mcs);
+			goto common;
+		}
+		a1 = VHTA1_FIXED | VHTA1_GID_AP | FIELD_PREP(VHTA1_BW, bw) |
+		     FIELD_PREP(VHTA1_NSTS, nss - 1);
+		a2 = VHTA2_FIXED | FIELD_PREP(VHTA2_MCS, mcs);
+		if (r->flags & IEEE80211_TX_RC_SHORT_GI)
+			a2 |= VHTA2_SGI;
+		b[2] = a1;
+		b[3] = a1 >> 8;
+		b[4] = a1 >> 16;
+		b[5] = a2;
+		b[6] = a2 >> 8;
+		pc0 = FT_VHT | FIELD_PREP(PC0_RATE, (nss - 1) << 4 | mcs);
+		p = brcmax_mcs_backoff(mcs);
+	} else if (r->flags & IEEE80211_TX_RC_MCS) {
+		mcs = r->idx;
+		if (mcs >= 8 * BRCMAX_NCORES)
+			return false;
+		b[2] = mcs;
+		if (bw == BRCMAX_BW_40)
+			b[2] |= HTSIG1_CBW40;
+		b[5] = HTSIG3_FIXED;
+		if (r->flags & IEEE80211_TX_RC_SHORT_GI)
+			b[5] |= HTSIG3_SGI;
+		pc0 = FT_HT | FIELD_PREP(PC0_RATE, mcs);
+		p = brcmax_mcs_backoff(mcs % 8);
+	} else {
+		u16 br;
+
+		if (r->idx < 0 || r->idx >= bx->sband.n_bitrates)
+			return false;
+		br = bx->sband.bitrates[r->idx].bitrate;
+		code = brcmax_ofdm_code(br);
+		if (code) {
+			b[2] = code;
+			pc0 = FT_OFDM | FIELD_PREP(PC0_RATE, code);
+			p = 0;
+		} else {
+			/* CCK: the code is the rate in 100 kbit/s */
+			b[2] = br;
+			b[3] = 0x04;	/* locked clocks */
+			pc0 = FT_CCK | FIELD_PREP(PC0_RATE, br);
+			if (r->flags & IEEE80211_TX_RC_USE_SHORT_PREAMBLE)
+				pc0 |= PC0_SHORTPRE;
+			p = 5;
+		}
+	}
+common:
+	pc0 |= PC0_40;
+	p <<= 1;
+
+	/* RTS/CTS rate, not used without RTS */
+	if (bx->sband.band == NL80211_BAND_2GHZ)
+		flags = FIELD_PREP(RB_RTS_RATE, CCK_1M);
+	else
+		flags = FIELD_PREP(RB_RTS_RATE, OFDM_6M) | RB_RTS_OFDM;
+	put_unaligned_le16(flags, b);
+	put_unaligned_le16(pc0, b + 8);
+	b[10] = brcmax_phyctl1(bx->chanspec, bw);
+	put_unaligned_le16(PC2_CORES, b + 12);
+	b[14] = p;
+	b[15] = p;
+	b[16] = p;
+	b[17] = p;
+	/* power per bandwidth: 20/40/80/160 at +20, 20/40/80 at +26 */
+	memset(b + 20, PWR_UNUSED, 4);
+	b[20 + bw] = p;
+	put_unaligned_le16(BWFB_NONE, b + 24);
+	memset(b + 26, PWR_UNUSED, 6);
+	b[26 + 2 * bw] = p;
+	return true;
+}
+
+/* tx->lock held. Build the entry in the BME buffer and copy it at once. */
+static void brcmax_rate_entry_write(struct brcmax *bx, unsigned int idx,
+				    struct brcmax_rentry *e)
+{
+	u8 *m = bx->tx.bme_buf;
+	int i, n = 0;
+
+	memset(m, 0, BRCMAX_RATE_USED);
+	for (i = 0; i < e->n; i++) {
+		if (!brcmax_rate_block(bx, &e->r[i], e->he,
+				       m + 4 + i * BRCMAX_RATE_BLK))
+			break;
+		n++;
+	}
+	/* cut the chain before an unsupported rate */
+	e->n = n;
+	if (n)
+		m[4 + (n - 1) * BRCMAX_RATE_BLK] |= RB_LAST;
+	e->cnt = (e->cnt + 1) & 0xf;
+	m[0] = e->cnt;
+	brcmax_bme_copy(bx, idx * BRCMAX_RATE_LEN, BRCMAX_RATE_USED);
+}
+
+static bool brcmax_rates_equal(const struct brcmax_rentry *e,
+			       const struct ieee80211_tx_rate *r, int n)
+{
+	int i;
+
+	if (e->n != n)
+		return false;
+	for (i = 0; i < n; i++)
+		if (e->r[i].idx != r[i].idx || e->r[i].flags != r[i].flags)
+			return false;
+	return true;
+}
+
+/*
+ * tx->lock held. Rate entry for a frame to an associated station, written
+ * if the rates from mac80211 changed. Returns the rate index for the TX
+ * header (the link index is the station index), or -1 for the fixed rate
+ * entry and link 63.
+ */
+int brcmax_rate_sel(struct brcmax *bx, struct ieee80211_sta *sta,
+		    struct ieee80211_tx_info *info, bool *vht)
+{
+	struct brcmax_sta *bs = (void *)sta->drv_priv;
+	struct ieee80211_tx_rate *r = info->control.rates;
+	struct brcmax_rentry *e;
+	unsigned int idx;
+	int i, n, k;
+
+	if (!bs->linked)
+		return -1;
+	for (n = 0; n < BRCMAX_NRATES && r[n].idx >= 0 && r[n].count; n++)
+		;
+	if (!n)
+		return -1;
+	k = !!(info->flags & IEEE80211_TX_CTL_RATE_CTRL_PROBE);
+	e = &bs->ent[k];
+	idx = BRCMAX_STA_RIDX(bs->sid, k);
+	if (e->he != bs->he || !brcmax_rates_equal(e, r, n)) {
+		for (i = 0; i < n; i++)
+			e->r[i] = r[i];
+		e->n = n;
+		e->he = bs->he;
+		brcmax_rate_entry_write(bx, idx, e);
+		if (!e->n)
+			return -1;
+	}
+	/* the ucode sends at most e->n rates, mac80211 sees the rest unused */
+	for (i = e->n; i < BRCMAX_NRATES; i++)
+		r[i].idx = -1;
+	*vht = r[0].flags & IEEE80211_TX_RC_VHT_MCS;
+	return idx;
+}
+
+static int brcmax_macreq(struct brcmax *bx, u16 cmd, u16 type, u16 idx)
+{
+	u32 v;
+	int ret;
+
+	ret = read_poll_timeout(brcmax_r32, v, !(v & MACREQ_BUSY), 10, 10000,
+				false, bx, D11_PSMX_MACREQ);
+	if (ret)
+		return ret;
+	brcmax_shm_write(bx, OBJADDR_SHMX, M_MACREQ_TYPE, type);
+	brcmax_shm_write(bx, OBJADDR_SHMX, M_MACREQ_NPARAM, 1);
+	brcmax_shm_write(bx, OBJADDR_SHMX, M_MACREQ_PARAM, idx);
+	brcmax_shm_write(bx, OBJADDR_SHMX, M_MACREQ_CMD, cmd);
+	/* parameters in SHMX before the request bit */
+	wmb();
+	brcmax_w32(bx, D11_PSMX_MACREQ, MACREQ_BUSY);
+	ret = read_poll_timeout(brcmax_r32, v, !(v & MACREQ_BUSY), 10, 10000,
+				false, bx, D11_PSMX_MACREQ);
+	if (ret)
+		return ret;
+	if (!(brcmax_shm_read(bx, OBJADDR_SHMX, M_MACREQ_CMD) & MACREQ_DONE))
+		return -EIO;
+	return 0;
+}
+
+/*
+ * A-MPDU part of the link entry, for HT stations: max length exponent and
+ * MPDU count, per TID the block ack window, max duration and MPDU density.
+ * The ucode builds the aggregates with these limits.
+ */
+#define LE_AMPDU_LIM		10
+#define  LE_AMPDU_EXP		GENMASK(5, 0)
+#define  LE_AMPDU_NMPDU		GENMASK(15, 6)
+#define LE_AMPDU_TID(tid)	(12 + 2 * (tid))
+#define LE_AMPDU_DUR		30
+#define LE_AMPDU_DENS		32
+#define LE_HE_29		29
+#define LE_HE_OMI2		54	/* copy of the HE word at LE_BW */
+#define  LE_HE_RXNSS		GENMASK(2, 0)
+#define  LE_HE_TXNSTS		GENMASK(8, 6)
+#define  LE_HE_NO_ERSU		BIT(9)
+#define  LE_HE_LDPC		BIT(14)
+#define LE_HE_PPE_16US		0xe38e38	/* at LE_AMPDU_DENS, 23:0 */
+#define BRCMAX_AMPDU_DUR	5416	/* us, vendor */
+#define BRCMAX_AMPDU_DENS	5	/* own minimum density code, 4 us */
+
+static void brcmax_link_fill(struct brcmax *bx, struct ieee80211_vif *vif,
+			     struct ieee80211_sta *sta, bool first, u8 *e)
+{
+	struct brcmax_sta *bs = (void *)sta->drv_priv;
+	const struct ieee80211_sta_ht_cap *ht = &sta->deflink.ht_cap;
+	const struct ieee80211_sta_vht_cap *vht = &sta->deflink.vht_cap;
+	const struct ieee80211_sta_he_cap *he = &sta->deflink.he_cap;
+	unsigned int exp, dens, tid;
+
+	memset(e, 0, BRCMAX_LINK_LEN);
+	e[0] = (vif->addr[5] & 0xf) | (first ? LE_BSS_ADD : 0);
+	e[1] = LE_VALID;
+	put_unaligned_le16(LE_AID_VALID | (sta->aid & 0xfff), e + 2);
+	put_unaligned_le16(bs->key_le, e + LE_KEY);
+	if (sta->deflink.bandwidth >= IEEE80211_STA_RX_BW_80)
+		e[LE_BW] = FIELD_PREP(LE_BW_MASK, BRCMAX_BW_80);
+	else if (sta->deflink.bandwidth == IEEE80211_STA_RX_BW_40)
+		e[LE_BW] = FIELD_PREP(LE_BW_MASK, BRCMAX_BW_40);
+	bs->he = he->has_he;
+	if (bs->he) {
+		u16 w = e[LE_BW];
+
+		w |= FIELD_PREP(LE_HE_RXNSS, sta->deflink.rx_nss - 1) |
+		     FIELD_PREP(LE_HE_TXNSTS, sta->deflink.rx_nss - 1) |
+		     LE_HE_NO_ERSU;
+		if (he->he_cap_elem.phy_cap_info[1] &
+		    IEEE80211_HE_PHY_CAP1_LDPC_CODING_IN_PAYLOAD)
+			w |= LE_HE_LDPC;
+		e[1] |= bx->he_color;
+		put_unaligned_le16(w, e + LE_BW);
+		put_unaligned_le16(w & 0xfff, e + LE_HE_OMI2);
+		e[LE_HE_29] = 1;
+	}
+	if (!ht->ht_supported)
+		return;
+
+	exp = IEEE80211_HT_MAX_AMPDU_FACTOR + ht->ampdu_factor;
+	if (vht->vht_supported)
+		exp = max(exp, IEEE80211_HT_MAX_AMPDU_FACTOR +
+			  u32_get_bits(vht->cap,
+				       IEEE80211_VHT_CAP_MAX_A_MPDU_LENGTH_EXPONENT_MASK));
+	put_unaligned_le16(FIELD_PREP(LE_AMPDU_EXP, exp) |
+			   FIELD_PREP(LE_AMPDU_NMPDU, BRCMAX_AMPDU_MAX),
+			   e + LE_AMPDU_LIM);
+	for (tid = 0; tid < IEEE80211_NUM_TIDS; tid++) {
+		if (!bs->ba_win[tid])
+			continue;
+		e[LE_AMPDU_TID(tid)] = bs->ba_win[tid] - 1;
+		e[LE_AMPDU_TID(tid) + 1] = bs->ba_win[tid] - 1;
+	}
+	put_unaligned_le16(BRCMAX_AMPDU_DUR, e + LE_AMPDU_DUR);
+	dens = max_t(unsigned int, BRCMAX_AMPDU_DENS, ht->ampdu_density);
+	put_unaligned_le32(BIT(24 + dens - 1) | (bs->he ? LE_HE_PPE_16US : 0),
+			   e + LE_AMPDU_DENS);
+}
+
+static void brcmax_link_copy(void __iomem *le, const u8 *e, unsigned int len)
+{
+	unsigned int i;
+
+	for (i = 0; i < len; i += 4)
+		writel(get_unaligned_le32(e + i), le + i);
+}
+
+/*
+ * bx->lock held. Address match and link entry of an associated station,
+ * the same index as its rate entry, like the vendor driver.
+ */
+int brcmax_sta_link(struct brcmax *bx, struct ieee80211_vif *vif,
+		    struct ieee80211_sta *sta, bool on)
+{
+	struct brcmax_sta *bs = (void *)sta->drv_priv;
+	void __iomem *le = bx->tx.rlm + BRCMAX_LINK_MEM +
+			   bs->sid * BRCMAX_LINK_LEN;
+	bool enabled = bx->maccontrol & MCTL_EN_MAC;
+	u8 e[BRCMAX_LINK_LEN] = {};
+	unsigned long flags;
+	int ret = 0, err;
+
+	lockdep_assert_held(&bx->lock);
+	if (!on) {
+		spin_lock_irqsave(&bx->tx.lock, flags);
+		bs->linked = false;
+		spin_unlock_irqrestore(&bx->tx.lock, flags);
+		memset(bs->ba_win, 0, sizeof(bs->ba_win));
+	}
+	if (enabled) {
+		ret = brcmax_mac_suspend(bx);
+		if (ret)
+			return ret;
+	}
+	brcmax_amt_write(bx, bs->sid, sta->addr, on ? AMT_VALID | AMT_A2 : 0);
+	if (on) {
+		brcmax_w16(bx, D11_RLM_874, RLM_874_INIT | bs->sid);
+		ret = brcmax_macreq(bx, MACREQ_CMD_ADD, MACREQ_TYPE_ADD,
+				    bs->sid);
+		brcmax_link_fill(bx, vif, sta, true, e);
+	} else {
+		ret = brcmax_macreq(bx, MACREQ_CMD_UPD, MACREQ_TYPE_UPD, bs->sid);
+	}
+	if (ret)
+		dev_err(&bx->core->dev, "MAC request for link %u failed: %d\n",
+			bs->sid, ret);
+	brcmax_link_copy(le, e, BRCMAX_LINK_LEN);
+	brcmax_shm_write(bx, OBJADDR_SHMX, M_LINK_UPD, 1);
+	if (enabled) {
+		err = brcmax_mac_enable(bx);
+		ret = ret ?: err;
+	}
+	if (on && !ret) {
+		spin_lock_irqsave(&bx->tx.lock, flags);
+		bs->linked = true;
+		spin_unlock_irqrestore(&bx->tx.lock, flags);
+	}
+	return ret;
+}
+
+/*
+ * bx->lock held, MAC suspended. Update a valid link entry like the vendor: MAC
+ * request first, then the first 48 bytes.
+ */
+int brcmax_sta_link_upd(struct brcmax *bx, struct ieee80211_vif *vif,
+			struct ieee80211_sta *sta)
+{
+	struct brcmax_sta *bs = (void *)sta->drv_priv;
+	void __iomem *le = bx->tx.rlm + BRCMAX_LINK_MEM +
+			   bs->sid * BRCMAX_LINK_LEN;
+	u8 e[BRCMAX_LINK_LEN];
+	int ret;
+
+	ret = brcmax_macreq(bx, MACREQ_CMD_UPD, MACREQ_TYPE_UPD, bs->sid);
+	if (ret)
+		dev_err(&bx->core->dev, "MAC request for link %u failed: %d\n",
+			bs->sid, ret);
+	brcmax_link_fill(bx, vif, sta, false, e);
+	brcmax_link_copy(le, e, 48);
+	brcmax_shm_write(bx, OBJADDR_SHMX, M_LINK_UPD, 1);
+	return ret;
+}
+
+/* bx->lock held, MAC suspended: group key word of link 63 */
+void brcmax_link63_key(struct brcmax *bx, u16 key)
+{
+	void __iomem *le = bx->tx.rlm + BRCMAX_LINK_MEM +
+			   BRCMAX_RLM_IDX * BRCMAX_LINK_LEN;
+
+	writel(key, le + LE_KEY);
+	brcmax_shm_write(bx, OBJADDR_SHMX, M_LINK_UPD, 1);
+	bx->tx.link63_key = key;
+}
+
+/*
+ * bx->lock held. Set the TX block ack window of one TID (0 = no session)
+ * and update the link entry.
+ */
+int brcmax_sta_ba(struct brcmax *bx, struct ieee80211_vif *vif,
+		  struct ieee80211_sta *sta, u8 tid, u8 win)
+{
+	struct brcmax_sta *bs = (void *)sta->drv_priv;
+	bool enabled = bx->maccontrol & MCTL_EN_MAC;
+	int ret = 0, err;
+
+	lockdep_assert_held(&bx->lock);
+	if (tid >= IEEE80211_NUM_TIDS || win > BRCMAX_AMPDU_MAX)
+		return -EINVAL;
+	bs->ba_win[tid] = win;
+	if (!bs->linked)
+		return 0;
+	if (enabled) {
+		ret = brcmax_mac_suspend(bx);
+		if (ret)
+			return ret;
+	}
+	ret = brcmax_sta_link_upd(bx, vif, sta);
+	if (enabled) {
+		err = brcmax_mac_enable(bx);
+		ret = ret ?: err;
+	}
+	return ret;
+}
+
+/* bx->lock held */
+int brcmax_sta_add(struct brcmax *bx, struct ieee80211_sta *sta)
+{
+	struct brcmax_sta *bs = (void *)sta->drv_priv;
+	unsigned int sid;
+
+	lockdep_assert_held(&bx->lock);
+	/* index 0 is not used, rate index 0 in the TX header is special */
+	sid = find_next_zero_bit(bx->sta_map, BRCMAX_NSTA, 1);
+	if (sid >= BRCMAX_NSTA)
+		return -ENOSPC;
+	set_bit(sid, bx->sta_map);
+	memset(bs, 0, sizeof(*bs));
+	bs->sid = sid;
+	return 0;
+}
+
+/* bx->lock held */
+void brcmax_sta_remove(struct brcmax *bx, struct ieee80211_sta *sta)
+{
+	struct brcmax_sta *bs = (void *)sta->drv_priv;
+
+	lockdep_assert_held(&bx->lock);
+	clear_bit(bs->sid, bx->sta_map);
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c
new file mode 100644
index 000000000000..7eeaa4296d4b
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/tx.c
@@ -0,0 +1,987 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * TX on the four AC fifos, one per mac80211 queue, and the BCMC fifo:
+ * while a station sleeps, mac80211 marks multicast frames to be sent after
+ * the DTIM beacon. They go to fifo 4, and at each DTIM TBTT the host tells
+ * the ucode the frame ID of the last one (like the vendor driver).
+ *
+ * Every TX fifo of d11 rev 130 has two indirect DMA rings on the same
+ * queue number: the data ring with the frame buffers and the AQM ring
+ * with one descriptor per frame. The AQM pointer write starts the frame.
+ * Completion comes from the TX status FIFO (MI_TFS), not from DMA IRQs.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/dma-mapping.h>
+#include <linux/etherdevice.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/unaligned.h>
+#include <net/mac80211.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define BRCMAX_TX_RING_ALIGN	SZ_8K
+
+/* rate/link memory, offsets from the slice window (d11 core - 0x1000) */
+#define BRCMAX_RLM_OFF		0x8c0000
+#define BRCMAX_RLM_SIZE		0x11000
+
+/* TX status, rev 130 */
+#define TXS_VALID		BIT(0)
+#define TXS_INTERM		BIT(2)	/* intermediate A-MPDU status */
+#define TXS_SUPR		GENMASK(7, 4)
+#define TXS_NCONS		GENMASK(14, 8)	/* MPDUs of an A-MPDU status */
+#define TXS_ACK			BIT(15)
+#define TXS_FRAMEID		GENMASK(31, 16)
+#define TXS_FID_QUEUE		GENMASK(6, 0)
+#define TXS_FID_SEQ		GENMASK(15, 7)
+#define TXS_MAX			64	/* statuses per poll */
+#define TXS2_TRIES		GENMASK(7, 0)	/* word 2 */
+
+/* per AC retry word in SHM: short retry 3:0, short fallback limit 7:4 */
+#define M_AC_RETRY(ac)		(0x300 + 2 * (ac))
+#define  RETRY_SFBL		GENMASK(7, 4)
+
+/* TxD (rev 128 TX header) */
+#define TXD_LEN			32
+#define TXD_LOW			2
+#define TXD_HIGH		4
+#define TXD_CHANSPEC		8
+#define TXD_FRAMEID		10
+#define TXD_SEQCTL		12	/* header copy, for the block ack */
+#define TXD_FRAMELEN		14
+#define TXD_IVOFF		16
+#define TXD_LINK		22
+#define TXD_RATE		24
+
+#define TXL_ENCRYPT		0x0020	/* key from the link entry */
+#define TXL_AMPDU		0x0040
+#define TXL_IACK		0x0080	/* expect an ACK */
+#define TXL_IPMQ		0x0200	/* ignore PMQ */
+#define TXL_ASEQ		0x0800	/* ucode sets the sequence number */
+#define TXL_4000		0x4000	/* vendor always sets it, meaning unknown */
+#define TXH_FIXRATE		0x0002
+#define TXH_VHT			0x0004	/* first rate is VHT or HE */
+#define TXD_RATE_SLOT		GENMASK(13, 12)
+#define TXD_LINK_TID		GENMASK(15, 12)
+
+#define TOE_LEN			4
+#define TOE_FLAG		0x02
+#define TOE_EPOCH		0x02	/* byte 2 */
+#define TOE_MGMT		0x40
+#define TOE_CTRL		0x80
+
+/* dma64 TX */
+#define D64_CTRL1_SOF		BIT(31)
+#define D64_CTRL1_EOF		BIT(30)
+#define D64_CTRL1_IOC		BIT(29)
+/* burst 6, multiple outstanding reads 1, prefetch ctl 3, thresh 3 */
+#define BRCMAX_XMT_CONTROL	0x03780040
+#define D64_XC_XE		BIT(0)
+#define D64_XC_CS		BIT(9)
+#define D64_XC_PD		BIT(11)
+#define D64_XS0_XS		GENMASK(31, 28)
+
+/* AQM descriptor */
+#define AQM1_FIFO		GENMASK(27, 24)
+#define AQM1_NDESC		GENMASK(23, 20)
+#define AQM1_DESC		GENMASK(15, 0)
+#define AQM2_LEN		GENMASK(13, 0)
+#define AQM2_LONGHDR		BIT(19)
+#define AQM2_EPOCH		BIT(20)
+#define AQM2_MGMT		BIT(22)
+#define AQM2_CTRL		BIT(23)
+
+/* rate slots of the vendor rate entry 63 */
+#define BRCMAX_SLOT_CCK1	2	/* 1 Mbit/s CCK */
+#define BRCMAX_SLOT_OFDM6	3	/* 6 Mbit/s OFDM */
+
+/*
+ * BME: channel 2 of the M2M DMA core in register mode copies host memory
+ * to the rate memory. The CPU can write the rate memory only before the
+ * ucode first runs, the vendor driver always uses the BME.
+ */
+#define BCMA_CORE_M2MDMA	0x844
+#define BME_CTL0		0x280
+#define BME_CTL1		0x2a0
+#define  BME_CHAN_EN		BIT(0)
+#define  BME_CHAN_BURST		GENMASK_U32(20, 18)
+#define BME_SRC_CTL		0x284	/* write starts the copy */
+#define  BME_GO			BIT(31)
+#define  BME_SRC_DDR		BIT(14)
+#define  BME_LEN		GENMASK(12, 0)
+#define BME_SRC_LO		0x288
+#define BME_SRC_HI		0x28c
+#define BME_DST_CTL		0x2a4
+#define BME_DST_LO		0x2a8
+#define BME_DST_HI		0x2ac
+#define BME_RLM_BASE		0x848c0000	/* rate memory, backplane address */
+#define BME_BUF_LEN		256
+
+/* SHMX copy of the chanspec, SHM copy of PHY 0x1278 (td_sfo) at 80 MHz */
+#define MX_CHANSPEC		0x5a
+#define M_TDSFO			0x192
+
+/*
+ * Vendor rate entry 63 (rate blocks of 32 bytes, PhyCtl0 at +12, core mask
+ * at +16) and link entry 63. Only the first 33 words are non zero.
+ * PhyCtl1 of the 4 blocks (word 3 + 8 * n, bits 23:16) follows the
+ * chanspec, see brcmax_rate63_word().
+ */
+static const u32 brcmax_rate63[2][33] = {
+	{ 0x00000001, 0x4f070b21, 0x0101fc40, 0x00000044, 0x00000003, 0,
+	  0x7e7e7e00, 0x0c000003, 0x7e7e7e7e, 0x040a0a20, 0, 0x00000a40,
+	  0x0a0a0003, 0x00000a0a, 0x7e7e7e0a, 0x7e0a0003, 0x7e7e7e7e,
+	  0x040a0a20, 0, 0x00000a40, 0x0a0a0003, 0x00000a0a, 0x7e7e7e0a,
+	  0x7e0a0003, 0x7e7e7e7e, 0x000b0b21, 0, 0x00000b41, 0x00000003, 0,
+	  0x7e7e7e00, 0x0c000003, 0x7e7e7e7e },
+	{ 0x00000001, 0x62070b21, 0x0101fc40, 0x00000044, 0x00000003, 0,
+	  0x7e7e7e00, 0x0a000003, 0x7e7e7e7e, 0x000b0b21, 0, 0x00000b41,
+	  0x00000003, 0, 0x7e7e7e00, 0x0a000003, 0x7e7e7e7e, 0x000b0b21, 0,
+	  0x00000b41, 0x00000003, 0, 0x7e7e7e00, 0x0a000003, 0x7e7e7e7e,
+	  0x000b0b21, 0, 0x00000b41, 0x00000003, 0, 0x7e7e7e00, 0x0a000003,
+	  0x7e7e7e7e },
+};
+
+static const u32 brcmax_link63[2][2] = {
+	{ 0x80008000, 0x0000e025 },
+	{ 0x80008004, 0x0000e025 },
+};
+
+static struct device *brcmax_tx_dev(struct brcmax *bx)
+{
+	return bx->core->dma_dev;
+}
+
+/* mac80211 queue (IEEE80211_AC_*) to AC fifo: BK 0, BE 1, VI 2, VO 3 */
+static unsigned int brcmax_ac2fifo(unsigned int ac)
+{
+	return BRCMAX_NFIFO - 1 - ac;
+}
+
+static void brcmax_tx_qsel(struct brcmax *bx, unsigned int fifo)
+{
+	brcmax_w32(bx, D11_INDQSEL, BRCMAX_TX_QUEUE(fifo));
+}
+
+static void brcmax_tx_ring_free(struct brcmax *bx, struct brcmax_tx_ring *r)
+{
+	if (r->ring)
+		dma_free_coherent(brcmax_tx_dev(bx), BRCMAX_TX_RING_ALIGN,
+				  r->ring, r->ring_pa);
+	r->ring = NULL;
+}
+
+static int brcmax_tx_ring_alloc(struct brcmax *bx, struct brcmax_tx_ring *r)
+{
+	BUILD_BUG_ON(BRCMAX_NTXD * sizeof(*r->ring) > BRCMAX_TX_RING_ALIGN);
+	BUILD_BUG_ON(!is_power_of_2(BRCMAX_NTXD));
+	BUILD_BUG_ON(TOE_LEN + TXD_LEN != BRCMAX_TXHDR);
+
+	r->ring = dma_alloc_coherent(brcmax_tx_dev(bx), BRCMAX_TX_RING_ALIGN,
+				     &r->ring_pa, GFP_KERNEL);
+	if (!r->ring)
+		return -ENOMEM;
+	if (!IS_ALIGNED(r->ring_pa, BRCMAX_TX_RING_ALIGN) ||
+	    upper_32_bits(r->ring_pa)) {
+		dev_err(&bx->core->dev, "TX ring at %pad not usable\n",
+			&r->ring_pa);
+		brcmax_tx_ring_free(bx, r);
+		return -ENOMEM;
+	}
+	return 0;
+}
+
+/* tx->lock held; copy len bytes of tx->bme_buf to rate memory offset off */
+int brcmax_bme_copy(struct brcmax *bx, u32 off, unsigned int len)
+{
+	struct bcma_device *m2m = bx->tx.m2m;
+	u32 v;
+	int ret;
+
+	bcma_write32(m2m, BME_SRC_HI, 0);
+	bcma_write32(m2m, BME_DST_HI, 0);
+	bcma_write32(m2m, BME_DST_CTL, 0);
+	bcma_write32(m2m, BME_DST_LO, BME_RLM_BASE + off);
+	bcma_write32(m2m, BME_SRC_LO, lower_32_bits(bx->tx.bme_pa));
+	/* buffer in memory before the engine reads it */
+	wmb();
+	bcma_write32(m2m, BME_SRC_CTL, BME_GO | BME_SRC_DDR |
+		     FIELD_PREP(BME_LEN, len));
+	ret = read_poll_timeout_atomic(bcma_read32, v, !(v & BME_GO), 1, 1000,
+				       false, m2m, BME_SRC_CTL);
+	if (ret)
+		dev_err_ratelimited(&bx->core->dev, "BME copy timed out\n");
+	return ret;
+}
+
+static void brcmax_bme_init(struct brcmax *bx)
+{
+	struct bcma_device *m2m = bx->tx.m2m;
+
+	bcma_maskset32(m2m, BME_CTL0, ~BME_CHAN_BURST,
+		       FIELD_PREP(BME_CHAN_BURST, 2) | BME_CHAN_EN);
+	bcma_maskset32(m2m, BME_CTL1, ~BME_CHAN_BURST,
+		       FIELD_PREP(BME_CHAN_BURST, 2) | BME_CHAN_EN);
+}
+
+int brcmax_tx_alloc(struct brcmax *bx)
+{
+	struct brcmax_tx *tx = &bx->tx;
+	unsigned int f;
+	int ret;
+
+	spin_lock_init(&tx->lock);
+	tx->m2m = bcma_find_core(bx->core->bus, BCMA_CORE_M2MDMA);
+	if (!tx->m2m)
+		return -ENODEV;
+	if (!bcma_core_is_enabled(tx->m2m))
+		bcma_core_enable(tx->m2m, 0);
+	tx->bme_buf = dma_alloc_coherent(brcmax_tx_dev(bx), BME_BUF_LEN,
+					 &tx->bme_pa, GFP_KERNEL);
+	if (!tx->bme_buf)
+		return -ENOMEM;
+	if (upper_32_bits(tx->bme_pa)) {
+		ret = -ENOMEM;
+		goto err;
+	}
+	tx->rlm = ioremap(bx->core->addr - 0x1000 + BRCMAX_RLM_OFF,
+			  BRCMAX_RLM_SIZE);
+	if (!tx->rlm)
+		return -ENOMEM;
+	for (f = 0; f < BRCMAX_NTXFIFO; f++) {
+		ret = brcmax_tx_ring_alloc(bx, &tx->q[f].data);
+		if (ret)
+			goto err;
+		ret = brcmax_tx_ring_alloc(bx, &tx->q[f].aqm);
+		if (ret)
+			goto err;
+	}
+	return 0;
+err:
+	brcmax_tx_free(bx);
+	return ret;
+}
+
+/* DMA stopped */
+void brcmax_tx_free(struct brcmax *bx)
+{
+	struct brcmax_tx *tx = &bx->tx;
+	unsigned int f;
+
+	brcmax_tx_flush(bx);
+	for (f = 0; f < BRCMAX_NTXFIFO; f++) {
+		brcmax_tx_ring_free(bx, &tx->q[f].aqm);
+		brcmax_tx_ring_free(bx, &tx->q[f].data);
+	}
+	if (tx->rlm)
+		iounmap(tx->rlm);
+	tx->rlm = NULL;
+	if (tx->bme_buf)
+		dma_free_coherent(brcmax_tx_dev(bx), BME_BUF_LEN, tx->bme_buf,
+				  tx->bme_pa);
+	tx->bme_buf = NULL;
+}
+
+/* drop all frames that are still on the rings, DMA stopped */
+void brcmax_tx_flush(struct brcmax *bx)
+{
+	unsigned int f, i;
+
+	bx->tx.bcmc_fid = BRCMAX_FID_NONE;
+	for (f = 0; f < BRCMAX_NTXFIFO; f++) {
+		struct brcmax_txq *q = &bx->tx.q[f];
+
+		for (i = 0; i < BRCMAX_NTXD; i++) {
+			struct sk_buff *skb = q->skb[i];
+
+			if (!skb)
+				continue;
+			dma_unmap_single(brcmax_tx_dev(bx), q->skb_pa[i],
+					 skb->len, DMA_TO_DEVICE);
+			ieee80211_free_txskb(bx->hw, skb);
+			q->skb[i] = NULL;
+		}
+		q->txin = 0;
+		q->txout = 0;
+	}
+}
+
+static void brcmax_tx_ring_init(struct brcmax *bx, u16 ctl,
+				struct brcmax_tx_ring *r)
+{
+	memset(r->ring, 0, BRCMAX_NTXD * sizeof(*r->ring));
+	r->ring[BRCMAX_NTXD - 1].ctrl1 = cpu_to_le32(D64_CTRL1_EOT);
+	brcmax_w32(bx, ctl, BRCMAX_XMT_CONTROL);
+	brcmax_w32(bx, ctl + D64_ADDRLOW, lower_32_bits(r->ring_pa));
+	brcmax_w32(bx, ctl + D64_ADDRHIGH, 0);
+	brcmax_w32(bx, ctl, BRCMAX_XMT_CONTROL | D64_XC_XE | D64_XC_CS |
+		   D64_XC_PD);
+}
+
+#define RATE63_PC1_WORD(n)	(3 + 8 * (n))
+#define RATE63_PC1		GENMASK(23, 16)
+
+static u32 brcmax_rate63_word(struct brcmax *bx, unsigned int i)
+{
+	u32 v = brcmax_rate63[bx->slice][i];
+
+	if (i % 8 == RATE63_PC1_WORD(0))
+		v = (v & ~RATE63_PC1) |
+		    FIELD_PREP(RATE63_PC1,
+			       brcmax_phyctl1(bx->chanspec, BRCMAX_BW_20));
+	return v;
+}
+
+static void brcmax_rlm_init(struct brcmax *bx)
+{
+	static const u8 zero[ETH_ALEN];
+	void __iomem *rate = bx->tx.rlm + BRCMAX_RATE_MEM +
+			     BRCMAX_RLM_IDX * BRCMAX_RATE_LEN;
+	void __iomem *link = bx->tx.rlm + BRCMAX_LINK_MEM +
+			     BRCMAX_RLM_IDX * BRCMAX_LINK_LEN;
+	unsigned int i;
+
+	bx->tx.rate63_cnt = brcmax_rate63[bx->slice][0] & 0xf;
+	for (i = 0; i < BRCMAX_RATE_LEN / 4; i++)
+		writel(i < ARRAY_SIZE(brcmax_rate63[0]) ?
+		       brcmax_rate63_word(bx, i) : 0, rate + 4 * i);
+	for (i = 0; i < BRCMAX_LINK_LEN / 4; i++)
+		writel(i < ARRAY_SIZE(brcmax_link63[0]) ?
+		       brcmax_link63[bx->slice][i] : 0, link + 4 * i);
+	bx->tx.link63_key = brcmax_link63[bx->slice][1];
+	brcmax_w16(bx, D11_RLM_878, 0x002a);
+	brcmax_w16(bx, D11_RLM_87E, 0x0010);
+	brcmax_w16(bx, D11_RLM_874, 0x503f);
+	/* the address match table holds random data after power up */
+	for (i = 0; i < BRCMAX_NAMT; i++)
+		brcmax_amt_write(bx, i, zero, 0);
+}
+
+/* the chanspec and td_sfo copies of the ucode */
+static void brcmax_tx_shm_chanspec(struct brcmax *bx)
+{
+	u16 cs = bx->chanspec;
+
+	brcmax_shm_write(bx, OBJADDR_SHM, M_CUR_CHANSPEC, cs);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_PHY_CHANSPEC, cs);
+	brcmax_shm_write(bx, OBJADDR_SHMX, MX_CHANSPEC, cs);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_TDSFO, bx->bw == BRCMAX_BW_80 ?
+			 brcmax_phy_read(bx, ACPHY_TDSFO) : 0);
+}
+
+/*
+ * Values the vendor writes before the first MAC enable (bsinit, EDCF and IFS
+ * setup). The ucode suppresses every frame whose chanspec is not the one
+ * in SHM (BADCH).
+ */
+static void brcmax_tx_shm_init(struct brcmax *bx)
+{
+	static const u32 edcf[4][4] = {
+		{ 0x000f0000, 0x000f03ff, 0x00000007, 0x01000007 },
+		{ 0x000f0000, 0x000f003f, 0x00000003, 0x01000003 },
+		{ 0x00070bc0, 0x0007000f, 0x00000001, 0x01000001 },
+		{ 0x000305e0, 0x00030007, 0x00000001, 0x01000001 },
+	};
+	/*
+	 * 0x78 bit 5 turns on the ucode frame lifetime, 0x7c is the lifetime
+	 * (vendor value). With 0 every frame that waits for the medium
+	 * comes back with suppress reason EXPTIME.
+	 */
+	static const u16 shm[][2] = {
+		{ 0x5e, 0x0104 }, { 0x60, 0x10a1 }, { 0x78, 0x0060 },
+		{ 0x7c, 0x0320 }, { 0xd4, 0x0080 }, { 0x52, 0x000b },
+		{ 0x10, 9 }, { 0x5a, 0x0f0f },
+	};
+	/* IFS timing per bandwidth (wlc_bmac_upd_ifs) */
+	static const u16 ifs[][2][6] = {
+		[BRCMAX_BW_20] = {
+			{ 0x69a, 0x14e4, 0x680, 0x0101, 0x682, 0x0201 },
+			{ 0x69a, 0x04e4, 0x680, 0x2929, 0x682, 0x0229 },
+		},
+		[BRCMAX_BW_80] = {
+			{ 0x69a, 0x14e4, 0x680, 0x0d0d, 0x682, 0x020d },
+			{ 0x69a, 0x04e4, 0x680, 0x3434, 0x682, 0x0234 },
+		},
+	};
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(shm); i++)
+		brcmax_shm_write(bx, OBJADDR_SHM, shm[i][0], shm[i][1]);
+	for (i = 0; i < ARRAY_SIZE(edcf); i++)
+		for (j = 0; j < 4; j++) {
+			u16 off = M_EDCF_BLK(i) + j * 4;
+
+			brcmax_shm_write(bx, OBJADDR_SHM, off, edcf[i][j]);
+			brcmax_shm_write(bx, OBJADDR_SHM, off + 2,
+					 edcf[i][j] >> 16);
+		}
+	for (i = 0; i < 2; i++)
+		for (j = 0; j < 6; j += 2)
+			brcmax_w16(bx, ifs[bx->bw][i][j], ifs[bx->bw][i][j + 1]);
+	brcmax_w16(bx, 0x684, 0x0207);
+	brcmax_w16(bx, 0x6a2, 0x0f0f);
+	brcmax_w16(bx, 0x688, brcmax_r16(bx, 0x688) | 4);
+	brcmax_tx_shm_chanspec(bx);
+}
+
+/* MAC suspended, after a channel change */
+void brcmax_tx_chanspec(struct brcmax *bx)
+{
+	brcmax_tx_shm_chanspec(bx);
+}
+
+/*
+ * MAC enabled, after a channel change: PhyCtl1 of rate entry 63. The CPU
+ * cannot write the rate memory any more, so it goes via the BME.
+ */
+void brcmax_tx_rate63(struct brcmax *bx)
+{
+	struct brcmax_tx *tx = &bx->tx;
+	__le32 *m = (__le32 *)tx->bme_buf;
+	unsigned long flags;
+	unsigned int i;
+
+	spin_lock_irqsave(&tx->lock, flags);
+	memset(m, 0, BRCMAX_RATE_USED);
+	for (i = 0; i < ARRAY_SIZE(brcmax_rate63[0]); i++)
+		m[i] = cpu_to_le32(brcmax_rate63_word(bx, i));
+	/* byte 0 counts the changes; the ucode reloads the entry on a new value */
+	tx->rate63_cnt = (tx->rate63_cnt + 1) & 0xf;
+	m[0] = cpu_to_le32((le32_to_cpu(m[0]) & ~0xff) | tx->rate63_cnt);
+	brcmax_bme_copy(bx, BRCMAX_RATE_LEN * BRCMAX_RLM_IDX, BRCMAX_RATE_USED);
+	spin_unlock_irqrestore(&tx->lock, flags);
+}
+
+/* EDCF block of a fifo in SHM, 16 bit words (brcmsmac shm_acparams) */
+#define EDCF_TXOP		0
+#define EDCF_CWMIN		1
+#define EDCF_CWMAX		2
+#define EDCF_CWCUR		3
+#define EDCF_AIFS		4
+#define EDCF_BSLOTS		5
+#define EDCF_REGGAP		6
+#define EDCF_STATUS		7
+#define  EDCF_STATUS_NEWAC	BIT(8)
+
+/* bx->lock held; EDCA parameters of one mac80211 queue */
+int brcmax_tx_conf(struct brcmax *bx, unsigned int ac,
+		   const struct ieee80211_tx_queue_params *params)
+{
+	u16 off = M_EDCF_BLK(brcmax_ac2fifo(ac)), v[EDCF_STATUS + 1];
+	bool enabled = bx->maccontrol & MCTL_EN_MAC;
+	int ret = 0, i;
+
+	lockdep_assert_held(&bx->lock);
+	if (ac >= IEEE80211_NUM_ACS)
+		return -EINVAL;
+	/* TXOP limit in units of 32 us, the ucode wants us */
+	v[EDCF_TXOP] = min_t(u32, params->txop * 32, U16_MAX);
+	v[EDCF_CWMIN] = params->cw_min;
+	v[EDCF_CWMAX] = params->cw_max;
+	v[EDCF_CWCUR] = params->cw_min;
+	v[EDCF_AIFS] = params->aifs;
+	v[EDCF_BSLOTS] = 0;
+	v[EDCF_REGGAP] = params->aifs;
+	if (enabled) {
+		ret = brcmax_mac_suspend(bx);
+		if (ret)
+			return ret;
+	}
+	v[EDCF_STATUS] = brcmax_shm_read(bx, OBJADDR_SHM,
+					 off + 2 * EDCF_STATUS) |
+			 EDCF_STATUS_NEWAC;
+	for (i = 0; i < ARRAY_SIZE(v); i++)
+		brcmax_shm_write(bx, OBJADDR_SHM, off + 2 * i, v[i]);
+	if (enabled)
+		ret = brcmax_mac_enable(bx);
+	return ret;
+}
+
+/* MAC suspended, caller holds bx->lock */
+void brcmax_tx_init(struct brcmax *bx)
+{
+	struct brcmax_tx *tx = &bx->tx;
+	unsigned long flags;
+	unsigned int f;
+
+	spin_lock_irqsave(&tx->lock, flags);
+	brcmax_w32(bx, D11_TX_69C, 1);
+	tx->bcmc_fid = BRCMAX_FID_NONE;
+	for (f = 0; f < BRCMAX_NTXFIFO; f++) {
+		struct brcmax_txq *q = &tx->q[f];
+
+		brcmax_tx_qsel(bx, f);
+		brcmax_tx_ring_init(bx, D11_XMT_DATA, &q->data);
+		brcmax_w32(bx, D11_TX_940, 1);
+		brcmax_tx_ring_init(bx, D11_XMT_AQM, &q->aqm);
+		brcmax_w32(bx, D11_XMT_INTMASK, 0);
+		q->txin = 0;
+		q->txout = 0;
+		q->last_ampdu = false;
+	}
+	spin_unlock_irqrestore(&tx->lock, flags);
+
+	brcmax_bme_init(bx);
+	brcmax_rlm_init(bx);
+	brcmax_tx_shm_init(bx);
+	for (f = 0; f < BRCMAX_NFIFO; f++)
+		tx->q[f].sfbl = FIELD_GET(RETRY_SFBL,
+					  brcmax_shm_read(bx, OBJADDR_SHM,
+							  M_AC_RETRY(f))) ?: 1;
+	tx->q[BRCMAX_FIFO_BCMC].sfbl = 1;
+}
+
+static void brcmax_tx_aqm_stop(struct brcmax *bx)
+{
+	u32 v;
+
+	brcmax_w32(bx, D11_XMT_AQM, 0);
+	if (read_poll_timeout_atomic(brcmax_r32, v,
+				     FIELD_GET(D64_XS0_XS, v) ==
+				     D64_RS_DISABLED, 10, 10000, false, bx,
+				     D11_XMT_AQM + D64_STATUS0))
+		dev_err(&bx->core->dev, "TX AQM DMA did not stop, status %#x\n",
+			v);
+}
+
+/* MAC suspended */
+void brcmax_tx_reset(struct brcmax *bx)
+{
+	unsigned long flags;
+	unsigned int f;
+
+	spin_lock_irqsave(&bx->tx.lock, flags);
+	for (f = 0; f < BRCMAX_NTXFIFO; f++) {
+		brcmax_tx_qsel(bx, f);
+		brcmax_tx_aqm_stop(bx);
+		/* indirect data channel: no disabled status (vendor driver) */
+		brcmax_w32(bx, D11_XMT_DATA, 0);
+	}
+	spin_unlock_irqrestore(&bx->tx.lock, flags);
+}
+
+static void brcmax_tx_fill_txd(struct brcmax *bx, struct ieee80211_sta *sta,
+			       struct sk_buff *skb, unsigned int fifo,
+			       unsigned int idx, unsigned int mpdu_len)
+{
+	struct brcmax_txq *q = &bx->tx.q[fifo];
+	struct ieee80211_tx_info *info = IEEE80211_SKB_CB(skb);
+	struct ieee80211_hdr *hdr = (void *)(skb->data + BRCMAX_TXHDR);
+	u8 *toe = skb->data, *d = skb->data + TOE_LEN;
+	u16 low = TXL_IPMQ | TXL_4000, high, rate, link;
+	bool vht = false;
+	int ridx;
+	u8 slot;
+
+	memset(toe, 0, BRCMAX_TXHDR);
+	toe[0] = TOE_FLAG;
+	if (ieee80211_is_mgmt(hdr->frame_control))
+		toe[1] = TOE_MGMT;
+	else if (ieee80211_is_ctl(hdr->frame_control))
+		toe[1] = TOE_CTRL;
+
+	if (!(info->flags & IEEE80211_TX_CTL_NO_ACK) &&
+	    !is_multicast_ether_addr(hdr->addr1))
+		low |= TXL_IACK;
+	if (info->flags & IEEE80211_TX_CTL_ASSIGN_SEQ)
+		low |= TXL_ASEQ;
+	/*
+	 * Only data frames with rates from rate control use the station
+	 * entry. Frames at the lowest rate (management, EAPOL) would change
+	 * the entry under frames still queued, so they use the fixed entry.
+	 */
+	ridx = -1;
+	if (sta && low & TXL_IACK && ieee80211_is_data(hdr->frame_control) &&
+	    !(info->flags & IEEE80211_TX_CTL_USE_MINRATE) &&
+	    !(info->control.flags & IEEE80211_TX_CTRL_PORT_CTRL_PROTO))
+		ridx = brcmax_rate_sel(bx, sta, info, &vht);
+	if (ridx >= 0 && info->flags & IEEE80211_TX_CTL_AMPDU) {
+		/*
+		 * The ucode joins A-MPDU frames with the same epoch. A new
+		 * epoch starts for another station or TID and when the
+		 * sequence numbers are not in a row. The aggregate uses the
+		 * rate entry of its first frame.
+		 */
+		u16 seq = IEEE80211_SEQ_TO_SN(le16_to_cpu(hdr->seq_ctrl));
+		u16 key = (ridx & 0x3f) | ieee80211_get_tid(hdr) << 8;
+
+		if (!q->last_ampdu || q->last_key != key ||
+		    seq != ((q->last_seq + 1) & IEEE80211_SN_MASK))
+			q->epoch = !q->epoch;
+		q->last_ampdu = true;
+		q->last_key = key;
+		q->last_seq = seq;
+		low |= TXL_AMPDU;
+		low &= ~TXL_ASEQ;
+		vht = false;	/* VHT single MPDU bit */
+		if (q->epoch)
+			toe[2] |= TOE_EPOCH;
+	} else {
+		q->last_ampdu = false;
+	}
+	if (ridx >= 0) {
+		/* start at block 0 of the station entry */
+		rate = ridx;
+		link = (ridx & 0x3f) | FIELD_PREP(TXD_LINK_TID,
+						  ieee80211_is_data_qos(hdr->frame_control) ?
+						  ieee80211_get_tid(hdr) : 0);
+		high = TXH_FIXRATE | (vht ? TXH_VHT : 0);
+		/* A-MPDU frames: the ucode walks the rate chain itself */
+		if (low & TXL_AMPDU)
+			high &= ~TXH_FIXRATE;
+	} else {
+		slot = bx->slice ? BRCMAX_SLOT_OFDM6 : BRCMAX_SLOT_CCK1;
+		rate = BRCMAX_RLM_IDX | FIELD_PREP(TXD_RATE_SLOT, slot);
+		link = BRCMAX_RLM_IDX;
+		high = TXH_FIXRATE;
+		/* the pairwise key is in the station's link entry */
+		if (sta && info->control.hw_key &&
+		    info->control.hw_key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
+			link = ((struct brcmax_sta *)sta->drv_priv)->sid;
+	}
+	/* the ucode adds the MIC, it is not in the buffer */
+	if (info->control.hw_key) {
+		low |= TXL_ENCRYPT;
+		mpdu_len += info->control.hw_key->icv_len;
+	}
+
+	put_unaligned_le16(low, d + TXD_LOW);
+	put_unaligned_le16(high, d + TXD_HIGH);
+	put_unaligned_le16(bx->chanspec, d + TXD_CHANSPEC);
+	put_unaligned_le16(FIELD_PREP(TXS_FID_QUEUE, BRCMAX_TX_QUEUE(fifo)) |
+			   FIELD_PREP(TXS_FID_SEQ, idx), d + TXD_FRAMEID);
+	if (!(low & TXL_ASEQ))
+		put_unaligned_le16(le16_to_cpu(hdr->seq_ctrl), d + TXD_SEQCTL);
+	put_unaligned_le16(mpdu_len + FCS_LEN, d + TXD_FRAMELEN);
+	d[TXD_IVOFF] = ieee80211_hdrlen(hdr->frame_control);
+	put_unaligned_le16(link, d + TXD_LINK);
+	put_unaligned_le16(rate, d + TXD_RATE);
+}
+
+static unsigned int brcmax_tx_pending(struct brcmax_txq *q)
+{
+	return (q->txout - q->txin) & (BRCMAX_NTXD - 1);
+}
+
+/* any context; the frame is freed or owned by the ring afterwards */
+void brcmax_tx_frame(struct brcmax *bx, struct ieee80211_sta *sta,
+		     struct sk_buff *skb)
+{
+	struct brcmax_tx *tx = &bx->tx;
+	struct device *dev = brcmax_tx_dev(bx);
+	unsigned int ac = skb_get_queue_mapping(skb), fifo, mpdu_len, i;
+	struct brcmax_dma64dd *dd, *ad;
+	struct brcmax_txq *q;
+	unsigned long flags;
+	unsigned int aqm_fifo;
+	dma_addr_t pa;
+	u32 c2;
+
+	if (ac >= IEEE80211_NUM_ACS)
+		ac = IEEE80211_AC_BE;
+	fifo = brcmax_ac2fifo(ac);
+	if (IEEE80211_SKB_CB(skb)->flags & IEEE80211_TX_CTL_SEND_AFTER_DTIM)
+		fifo = BRCMAX_FIFO_BCMC;
+	/* the AQM fifo field of BCMC frames is BE, like the vendor driver */
+	aqm_fifo = fifo == BRCMAX_FIFO_BCMC ? brcmax_ac2fifo(IEEE80211_AC_BE) :
+					     fifo;
+	q = &tx->q[fifo];
+	mpdu_len = skb->len;
+	if (mpdu_len < sizeof(struct ieee80211_hdr_3addr) ||
+	    skb_cow_head(skb, BRCMAX_TXHDR))
+		goto drop;
+	skb_push(skb, BRCMAX_TXHDR);
+
+	spin_lock_irqsave(&tx->lock, flags);
+	/* one entry stays free, so a full ring is not seen as empty */
+	if (brcmax_tx_pending(q) >= BRCMAX_NTXD - 1) {
+		spin_unlock_irqrestore(&tx->lock, flags);
+		if (fifo != BRCMAX_FIFO_BCMC)
+			ieee80211_stop_queue(bx->hw, ac);
+		goto drop;
+	}
+	i = q->txout;
+	brcmax_tx_fill_txd(bx, sta, skb, fifo, i, mpdu_len);
+	pa = dma_map_single(dev, skb->data, skb->len, DMA_TO_DEVICE);
+	if (dma_mapping_error(dev, pa) || upper_32_bits(pa)) {
+		if (!dma_mapping_error(dev, pa))
+			dma_unmap_single(dev, pa, skb->len, DMA_TO_DEVICE);
+		spin_unlock_irqrestore(&tx->lock, flags);
+		goto drop;
+	}
+	q->skb[i] = skb;
+	q->skb_pa[i] = pa;
+
+	dd = &q->data.ring[i];
+	dd->ctrl1 = cpu_to_le32(D64_CTRL1_SOF | D64_CTRL1_EOF | D64_CTRL1_IOC |
+				(i == BRCMAX_NTXD - 1 ? D64_CTRL1_EOT : 0));
+	dd->ctrl2 = cpu_to_le32(FIELD_PREP(D64_CTRL2_BC, skb->len));
+	dd->addrlo = cpu_to_le32(lower_32_bits(pa));
+	dd->addrhi = 0;
+
+	c2 = FIELD_PREP(AQM2_LEN, mpdu_len) | AQM2_LONGHDR;
+	if (skb->data[2] & TOE_EPOCH)
+		c2 |= AQM2_EPOCH;
+	if (skb->data[1] & TOE_MGMT)
+		c2 |= AQM2_MGMT;
+	if (skb->data[1] & TOE_CTRL)
+		c2 |= AQM2_CTRL;
+	ad = &q->aqm.ring[i];
+	ad->ctrl1 = cpu_to_le32(D64_CTRL1_SOF | D64_CTRL1_EOF | D64_CTRL1_IOC |
+				(i == BRCMAX_NTXD - 1 ? D64_CTRL1_EOT : 0) |
+				FIELD_PREP(AQM1_FIFO, aqm_fifo) |
+				FIELD_PREP(AQM1_NDESC, 1) |
+				FIELD_PREP(AQM1_DESC,
+					   lower_32_bits(q->data.ring_pa) +
+					   i * sizeof(*dd)));
+	ad->ctrl2 = cpu_to_le32(c2);
+	ad->addrlo = cpu_to_le32(lower_32_bits(pa) + TOE_LEN);
+	ad->addrhi = 0;
+
+	q->txout = (i + 1) & (BRCMAX_NTXD - 1);
+	if (fifo == BRCMAX_FIFO_BCMC)
+		tx->bcmc_fid = get_unaligned_le16(skb->data + TOE_LEN +
+						  TXD_FRAMEID);
+	/* descriptors in memory before the HW sees the pointers */
+	wmb();
+	brcmax_tx_qsel(bx, fifo);
+	brcmax_w32(bx, D11_XMT_DATA + D64_PTR,
+		   lower_32_bits(q->data.ring_pa) + q->txout * sizeof(*dd));
+	brcmax_w32(bx, D11_XMT_AQM + D64_PTR,
+		   lower_32_bits(q->aqm.ring_pa) + q->txout * sizeof(*ad));
+	tx->frames++;
+	q->frames++;
+	if (fifo != BRCMAX_FIFO_BCMC &&
+	    brcmax_tx_pending(q) >= BRCMAX_NTXD - 2)
+		ieee80211_stop_queue(bx->hw, ac);
+	spin_unlock_irqrestore(&tx->lock, flags);
+	return;
+
+drop:
+	bx->txdrop++;
+	ieee80211_free_txskb(bx->hw, skb);
+}
+
+/*
+ * Status words 2 and 3, two rate blocks each: per block one byte MPDU
+ * transmissions, then one byte acked MPDUs.
+ */
+static unsigned int brcmax_txs_tx(const u32 *p1, unsigned int blk)
+{
+	return (p1[2 + blk / 2] >> (16 * (blk & 1))) & 0xff;
+}
+
+/*
+ * One status for a whole A-MPDU: ncons MPDUs from the oldest frame on, and
+ * an ack bitmap by position. The ucode did the retries; MPDUs without ack
+ * are dropped and mac80211 sends a block ack request after the last one.
+ */
+static void brcmax_tx_done_ampdu(struct brcmax *bx, struct brcmax_txq *q,
+				 const u32 *p1, const u32 *p2)
+{
+	struct brcmax_tx *tx = &bx->tx;
+	struct sk_buff *done[BRCMAX_AMPDU_MAX];
+	struct ieee80211_tx_info *info;
+	unsigned int n, k, i, acked, last, cnt;
+	unsigned long flags;
+	u64 bitmap;
+
+	bitmap = p2[1] | (u64)p2[2] << 32;
+	spin_lock_irqsave(&tx->lock, flags);
+	n = clamp_t(unsigned int, FIELD_GET(TXS_NCONS, p1[0]), 1,
+		    min_t(unsigned int, brcmax_tx_pending(q),
+			  BRCMAX_AMPDU_MAX));
+	if (FIELD_GET(TXS_SUPR, p1[0])) {
+		tx->suppressed++;
+		tx->supr[FIELD_GET(TXS_SUPR, p1[0])]++;
+		bitmap = 0;
+	}
+	for (k = 0; k < n; k++) {
+		i = q->txin;
+		done[k] = q->skb[i];
+		if (!done[k])
+			break;
+		q->skb[i] = NULL;
+		q->txin = (i + 1) & (BRCMAX_NTXD - 1);
+		dma_unmap_single(brcmax_tx_dev(bx), q->skb_pa[i],
+				 done[k]->len, DMA_TO_DEVICE);
+	}
+	n = k;
+	if (!n) {
+		tx->bad_status++;
+		spin_unlock_irqrestore(&tx->lock, flags);
+		return;
+	}
+	bitmap &= GENMASK_ULL(n - 1, 0);
+	acked = hweight64(bitmap);
+	tx->ampdu_status++;
+	tx->ampdu_mpdus += n;
+	tx->ampdu_acked += acked;
+	tx->acked += acked;
+	tx->noack += n - acked;
+	spin_unlock_irqrestore(&tx->lock, flags);
+
+	for (k = 0; k < n; k++) {
+		skb_pull(done[k], BRCMAX_TXHDR);
+		info = IEEE80211_SKB_CB(done[k]);
+		ieee80211_tx_info_clear_status(info);
+		if (bitmap & BIT_ULL(k))
+			info->flags |= IEEE80211_TX_STAT_ACK;
+		if (k == n - 1 && acked < n)
+			info->flags |= IEEE80211_TX_STAT_AMPDU_NO_BACK;
+		if (k == 0) {
+			/*
+			 * Rate control status on the first MPDU, with the
+			 * transmissions per rate block.
+			 */
+			info->flags |= IEEE80211_TX_STAT_AMPDU;
+			info->status.ampdu_len = n;
+			info->status.ampdu_ack_len = acked;
+			last = 0;
+			for (i = 0; i < BRCMAX_NRATES &&
+			     info->status.rates[i].idx >= 0; i++)
+				if (brcmax_txs_tx(p1, i))
+					last = i;
+			for (i = 0; i <= last; i++) {
+				cnt = brcmax_txs_tx(p1, i);
+				info->status.rates[i].count =
+					max(DIV_ROUND_UP(cnt, n), 1U);
+			}
+			if (last + 1 < IEEE80211_TX_MAX_RATES)
+				info->status.rates[last + 1].idx = -1;
+		}
+		ieee80211_tx_status_skb(bx->hw, done[k]);
+	}
+}
+
+static void brcmax_tx_done(struct brcmax *bx, const u32 *p1, const u32 *p2)
+{
+	struct brcmax_tx *tx = &bx->tx;
+	struct ieee80211_tx_info *info;
+	struct brcmax_txq *q;
+	struct sk_buff *skb;
+	u32 w0 = p1[0];
+	unsigned int i, fid = FIELD_GET(TXS_FRAMEID, w0), tries = 0, t;
+	unsigned int fifo = FIELD_GET(TXS_FID_QUEUE, fid) - BRCMAX_TX_QUEUE(0);
+	unsigned long flags;
+	bool fixed;
+	int last;
+
+	if (w0 & TXS_INTERM)
+		return;
+	spin_lock_irqsave(&tx->lock, flags);
+	if (fifo >= BRCMAX_NTXFIFO) {
+		tx->bad_status++;
+		spin_unlock_irqrestore(&tx->lock, flags);
+		return;
+	}
+	q = &tx->q[fifo];
+	i = q->txin;
+	skb = q->skb[i];
+	if (!skb || FIELD_GET(TXS_FID_SEQ, fid) != i) {
+		tx->bad_status++;
+		spin_unlock_irqrestore(&tx->lock, flags);
+		return;
+	}
+	if (get_unaligned_le16(skb->data + TOE_LEN + TXD_LOW) & TXL_AMPDU) {
+		spin_unlock_irqrestore(&tx->lock, flags);
+		brcmax_tx_done_ampdu(bx, q, p1, p2);
+		return;
+	}
+	q->skb[i] = NULL;
+	q->txin = (i + 1) & (BRCMAX_NTXD - 1);
+	dma_unmap_single(brcmax_tx_dev(bx), q->skb_pa[i], skb->len,
+			 DMA_TO_DEVICE);
+	fixed = (get_unaligned_le16(skb->data + TOE_LEN + TXD_RATE) &
+		 0xff) == BRCMAX_RLM_IDX;
+	tries = FIELD_GET(TXS2_TRIES, p1[2]);
+	if (FIELD_GET(TXS_SUPR, w0)) {
+		tx->suppressed++;
+		tx->supr[FIELD_GET(TXS_SUPR, w0)]++;
+	} else if (get_unaligned_le16(skb->data + TOE_LEN + TXD_LOW) &
+		   TXL_IACK) {
+		tx->tries[min(tries, 7U)]++;
+		if (w0 & TXS_ACK)
+			tx->acked++;
+		else
+			tx->noack++;
+	}
+	spin_unlock_irqrestore(&tx->lock, flags);
+
+	skb_pull(skb, BRCMAX_TXHDR);
+	info = IEEE80211_SKB_CB(skb);
+	ieee80211_tx_info_clear_status(info);
+	if (fixed) {
+		info->status.rates[0].idx = 0;
+		info->status.rates[0].count = max(tries, 1U);
+		info->status.rates[1].idx = -1;
+	} else {
+		/*
+		 * The status has only the total. Like vendor, assume the ucode
+		 * stays sfbl tries on each block and the rest on the last.
+		 */
+		last = -1;
+		for (i = 0; i < BRCMAX_NRATES && info->status.rates[i].idx >= 0 &&
+		     tries; i++) {
+			t = i + 1 < BRCMAX_NRATES &&
+			    info->status.rates[i + 1].idx >= 0 ?
+			    min(tries, q->sfbl) : tries;
+			info->status.rates[i].count = t;
+			tries -= t;
+			last = i;
+		}
+		if (last + 1 < IEEE80211_TX_MAX_RATES)
+			info->status.rates[last + 1].idx = -1;
+	}
+	if (!FIELD_GET(TXS_SUPR, w0) &&
+	    (w0 & TXS_ACK || info->flags & IEEE80211_TX_CTL_NO_ACK))
+		info->flags |= IEEE80211_TX_STAT_ACK;
+	ieee80211_tx_status_skb(bx->hw, skb);
+}
+
+/*
+ * Frame ID of the last BCMC frame posted since the last call, false if
+ * there is none.
+ */
+bool brcmax_tx_bcmc_take(struct brcmax *bx, u16 *fid)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&bx->tx.lock, flags);
+	*fid = bx->tx.bcmc_fid;
+	bx->tx.bcmc_fid = BRCMAX_FID_NONE;
+	spin_unlock_irqrestore(&bx->tx.lock, flags);
+	return *fid != BRCMAX_FID_NONE;
+}
+
+/* NAPI context: reclaim frames of all pending TX statuses */
+void brcmax_tx_status_poll(struct brcmax *bx)
+{
+	u32 p1[4], p2[4];
+	unsigned int f;
+	int n, i;
+
+	for (n = 0; n < TXS_MAX; n++) {
+		p1[0] = brcmax_r32(bx, D11_TXSTATUS);
+		if (p1[0] == ~0U || !(p1[0] & TXS_VALID))
+			break;
+		for (i = 1; i < 4; i++)
+			p1[i] = brcmax_r32(bx, D11_TXSTATUS + 4 * i);
+		/* a status has two packages, reading word 0 pops one */
+		for (i = 0; i < 4; i++)
+			p2[i] = brcmax_r32(bx, D11_TXSTATUS + 4 * i);
+		bx->tx.last_status[0] = p1[0];
+		bx->tx.last_status[1] = p1[1];
+		bx->tx.last_status[2] = p1[2];
+		bx->tx.last_status[3] = p2[0];
+		brcmax_tx_done(bx, p1, p2);
+	}
+	if (!n)
+		return;
+	for (f = 0; f < BRCMAX_NFIFO; f++)
+		if (brcmax_tx_pending(&bx->tx.q[f]) < BRCMAX_NTXD / 2)
+			ieee80211_wake_queue(bx->hw, BRCMAX_NFIFO - 1 - f);
+}
-- 
2.56.1

