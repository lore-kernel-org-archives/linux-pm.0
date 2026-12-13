Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161703;
	b=rUkNMI+fJtPnU6aHajE8a4u48hmrP/bymfcOgPWSopS8uRcPC8iposdQKxTpZns94Gbb
	 NZUPe80bSz4Fm5TtH9urmupZSLrJbWUu/cVUd+rSeb4UwDq8VH6PgEOLWyNLQXUU+vDDn
	 slvkTy/pOBuIWWuHlccH/wzla50BdSxkwcgpUrUN+XbwHYpRLoeupkTjFL+OzECjMWq1f
	 TOfhwO81q2/TaoCtKnurMDLaLVNNTQ+LxGDpJjgU6blzEAEPeb/w+VG2s8lhIlMIR1Uz9
	 xPknUlmIBLNUSN6VXV1i5nSR2N/ci+v1FYPX+NO00Ajp0wYoMgUtwG7Kh1LP6OhmRpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yVOpE5lPRcxMApgI9Ge8dEEQ4gdBto1FXxIF9j9ZvWQ=;
	b=MD/30ukTniDX/MCTfxKo5v1RRGj2xqQ82Kaje/CChxS2PXv6cFxLXFy4RilGw7V7hf8b
	 1RAm8Nl6v3DVo1s1+uswEfHfsngnn/btTv1Eja2vCcUnmCH7ZVUundoG5TIftyfucQwJe
	 WcJFwyJWS0dsOeCKwhCd+tnREooG05qBPC1yOrVeIk1UugjNjfkn8NybdK7yvwR9lXwdD
	 dB8V491/UQjgEs56PP2HMlCVlYi4T0IbUx53jjNFSxcldY2s/ZTzVqMlvn47DBZp9aokV
	 r1recckWeAutOcGET56E4s1PDYLdSKPqERazrgmbuVI3c3d1TQMedK9D0k2fE2t/EAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6ncWKZu;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438CC606B108
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438CC606B108
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6ncWKZu
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2523070a12.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161699; x=1797766499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVOpE5lPRcxMApgI9Ge8dEEQ4gdBto1FXxIF9j9ZvWQ=;
        b=J6ncWKZubPCHzRtGnLrScl8mYbgF8PLLaYbAe3n5bxgbqWb30pTDp6Vay1jzluR3rj
         ey1rrBCo7dO+4aV0I56/Ckj00lmS8eWceoqHay4A9+ffeYGuQcX84utz1MyQAJV0QVib
         fjWCtLXz+8rG+WErPP1wQNr94L9Ogmt61XhySkx6kZmIg0ZUyZknEEBpkA1B3zZS6AaZ
         EFJsMXjCEpAHTkXpHcC0QZLTkvbCw9VHbQbsLx5Ki1ZHaXFUCg87fHScVfXISrxLBcrG
         TqPbShSWdVfY9ONAdZjgZTv8/ameq+NvhnYTOblcmTz3vsUQjwImuhWmJgtl4WiPlq2z
         Kw9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161699; x=1797766499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVOpE5lPRcxMApgI9Ge8dEEQ4gdBto1FXxIF9j9ZvWQ=;
        b=RvCmtXKrXaHjLIqt90D3LNDg29LfFc9tcId4F58Dh2rb9MuOezJVtFB7Vu31bZVDc3
         wVifpc5RFeRpXZPus76tAl8axpijMNVAEyHIrtyRWlQZ4zerXt/Qr+k7+ZRv7uFejGtt
         ml9L4f7om5Ka5XOFz8QVPyG6Tlt2XpkE1ReKLn9WHGm3vTLrjUISroUZTB1a/XV5AwlT
         +IIaaXJ813GitHx00g462g/G76sTglkw0zaqyIbKsgvmNyRMa12GnsvaxNFZmhch5meo
         mzNxu6O6hWk6Z1CDZwYznE1+sfBUkUZ6pqomSGcuDrWSd2un5XuArytUi1QiSm1LUnRd
         UKdA==
X-Forwarded-Encrypted: i=1; AL+hErEetj/iNslPVXEr2Xhb9LK+20DyJGMgut7rJZlpKWbZFwTlfFrViPKQFtxjgunHKkBGtbxWe6oROA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwi8mu5Of2TEde00/v+X2amFSaqELT61LxSinNP2sE02+t7UNz
	xCZ1jrXQhQm+LcJt4dBWMkyvC9aM5I5oKoU08Ngpxnuv7/tu0uT2NlnQ
X-Gm-Gg: AZFdTZdAaRxRTKlfJL9K8enkyMzvXsDUio+QyQvD5UrSo4qzCb9LTK/9AiYRCX5YRFO
	v6GpgWI3ANwNNewjzIknnwb+xZaY3/oujlWFODH5RaWMejDt083NnF9PWxLyOjSBjr8oZMoJZdP
	cyCX21j2vUz4ltr65KZoz3owE4lzZD40H29rP8ZBBK/DA4vMZDyOL9bIkHg+M1sNwh+e7PQaPZm
	VeHXu3W80JSN/4iWHH/Zrd5epgeQQ2xilMSdbePB2oH0yw3a3du5uziKgEKbP7JyCS6FYbzWMlr
	N3HszvM+VUoX3hDPXq3Nnvmnt9SDvMakYO+JnQjExm4RiaDq2yqGTlRQ1+l9aVA4ufPM+xKA9VR
	jeFDNRUucR5FQ4qpWYOG0vXSXNCJFMOGDUA2iLzotB4Y2rhNSdL5kVds4nn+lA+mfrV/DOQWhtL
	Lpw+SsXd+Id+OiQW9/7gxdppxbs//SC7RDgMSZ84RzJocQ79otxPFRNAXV0RkxdpdJzEjj61P+g
	OBOcbqNB3eL5aPoRFGcV3CtPanPA23xMJuQFPSlUQ/7vxDVvELBFHSy/f3s3ICeIH2vuZHZPxGu
	EaPhVJApVfljS5KDQUOQg2XnWg==
X-Received: by 2002:a17:907:7ba0:b0:c55:1e95:d68 with SMTP id a640c23a62f3a-c55e9e735bdmr289494066b.23.1797161698408;
        Sun, 13 Dec 2026 03:34:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560178b06fsm58103766b.16.2026.12.13.03.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:58 -0800 (PST)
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
Subject: [RFC PATCH 24/25] wifi: brcmax: add mac80211 support and debugfs
Date: Sun, 13 Dec 2026 12:33:59 +0100
Message-ID: <20261213113411.2139181-25-wafgo01@gmail.com>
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

