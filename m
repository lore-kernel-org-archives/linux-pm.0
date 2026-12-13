Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161698;
	b=4nAo0BH0dQqmqlUYfBM1zqwscWe/Qc/nwVL7NIIQ+ctkZyiaS+pu+k6Qi/Cns45JPp8y
	 wvxu1djgWSX6YUPT4ZrjbSn0rBWkJ04amEqVY4ihS0EW7rmpfSvn4cFsU4qa7k3AdQTTV
	 3pCi6w1Sd4+61tsXW1zssQGZsaQoeqEtz+yhbsEmUhhGIAOpkQ2/w6VJbCHLKxIMznwM4
	 /owBDZ7v5KorJub6RWDugihFqIcb6SBsQs6O1BVRBDNBLbip5D9SmzbP/yNc3V+yvRZsw
	 fC7y22KkiByxb1ECIPcUQqTt4jGrVU9aX/+1AMJF1JidMrODUm657/Wjh1g7zDNHZeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bc7gqLvipcEeI0QQrsu0KazUoOOtMjNUiY5ObgyHNts=;
	b=RRJx4SvnBoo3krnafm0+pgQa3KsJ/n2ly7EWyLxhIGC5lS4eQCNIwkYzl9As1+66u1VJ
	 7LdEahoRR2NmpKHXq5EQ6ZIaZuCz5qRI9X7fZp6x2QYaSeCOKCfSJx8LBs/N9IiKpj0sB
	 1b0KCpR3y2k0QggouYZooOP+eAilj2ZC4EO0nl5SnlFl37G2zTZW0ramvUvmCdJap66Ey
	 ecF3Ccs+Kr4OEdkgEjRQP98cqShvlE4dVddwVNG/AkjYZNNsQMc9pXHl75XW1+T8XZ+d+
	 seQwEWMmtMk9dYx/tKy1hirp7+9b93zxCoqL9qOem+Ti3uFle90pVhj6RsNgGNWuwFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLPObFFi;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CEA60A2631
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69CEA60A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLPObFFi
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e81a4f7aso230047766b.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161696; x=1797766496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bc7gqLvipcEeI0QQrsu0KazUoOOtMjNUiY5ObgyHNts=;
        b=JLPObFFijDMZgpG0cWPui8Sl7GXPmrjBuBfIktGCUtbUIPUVjgxhsAtuABKYINpU90
         mNw6aoioNWMZnfjmS8SEWKIbPH0iqNkawkGLqCfqZR1y9D0k86vI3YOskygYXw70st23
         QDHSbMlLeUZWFB6lRiN560T/9+/FS85u7nI/g7cBxyRqrJ347NtlvoIEYj3ZwSARASxV
         8xxB0hYc5BiEUzwUVY0ToAIMOOAfxmeSCs/6WemgicvNj9brO7dLpaclg2auBEB6mnCV
         DPubr46B+tpx0NYDMQcUUd/1rVYw1iUUXl0J+yerF4ra8LAST+hxJ7JfhsWsYt9iiFQP
         w/VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161696; x=1797766496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bc7gqLvipcEeI0QQrsu0KazUoOOtMjNUiY5ObgyHNts=;
        b=U76RHcpQPhWwHQg3l3ilvj7Dlw9jAoYIn4v4lJqK9riP0gVD+TH9BhOUAUT0WqGj2X
         TjCq0DC6h/QUNEtbmK+x1E50INGaro8BxsZx6TmC6iwB7TkssN5wDhcVfUE6dxXJOnhY
         INnucgqgaiQb8bIRwbu8EmEHvh0+YMF5gIHbS2tjJ395F0YJTuJHIvl4aBNEYiiJXwQc
         j/REHKtMtQgXhqUttAXoGRHD3R0uZTjgXJ0NbYTbpsEOL9fGtlak2OoSXCouicOkBhDz
         Lg9+xP/uyMTGbTb3zPqMJn8gBnmquykWbXEv9n8a435GXL4v26Rr1M0uNnD6b2JrsIU6
         z3Ww==
X-Forwarded-Encrypted: i=1; AL+hErHbL4jnejEwIbINtcl44obgpUzbqZ3Qa4tyC3A2k+dYgv2los325t/XgyRaAruLNH5nVffWuajnHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrvtdRxtpDX/X5BGMjNU7wD2LEpRikKvYrf5td1VktCHb7U+H0
	8EB+MwkNWAoFlTbR5dt3x7deZhir/4hB0J718ozELix3rn85jLKeGBQj
X-Gm-Gg: AZFdTZcjD1LGFLvZFtOD34RuKPKh6A5VY38x9Q6L1dD/YqkvGd2bBZwCzCxosGqad/r
	7XMGEILRmEC9qEZYwLNJk8Sd/UHopVWukDQIGFlX7xMl0wQh2b4frALIV0Z5BtVLuj0/eXZHvzN
	wxhTzImzUdfgmM8VCBaGkEL1SHqtO2/f5gqP+D5fs6XSppbf7xEwkVQBjlS4p5TJoCl7GQOoQJ3
	sbYe4Mr8aDF/FuzQvOHHfyX0JeqIktJBRxY34iogH8du+2Sm/NebFaPSOGrPr4EvbvX66gTqiKN
	QO+JGfonhD25yQwoTj4crWpY0Es9fReM7w6lVlvV5KJA5DzC8bQSfW3uGzoJ8s5O1dhJBeRwgLj
	a+hqZDPbO6wStBRwHuI3q3zptGAgSyq7oj7EAmENe8N/537qR9VUtUAFFubhstzZyio0VMo0YO6
	SMsf341Xprvvo7suJISgTBZwGKie8zXROUnzROrSLt/QmXPoOfr+EiytWnnGYaKRJrbUE+hHGjM
	OIXhZRhmM/WNK4PhiPqKzENvoEQ0tB7fqJO7126YVFT+duw01pMUUKdK1Jb3+cd8+xBIYR4Jn3C
	ZE6COVriuUuxle+ItL7oEddHag==
X-Received: by 2002:a17:907:3d87:b0:c51:e8c8:8dd with SMTP id a640c23a62f3a-c55f39a5066mr179359766b.23.1797161695800;
        Sun, 13 Dec 2026 03:34:55 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788edfsm58159066b.13.2026.12.13.03.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:55 -0800 (PST)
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
Subject: [RFC PATCH 22/25] wifi: brcmax: add MAC control, beacons and keys
Date: Sun, 13 Dec 2026 12:33:57 +0100
Message-ID: <20261213113411.2139181-23-wafgo01@gmail.com>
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

Add core reset and MAC bring-up, hardware beacons for AP mode (MBSS
mode of the ucode, multicast after DTIM) and hardware CCMP keys.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../broadcom/brcm80211/brcmax/beacon.c        | 214 ++++++++++
 .../wireless/broadcom/brcm80211/brcmax/key.c  | 122 ++++++
 .../wireless/broadcom/brcm80211/brcmax/mac.c  | 390 ++++++++++++++++++
 3 files changed, 726 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/key.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c