Register with mac80211 (AP and station mode), pass RX frames with the
signal per frame and offer the channels of each band. debugfs has
read-only status files.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../broadcom/brcm80211/brcmax/debugfs.c       | 269 +++++++
 .../broadcom/brcm80211/brcmax/mac80211.c      | 737 ++++++++++++++++++
 2 files changed, 1006 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c
new file mode 100644
index 000000000000..8eb289487598
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/debugfs.c
@@ -0,0 +1,269 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/debugfs.h>
+#include <linux/seq_file.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+static struct dentry *brcmax_dbg_root;
+
+static int brcmax_irq_show(struct seq_file *s, void *unused)
+{
+	struct brcmax *bx = s->private;
+	int i;
+
+	seq_printf(s, "intmask %#x\n", bx->intmask);
+	for (i = 0; i < 32; i++)
+		if (bx->irq_count[i])
+			seq_printf(s, "bit %2d: %lu\n", i, bx->irq_count[i]);
+	for (i = 0; i < 32; i++)
+		if (bx->fifo0_count[i])
+			seq_printf(s, "fifo0 bit %2d: %lu\n", i,
+				   bx->fifo0_count[i]);
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(brcmax_irq);
+
+static int brcmax_rxframes_show(struct seq_file *s, void *unused)
+{
+	struct brcmax *bx = s->private;
+
+	seq_printf(s,
+		   "frames %llu bytes %llu err %llu multi %llu short %llu phy %llu txdrop %llu\n",
+		   bx->rxframes, bx->rxbytes, bx->rxerr, bx->rxdrop_multi,
+		   bx->rxdrop_short, bx->rxdrop_phy, bx->txdrop);
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(brcmax_rxframes);
+
+static int brcmax_sts_show(struct seq_file *s, void *unused)
+{
+	struct brcmax_sts *sts = &((struct brcmax *)s->private)->sts;
+
+	if (!sts->m2m) {
+		seq_puts(s, "off\n");
+		return 0;
+	}
+	seq_printf(s,
+		   "rd %u wr %u entries %llu invalid %llu bad_wr %llu matched %llu unmatched %llu\n",
+		   sts->rd, sts->last_wr, sts->entries, sts->invalid,
+		   sts->bad_wr, sts->matched, sts->unmatched);
+	seq_printf(s, "last %*ph\n", (int)sizeof(sts->last), sts->last);
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(brcmax_sts);
+
+static int brcmax_tpc_show(struct seq_file *s, void *unused)
+{
+	struct brcmax *bx = s->private;
+
+	mutex_lock(&bx->lock);
+	seq_printf(s, "on %d txpower %d target %d idle %d %d index %u %u\n",
+		   bx->tpc_on, bx->txpower, bx->tpc_target, bx->idle_tssi[0],
+		   bx->idle_tssi[1], brcmax_tpc_index(bx, 0),
+		   brcmax_tpc_index(bx, 1));
+	mutex_unlock(&bx->lock);
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(brcmax_tpc);
+
+static int brcmax_tx_show(struct seq_file *s, void *unused)
+{
+	struct brcmax *bx = s->private;
+	struct brcmax_tx *tx = &bx->tx;
+	unsigned long flags;
+	int i;
+
+	spin_lock_irqsave(&tx->lock, flags);
+	seq_printf(s,
+		   "frames %llu acked %llu suppressed %llu bad_status %llu\n",
+		   tx->frames, tx->acked, tx->suppressed, tx->bad_status);
+	for (i = 0; i < BRCMAX_NTXFIFO; i++)
+		seq_printf(s, "fifo %d frames %llu in %u out %u\n", i,
+			   tx->q[i].frames, tx->q[i].txin, tx->q[i].txout);
+	seq_printf(s, "bcn on %d written %llu tsf %#x nbss %#x\n",
+		   bx->bcn_on, bx->bcn_sent,
+		   brcmax_r32(bx, D11_TSF_TIMERLOW),
+		   bx->bcn_on ? brcmax_shm_read(bx, OBJADDR_SHM, M_MBSS_NBCN) : 0);
+	seq_printf(s, "dtim %u bcmc fid %#x\n", bx->dtim_cnt, tx->bcmc_fid);
+	seq_printf(s, "noack %llu supr", tx->noack);
+	for (i = 0; i < ARRAY_SIZE(tx->supr); i++)
+		seq_printf(s, " %u", tx->supr[i]);
+	seq_printf(s, "\nampdu status %llu mpdus %llu acked %llu",
+		   tx->ampdu_status, tx->ampdu_mpdus, tx->ampdu_acked);
+	seq_printf(s, "\nrx decrypted %llu decrypt_err %llu link63 key %#x",
+		   tx->decrypted, tx->decrypt_err, tx->link63_key);
+	seq_puts(s, "\ntries");
+	for (i = 0; i < ARRAY_SIZE(tx->tries); i++)
+		seq_printf(s, " %u", tx->tries[i]);
+	seq_putc(s, '\n');
+	seq_printf(s, "last %08x %08x %08x %08x\n", tx->last_status[0],
+		   tx->last_status[1], tx->last_status[2], tx->last_status[3]);
+	spin_unlock_irqrestore(&tx->lock, flags);
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(brcmax_tx);
+
+static int brcmax_noise_show(struct seq_file *s, void *unused)
+{
+	struct brcmax *bx = s->private;
+	s8 core[BRCMAX_NCORES], noise;
+	int c, ret;
+
+	mutex_lock(&bx->lock);
+	ret = brcmax_noise_sample(bx, core, &noise);
+	mutex_unlock(&bx->lock);
+	if (ret)
+		return ret;
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		seq_printf(s, "core%d %d\n", c, core[c]);
+	seq_printf(s, "noise %d\n", noise);
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(brcmax_noise);
+
+static int brcmax_rssi_show(struct seq_file *s, void *unused)
+{
+	struct brcmax *bx = s->private;
+	struct brcmax_rssi r;
+	int c, ret;
+
+	mutex_lock(&bx->lock);
+	ret = brcmax_rssi_get(bx, &r);
+	mutex_unlock(&bx->lock);
+	if (ret)
+		return ret;
+	for (c = 0; c < BRCMAX_NCORES; c++)
+		seq_printf(s, "core%d avg %d max %d\n", c, r.avg[c], r.max[c]);
+	seq_printf(s, "rxstrt %u\nrxbeaconobss %u\n", r.rxstrt,
+		   r.rxbeaconobss);
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(brcmax_rssi);
+
+static const struct {
+	u16 off;
+	u8 width;
+	const char *name;
+} brcmax_dbg_regs[] = {
+	{ D11_INTSTAT_FIFO0, 32, "intstat_fifo0" },
+	{ D11_INTMASK_FIFO0, 32, "intmask_fifo0" },
+	{ D11_MACCONTROL, 32, "maccontrol" },
+	{ D11_MACINTSTATUS, 32, "macintstatus" },
+	{ D11_MACINTMASK, 32, "macintmask" },
+	{ D11_PSMX_MACCONTROL, 32, "psmx_maccontrol" },
+	{ D11_PSMX_MACINTSTATUS, 32, "psmx_macintstatus" },
+	{ D11_PSM_PC, 32, "psm_pc" },
+	{ D11_CLK_CTL_ST, 32, "clk_ctl_st" },
+	{ D11_RCV_CONTROL, 32, "rcvcontrol" },
+	{ D11_RCV_PTR, 32, "rcvptr" },
+	{ D11_RCV_ADDRLOW, 32, "rcvaddrlow" },
+	{ D11_RCV_ADDRHIGH, 32, "rcvaddrhigh" },
+	{ D11_RCV_STATUS0, 32, "rcvstatus0" },
+	{ D11_RCV_STATUS1, 32, "rcvstatus1" },
+	{ D11_MINOR_REV, 32, "minor_rev" },
+	{ D11_PHYVERSION, 16, "phyversion" },
+	{ D11_FASTPWRUP_DLY, 16, "fastpwrup_dly" },
+	{ D11_PHY_CTL, 16, "phy_ctl" },
+	{ D11_BMC_CTL, 16, "bmc_ctl" },
+	{ D11_BMC_CMD, 16, "bmc_cmd" },
+	{ D11_BMC_MAXBUFS, 16, "bmc_maxbufs" },
+	{ D11_BMC_MINBUFS, 16, "bmc_minbufs" },
+	{ D11_BMC_CONFIG, 16, "bmc_config" },
+	{ D11_BMC_DESC, 16, "bmc_desc" },
+	{ D11_BMC_9E0, 16, "bmc_9e0" },
+	{ D11_BMC_MAXBUF, 16, "bmc_maxbuf" },
+	{ D11_BMC_TPL_STAT0, 16, "bmc_tpl_stat0" },
+	{ D11_BMC_TPL_STAT1, 16, "bmc_tpl_stat1" },
+	{ D11_BMC_MEMSZ, 32, "bmc_memsz" },
+};
+
+static int brcmax_regs_show(struct seq_file *s, void *unused)
+{
+	struct brcmax *bx = s->private;
+	int i;
+
+	seq_printf(s, "ioctl %#010x\n", bcma_aread32(bx->core, BCMA_IOCTL));
+	for (i = 0; i < ARRAY_SIZE(brcmax_dbg_regs); i++) {
+		u16 off = brcmax_dbg_regs[i].off;
+		u32 v = brcmax_dbg_regs[i].width == 32 ? brcmax_r32(bx, off) :
+							 brcmax_r16(bx, off);
+
+		seq_printf(s, "%#05x %-18s %#010x\n", off,
+			   brcmax_dbg_regs[i].name, v);
+	}
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(brcmax_regs);
+
+#define BRCMAX_DBG_SHM_LEN	0x800
+
+static int brcmax_shm_show(struct seq_file *s, void *unused)
+{
+	struct brcmax *bx = s->private;
+	u16 off;
+
+	mutex_lock(&bx->lock);
+	for (off = 0; off < BRCMAX_DBG_SHM_LEN; off += 2) {
+		if (!(off % 16))
+			seq_printf(s, "%s%04x:", off ? "\n" : "", off);
+		seq_printf(s, " %04x", brcmax_shm_read(bx, OBJADDR_SHM, off));
+	}
+	seq_putc(s, '\n');
+	mutex_unlock(&bx->lock);
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(brcmax_shm);
+
+static int brcmax_ucode_show(struct seq_file *s, void *unused)
+{
+	struct brcmax *bx = s->private;
+	int ret;
+
+	mutex_lock(&bx->lock);
+	if (bx->maccontrol & MCTL_EN_MAC) {
+		mutex_unlock(&bx->lock);
+		return -EBUSY;
+	}
+	ret = brcmax_ucode_verify(bx, OBJADDR_UCM, &bx->fw[BRCMAX_FW_UCODE]) ?:
+	      brcmax_ucode_verify(bx, OBJADDR_UCM | OBJADDR_PSMX,
+				  &bx->fw[BRCMAX_FW_UCODEX]);
+	seq_printf(s, "rev %u.%u verify %s\n",
+		   brcmax_shm_read(bx, OBJADDR_SHM, M_BOM_REV_MAJOR),
+		   brcmax_shm_read(bx, OBJADDR_SHM, M_BOM_REV_MINOR),
+		   ret ? "FAIL" : "ok");
+	mutex_unlock(&bx->lock);
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(brcmax_ucode);
+
+void brcmax_debugfs_init(struct brcmax *bx)
+{
+	if (!brcmax_dbg_root)
+		brcmax_dbg_root = debugfs_create_dir(KBUILD_MODNAME, NULL);
+	bx->dbg = debugfs_create_dir(dev_name(&bx->core->dev), brcmax_dbg_root);
+	debugfs_create_file("irq", 0400, bx->dbg, bx, &brcmax_irq_fops);
+	debugfs_create_file("rxframes", 0400, bx->dbg, bx,
+			    &brcmax_rxframes_fops);
+	debugfs_create_file("sts", 0400, bx->dbg, bx, &brcmax_sts_fops);
+	debugfs_create_file("tx", 0400, bx->dbg, bx, &brcmax_tx_fops);
+	debugfs_create_file("tpc", 0400, bx->dbg, bx, &brcmax_tpc_fops);
+	debugfs_create_file("noise", 0400, bx->dbg, bx, &brcmax_noise_fops);
+	debugfs_create_file("rssi", 0400, bx->dbg, bx, &brcmax_rssi_fops);
+	debugfs_create_file("regs", 0400, bx->dbg, bx, &brcmax_regs_fops);
+	debugfs_create_file("shm", 0400, bx->dbg, bx, &brcmax_shm_fops);
+	debugfs_create_file("ucode", 0400, bx->dbg, bx, &brcmax_ucode_fops);
+}
+
+void brcmax_debugfs_exit(struct brcmax *bx)
+{
+	debugfs_remove_recursive(bx->dbg);
+	bx->dbg = NULL;
+}
+
+void brcmax_debugfs_cleanup(void)
+{
+	debugfs_remove_recursive(brcmax_dbg_root);
+	brcmax_dbg_root = NULL;
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c
new file mode 100644
index 000000000000..51c1238107da
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/mac80211.c
@@ -0,0 +1,737 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * mac80211 glue: monitor and one AP or station interface per slice; the
+ * channel can change inside the band and bandwidth of the slice. Frames to stations
+ * use the rates of mac80211 rate control (rate.c), all others the lowest
+ * legacy rate.
+ * Beacons are sent by the ucode from a template (beacon.c).
+ */
+
+#include <linux/bitfield.h>
+#include <linux/etherdevice.h>
+#include <linux/unaligned.h>
+#include <net/mac80211.h>
+
+#include "brcmax.h"
+#include "regs.h"
+#include "rxhdr.h"
+
+#define BRCMAX_RATE(r, f)	{ .bitrate = (r), .flags = (f) }
+
+static struct ieee80211_rate brcmax_rates[] = {
+	BRCMAX_RATE(10, 0),
+	BRCMAX_RATE(20, IEEE80211_RATE_SHORT_PREAMBLE),
+	BRCMAX_RATE(55, IEEE80211_RATE_SHORT_PREAMBLE),
+	BRCMAX_RATE(110, IEEE80211_RATE_SHORT_PREAMBLE),
+	BRCMAX_RATE(60, 0),
+	BRCMAX_RATE(90, 0),
+	BRCMAX_RATE(120, 0),
+	BRCMAX_RATE(180, 0),
+	BRCMAX_RATE(240, 0),
+	BRCMAX_RATE(360, 0),
+	BRCMAX_RATE(480, 0),
+	BRCMAX_RATE(540, 0),
+};
+
+#define BRCMAX_NCCK	4
+
+/* PLCP SIGNAL in 100 kbit/s (CCK) or L-SIG RATE (OFDM) -> brcmax_rates[] */
+static int brcmax_rate_idx(unsigned int ft, u8 sig)
+{
+	static const u8 ofdm[16] = {
+		[0xb] = 4, [0xf] = 5, [0xa] = 6, [0xe] = 7,
+		[0x9] = 8, [0xd] = 9, [0x8] = 10, [0xc] = 11,
+	};
+
+	if (ft == RXS2_FT_OFDM)
+		return ofdm[sig & 0xf] ?: -1;
+	switch (sig) {
+	case 10:
+		return 0;
+	case 20:
+		return 1;
+	case 55:
+		return 2;
+	case 110:
+		return 3;
+	}
+	return -1;
+}
+
+/* channel numbers per slice: 2.4 GHz 1-13, 5 GHz 36-64, 100-144, 149-165 */
+static const u8 brcmax_chan_2g[] = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13 };
+static const u8 brcmax_chan_5g[] = {
+	36, 40, 44, 48, 52, 56, 60, 64, 100, 104, 108, 112, 116, 120, 124,
+	128, 132, 136, 140, 144, 149, 153, 157, 161, 165,
+};
+
+static const u8 brcmax_rx_bw[4] = {
+	RATE_INFO_BW_20, RATE_INFO_BW_40, RATE_INFO_BW_80, RATE_INFO_BW_160,
+};
+
+/* rate of a received frame from the frame type and the PHY PLCP */
+static bool brcmax_rx_rate(struct brcmax *bx, unsigned int ft, u16 st2,
+			   const u8 *plcp, struct ieee80211_rx_status *rs)
+{
+	unsigned int nsts;
+	u32 v;
+	int idx;
+
+	switch (ft) {
+	case RXS2_FT_CCK:
+	case RXS2_FT_OFDM:
+		idx = brcmax_rate_idx(ft, plcp[0]);
+		/* rates are relative to the band, 5 GHz has no CCK */
+		if (idx >= 0 && bx->sband.band != NL80211_BAND_2GHZ)
+			idx -= BRCMAX_NCCK;
+		if (idx < 0)
+			return false;
+		rs->encoding = RX_ENC_LEGACY;
+		rs->rate_idx = idx;
+		return true;
+	case RXS2_FT_HT:
+		rs->encoding = RX_ENC_HT;
+		rs->rate_idx = FIELD_GET(HTSIG0_MCS, plcp[0]);
+		if (rs->rate_idx > 76)
+			return false;
+		rs->bw = plcp[0] & HTSIG0_40 ? RATE_INFO_BW_40 : RATE_INFO_BW_20;
+		if (plcp[3] & HTSIG3_SGI)
+			rs->enc_flags |= RX_ENC_FLAG_SHORT_GI;
+		if (plcp[3] & HTSIG3_LDPC)
+			rs->enc_flags |= RX_ENC_FLAG_LDPC;
+		rs->enc_flags |= FIELD_GET(HTSIG3_STBC, plcp[3]) <<
+				 RX_ENC_FLAG_STBC_SHIFT;
+		if (plcp[3] & HTSIG3_AGG)
+			rs->flag |= RX_FLAG_AMPDU_DETAILS;
+		return true;
+	case RXS2_FT_VHT:
+		v = get_unaligned_le16(plcp);
+		nsts = FIELD_GET(VHTA1_NSTS, v) + 1;
+		rs->encoding = RX_ENC_VHT;
+		rs->rate_idx = FIELD_GET(VHTA2_MCS, plcp[3]);
+		rs->nss = v & VHTA1_STBC ? max(nsts / 2, 1U) : nsts;
+		rs->bw = brcmax_rx_bw[FIELD_GET(VHTA1_BW, v)];
+		if (plcp[3] & VHTA2_SGI)
+			rs->enc_flags |= RX_ENC_FLAG_SHORT_GI;
+		if (plcp[3] & VHTA2_LDPC)
+			rs->enc_flags |= RX_ENC_FLAG_LDPC;
+		if (v & VHTA1_STBC)
+			rs->enc_flags |= 1 << RX_ENC_FLAG_STBC_SHIFT;
+		rs->flag |= RX_FLAG_AMPDU_DETAILS;
+		return rs->rate_idx <= 9;
+	case RXS2_FT_HE:
+		/* only single user frames */
+		if (FIELD_GET(RXS2_HEFMT, st2) > 1)
+			return false;
+		v = get_unaligned_le32(plcp);
+		rs->encoding = RX_ENC_HE;
+		rs->rate_idx = FIELD_GET(HESIGA_MCS, v);
+		rs->nss = plcp[4] & HESIG4_STBC ? 1 :
+			  FIELD_GET(HESIGA_NSTS, v) + 1;
+		rs->bw = brcmax_rx_bw[FIELD_GET(HESIGA_BW, v)];
+		rs->he_dcm = !!(v & HESIGA_DCM);
+		switch (FIELD_GET(HESIGA_GI, v)) {
+		case 2:
+			rs->he_gi = NL80211_RATE_INFO_HE_GI_1_6;
+			break;
+		case 3:
+			rs->he_gi = NL80211_RATE_INFO_HE_GI_3_2;
+			break;
+		default:
+			rs->he_gi = NL80211_RATE_INFO_HE_GI_0_8;
+		}
+		if (plcp[4] & HESIG4_LDPC)
+			rs->enc_flags |= RX_ENC_FLAG_LDPC;
+		rs->flag |= RX_FLAG_AMPDU_DETAILS;
+		return rs->rate_idx <= 11;
+	}
+	return false;
+}
+
+/* NAPI context: pass one frame from an RX buffer to mac80211 */
+void brcmax_rx_frame(struct brcmax *bx, const u8 *buf, u32 len)
+{
+	struct ieee80211_rx_status *rs, rx;
+	unsigned int ft, off, pad, seq;
+	s8 signal, chain[BRCMAX_NCORES];
+	struct sk_buff *skb;
+	u16 st1, st2;
+	bool has_sig;
+	int c;
+
+	/* consume the status for every frame, also for dropped ones */
+	has_sig = brcmax_sts_signal(bx, get_unaligned_le16(buf + RXH_SEQ),
+				    &signal, chain);
+	if (!READ_ONCE(bx->started))
+		return;
+
+	pad = get_unaligned_le16(buf + RXH_MRXS) & MRXS_PAD ? RXH_PAD : 0;
+	off = BRCMAX_HWRXOFF + pad;
+	if (len < pad + RXH_PLCP_AREA + RXH_MIN_MPDU) {
+		bx->rxdrop_short++;
+		return;
+	}
+	st1 = get_unaligned_le16(buf + RXH_STATUS1);
+	st2 = get_unaligned_le16(buf + RXH_STATUS2);
+	ft = FIELD_GET(RXS2_FT, st2);
+	memset(&rx, 0, sizeof(rx));
+	if (!brcmax_rx_rate(bx, ft, st2, buf + off + RXH_PLCP_OFF, &rx)) {
+		bx->rxdrop_phy++;
+		return;
+	}
+	/* CCMP header and MIC stay, mac80211 checks the PN */
+	if (st1 & RXS1_DECATT) {
+		if (st1 & RXS1_DECERR) {
+			bx->tx.decrypt_err++;
+			return;
+		}
+		bx->tx.decrypted++;
+		rx.flag |= RX_FLAG_DECRYPTED;
+	}
+	seq = get_unaligned_le16(buf + RXH_SEQ) & 0xfff;
+
+	len -= pad + RXH_PLCP_AREA;
+	skb = napi_alloc_skb(&bx->napi, len);
+	if (!skb)
+		return;
+	skb_put_data(skb, buf + off + RXH_PLCP_AREA, len);
+
+	rs = IEEE80211_SKB_RXCB(skb);
+	*rs = rx;
+	rs->band = bx->sband.band;
+	rs->freq = READ_ONCE(bx->freq);
+	/* all MPDUs of one PPDU have the same RX sequence */
+	if (rs->flag & RX_FLAG_AMPDU_DETAILS)
+		rs->ampdu_reference = seq;
+	if (has_sig) {
+		bx->sts.matched++;
+		rs->signal = signal;
+		for (c = 0; c < BRCMAX_NCORES; c++) {
+			if (chain[c] == S8_MIN)
+				continue;
+			rs->chains |= BIT(c);
+			rs->chain_signal[c] = chain[c];
+		}
+	} else {
+		bx->sts.unmatched++;
+		rs->flag |= RX_FLAG_NO_SIGNAL_VAL;
+	}
+	if (st1 & RXS1_FCSERR)
+		rs->flag |= RX_FLAG_FAILED_FCS_CRC;
+	ieee80211_rx_napi(bx->hw, NULL, skb, &bx->napi);
+}
+
+static void brcmax_op_tx(struct ieee80211_hw *hw,
+			 struct ieee80211_tx_control *control,
+			 struct sk_buff *skb)
+{
+	struct brcmax *bx = hw->priv;
+
+	if (!READ_ONCE(bx->started)) {
+		bx->txdrop++;
+		ieee80211_free_txskb(hw, skb);
+		return;
+	}
+	brcmax_tx_frame(bx, control->sta, skb);
+}
+
+static int brcmax_op_start(struct ieee80211_hw *hw)
+{
+	struct brcmax *bx = hw->priv;
+
+	WRITE_ONCE(bx->started, true);
+	return 0;
+}
+
+static void brcmax_op_stop(struct ieee80211_hw *hw, bool suspend)
+{
+	struct brcmax *bx = hw->priv;
+
+	WRITE_ONCE(bx->started, false);
+	cancel_delayed_work_sync(&bx->bcn_work);
+	/* pairs with napi_schedule_prep(): no frame after stop returns */
+	smp_mb();
+	napi_synchronize(&bx->napi);
+}
+
+static int brcmax_op_add_interface(struct ieee80211_hw *hw,
+				   struct ieee80211_vif *vif)
+{
+	struct brcmax *bx = hw->priv;
+	int ret = 0;
+
+	if (vif->type != NL80211_IFTYPE_AP && vif->type != NL80211_IFTYPE_STATION)
+		return -EOPNOTSUPP;
+	mutex_lock(&bx->lock);
+	if (bx->vif) {
+		ret = -EBUSY;
+	} else {
+		ret = brcmax_vif_hw_set(bx, vif->addr,
+					vif->type == NL80211_IFTYPE_AP, true);
+		if (!ret)
+			WRITE_ONCE(bx->vif, vif);
+	}
+	mutex_unlock(&bx->lock);
+	return ret;
+}
+
+static void brcmax_op_remove_interface(struct ieee80211_hw *hw,
+				       struct ieee80211_vif *vif)
+{
+	struct brcmax *bx = hw->priv;
+
+	cancel_delayed_work_sync(&bx->bcn_work);
+	mutex_lock(&bx->lock);
+	if (bx->vif == vif) {
+		brcmax_bcn_stop(bx);
+		brcmax_vif_hw_set(bx, vif->addr, false, false);
+		WRITE_ONCE(bx->vif, NULL);
+	}
+	mutex_unlock(&bx->lock);
+}
+
+#define ACPHY_HE_COLOR		0x1325
+#define  HE_COLOR_MASK		GENMASK(5, 0)
+#define  HE_COLOR_CFG		GENMASK(14, 12)
+#define ACPHY_HE_CTL		0x1320
+#define  HE_CTL_COLOR		GENMASK(5, 4)
+
+/* bx->lock held. BSS color for the PHY, the HE PLCP and new links. */
+static void brcmax_he_color(struct brcmax *bx, u8 color)
+{
+	bx->he_color = color;
+	brcmax_phy_mod(bx, ACPHY_HE_COLOR, HE_COLOR_CFG,
+		       FIELD_PREP(HE_COLOR_CFG, 4));
+	brcmax_phy_mod(bx, ACPHY_HE_COLOR, HE_COLOR_MASK, color);
+	brcmax_phy_mod(bx, ACPHY_HE_CTL, HE_CTL_COLOR,
+		       FIELD_PREP(HE_CTL_COLOR, 2));
+}
+
+static void brcmax_op_bss_info_changed(struct ieee80211_hw *hw,
+				       struct ieee80211_vif *vif,
+				       struct ieee80211_bss_conf *info,
+				       u64 changed)
+{
+	struct brcmax *bx = hw->priv;
+	int ret = 0;
+
+	mutex_lock(&bx->lock);
+	if (bx->vif != vif)
+		goto out;
+	if (changed & BSS_CHANGED_TXPOWER && info->txpower != INT_MIN) {
+		bx->txpower = info->txpower;
+		brcmax_tpc_target(bx);
+	}
+	if (vif->type == NL80211_IFTYPE_STATION) {
+		if (changed & BSS_CHANGED_BSSID && info->bssid)
+			ret = brcmax_bssid_set(bx, info->bssid);
+		if (ret)
+			dev_err(&bx->core->dev, "BSSID set failed: %d\n", ret);
+		goto out;
+	}
+	if (changed & (BSS_CHANGED_BEACON_ENABLED | BSS_CHANGED_BEACON_INT)) {
+		if (info->enable_beacon && info->beacon_int)
+			ret = brcmax_bcn_start(bx, vif, info->beacon_int,
+					       info->dtim_period);
+		else
+			brcmax_bcn_stop(bx);
+	} else if (changed & BSS_CHANGED_BEACON && bx->bcn_on) {
+		mod_delayed_work(system_wq, &bx->bcn_work, 0);
+	}
+	if (changed & BSS_CHANGED_HE_BSS_COLOR)
+		brcmax_he_color(bx, info->he_bss_color.enabled ?
+				info->he_bss_color.color : 0);
+	if (ret)
+		dev_err(&bx->core->dev, "beacon start failed: %d\n", ret);
+out:
+	mutex_unlock(&bx->lock);
+}
+
+static int brcmax_op_set_tim(struct ieee80211_hw *hw, struct ieee80211_sta *sta,
+			     bool set)
+{
+	struct brcmax *bx = hw->priv;
+
+	mod_delayed_work(system_wq, &bx->bcn_work, 0);
+	return 0;
+}
+
+/*
+ * The slice stays at its bandwidth (bx->bw). A narrower channel uses the
+ * hardware block that holds it, like the vendor driver with a 20 MHz BSS on an
+ * 80 MHz chanspec.
+ */
+static int brcmax_chanspec(struct brcmax *bx,
+			   const struct cfg80211_chan_def *def, u16 *cs)
+{
+	unsigned int ch = def->chan->hw_value, start;
+
+	if (def->width > NL80211_CHAN_WIDTH_80 ||
+	    (bx->bw != BRCMAX_BW_80 && def->width > NL80211_CHAN_WIDTH_20))
+		return -EINVAL;
+	if (def->chan->band == NL80211_BAND_2GHZ) {
+		*cs = FIELD_PREP(CS_BW, BRCMAX_BW_20 + 2) | ch;
+		return 0;
+	}
+	if (bx->bw != BRCMAX_BW_80) {
+		*cs = CS_BAND_5G | FIELD_PREP(CS_BW, BRCMAX_BW_20 + 2) | ch;
+		return 0;
+	}
+	if (ch >= 149)
+		start = 149;
+	else if (ch >= 100)
+		start = 100;
+	else
+		start = 36;
+	start += (ch - start) / 16 * 16;
+	*cs = CS_BAND_5G | FIELD_PREP(CS_BW, BRCMAX_BW_80 + 2) |
+	      FIELD_PREP(CS_SB, (ch - start) / 4) | (start + 6);
+	return 0;
+}
+
+static int brcmax_op_config(struct ieee80211_hw *hw, int radio_idx,
+			    u32 changed)
+{
+	struct brcmax *bx = hw->priv;
+	const struct cfg80211_chan_def *def = &hw->conf.chandef;
+	u16 cs;
+	int ret;
+
+	if (changed & IEEE80211_CONF_CHANGE_POWER) {
+		mutex_lock(&bx->lock);
+		bx->txpower = hw->conf.power_level;
+		brcmax_tpc_target(bx);
+		mutex_unlock(&bx->lock);
+	}
+	if (!(changed & IEEE80211_CONF_CHANGE_CHANNEL) || !def->chan)
+		return 0;
+	ret = brcmax_chanspec(bx, def, &cs);
+	if (ret)
+		return ret;
+	mutex_lock(&bx->lock);
+	ret = brcmax_set_chanspec(bx, cs);
+	mutex_unlock(&bx->lock);
+	if (ret) {
+		dev_err(&bx->core->dev, "chanspec %#x failed: %d\n", cs, ret);
+		return ret;
+	}
+	WRITE_ONCE(bx->freq, def->chan->center_freq);
+	return 0;
+}
+
+#define BRCMAX_FIF	(FIF_FCSFAIL | FIF_OTHER_BSS | FIF_BCN_PRBRESP_PROMISC)
+
+static void brcmax_op_configure_filter(struct ieee80211_hw *hw,
+				       unsigned int changed_flags,
+				       unsigned int *total_flags, u64 multicast)
+{
+	struct brcmax *bx = hw->priv;
+	unsigned int f = *total_flags & BRCMAX_FIF;
+	u32 v = 0;
+
+	if (f & FIF_FCSFAIL)
+		v |= MCTL_KEEPBADFCS;
+	if (f & FIF_OTHER_BSS)
+		v |= MCTL_PROMISC;
+	if (f & FIF_BCN_PRBRESP_PROMISC)
+		v |= MCTL_BCNS_PROMISC;
+
+	mutex_lock(&bx->lock);
+	brcmax_mctrl(bx, MCTL_KEEPBADFCS | MCTL_PROMISC | MCTL_BCNS_PROMISC,
+		     v);
+	mutex_unlock(&bx->lock);
+	*total_flags = f;
+}
+
+static int brcmax_op_sta_state(struct ieee80211_hw *hw,
+			       struct ieee80211_vif *vif,
+			       struct ieee80211_sta *sta,
+			       enum ieee80211_sta_state old,
+			       enum ieee80211_sta_state new)
+{
+	struct brcmax *bx = hw->priv;
+	int ret = 0;
+
+	mutex_lock(&bx->lock);
+	if (old == IEEE80211_STA_NOTEXIST && new == IEEE80211_STA_NONE)
+		ret = brcmax_sta_add(bx, sta);
+	else if (old == IEEE80211_STA_NONE && new == IEEE80211_STA_NOTEXIST)
+		brcmax_sta_remove(bx, sta);
+	else if (old == IEEE80211_STA_AUTH && new == IEEE80211_STA_ASSOC)
+		ret = brcmax_sta_link(bx, vif, sta, true);
+	else if (old == IEEE80211_STA_ASSOC && new == IEEE80211_STA_AUTH)
+		brcmax_sta_link(bx, vif, sta, false);
+	mutex_unlock(&bx->lock);
+	return ret;
+}
+
+static int brcmax_op_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
+			     struct ieee80211_vif *vif,
+			     struct ieee80211_sta *sta,
+			     struct ieee80211_key_conf *key)
+{
+	struct brcmax *bx = hw->priv;
+	int ret;
+
+	mutex_lock(&bx->lock);
+	ret = brcmax_set_key(bx, cmd, vif, sta, key);
+	mutex_unlock(&bx->lock);
+	return ret;
+}
+
+static int brcmax_op_conf_tx(struct ieee80211_hw *hw,
+			     struct ieee80211_vif *vif,
+			     unsigned int link_id, u16 ac,
+			     const struct ieee80211_tx_queue_params *params)
+{
+	struct brcmax *bx = hw->priv;
+	int ret;
+
+	mutex_lock(&bx->lock);
+	ret = brcmax_tx_conf(bx, ac, params);
+	mutex_unlock(&bx->lock);
+	return ret;
+}
+
+/*
+ * RX block ack: the ucode sends the block ack itself and mac80211 does the
+ * reordering. Without a session the ucode does not take HT and VHT frames
+ * from the station.
+ *
+ * TX: the ucode builds the A-MPDUs with the window from the link entry and
+ * does the retries; the ADDBA exchange is done by mac80211.
+ */
+static int brcmax_op_ampdu_action(struct ieee80211_hw *hw,
+				  struct ieee80211_vif *vif,
+				  struct ieee80211_ampdu_params *params)
+{
+	struct brcmax *bx = hw->priv;
+	struct ieee80211_sta *sta = params->sta;
+	u8 win;
+	int ret;
+
+	switch (params->action) {
+	case IEEE80211_AMPDU_RX_START:
+	case IEEE80211_AMPDU_RX_STOP:
+		return 0;
+	case IEEE80211_AMPDU_TX_START:
+		if (!sta->deflink.ht_cap.ht_supported)
+			return -EOPNOTSUPP;
+		return IEEE80211_AMPDU_TX_START_IMMEDIATE;
+	case IEEE80211_AMPDU_TX_OPERATIONAL:
+		win = min_t(u16, params->buf_size, BRCMAX_AMPDU_MAX);
+		if (!win)
+			return -EINVAL;
+		mutex_lock(&bx->lock);
+		ret = brcmax_sta_ba(bx, vif, sta, params->tid, win);
+		mutex_unlock(&bx->lock);
+		return ret;
+	case IEEE80211_AMPDU_TX_STOP_CONT:
+	case IEEE80211_AMPDU_TX_STOP_FLUSH:
+	case IEEE80211_AMPDU_TX_STOP_FLUSH_CONT:
+		mutex_lock(&bx->lock);
+		ret = brcmax_sta_ba(bx, vif, sta, params->tid, 0);
+		mutex_unlock(&bx->lock);
+		if (params->action == IEEE80211_AMPDU_TX_STOP_CONT)
+			ieee80211_stop_tx_ba_cb_irqsafe(vif, sta->addr,
+							params->tid);
+		return ret;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static const struct ieee80211_ops brcmax_ops = {
+	.add_chanctx = ieee80211_emulate_add_chanctx,
+	.remove_chanctx = ieee80211_emulate_remove_chanctx,
+	.change_chanctx = ieee80211_emulate_change_chanctx,
+	.switch_vif_chanctx = ieee80211_emulate_switch_vif_chanctx,
+	.tx = brcmax_op_tx,
+	.wake_tx_queue = ieee80211_handle_wake_tx_queue,
+	.start = brcmax_op_start,
+	.stop = brcmax_op_stop,
+	.add_interface = brcmax_op_add_interface,
+	.remove_interface = brcmax_op_remove_interface,
+	.bss_info_changed = brcmax_op_bss_info_changed,
+	.set_tim = brcmax_op_set_tim,
+	.config = brcmax_op_config,
+	.configure_filter = brcmax_op_configure_filter,
+	.sta_state = brcmax_op_sta_state,
+	.ampdu_action = brcmax_op_ampdu_action,
+	.conf_tx = brcmax_op_conf_tx,
+	.set_key = brcmax_op_set_key,
+};
+
+/*
+ * HE-SU in AP mode, MCS 0-9: the rates come from minstrel_ht as VHT rates.
+ * No beamforming, trigger frames, OFDMA or TWT.
+ */
+static void brcmax_he_caps(struct brcmax *bx,
+			   struct ieee80211_supported_band *sband)
+{
+	struct ieee80211_sband_iftype_data *d = &bx->he_data;
+	struct ieee80211_sta_he_cap *he = &d->he_cap;
+	u16 map = 0xffff;
+	int i;
+
+	d->types_mask = BIT(NL80211_IFTYPE_AP);
+	he->has_he = true;
+	if (bx->bw == BRCMAX_BW_80)
+		he->he_cap_elem.phy_cap_info[0] =
+			IEEE80211_HE_PHY_CAP0_CHANNEL_WIDTH_SET_40MHZ_80MHZ_IN_5G;
+	he->he_cap_elem.phy_cap_info[1] =
+		IEEE80211_HE_PHY_CAP1_DEVICE_CLASS_A |
+		IEEE80211_HE_PHY_CAP1_LDPC_CODING_IN_PAYLOAD;
+	he->he_cap_elem.phy_cap_info[9] =
+		IEEE80211_HE_PHY_CAP9_NOMINAL_PKT_PADDING_16US;
+	for (i = 0; i < BRCMAX_NCORES; i++) {
+		map &= ~(3 << (2 * i));
+		map |= IEEE80211_HE_MCS_SUPPORT_0_9 << (2 * i);
+	}
+	he->he_mcs_nss_supp.rx_mcs_80 = cpu_to_le16(map);
+	he->he_mcs_nss_supp.tx_mcs_80 = cpu_to_le16(map);
+	he->he_mcs_nss_supp.rx_mcs_160 = cpu_to_le16(0xffff);
+	he->he_mcs_nss_supp.tx_mcs_160 = cpu_to_le16(0xffff);
+	he->he_mcs_nss_supp.rx_mcs_80p80 = cpu_to_le16(0xffff);
+	he->he_mcs_nss_supp.tx_mcs_80p80 = cpu_to_le16(0xffff);
+	_ieee80211_set_sband_iftype_data(sband, d, 1);
+}
+
+/* two streams; 40/80 MHz only when the slice runs at 80 MHz */
+static void brcmax_ht_vht_caps(struct brcmax *bx,
+			       struct ieee80211_supported_band *sband)
+{
+	struct ieee80211_sta_ht_cap *ht = &sband->ht_cap;
+	struct ieee80211_sta_vht_cap *vht = &sband->vht_cap;
+	u16 map = 0xffff;
+	int i;
+
+	ht->ht_supported = true;
+	ht->cap = IEEE80211_HT_CAP_SGI_20 | IEEE80211_HT_CAP_LDPC_CODING;
+	ht->ampdu_factor = IEEE80211_HT_MAX_AMPDU_64K;
+	ht->ampdu_density = IEEE80211_HT_MPDU_DENSITY_NONE;
+	for (i = 0; i < BRCMAX_NCORES; i++)
+		ht->mcs.rx_mask[i] = 0xff;
+	ht->mcs.tx_params = IEEE80211_HT_MCS_TX_DEFINED;
+	if (sband->band != NL80211_BAND_5GHZ)
+		return;
+
+	if (bx->bw == BRCMAX_BW_80)
+		ht->cap |= IEEE80211_HT_CAP_SUP_WIDTH_20_40 |
+			   IEEE80211_HT_CAP_SGI_40;
+	vht->vht_supported = true;
+	vht->cap = IEEE80211_VHT_CAP_MAX_MPDU_LENGTH_3895 |
+		   IEEE80211_VHT_CAP_RXLDPC;
+	if (bx->bw == BRCMAX_BW_80)
+		vht->cap |= IEEE80211_VHT_CAP_SHORT_GI_80;
+	for (i = 0; i < BRCMAX_NCORES; i++) {
+		map &= ~(3 << (2 * i));
+		map |= IEEE80211_VHT_MCS_SUPPORT_0_9 << (2 * i);
+	}
+	vht->vht_mcs.rx_mcs_map = cpu_to_le16(map);
+	vht->vht_mcs.tx_mcs_map = cpu_to_le16(map);
+	brcmax_he_caps(bx, sband);
+}
+
+/*
+ * Without the tune table of the firmware only the channel of the PHY
+ * state works: 6 on 2.4 GHz, 36 (or the 80 MHz block 36-48) on 5 GHz.
+ */
+static void brcmax_chan_init(struct brcmax *bx,
+			     struct ieee80211_supported_band *sband)
+{
+	bool tune = bx->fw[BRCMAX_FW_CHAN_S0 + bx->slice].data;
+	const u8 *list = bx->slice ? brcmax_chan_5g : brcmax_chan_2g;
+	unsigned int i, n = bx->slice ? ARRAY_SIZE(brcmax_chan_5g) :
+					ARRAY_SIZE(brcmax_chan_2g);
+
+	sband->band = bx->slice ? NL80211_BAND_5GHZ : NL80211_BAND_2GHZ;
+	/* control channel of the PHY state: 6 or 36 */
+	bx->freq = ieee80211_channel_to_frequency(bx->slice ? 36 : 6,
+						  sband->band);
+	sband->channels = bx->chan;
+	sband->n_channels = 0;
+	for (i = 0; i < n && sband->n_channels < BRCMAX_MAX_CHANS; i++) {
+		struct ieee80211_channel *c = &bx->chan[sband->n_channels];
+		unsigned int ch = list[i];
+
+		/* no 80 MHz block for 165 */
+		if (bx->bw == BRCMAX_BW_80 && ch == 165)
+			continue;
+		if (!tune && ch != FIELD_GET(CS_CHAN, bx->chanspec) &&
+		    (bx->bw != BRCMAX_BW_80 || ch > 48))
+			continue;
+		c->band = sband->band;
+		c->hw_value = ch;
+		c->center_freq = ieee80211_channel_to_frequency(ch, c->band);
+		c->max_power = BRCMAX_TXPOWER_MAX;
+		sband->n_channels++;
+	}
+}
+
+struct brcmax *brcmax_mac80211_alloc(struct device *dev)
+{
+	struct ieee80211_hw *hw;
+	struct brcmax *bx;
+
+	hw = ieee80211_alloc_hw(sizeof(*bx), &brcmax_ops);
+	if (!hw)
+		return NULL;
+	SET_IEEE80211_DEV(hw, dev);
+	bx = hw->priv;
+	bx->hw = hw;
+	bx->txpower = BRCMAX_TXPOWER_DEF;
+	INIT_DELAYED_WORK(&bx->bcn_work, brcmax_bcn_work);
+	INIT_WORK(&bx->dtim_work, brcmax_bcn_dtim_work);
+	return bx;
+}
+
+void brcmax_mac80211_free(struct brcmax *bx)
+{
+	ieee80211_free_hw(bx->hw);
+}
+
+int brcmax_mac80211_register(struct brcmax *bx)
+{
+	struct ieee80211_hw *hw = bx->hw;
+	struct ieee80211_supported_band *sband = &bx->sband;
+	u8 addr[ETH_ALEN];
+
+	brcmax_chan_init(bx, sband);
+	if (sband->band == NL80211_BAND_2GHZ) {
+		sband->bitrates = brcmax_rates;
+		sband->n_bitrates = ARRAY_SIZE(brcmax_rates);
+	} else {
+		sband->bitrates = brcmax_rates + BRCMAX_NCCK;
+		sband->n_bitrates = ARRAY_SIZE(brcmax_rates) - BRCMAX_NCCK;
+	}
+	brcmax_ht_vht_caps(bx, sband);
+	hw->wiphy->bands[sband->band] = sband;
+
+	/* mac80211 adds the monitor mode itself */
+	hw->wiphy->interface_modes = BIT(NL80211_IFTYPE_AP) |
+				     BIT(NL80211_IFTYPE_STATION);
+	/* HT needs QoS; one TX fifo per AC */
+	hw->queues = IEEE80211_NUM_ACS;
+	hw->extra_tx_headroom = BRCMAX_TXHDR;
+	hw->sta_data_size = sizeof(struct brcmax_sta);
+	hw->max_rates = BRCMAX_NRATES;
+	hw->max_rate_tries = 7;
+	ieee80211_hw_set(hw, RX_INCLUDES_FCS);
+	ieee80211_hw_set(hw, SIGNAL_DBM);
+	ieee80211_hw_set(hw, AMPDU_AGGREGATION);
+	ieee80211_hw_set(hw, REPORTS_TX_ACK_STATUS);
+	/* no default station interface, the user picks the mode */
+	ieee80211_hw_set(hw, NO_AUTO_VIF);
+	hw->max_tx_aggregation_subframes = BRCMAX_AMPDU_MAX;
+
+	eth_random_addr(addr);
+	SET_IEEE80211_PERM_ADDR(hw, addr);
+
+	return ieee80211_register_hw(hw);
+}
+
+void brcmax_mac80211_unregister(struct brcmax *bx)
+{
+	ieee80211_unregister_hw(bx->hw);
+}
-- 
2.56.1