new file mode 100644
index 000000000000..0acc83dbb4ef
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/beacon.c
@@ -0,0 +1,214 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Hardware beacons. The ucode runs in MBSS mode (HF1 bit 2, like the vendor)
+ * and sends the template of our BSS index at each TBTT; it inserts the
+ * TSF. The host rewrites the template when the beacon changes (TIM).
+ * The ucode keeps the DTIM count and sends the BCMC fifo after the DTIM
+ * beacon up to the frame ID the host writes at the DTIM TBTT interrupt.
+ * 1M CCK on 2.4 GHz, 6M OFDM on 5 GHz.
+ */
+
+#include <linux/unaligned.h>
+#include <net/mac80211.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define OFDM_L_SIG_6M	0xb
+
+static unsigned int brcmax_bcn_idx(struct ieee80211_vif *vif)
+{
+	return vif->addr[5] & 0xf;
+}
+
+static void brcmax_bcn_plcp(struct brcmax *bx, u8 *plcp, unsigned int len)
+{
+	/* the PLCP length counts the FCS */
+	len += FCS_LEN;
+	memset(plcp, 0, BCN_PLCP_LEN);
+	if (bx->sband.band == NL80211_BAND_2GHZ) {
+		plcp[0] = 10;		/* 1 Mbit/s in 100 kbit/s */
+		plcp[1] = 0x04;		/* long preamble */
+		put_unaligned_le16(len * 8, plcp + 2);
+	} else {
+		u32 sig = OFDM_L_SIG_6M | (len & 0xfff) << 5;
+
+		plcp[0] = sig;
+		plcp[1] = sig >> 8;
+		plcp[2] = sig >> 16;
+	}
+}
+
+static void brcmax_shm_wbyte(struct brcmax *bx, u16 off, u8 val)
+{
+	u16 w = brcmax_shm_read(bx, OBJADDR_SHM, off & ~1);
+
+	if (off & 1)
+		w = (w & 0x00ff) | val << 8;
+	else
+		w = (w & 0xff00) | val;
+	brcmax_shm_write(bx, OBJADDR_SHM, off & ~1, w);
+}
+
+/* bx->lock held */
+int brcmax_bcn_write(struct brcmax *bx, struct ieee80211_vif *vif)
+{
+	unsigned int idx = brcmax_bcn_idx(vif);
+	u16 i, tim_off = 0, tim_len = 0;
+	u8 plcp[BCN_PLCP_LEN];
+	u8 ssid_len = vif->cfg.ssid_len;
+	struct sk_buff *skb;
+	int ret = 0;
+
+	lockdep_assert_held(&bx->lock);
+	skb = ieee80211_beacon_get_tim(bx->hw, vif, &tim_off, &tim_len, 0);
+	if (!skb)
+		return -ENOMEM;
+	if (BCN_PLCP_LEN + skb->len > BCN_TPL_MAX) {
+		ret = -EMSGSIZE;
+		goto out;
+	}
+
+	/* the ucode does not use the templates while this is 0xffff */
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_NBCN, 0xffff);
+	brcmax_bcn_plcp(bx, plcp, skb->len);
+	brcmax_w32(bx, D11_TPL_WRPTR, T_BCN_TPL(idx));
+	for (i = 0; i < BCN_PLCP_LEN; i += 4)
+		brcmax_w32(bx, D11_TPL_WRDATA, get_unaligned_le32(plcp + i));
+	for (i = 0; i < skb->len; i += 4) {
+		u8 w[4] = {};
+
+		memcpy(w, skb->data + i, min_t(u32, 4, skb->len - i));
+		brcmax_w32(bx, D11_TPL_WRDATA, get_unaligned_le32(w));
+	}
+	brcmax_shm_write(bx, OBJADDR_SHM, M_BCN_LEN(idx),
+			 BCN_PLCP_LEN + skb->len);
+	brcmax_shm_wbyte(bx, M_MBSS_SSIDLEN(idx) + (idx & 1), ssid_len);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_TIMBPOS,
+			 BCN_PLCP_LEN + tim_off - ssid_len);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_NBCN2, 1);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_NBCN, 1);
+	bx->bcn_sent++;
+out:
+	dev_kfree_skb_any(skb);
+	return ret;
+}
+
+static void brcmax_bcn_params(struct brcmax *bx, struct ieee80211_vif *vif)
+{
+	bool cck = bx->sband.band == NL80211_BAND_2GHZ;
+	u16 phyctl = cck ? BCN_PHYCTL_CCK1 : BCN_PHYCTL_OFDM6;
+	const u8 *a = vif->addr;
+
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BASE, a[0] | a[1] << 8);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BASE + 2, a[2] | a[3] << 8);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BASE + 4,
+			 a[4] | (a[5] & 0xf0) << 8);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_IDXMASK, 0xf);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_TPL_SIZE, BCN_TPL_MAX);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_TPL_END, BCN_TPL_END);
+	brcmax_shm_write(bx, OBJADDR_SHM,
+			 M_MBSS_BCMC_FID(brcmax_bcn_idx(vif)), BRCMAX_FID_NONE);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BCMC_MAP, 0);
+	brcmax_w16(bx, D11_PRETBTT, MBSS_PRETBTT_US);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_PRETBTT, MBSS_PRETBTT_US);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_PRETBTT, MBSS_PRETBTT_US);
+
+	brcmax_shm_write(bx, OBJADDR_SHM, M_BCN_PHYCTL0, phyctl);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_BCN_PHYCTL0_X, phyctl);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_BCN_PHYCTL1,
+			 brcmax_phyctl1(bx->chanspec, BRCMAX_BW_20));
+	brcmax_shm_write(bx, OBJADDR_SHM, M_BCN_PHYCTL1_X,
+			 brcmax_phyctl1(bx->chanspec, BRCMAX_BW_20));
+	brcmax_shm_write(bx, OBJADDR_SHM, M_BCN_TXANT, 3);
+	/* vendor value; 0x8080 (no offset) sends at full power */
+	brcmax_shm_write(bx, OBJADDR_SHM, M_BCN_PWR_OFF, 0x0a0a);
+	/* TSF offset: preamble + airtime of the 24 byte header (vendor) */
+	brcmax_shm_write(bx, OBJADDR_SHM, M_BCN_TXTSF_OFF,
+			 cck ? 0x183 : 0x3a);
+}
+
+/* bx->lock held: start beacons with interval bi (TU) and DTIM period */
+int brcmax_bcn_start(struct brcmax *bx, struct ieee80211_vif *vif,
+		     u16 bi, u8 dtim)
+{
+	bool enabled = bx->maccontrol & MCTL_EN_MAC;
+	u32 bi_us = bi * 1024;
+	int ret;
+
+	lockdep_assert_held(&bx->lock);
+	if (enabled) {
+		ret = brcmax_mac_suspend(bx);
+		if (ret)
+			return ret;
+	}
+	brcmax_bcn_params(bx, vif);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_DTIM_PERIOD, dtim ?: 1);
+	ret = brcmax_bcn_write(bx, vif);
+
+	brcmax_mctrl(bx, MCTL_TBTTHOLD, MCTL_TBTTHOLD);
+	brcmax_w32(bx, D11_TSF_TIMERLOW, 0);
+	brcmax_w32(bx, D11_TSF_TIMERHIGH, 0);
+	brcmax_w32(bx, D11_TSF_CFPREP, bi_us << CFPREP_CBI_SHIFT);
+	brcmax_w32(bx, D11_TSF_CFPSTART, bi_us);
+	brcmax_mctrl(bx, MCTL_TBTTHOLD, 0);
+	bx->bcn_on = !ret;
+	if (enabled) {
+		int err = brcmax_mac_enable(bx);
+
+		ret = ret ?: err;
+	}
+	return ret;
+}
+
+/* bx->lock held */
+void brcmax_bcn_stop(struct brcmax *bx)
+{
+	lockdep_assert_held(&bx->lock);
+	if (!bx->bcn_on)
+		return;
+	bx->bcn_on = false;
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_NBCN, 0);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_NBCN2, 0);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BCMC_MAP, 0);
+	brcmax_w32(bx, D11_TSF_CFPREP, 0x80000000);
+	brcmax_w32(bx, D11_TSF_CFPSTART, 0x02000000);
+}
+
+/* process context: refresh the beacon after a change (TIM) */
+void brcmax_bcn_work(struct work_struct *work)
+{
+	struct brcmax *bx = container_of(to_delayed_work(work), struct brcmax,
+					 bcn_work);
+
+	mutex_lock(&bx->lock);
+	if (bx->vif && bx->bcn_on)
+		brcmax_bcn_write(bx, bx->vif);
+	mutex_unlock(&bx->lock);
+}
+
+/*
+ * Process context, queued at the DTIM TBTT: the ucode sends the BCMC fifo
+ * after this DTIM beacon up to the frame ID written here (the vendor does it in
+ * the interrupt; the pre-TBTT time is 5 ms).
+ */
+void brcmax_bcn_dtim_work(struct work_struct *work)
+{
+	struct brcmax *bx = container_of(work, struct brcmax, dtim_work);
+	unsigned int idx;
+	u16 fid;
+
+	mutex_lock(&bx->lock);
+	if (!bx->vif || !bx->bcn_on)
+		goto out;
+	idx = brcmax_bcn_idx(bx->vif);
+	if (brcmax_tx_bcmc_take(bx, &fid)) {
+		brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BCMC_FID(idx), fid);
+		brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BCMC_MAP, BIT(idx));
+	} else {
+		brcmax_shm_write(bx, OBJADDR_SHM, M_MBSS_BCMC_MAP, 0);
+	}
+	bx->dtim_cnt++;
+out:
+	mutex_unlock(&bx->lock);
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/key.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/key.c
new file mode 100644
index 000000000000..c0e63cdf4515
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/key.c
@@ -0,0 +1,122 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Hardware CCMP keys.
+ *
+ * The key bytes are in the key table object memory. RX finds the key of a
+ * sender through the SKL block in SHM: slots 0-3 are the group keys by key
+ * id, slot 4 + AMT index the pairwise key of a station. TX takes the key
+ * from the link entry of the frame. The host builds the CCMP header, the
+ * ucode encrypts and adds the MIC.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/unaligned.h>
+#include <net/mac80211.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define OBJADDR_KEYTBL		0xc0000
+#define KEY_ENTRY_LEN		32
+#define KEY_GROUP_MAX		4		/* key ids, below the stations */
+#define M_SKL_BASE		0x30		/* SHM word: SKL base / 2 */
+#define SKL_ALGO		GENMASK(3, 0)
+#define SKL_HWIDX		GENMASK(11, 5)
+#define KEY_ALGO_CCMP		5
+#define LE_KEY_GROUP		0xe000
+#define LE_KEY_STA		GENMASK(15, 13)
+
+static void brcmax_key_tbl_write(struct brcmax *bx, unsigned int idx,
+				 const u8 *key)
+{
+	unsigned int i;
+
+	brcmax_w32(bx, D11_OBJADDR, OBJADDR_AUTOINC | OBJADDR_KEYTBL |
+		   idx * KEY_ENTRY_LEN / 4);
+	brcmax_r32(bx, D11_OBJADDR);
+	for (i = 0; i < WLAN_KEY_LEN_CCMP; i += 4)
+		brcmax_w32(bx, D11_OBJDATA, key ? get_unaligned_le32(key + i) : 0);
+}
+
+static void brcmax_key_skl_write(struct brcmax *bx, unsigned int slot,
+				 u16 val)
+{
+	u16 base = 2 * brcmax_shm_read(bx, OBJADDR_SHM, M_SKL_BASE);
+
+	brcmax_shm_write(bx, OBJADDR_SHM, base + 2 * slot, val);
+}
+
+/* bx->lock held */
+int brcmax_set_key(struct brcmax *bx, enum set_key_cmd cmd,
+		   struct ieee80211_vif *vif, struct ieee80211_sta *sta,
+		   struct ieee80211_key_conf *key)
+{
+	bool pairwise = key->flags & IEEE80211_KEY_FLAG_PAIRWISE;
+	bool enabled = bx->maccontrol & MCTL_EN_MAC;
+	struct brcmax_sta *bs = NULL;
+	unsigned int idx;
+	u16 skl, le;
+	int ret, err;
+
+	lockdep_assert_held(&bx->lock);
+	/* a station decrypts group frames in software */
+	if (key->cipher != WLAN_CIPHER_SUITE_CCMP || (pairwise && !sta) ||
+	    (vif->type != NL80211_IFTYPE_AP &&
+	     (vif->type != NL80211_IFTYPE_STATION || !pairwise)) ||
+	    (!pairwise && key->keyidx >= KEY_GROUP_MAX))
+		return -EOPNOTSUPP;
+	if (cmd == SET_KEY &&
+	    !brcmax_shm_read(bx, OBJADDR_SHM, M_SKL_BASE))
+		return -EOPNOTSUPP;
+
+	if (pairwise) {
+		bs = (void *)sta->drv_priv;
+		idx = KEY_GROUP_MAX + bs->sid;
+		le = FIELD_PREP(LE_KEY_STA, idx - KEY_GROUP_MAX);
+	} else {
+		idx = key->keyidx;
+		le = LE_KEY_GROUP;
+	}
+	skl = FIELD_PREP(SKL_ALGO, KEY_ALGO_CCMP) | FIELD_PREP(SKL_HWIDX, idx);
+	le |= skl;
+	if (cmd != SET_KEY) {
+		skl = 0;
+		le = 0;
+	}
+
+	if (enabled) {
+		ret = brcmax_mac_suspend(bx);
+		if (ret)
+			return ret;
+	}
+	ret = 0;
+	if (pairwise) {
+		/* like the vendor driver: no RX match while the key changes */
+		if (bs->linked)
+			brcmax_amt_write(bx, bs->sid, sta->addr, 0);
+		brcmax_key_skl_write(bx, idx, skl);
+		brcmax_key_tbl_write(bx, idx, skl ? key->key : NULL);
+		if (bs->linked)
+			brcmax_amt_write(bx, bs->sid, sta->addr,
+					 AMT_VALID | AMT_A2);
+		bs->key_le = le;
+		if (bs->linked)
+			ret = brcmax_sta_link_upd(bx, vif, sta);
+	} else {
+		brcmax_key_skl_write(bx, idx, skl);
+		brcmax_key_tbl_write(bx, idx, skl ? key->key : NULL);
+		/* a rekey adds the new group key before it removes the old */
+		if (skl || FIELD_GET(SKL_HWIDX, bx->tx.link63_key) == idx)
+			brcmax_link63_key(bx, le);
+	}
+	if (enabled) {
+		err = brcmax_mac_enable(bx);
+		ret = ret ?: err;
+	}
+	if (!ret && cmd == SET_KEY) {
+		key->hw_key_idx = idx;
+		key->flags |= IEEE80211_KEY_FLAG_GENERATE_IV |
+			      IEEE80211_KEY_FLAG_SW_MGMT_TX;
+	}
+	return ret;
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c
new file mode 100644
index 000000000000..c61f28b41803
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/mac.c
@@ -0,0 +1,390 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/delay.h>
+#include <linux/etherdevice.h>
+#include <linux/interrupt.h>
+#include <linux/iopoll.h>
+#include <linux/unaligned.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define BRCMAX_FASTPWRUP_DLY	15000
+
+void brcmax_mctrl(struct brcmax *bx, u32 mask, u32 val)
+{
+	u32 v = (bx->maccontrol & ~mask) | (val & mask);
+
+	if (v != bx->maccontrol) {
+		bx->maccontrol = v;
+		brcmax_w32(bx, D11_MACCONTROL, v);
+	}
+
+	/* the PSMx does the RX filtering, so it needs PROMISC and friends */
+	mask &= MCTL_PSMX_MASK;
+	v = (bx->psmx_maccontrol & ~mask) | (val & mask);
+	if (v == bx->psmx_maccontrol)
+		return;
+	bx->psmx_maccontrol = v;
+	brcmax_w32(bx, D11_PSMX_MACCONTROL, v);
+}
+
+void brcmax_amt_write(struct brcmax *bx, unsigned int idx, const u8 *addr,
+		      u16 attr)
+{
+	brcmax_w32(bx, D11_OBJADDR, OBJADDR_AMT | (idx * 2));
+	brcmax_r32(bx, D11_OBJADDR);
+	brcmax_w32(bx, D11_OBJDATA, get_unaligned_le32(addr));
+	brcmax_w32(bx, D11_OBJADDR, OBJADDR_AMT | (idx * 2 + 1));
+	brcmax_r32(bx, D11_OBJADDR);
+	brcmax_w32(bx, D11_OBJDATA, get_unaligned_le16(addr + 4) | attr << 16);
+}
+
+/* bx->lock held, MAC suspended: BSSID into SHM and the address match */
+static void brcmax_bssid_write(struct brcmax *bx, const u8 *bssid)
+{
+	int i;
+
+	for (i = 0; i < ETH_ALEN; i += 2)
+		brcmax_shm_write(bx, OBJADDR_SHM, M_BSSID + i,
+				 get_unaligned_le16(bssid + i));
+	brcmax_amt_write(bx, AMT_IDX_BSSID, bssid,
+			 is_zero_ether_addr(bssid) ? 0 : AMT_VALID | AMT_A3);
+}
+
+/*
+ * bx->lock held. Own address into SHM and the address match table, so the
+ * ucode ACKs frames to us. An AP has its address as BSSID, a station gets
+ * the BSSID with brcmax_bssid_set().
+ */
+int brcmax_vif_hw_set(struct brcmax *bx, const u8 *addr, bool ap, bool on)
+{
+	static const u8 zero[ETH_ALEN];
+	bool enabled = bx->maccontrol & MCTL_EN_MAC;
+	int i, ret;
+
+	lockdep_assert_held(&bx->lock);
+	if (enabled) {
+		ret = brcmax_mac_suspend(bx);
+		if (ret)
+			return ret;
+	}
+	if (!on)
+		addr = zero;
+	for (i = 0; i < ETH_ALEN; i += 2)
+		brcmax_shm_write(bx, OBJADDR_SHM, M_MYADDR + i,
+				 get_unaligned_le16(addr + i));
+	brcmax_amt_write(bx, AMT_IDX_MAC, addr, on ? AMT_VALID | AMT_A1 : 0);
+	brcmax_bssid_write(bx, ap ? addr : zero);
+	/* hostapd answers probe requests, not the ucode */
+	brcmax_shm_write(bx, OBJADDR_SHM, M_HOST_FLAGS2,
+			 (brcmax_shm_read(bx, OBJADDR_SHM, M_HOST_FLAGS2) &
+			  ~MHF2_NO_PRB_RESP) | (on ? MHF2_NO_PRB_RESP : 0));
+	/* INFRA stays set: without AP and INFRA the ucode runs IBSS and dies */
+	brcmax_mctrl(bx, MCTL_AP | MCTL_INFRA | MCTL_DISCARD_PMQ,
+		     MCTL_INFRA | (on && ap ? MCTL_AP : MCTL_DISCARD_PMQ));
+	return enabled ? brcmax_mac_enable(bx) : 0;
+}
+
+/* bx->lock held. BSSID of a station interface, zero when not joined. */
+int brcmax_bssid_set(struct brcmax *bx, const u8 *bssid)
+{
+	bool enabled = bx->maccontrol & MCTL_EN_MAC;
+	int ret;
+
+	lockdep_assert_held(&bx->lock);
+	if (enabled) {
+		ret = brcmax_mac_suspend(bx);
+		if (ret)
+			return ret;
+	}
+	brcmax_bssid_write(bx, bssid);
+	return enabled ? brcmax_mac_enable(bx) : 0;
+}
+
+static int brcmax_psm_start(struct brcmax *bx, u16 ctl, u16 st, u32 run,
+			    const char *name)
+{
+	u32 v;
+	int ret;
+
+	brcmax_w32(bx, st, ~0);
+	if (ctl == D11_MACCONTROL) {
+		brcmax_w32(bx, ctl, run | MCTL_PSM_JMP_0);
+		bx->maccontrol = run;
+	} else {
+		bx->psmx_maccontrol = run;
+	}
+	brcmax_w32(bx, ctl, run);
+	ret = read_poll_timeout(brcmax_r32, v, v & MI_MACSSPNDD, 10,
+				USEC_PER_SEC, false, bx, st);
+	if (ret)
+		dev_err(&bx->core->dev, "%s did not start, intstatus %#x\n",
+			name, v);
+	return ret;
+}
+
+int brcmax_mac_enable(struct brcmax *bx)
+{
+	u16 st;
+	int ret;
+
+	lockdep_assert_held(&bx->lock);
+	brcmax_mctrl(bx, MCTL_EN_MAC, MCTL_EN_MAC);
+	brcmax_w32(bx, D11_MACINTSTATUS, MI_MACSSPNDD);
+	ret = read_poll_timeout(brcmax_shm_read, st, st != DBGST_SUSPENDED,
+				10, 10000, false, bx, OBJADDR_SHM,
+				M_UCODE_DBGST);
+	if (ret || st != DBGST_ACTIVE) {
+		dev_err(&bx->core->dev, "MAC enable failed, dbgst %u\n", st);
+		return ret ?: -EIO;
+	}
+	/* the ucode serves no TX queue while the PSMx is not enabled */
+	if (!(bx->psmx_maccontrol & MCTL_EN_MAC)) {
+		bx->psmx_maccontrol |= MCTL_EN_MAC;
+		brcmax_w32(bx, D11_PSMX_MACCONTROL, bx->psmx_maccontrol);
+	}
+	return 0;
+}
+
+int brcmax_mac_suspend(struct brcmax *bx)
+{
+	u32 v;
+	int ret;
+
+	lockdep_assert_held(&bx->lock);
+	reinit_completion(&bx->suspended);
+	brcmax_mctrl(bx, MCTL_EN_MAC, 0);
+	if (bx->intmask & MI_MACSSPNDD)
+		ret = wait_for_completion_timeout(&bx->suspended,
+						  msecs_to_jiffies(83)) ?
+		      0 : -ETIMEDOUT;
+	else
+		ret = read_poll_timeout(brcmax_r32, v, v & MI_MACSSPNDD, 10,
+					83000, false, bx, D11_MACINTSTATUS);
+	if (ret)
+		dev_err(&bx->core->dev, "MAC suspend timed out, pc %#x\n",
+			brcmax_r16(bx, D11_PSM_PC));
+	return ret;
+}
+
+static int brcmax_clk_fast(struct brcmax *bx)
+{
+	u32 v;
+	int ret;
+
+	brcmax_w32(bx, D11_CLK_CTL_ST,
+		   brcmax_r32(bx, D11_CLK_CTL_ST) | CCS_FORCEHT);
+	udelay(64);
+	ret = read_poll_timeout(brcmax_r32, v, v & CCS_HTAVAIL, 10, 15000,
+				false, bx, D11_CLK_CTL_ST);
+	if (ret)
+		dev_err(&bx->core->dev, "no HT clock, clk_ctl_st %#x\n", v);
+	return ret;
+}
+
+/*
+ * The vendor runs the 47622 BBPLL in spur avoid mode 1 (VCO 2880.52 MHz, MAC
+ * clock 240.043 MHz). The PHY setup (Farrow drift) assumes this mode, the
+ * reset default is mode 0 (2907 MHz).
+ */
+#define PMU_PLL_CTL2_SPUR1	0x391
+#define PMU_PLL_CTL3_SPUR1	0x9c400
+#define TSF_CLK_FRAC_SPUR1	0x44412
+
+static void brcmax_pll_spuravoid(struct brcmax *bx)
+{
+	struct bcma_drv_cc *cc = &bx->core->bus->drv_cc;
+
+	if (!cc->pmu.core)
+		return;
+	bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL2, PMU_PLL_CTL2_SPUR1);
+	bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL3, PMU_PLL_CTL3_SPUR1);
+	bcma_pmu_set32(cc, BCMA_CC_PMU_CTL, BCMA_CC_PMU_CTL_PLL_UPD);
+}
+
+static void brcmax_core_reset(struct brcmax *bx)
+{
+	bcma_core_enable(bx->core, SICF_PCLKE | SICF_PRST | SICF_FREF);
+
+	brcmax_cflags(bx, 0x8ce, SICF_FGC | SICF_PCLKE | SICF_PRST |
+		      SICF_BW20 * (bx->bw + 1));
+	udelay(2);
+	brcmax_cflags(bx, 0x300, 0x100);
+	brcmax_cflags(bx, SICF_PRST, 0);
+	udelay(1);
+	brcmax_cflags(bx, SICF_FGC | SICF_PCLKE, 0);
+	udelay(1);
+	brcmax_cflags(bx, SICF_PCLKE, SICF_PCLKE);
+	udelay(1);
+	/* 2.4 GHz slice, the vendor driver sets it with the core reset */
+	if (bx->core->addr == BRCMAX_SLICE0_ADDR)
+		brcmax_cflags(bx, SICF_GMODE, SICF_GMODE);
+}
+
+/*
+ * Bandwidth of the slice, fixed at probe: the PHY state in the firmware
+ * is for one channel. The BW bits of the core flags need a core reset,
+ * the firmware is only known after the first one.
+ */
+static void brcmax_bw_set(struct brcmax *bx)
+{
+	bx->bw = BRCMAX_BW_20;
+	bx->chanspec = BRCMAX_CS_2G_6;
+	if (bx->core->addr != BRCMAX_SLICE1_ADDR)
+		return;
+	bx->chanspec = BRCMAX_CS_5G_36;
+	if (bx->fw[BRCMAX_FW_SEQ_S1_80].data) {
+		bx->bw = BRCMAX_BW_80;
+		bx->chanspec = BRCMAX_CS_5G_42_80;
+	}
+}
+
+int brcmax_hw_up(struct brcmax *bx)
+{
+	struct device *dev = &bx->core->dev;
+	int i, ret;
+
+	ret = brcmax_dma_rx_alloc(bx);
+	if (ret)
+		return ret;
+	ret = brcmax_tx_alloc(bx);
+	if (ret)
+		goto err_rx;
+
+	bx->bw = BRCMAX_BW_20;
+	brcmax_pll_spuravoid(bx);
+	brcmax_core_reset(bx);
+	bx->minor = (brcmax_r32(bx, D11_MINOR_REV) >> 14) & 0x3;
+
+	ret = brcmax_clk_fast(bx);
+	if (ret)
+		goto err;
+
+	ret = brcmax_fw_load(bx);
+	if (ret)
+		goto err;
+	brcmax_bw_set(bx);
+	if (bx->bw != BRCMAX_BW_20) {
+		brcmax_core_reset(bx);
+		ret = brcmax_clk_fast(bx);
+		if (ret)
+			goto err_fw;
+	}
+
+	bx->maccontrol = MCTL_WAKE | MCTL_IHR_EN;
+	brcmax_w32(bx, D11_MACCONTROL, bx->maccontrol);
+	brcmax_w32(bx, D11_MACINTMASK, 0);
+
+	brcmax_ucode_write(bx, OBJADDR_UCM, &bx->fw[BRCMAX_FW_UCODE]);
+	brcmax_ucode_write(bx, OBJADDR_UCM | OBJADDR_PSMX,
+			   &bx->fw[BRCMAX_FW_UCODEX]);
+	ret = brcmax_ucode_verify(bx, OBJADDR_UCM, &bx->fw[BRCMAX_FW_UCODE]) ?:
+	      brcmax_ucode_verify(bx, OBJADDR_UCM | OBJADDR_PSMX,
+				  &bx->fw[BRCMAX_FW_UCODEX]);
+	if (ret)
+		goto err_fw;
+	dev_info(dev, "ucode %zu + %zu bytes written and verified\n",
+		 bx->fw[BRCMAX_FW_UCODE].len, bx->fw[BRCMAX_FW_UCODEX].len);
+
+	mutex_lock(&bx->lock);
+	brcmax_smc_download(bx);
+	dev_info(dev, "smc %zu entries, phy %#x = %#x\n",
+		 bx->fw[BRCMAX_FW_SMC].len / 6, ACPHY_SMC_CTL1,
+		 brcmax_phy_read(bx, ACPHY_SMC_CTL1));
+
+	dev_info(dev, "d11 rev 130.%u, phyversion %#x, ioctl %#x\n",
+		 bx->minor, brcmax_r16(bx, D11_PHYVERSION),
+		 bcma_aread32(bx->core, BCMA_IOCTL));
+
+	ret = brcmax_psm_start(bx, D11_MACCONTROL, D11_MACINTSTATUS,
+			       MCTL_WAKE | MCTL_INFRA | MCTL_IHR_EN |
+			       MCTL_PSM_RUN, "PSM") ?:
+	      brcmax_psm_start(bx, D11_PSMX_MACCONTROL, D11_PSMX_MACINTSTATUS,
+			       MCTL_IHR_EN | MCTL_PSM_RUN, "PSMx");
+	if (ret)
+		goto err_unlock;
+
+	brcmax_mctrl(bx, 0xc000, 0);
+	brcmax_write_inits(bx, &bx->fw[BRCMAX_FW_INITVALS]);
+	brcmax_write_inits(bx, &bx->fw[BRCMAX_FW_INITVALSX]);
+	ret = brcmax_bmc_init(bx);
+	if (ret)
+		goto err_unlock;
+	for (i = 0; i < 6; i++) {
+		brcmax_w32(bx, D11_INTMASK_FIFO(i), 0);
+		brcmax_w32(bx, D11_INTMASK2_FIFO(i), 0);
+	}
+	brcmax_w32(bx, D11_INTMASK_FIFO0, I_RI);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_SHM_80, 8);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_SHM_5C, 10);
+	brcmax_mctrl(bx, MCTL_DISCARD_PMQ | MCTL_INFRA | MCTL_AP,
+		     MCTL_DISCARD_PMQ | MCTL_INFRA);
+	brcmax_w32(bx, D11_TSF_CFPREP, 0x80000000);
+	brcmax_w32(bx, D11_TSF_CFPSTART, 0x02000000);
+	brcmax_w32(bx, D11_MACINTSTATUS, MI_GP1);
+	brcmax_cflags(bx, SICF_MPCLKE, SICF_MPCLKE);
+	brcmax_w16(bx, D11_FASTPWRUP_DLY, BRCMAX_FASTPWRUP_DLY);
+	brcmax_w16(bx, D11_TSF_CLK_FRAC_L, TSF_CLK_FRAC_SPUR1 & 0xffff);
+	brcmax_w16(bx, D11_TSF_CLK_FRAC_H, TSF_CLK_FRAC_SPUR1 >> 16);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_MACHW_VER,
+			 (bx->core->id.rev & 0xfff) | bx->minor << 12);
+	brcmax_shm_write(bx, OBJADDR_SHM, M_UCODE_DBGST, DBGST_SUSPENDED);
+	brcmax_write_inits(bx, &bx->fw[BRCMAX_FW_BSINITVALS]);
+	brcmax_write_inits(bx, &bx->fw[BRCMAX_FW_BSINITVALSX]);
+
+	/*
+	 * PHY and radio init runs with the MAC suspended. There is no PHY
+	 * down step, the PHY goes back to reset with the core. Leaving the
+	 * PHY reset (0x408 = 7) set before bcma_core_disable() hangs the
+	 * next probe.
+	 */
+	ret = brcmax_phy_attach(bx) ?: brcmax_phy_init(bx) ?:
+	      brcmax_dma_rx_init(bx);
+	if (ret)
+		goto err_unlock;
+	brcmax_tx_init(bx);
+
+	ret = brcmax_mac_enable(bx);
+	if (ret)
+		goto err_unlock;
+	dev_info(dev, "ucode %u.%u running\n",
+		 brcmax_shm_read(bx, OBJADDR_SHM, M_BOM_REV_MAJOR),
+		 brcmax_shm_read(bx, OBJADDR_SHM, M_BOM_REV_MINOR));
+	mutex_unlock(&bx->lock);
+	return 0;
+
+err_unlock:
+	if (bx->maccontrol & MCTL_EN_MAC)
+		brcmax_mac_suspend(bx);
+	brcmax_tx_reset(bx);
+	brcmax_dma_rx_reset(bx);
+	mutex_unlock(&bx->lock);
+err_fw:
+	brcmax_fw_release(bx);
+err:
+	bcma_core_disable(bx->core, 0);
+	brcmax_tx_free(bx);
+err_rx:
+	brcmax_dma_rx_free(bx);
+	return ret;
+}
+
+void brcmax_hw_down(struct brcmax *bx)
+{
+	mutex_lock(&bx->lock);
+	brcmax_w32(bx, D11_MACINTMASK, 0);
+	bx->intmask = 0;
+	synchronize_irq(bx->core->irq);
+	if (bx->maccontrol & MCTL_EN_MAC)
+		brcmax_mac_suspend(bx);
+	brcmax_tx_tone_stop(bx);
+	/* also after a suspend timeout, the DMA must stop before the core */
+	brcmax_tx_reset(bx);
+	brcmax_dma_rx_reset(bx);
+	mutex_unlock(&bx->lock);
+	bcma_core_disable(bx->core, 0);
+	brcmax_tx_free(bx);
+	brcmax_dma_rx_free(bx);
+	brcmax_fw_release(bx);
+}
-- 
2.56.1

