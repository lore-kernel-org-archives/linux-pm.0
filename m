Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161688;
	b=R48vtA5XtnpIGGRFRVG2QlRS28H5W/n4eMrysMi/HbzS7vWsiRPJohamEqDH8jvoDNEn
	 GxXa5gKnTtEz80zLeRilPHB+72boo6iHWQWc4pRYrFXeeCH7CyZ63dl6FSHNgP96SahiH
	 TGZrp+4ViZeBVepiOfam6rrDH1Vethj3JLvcuLQGzVRfiQqbptLi4/ICbYl6HXofohR82
	 Qcq+6ftMLV9kIR0Q9/IMrpDoDMvcZKvAXGdS9TYBNjsomt7y81AqE7WUCaXellWHkfyiP
	 xhlZgYsSIPGjgU+sBueRL9RfSUJ6RpR9ej60V2wBur5sRIXPWZEIVqnInLq+brjlRiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dpcsx0/pRUxfiq+NA8FFY7HAVD6BffUCACwxjDOfF0E=;
	b=g7y7HmIznS+PsppOyuLVgPqRk7gnEcM2iIFyR03/upp2jCyQR4sAG9LrCODAatn5Ateh
	 xl/TMU3Ha044KTEUjVt+NZn+HceC5K50u9lCWZMsY+D3QfBFyjVt+x8kmGuMa0xaKc5VW
	 /QM4Gim0tlWs8wLWoTLmQwZ1Ahus41eauAbwfmqUyQhaw0JeA9nmjIEz4YyuuWxNL7IoZ
	 wA+eAE9p1NG9moZO3lJC/3J0UG0n2WadhZjfbovpgP1XJlPdErs9vxrWW2zBRBDxSOIic
	 hHRImoGupLpDnw3NPLd85tYFTfoRyzTlYZNx0wiRUSsyGyrAT7uHGFhz/Y3Pdxi2Q1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbwyAtdQ;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235AC60A380C
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 235AC60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbwyAtdQ
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50aaad19fbso228082066b.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161685; x=1797766485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dpcsx0/pRUxfiq+NA8FFY7HAVD6BffUCACwxjDOfF0E=;
        b=xbwyAtdQN6dHnycWgTgVyTCQ/gnMlkoA5+TE3MniFMIy5Lax31jhJGusmZeU1ktpci
         eZJEI8AiEUwW6B724enpVbjOxShymN4FA8xAcVoFc6+2GIOeGca7rK7ECnSSVv7DXrt3
         4IrAA2JTpIriL7Hucqs1VkjCerkAxtzAQegnJpX2Taxv24HgDyh1SAhGPNRhzCXALpsk
         kNM6ACB1m+6o8XrH/drzoJU3bLOF5mqv1E2snKBH4HWwLrSACJEk9NF2rgF/D3r7YV5N
         nCUoo8IkP3Cw54pkurImRmrN5wtaV5lqjiWqbOrpvhGQ7MGKd1HBf6iy5s4hePmB34hO
         0ZBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161685; x=1797766485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dpcsx0/pRUxfiq+NA8FFY7HAVD6BffUCACwxjDOfF0E=;
        b=Yc3xiTy8CwSd0PPbV1sIIU8gq/Ip6BgAkbZepbdCz0D0rBZdXL8jCB/12FIi1EQWip
         LGiEhVgpEhz9MxW9x8LrZ8INzBoVfBx6Bx1Scbyno/BPmFI9QW4zaGPH3IzDDuze0840
         zU2ieedPkxMJ1eLMSr60GbjIuUWVnxPo8t7jhTU68W3wFmbGByGXx1a0w6pIakXuxBsr
         sMHOHMyMuOvBnxKOzW5CVH1mkDKQIaC7IpB5AfqCm+nACKcfXjsdWeu4u/RcmBkJJPj8
         Kiv+HesvN+YrgY57/UpQHkCoKZ6BzjsLt75BfFIWpAH2E0nOMPWIlf9xXo3WMZ0QqnI5
         f6Wg==
X-Forwarded-Encrypted: i=1; AL+hErGkI5nbxeRJ9nhtEHli1hcs+CsVTNGq0HHxokIXgxasNoM4RZrraZsE72bvfgg9ubj0ZYRwewx5aA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/6m6X5LUMm1Fm1hBAgyOT/JkHOEzV35JdPJc9T5vOvKHqNxA+6
	kMNxwMNwwuCX1mNZXfedyBNA8cDqKSB8gnPEv62OXfVY6mZUcIk+9ri7
X-Gm-Gg: AZFdTZdvfKMK9LdK95E70wcQ4mxKza4Aeyd4JjkdGZrkiT7j0/5CI2bRG1gfp7BmvxU
	s5nZzZvuXN83so+IWd66aZmRmuSkq9cqQK5/+IIXjPV4ko/6EJtKRttNzNIG0KL7OthA1vbes4X
	b9zM1sbr8JmkIU59i49attspXtxPXK8JCzO1lu4Q3UKiNtiu7dOgKaAVVjg4CxRrvk0j7vHdU+w
	NWMexziwLxF4Toe/m+QMYznZ/LUNvK100NYuWY3Okev8aV8nPo/q0Fo7Oh0kdm98ma8/BSrxqLP
	nETwGcXsKmvVcT4K5K6zBGPiBAM9T6zRg/sh7nMnCsej7Z2bBCdzVpApJFtp3mWcS7hQ1QliVUc
	E7dE/yLOd0mhXy5xOI+rJnZgyy6tJQHW2QZiQKO02EOeDMS4imWyFths1aIvH7MEVYt9Zy7Q7bf
	k8DmnpF32vFPmHPB912fyVzX/XKdzZYjBYY8lxhnzigU0bX0SSYQA0VpsjFO4+bCkaJIYcRTWkF
	t/D722yC1s6y2Q8VfJvOh8seyYJT/GifTPjv+rG6efsdt8Yne8fysEHKJpM6lYw3KQmHKtADoCA
	ogXGJFhVPzOMoxt0dWgP0uFVfw==
X-Received: by 2002:a17:907:6611:b0:c55:8a32:26ec with SMTP id a640c23a62f3a-c55eddf01e2mr229430766b.49.1797161685290;
        Sun, 13 Dec 2026 03:34:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b68c3sm57971166b.55.2026.12.13.03.34.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:44 -0800 (PST)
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
Subject: [RFC PATCH 16/25] wifi: brcmax: add headers for the BCM47622 802.11ax driver
Date: Sun, 13 Dec 2026 12:33:51 +0100
Message-ID: <20261213113411.2139181-17-wafgo01@gmail.com>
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

brcmax is a new SoftMAC driver for the two d11 cores (rev 130) inside
the Broadcom BCM47622 family SoCs, for example BCM6755. Slice 0 is the
2.4 GHz core, slice 1 the 5 GHz core. Both have an ACPHY rev 51 with a
20704 radio and sit on an embedded bcma bus.

This patch adds the shared structures and the register definitions.
The driver is split by file to make the review easier, it builds with
the last patch of the series.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../broadcom/brcm80211/brcmax/brcmax.h        | 441 ++++++++++++++++++
 .../wireless/broadcom/brcm80211/brcmax/regs.h | 222 +++++++++
 .../broadcom/brcm80211/brcmax/rxhdr.h         |  54 +++
 3 files changed, 717 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/regs.h
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h b/drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
new file mode 100644
index 000000000000..66513ea77a86
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
@@ -0,0 +1,441 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef BRCMAX_H
+#define BRCMAX_H
+
+#include <linux/bcma/bcma.h>
+#include <linux/bitfield.h>
+#include <linux/completion.h>
+#include <linux/firmware.h>
+#include <linux/workqueue.h>
+#include <linux/mutex.h>
+#include <linux/netdevice.h>
+#include <linux/spinlock.h>
+#include <net/mac80211.h>
+
+#define BRCMAX_FW_NAME "brcm/bcm47622-d11.bin"
+
+#define BRCMAX_SLICE0_ADDR	0x85001000
+#define BRCMAX_SLICE1_ADDR	0x86001000
+
+struct brcmax_fw_sect {
+	const u8 *data;
+	size_t len;
+};
+
+enum brcmax_fw_type {
+	BRCMAX_FW_UCODE = 1,
+	BRCMAX_FW_UCODEX,
+	BRCMAX_FW_INITVALS,
+	BRCMAX_FW_INITVALSX,
+	BRCMAX_FW_BSINITVALS,
+	BRCMAX_FW_BSINITVALSX,
+	BRCMAX_FW_SMC,
+	BRCMAX_FW_SEQ_TBL,	/* static PHY tables from wl.ko */
+	BRCMAX_FW_SEQ_S0,	/* PHY state of slice 0 (channel 6/20) */
+	BRCMAX_FW_SEQ_S1,	/* PHY state of slice 1 (channel 36/20) */
+	BRCMAX_FW_SEQ_PWRON,	/* radio power-on defaults */
+	BRCMAX_FW_SEQ_RX_S0,	/* RX init lists, slice 0 */
+	BRCMAX_FW_SEQ_RX_S1,	/* RX init lists, slice 1 */
+	BRCMAX_FW_SEQ_IQ_S0,	/* RX IQ cal loopback setup, slice 0 */
+	BRCMAX_FW_SEQ_IQ_S1,	/* RX IQ cal loopback setup, slice 1 */
+	/* optional: slice 1 at 80 MHz */
+	BRCMAX_FW_SEQ_S1_80,	/* PHY state of slice 1 (channel 42/80) */
+	/* optional: radio tune tables, without them the channel is fixed */
+	BRCMAX_FW_CHAN_S0,	/* 16 byte entries, slice 0 */
+	BRCMAX_FW_CHAN_S1,	/* 16 byte entries, slice 1 */
+	/* optional: board PA parameters, without them the TX gain is fixed */
+	BRCMAX_FW_PAPARAMS,
+	BRCMAX_FW_NUM,
+};
+
+#define BRCMAX_NCORES	2		/* RX/TX cores per slice */
+#define BRCMAX_MAX_CHANS	32
+
+/* chanspecs: channel, bandwidth, band */
+#define BRCMAX_CS_2G_6		0x1006
+#define BRCMAX_CS_5G_36		0xd024
+#define BRCMAX_CS_5G_42_80	0xe02a	/* control channel 36 */
+#define CS_CHAN			GENMASK(7, 0)	/* center channel */
+#define CS_SB			GENMASK(10, 8)	/* control 20 MHz part */
+#define CS_BW			GENMASK(13, 11)	/* BRCMAX_BW_* + 2 */
+#define CS_BAND_5G		0xc000
+
+/* bandwidth codes of the hardware (rate block PhyCtl1, cflags) */
+#define BRCMAX_BW_20	0
+#define BRCMAX_BW_40	1
+#define BRCMAX_BW_80	2
+
+/*
+ * TX PhyCtl1: bw code and the position of the primary 20 MHz channel
+ * inside a frame of that bw
+ */
+#define PC1_SB			GENMASK(4, 2)
+
+static inline u8 brcmax_phyctl1(u16 cs, u8 bw)
+{
+	return bw | FIELD_PREP(PC1_SB, FIELD_GET(CS_SB, cs) >> bw);
+}
+
+struct brcmax_rssi {
+	s8 avg[BRCMAX_NCORES];
+	s8 max[BRCMAX_NCORES];
+	u32 rxstrt, rxbeaconobss;	/* guessed MACSTAT, increase */
+};
+
+struct brcmax_iq_est {
+	s32 iq;				/* sum of I * Q */
+	u32 ii;				/* sum of I * I */
+	u32 qq;				/* sum of Q * Q */
+};
+
+#define BRCMAX_NRXD	256		/* RX ring size, power of 2 */
+#define BRCMAX_RXBUFSZ	2048
+
+struct brcmax_dma64dd {
+	__le32 ctrl1;
+	__le32 ctrl2;
+	__le32 addrlo;
+	__le32 addrhi;
+};
+
+struct brcmax_dma_rx {
+	struct brcmax_dma64dd *ring;	/* dma_alloc_coherent */
+	dma_addr_t ring_pa;
+	void *buf[BRCMAX_NRXD];		/* kzalloc, dma_map_single */
+	dma_addr_t buf_pa[BRCMAX_NRXD];
+	unsigned int rxin;		/* next completed descriptor */
+	unsigned int skip;		/* buffers left of a too long frame */
+};
+
+#define BRCMAX_NTXD	256		/* TX ring size, power of 2 */
+#define BRCMAX_NFIFO	4		/* AC fifos: BK, BE, VI, VO */
+#define BRCMAX_FIFO_BCMC 4		/* multicast after the DTIM beacon */
+#define BRCMAX_NTXFIFO	5
+#define BRCMAX_FID_NONE	0xffff
+#define BRCMAX_TX_QUEUE(fifo)	(32 + (fifo))	/* DMA queue of a fifo */
+#define BRCMAX_TXHDR	36		/* TOE prefix + TX header */
+
+struct brcmax_tx_ring {
+	struct brcmax_dma64dd *ring;	/* dma_alloc_coherent */
+	dma_addr_t ring_pa;
+};
+
+struct brcmax_txq {
+	struct brcmax_tx_ring data, aqm;
+	struct sk_buff *skb[BRCMAX_NTXD];
+	dma_addr_t skb_pa[BRCMAX_NTXD];
+	unsigned int txin;		/* oldest frame without status */
+	unsigned int txout;		/* next free entry */
+	unsigned int sfbl;		/* tries per rate block */
+	/* A-MPDU: the ucode joins frames with the same epoch bit */
+	bool epoch, last_ampdu;
+	u16 last_key, last_seq;
+	u64 frames;
+};
+
+struct brcmax_tx {
+	spinlock_t lock;		/* rings, D11_INDQSEL */
+	void __iomem *rlm;		/* rate/link memory */
+	struct bcma_device *m2m;	/* BME copies to the rate memory */
+	u8 *bme_buf;
+	dma_addr_t bme_pa;
+	struct brcmax_txq q[BRCMAX_NTXFIFO];
+	u16 bcmc_fid;			/* last frame on the BCMC fifo */
+	u16 link63_key;			/* group key word of link 63 */
+	u8 rate63_cnt;			/* change counter of rate 63 */
+	u64 decrypted, decrypt_err;
+	u64 frames, acked, suppressed, bad_status, noack;
+	u32 supr[16];			/* per suppress reason */
+	u32 tries[8];			/* unicast, by tx count */
+	u64 ampdu_status, ampdu_mpdus, ampdu_acked;
+	u32 last_status[4];
+};
+
+/* rate memory: entry idx at idx * 256, 4 byte header + 32 byte blocks */
+#define BRCMAX_RATE_MEM		0x0
+#define BRCMAX_RATE_LEN		256
+#define BRCMAX_RATE_BLK		32
+#define BRCMAX_RATE_USED	168	/* header and 4 blocks + spare, as vendor */
+#define BRCMAX_NRATES		4
+#define BRCMAX_NSTA		32	/* index 0 unused */
+/* normal and probe entry of station sid, below the fixed entry 63 */
+#define BRCMAX_STA_RIDX(sid, k)	((sid) + ((k) ? 64 : 0))
+#define BRCMAX_LINK_MEM		0x10000
+#define BRCMAX_LINK_LEN		64
+#define BRCMAX_RLM_IDX		63	/* entry for frames without station */
+#define BRCMAX_AMPDU_MAX	64	/* MPDUs per A-MPDU */
+
+struct brcmax_rentry {
+	struct ieee80211_tx_rate r[BRCMAX_NRATES];
+	u8 n;				/* blocks in the entry */
+	bool he;			/* VHT rates sent as HE */
+	u8 cnt;				/* header update counter */
+};
+
+/* ieee80211_sta drv_priv */
+struct brcmax_sta {
+	u8 sid;				/* AMT, link and rate index */
+	bool linked;			/* link entry valid, tx->lock */
+	struct brcmax_rentry ent[2];	/* normal, probe */
+	u8 ba_win[IEEE80211_NUM_TIDS];	/* TX block ack window, 0 = none */
+	u16 key_le;			/* link entry key word, 0 = none */
+	bool he;			/* HE station */
+};
+
+#define BRCMAX_NSTS	2048		/* PHY RX status ring, as vendor */
+#define BRCMAX_STS_LEN	160
+
+struct brcmax_sts_seq {
+	s8 rssi[BRCMAX_NCORES];
+	bool valid;
+	u32 stamp;			/* sts.entries when stored */
+};
+
+struct brcmax_sts {
+	struct bcma_device *m2m;	/* NULL: no STS, no signal */
+	void *ring;			/* dma_alloc_coherent */
+	dma_addr_t ring_pa;
+	unsigned int rd, last_wr;
+	u64 entries, invalid, bad_wr, matched, unmatched;
+	u8 last[32];			/* start of the last entry */
+	struct brcmax_sts_seq seq[4096];	/* by 12 bit sequence */
+};
+
+struct brcmax {
+	struct bcma_device *core;
+	struct ieee80211_hw *hw;	/* bx is hw->priv */
+	struct ieee80211_supported_band sband;
+	struct ieee80211_sband_iftype_data he_data;
+	struct ieee80211_channel chan[BRCMAX_MAX_CHANS];
+	u8 bw;				/* BRCMAX_BW_*, fixed at probe */
+	u16 chanspec;			/* current chanspec, TxD and SHM */
+	int txpower;			/* mac80211 limit, dBm, bx->lock */
+	bool tpc_on;			/* hardware TX power loop, bx->lock */
+	s16 tpc_ag;			/* antenna gain of the band, qdB */
+	int tpc_target;			/* per chain, qdBm */
+	s16 idle_tssi[BRCMAX_NCORES];
+	u16 freq;			/* control channel, MHz */
+	u8 he_color;			/* HE BSS color, PLCP and link */
+	struct net_device *napi_dev;	/* dummy, only for NAPI */
+	struct napi_struct napi;
+	spinlock_t irq_lock;		/* MACINTMASK vs. NAPI */
+	bool rx_masked;			/* MI_DMAINT off while NAPI runs */
+	bool started;			/* mac80211 start() .. stop() */
+	struct ieee80211_vif *vif;	/* the one AP interface */
+	DECLARE_BITMAP(sta_map, BRCMAX_NSTA);	/* bx->lock */
+	struct delayed_work bcn_work;	/* beacon refresh after TIM change */
+	struct work_struct dtim_work;	/* BCMC frame ID at the DTIM TBTT */
+	u32 dtim_cnt;
+	bool bcn_on;			/* bx->lock */
+	u64 bcn_sent;
+	u64 txdrop, rxdrop_short, rxdrop_multi, rxdrop_phy;
+	struct mutex lock;		/* indirect access, maccontrol shadow */
+	u8 minor;
+	u32 maccontrol;			/* shadow of D11_MACCONTROL */
+	u32 psmx_maccontrol;		/* shadow of D11_PSMX_MACCONTROL */
+	const struct firmware *blob;
+	struct brcmax_fw_sect fw[BRCMAX_FW_NUM];
+	u32 intmask;
+	unsigned long irq_count[32];
+	unsigned long fifo0_count[32];	/* D11_INTSTAT_FIFO0 bits */
+	struct brcmax_dma_rx rx;
+	struct brcmax_tx tx;
+	struct brcmax_sts sts;
+	u64 rxframes, rxbytes, rxerr;
+	struct completion suspended;
+	struct completion noise_done;	/* MI_BG_NOISE */
+	u16 macstat_rxstrt;		/* last read, for brcmax_rssi */
+	u16 macstat_rxbeaconobss;
+	struct dentry *dbg;
+	u8 slice;			/* 0: 2.4 GHz, 1: 5 GHz */
+	u16 radio_id;
+	u8 radio_rev;
+	u16 rcal;			/* R-Cal code */
+	u16 rccal;			/* RC-Cal code */
+	unsigned int cs_count;		/* stay_in_cs() nesting */
+	u16 cs_save;			/* PHY 0x339 while in carrier search */
+	bool tone_on;			/* sample play running */
+	u16 tone_pwrctl;		/* PHY 0x70 before the tone */
+};
+
+u32 brcmax_r32(struct brcmax *bx, u16 off);
+void brcmax_w32(struct brcmax *bx, u16 off, u32 val);
+u16 brcmax_r16(struct brcmax *bx, u16 off);
+void brcmax_w16(struct brcmax *bx, u16 off, u16 val);
+void brcmax_cflags(struct brcmax *bx, u32 mask, u32 val);
+
+/* ucode.c */
+int brcmax_fw_load(struct brcmax *bx);
+void brcmax_fw_release(struct brcmax *bx);
+void brcmax_ucode_write(struct brcmax *bx, u32 sel,
+			const struct brcmax_fw_sect *s);
+int brcmax_ucode_verify(struct brcmax *bx, u32 sel,
+			const struct brcmax_fw_sect *s);
+void brcmax_write_inits(struct brcmax *bx, const struct brcmax_fw_sect *s);
+
+/* phy.c, PHY clock must be on, caller holds bx->lock */
+void brcmax_phy_write(struct brcmax *bx, u16 reg, u16 val);
+u16 brcmax_phy_read(struct brcmax *bx, u16 reg);
+void brcmax_phy_mod(struct brcmax *bx, u16 reg, u16 mask, u16 val);
+u16 brcmax_radio_read(struct brcmax *bx, u16 reg);
+void brcmax_radio_write(struct brcmax *bx, u16 reg, u16 val);
+void brcmax_radio_mod(struct brcmax *bx, u16 reg, u16 mask, u16 val);
+bool brcmax_tbl_width_ok(u8 width);
+u64 brcmax_tbl_read(struct brcmax *bx, u16 id, u16 off, u8 width);
+void brcmax_tbl_write(struct brcmax *bx, u16 id, u16 off, u8 width, u64 val);
+void brcmax_smc_download(struct brcmax *bx);
+
+/* phy_ac.c, caller holds bx->lock */
+int brcmax_phy_attach(struct brcmax *bx);
+int brcmax_phy_init(struct brcmax *bx);
+int brcmax_set_chanspec(struct brcmax *bx, u16 cs);		/* bx->lock */
+
+/* radio20704.c, caller holds bx->lock */
+int brcmax_radio_pwron(struct brcmax *bx);
+int brcmax_radio_rccal(struct brcmax *bx);
+void brcmax_radio_pll_pu(struct brcmax *bx);
+void brcmax_radio_cal_apply(struct brcmax *bx);
+int brcmax_radio_vcocal(struct brcmax *bx);
+int brcmax_radio_tune(struct brcmax *bx, unsigned int ch, u32 freq);
+
+/* seq.c, caller holds bx->lock */
+#define BRCMAX_OP_LEN	16
+#define BRCMAX_TXPOWER_MAX	28	/* dBm, board limit, regdb clamps */
+#define BRCMAX_TXPOWER_DEF	14	/* dBm, until mac80211 sets the limit */
+#define BRCMAX_CHAN_LEN	16		/* radio tune table entry */
+#define BRCMAX_PAPARAMS_LEN	292	/* 146 x s16, see tpc.c */
+int brcmax_seq_run(struct brcmax *bx, const u8 *ops, size_t len);
+int brcmax_seq_find_tbl(const struct brcmax_fw_sect *s, u16 id, u16 off,
+			u64 *val);
+int brcmax_seq_run_part(struct brcmax *bx, const struct brcmax_fw_sect *s,
+			unsigned int part);
+int brcmax_seq_run_save(struct brcmax *bx, const struct brcmax_fw_sect *s,
+			unsigned int part, u16 *save);
+int brcmax_seq_undo_part(struct brcmax *bx, const struct brcmax_fw_sect *s,
+			 unsigned int part, const u16 *save);
+
+/* cal.c, MAC suspended, caller holds bx->lock */
+enum brcmax_rfseq {
+	BRCMAX_RFSEQ_RX2TX,
+	BRCMAX_RFSEQ_TX2RX,
+	BRCMAX_RFSEQ_RESET2RX,
+};
+
+int brcmax_rfseq(struct brcmax *bx, enum brcmax_rfseq cmd);
+void brcmax_resetcca(struct brcmax *bx);
+int brcmax_c2c_sync(struct brcmax *bx);
+void brcmax_stay_in_cs(struct brcmax *bx, bool on);
+void brcmax_rfctrl_rx(struct brcmax *bx);
+int brcmax_afecal(struct brcmax *bx);
+int brcmax_dccal(struct brcmax *bx);
+int brcmax_rx_init(struct brcmax *bx);
+
+/* iqcal.c, MAC suspended, caller holds bx->lock */
+#define BRCMAX_TONE_MS_MAX	1000		/* longest tone */
+int brcmax_tx_tone(struct brcmax *bx, int freq_khz, u16 amp);
+int brcmax_tx_tone_stop(struct brcmax *bx);
+void brcmax_tpc_chanspec(struct brcmax *bx, u16 cs, u16 idx);
+void brcmax_tpc_target(struct brcmax *bx);
+u16 brcmax_tpc_index(struct brcmax *bx, unsigned int c);
+int brcmax_rxiqcal(struct brcmax *bx);
+
+/* shm.c, caller holds bx->lock */
+u16 brcmax_shm_read(struct brcmax *bx, u32 sel, u16 off);
+void brcmax_shm_write(struct brcmax *bx, u32 sel, u16 off, u16 val);
+
+/* bmc.c */
+int brcmax_bmc_init(struct brcmax *bx);
+
+/* dma.c */
+int brcmax_dma_rx_alloc(struct brcmax *bx);
+void brcmax_dma_rx_free(struct brcmax *bx);		/* DMA stopped */
+int brcmax_dma_rx_init(struct brcmax *bx);
+int brcmax_dma_rx_reset(struct brcmax *bx);
+int brcmax_dma_rx_poll(struct brcmax *bx, int budget);	/* NAPI only */
+
+/* tx.c */
+int brcmax_tx_alloc(struct brcmax *bx);
+void brcmax_tx_free(struct brcmax *bx);			/* DMA stopped */
+void brcmax_tx_flush(struct brcmax *bx);		/* DMA stopped */
+void brcmax_tx_init(struct brcmax *bx);			/* bx->lock */
+void brcmax_tx_chanspec(struct brcmax *bx);
+void brcmax_tx_rate63(struct brcmax *bx);
+void brcmax_tx_reset(struct brcmax *bx);
+void brcmax_tx_frame(struct brcmax *bx, struct ieee80211_sta *sta,
+		     struct sk_buff *skb);
+int brcmax_tx_conf(struct brcmax *bx, unsigned int ac,
+		   const struct ieee80211_tx_queue_params *params);
+int brcmax_bme_copy(struct brcmax *bx, u32 off, unsigned int len);
+int brcmax_rate_sel(struct brcmax *bx, struct ieee80211_sta *sta,
+		    struct ieee80211_tx_info *info, bool *vht);
+int brcmax_sta_add(struct brcmax *bx, struct ieee80211_sta *sta);
+int brcmax_sta_link_upd(struct brcmax *bx, struct ieee80211_vif *vif,
+			struct ieee80211_sta *sta);	/* MAC suspended */
+void brcmax_link63_key(struct brcmax *bx, u16 le);	/* MAC suspended */
+
+/* key.c */
+int brcmax_set_key(struct brcmax *bx, enum set_key_cmd cmd,
+		   struct ieee80211_vif *vif, struct ieee80211_sta *sta,
+		   struct ieee80211_key_conf *key);
+void brcmax_sta_remove(struct brcmax *bx, struct ieee80211_sta *sta);
+int brcmax_sta_ba(struct brcmax *bx, struct ieee80211_vif *vif,
+		  struct ieee80211_sta *sta, u8 tid, u8 win);
+int brcmax_sta_link(struct brcmax *bx, struct ieee80211_vif *vif,
+		    struct ieee80211_sta *sta, bool on);
+void brcmax_amt_write(struct brcmax *bx, unsigned int idx, const u8 *addr,
+		      u16 attr);
+void brcmax_tx_status_poll(struct brcmax *bx);		/* NAPI only */
+
+/* noise.c, caller holds bx->lock */
+void brcmax_noise_irq(struct brcmax *bx);			/* ISR */
+int brcmax_noise_sample(struct brcmax *bx, s8 core[BRCMAX_NCORES], s8 *noise);
+int brcmax_rx_iq_est_raw(struct brcmax *bx, u16 nsamp,
+			 struct brcmax_iq_est est[BRCMAX_NCORES]);
+int brcmax_rx_iq_est(struct brcmax *bx, u16 nsamp, u32 pwr[BRCMAX_NCORES]);
+int brcmax_rssi_get(struct brcmax *bx, struct brcmax_rssi *r);
+
+/* mac.c */
+void brcmax_mctrl(struct brcmax *bx, u32 mask, u32 val);	/* bx->lock */
+int brcmax_vif_hw_set(struct brcmax *bx, const u8 *addr, bool ap, bool on);
+int brcmax_bssid_set(struct brcmax *bx, const u8 *bssid);
+
+/* beacon.c, bx->lock held */
+int brcmax_bcn_write(struct brcmax *bx, struct ieee80211_vif *vif);
+int brcmax_bcn_start(struct brcmax *bx, struct ieee80211_vif *vif,
+		     u16 bi, u8 dtim);
+void brcmax_bcn_stop(struct brcmax *bx);
+void brcmax_bcn_work(struct work_struct *work);
+void brcmax_bcn_dtim_work(struct work_struct *work);
+bool brcmax_tx_bcmc_take(struct brcmax *bx, u16 *fid);
+int brcmax_mac_enable(struct brcmax *bx);			/* bx->lock */
+int brcmax_mac_suspend(struct brcmax *bx);			/* bx->lock */
+int brcmax_hw_up(struct brcmax *bx);
+void brcmax_hw_down(struct brcmax *bx);
+
+/* sts.c */
+int brcmax_sts_init(struct brcmax *bx);
+void brcmax_sts_exit(struct brcmax *bx);
+void brcmax_sts_poll(struct brcmax *bx);			/* NAPI */
+bool brcmax_sts_signal(struct brcmax *bx, u16 seq, s8 *signal,
+		       s8 chain[BRCMAX_NCORES]);		/* NAPI */
+void brcmax_sts_skip(struct brcmax *bx, const void *rxh);	/* NAPI */
+
+/* mac80211.c */
+struct brcmax *brcmax_mac80211_alloc(struct device *dev);
+void brcmax_mac80211_free(struct brcmax *bx);
+int brcmax_mac80211_register(struct brcmax *bx);
+void brcmax_mac80211_unregister(struct brcmax *bx);
+void brcmax_rx_frame(struct brcmax *bx, const u8 *buf, u32 len);	/* NAPI */
+
+/* debugfs.c */
+#ifdef CONFIG_DEBUG_FS
+void brcmax_debugfs_init(struct brcmax *bx);
+void brcmax_debugfs_exit(struct brcmax *bx);
+void brcmax_debugfs_cleanup(void);
+#else
+static inline void brcmax_debugfs_init(struct brcmax *bx) {}
+static inline void brcmax_debugfs_exit(struct brcmax *bx) {}
+static inline void brcmax_debugfs_cleanup(void) {}
+#endif
+
+#endif
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/regs.h b/drivers/net/wireless/broadcom/brcm80211/brcmax/regs.h
new file mode 100644
index 000000000000..50c2880d1913
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/regs.h
@@ -0,0 +1,222 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef BRCMAX_REGS_H
+#define BRCMAX_REGS_H
+
+#include <linux/bits.h>
+
+/* d11 core registers, corerev 130 */
+#define D11_INTSTAT_FIFO0	0x020		/* W1C */
+#define D11_INTMASK_FIFO0	0x024
+#define D11_INTMASK_FIFO(i)	(0x024 + 8 * (i))
+#define D11_INTMASK2_FIFO(i)	(0x060 + 4 * (i))
+#define D11_XMT_DATA		0x080		/* data ring of D11_INDQSEL */
+#define D11_XMT_AQM		0x0a0		/* AQM ring of D11_INDQSEL */
+#define D11_XMT_INTMASK		0x0bc
+#define D11_INDQSEL		0x0c0
+#define D11_MACCONTROL		0x120
+#define D11_MACCOMMAND		0x124
+#define D11_MACINTSTATUS	0x128
+#define D11_MACINTMASK		0x12c
+#define D11_PSM_PC		0x154
+#define D11_TPL_WRPTR		0x130		/* template RAM byte offset */
+#define D11_TPL_WRDATA		0x134		/* auto increment */
+#define D11_OBJADDR		0x160
+#define D11_OBJDATA		0x164
+#define D11_TXSTATUS		0x170		/* 4 words, read pops */
+#define D11_TSF_TIMERLOW	0x180
+#define D11_TSF_TIMERHIGH	0x184
+#define D11_TSF_CFPREP		0x188
+#define D11_TSF_CFPSTART	0x18c
+#define D11_PSMX_MACCONTROL	0x1b4
+#define D11_PSMX_MACREQ		0x1bc	/* MAC request to the PSMx */
+#define  MACREQ_BUSY		BIT(8)
+#define D11_PRETBTT		0x712
+#define D11_PSM_MACCMD		0x78c
+#define D11_PSMX_MACINTSTATUS	0x1c0
+#define D11_CLK_CTL_ST		0x1e0
+#define D11_MINOR_REV		0x1e4
+#define D11_RCV_CONTROL		0x220		/* RX fifo 0, dma64 */
+#define D11_RCV_PTR		0x224
+#define D11_RCV_ADDRLOW		0x228
+#define D11_RCV_ADDRHIGH	0x22c
+#define D11_RCV_STATUS0		0x230
+#define D11_RCV_STATUS1		0x234
+#define D11_RADIOREGADDR	0x3d8
+#define D11_RADIOREGDATA	0x3da
+#define D11_PHYVERSION		0x3e0
+#define D11_PHYREGADDR		0x3fc
+#define D11_PHYREGDATA		0x3fe
+#define D11_TX_69C		0x69c
+#define D11_FASTPWRUP_DLY	0x6c8
+#define D11_TSF_CLK_FRAC_L	0x72e
+#define D11_TSF_CLK_FRAC_H	0x730
+#define D11_PHY_CTL		0x7c0
+#define D11_RLM_874		0x874	/* link index | 0x5000 */
+#define  RLM_874_INIT		0x5000
+#define D11_RLM_878		0x878
+#define D11_RLM_87E		0x87e
+#define D11_TX_940		0x940
+#define D11_BMC_CTL		0x9cc
+#define D11_BMC_MEMSZ		0x15c	/* fifo memory size, bits 17:7 */
+#define D11_BMC_LINK_CMD	0x9c0
+#define D11_BMC_LINK_CNT	0x9c2
+#define D11_BMC_LINK_FIRST	0x9c4
+#define D11_BMC_LINK_LAST	0x9c6
+#define D11_BMC_CMD		0x9d2
+#define D11_BMC_MAXBUFS		0x9d4
+#define D11_BMC_MINBUFS		0x9d6
+#define D11_BMC_DESC		0x9d8
+#define D11_BMC_CONFIG		0x9da
+#define D11_BMC_9E0		0x9e0
+#define D11_BMC_MAXBUF		0x9ee
+#define D11_BMC_TPL_STAT0	0x9f2
+#define D11_BMC_TPL_STAT1	0x9f4
+#define D11_BMC_A12		0xa12
+#define D11_BMC_B60		0xb60
+#define D11_BMC_RXQ_SEL		0xb9e
+#define D11_BMC_CD6		0xcd6
+#define BRCMAX_BMC_CONFIG	0x7418
+
+#define MCTL_EN_MAC		BIT(0)
+#define MCTL_PSM_RUN		BIT(1)
+#define MCTL_PSM_JMP_0		BIT(2)
+#define MCTL_IHR_EN		BIT(10)
+#define MCTL_INFRA		BIT(17)
+#define MCTL_AP			BIT(18)
+#define MCTL_BCNS_PROMISC	BIT(20)
+#define MCTL_KEEPBADFCS		BIT(23)
+#define MCTL_PROMISC		BIT(24)
+#define MCTL_WAKE		BIT(26)
+#define MCTL_TBTTHOLD		BIT(28)
+#define MCTL_DISCARD_PMQ	BIT(30)
+/* maccontrol bits the PSMx also needs, from vendor wlc_bmac_mctrl() */
+#define MCTL_PSMX_MASK		0xcfc72706
+
+#define MI_MACSSPNDD		BIT(0)
+#define MI_GP0			BIT(13)
+#define MI_GP1			BIT(14)
+#define MI_DMAINT		BIT(15)
+#define MI_BG_NOISE		BIT(18)
+#define MI_DTIM_TBTT		BIT(19)
+#define MI_TFS			BIT(29)		/* TX status */
+
+#define MCMD_BG_NOISE		BIT(4)
+
+#define I_RI			BIT(16)		/* fifo intstatus: RX done */
+
+/* dma64 register block: +0 control */
+#define D64_PTR			0x04
+#define D64_ADDRLOW		0x08
+#define D64_ADDRHIGH		0x0c
+#define D64_STATUS0		0x10
+
+/* dma64 RX control/status and descriptor */
+#define D64_RC_RE		BIT(0)
+#define D64_RS0_CD		GENMASK(15, 0)
+#define D64_RS0_RS		GENMASK(31, 28)
+#define D64_RS_DISABLED		0
+#define D64_CTRL1_EOT		BIT(28)
+#define D64_CTRL2_BC		GENMASK(14, 0)
+/* RE | rxoffset 40 | parity off | burst 3 | prefetch ctl 3 | thresh 3 */
+#define BRCMAX_RCV_CONTROL	0x036c0851
+#define BRCMAX_HWRXOFF		40
+#define D64_RXST_LEN		GENMASK(15, 0)
+#define D64_RXST_DSCRCNT	GENMASK(27, 24)	/* descriptors - 1 */
+
+#define CCS_FORCEHT		BIT(1)
+#define CCS_HTAVAIL		BIT(17)
+
+#define OBJADDR_UCM		0x00000
+#define OBJADDR_SHM		0x10000
+#define OBJADDR_AMT		0x40000	/* address match table, 8 B/entry */
+#define OBJADDR_PSMX		0x80000
+#define OBJADDR_SHMX		0x90000
+#define OBJADDR_AUTOINC		0x03000000
+
+#define PHY_CTL_CLK_EN		BIT(1)
+#define PHY_CTL_FORCE_CLK	BIT(2)
+#define PHY_CTL_SMC_PULSE	BIT(7)
+
+/* core specific ioctl flags (wrapper ioctl) */
+#define SICF_FGC		0x0002
+#define SICF_PCLKE		0x0004
+#define SICF_PRST		0x0008
+#define SICF_MPCLKE		0x0010
+#define SICF_FREF		0x0020
+#define SICF_BW20		0x0040	/* x 2 for 40, x 3 for 80 MHz */
+#define SICF_GMODE		0x2000
+
+/* SHM byte offsets */
+#define M_BOM_REV_MAJOR		0x00
+#define M_BOM_REV_MINOR		0x02
+#define M_MACHW_VER		0x16
+#define M_UCODE_DBGST		0x40
+#define M_SHM_5C		0x5c
+#define M_SHM_80		0x80
+#define M_CUR_CHANSPEC		0x8c
+#define M_PHY_CHANSPEC		0xa0
+#define M_MYADDR		0x388	/* own MAC, 3 words */
+#define M_BSSID			0x456	/* 3 words */
+#define M_HOST_FLAGS2		0x60
+#define MHF2_NO_PRB_RESP	BIT(0)
+
+/* beacons, ucode in MBSS mode (HF1 bit 2): one template per BSS index */
+#define T_BCN_TPL(i)		(0x200 + 640 * (i))
+#define BCN_TPL_MAX		640
+#define BCN_TPL_END		0x2a00
+#define BCN_PLCP_LEN		12
+#define M_DTIM_PERIOD		0x12
+#define M_BCN_TXTSF_OFF		0x1c
+#define M_TIMBPOS		0x1e	/* TIM offset - SSID length */
+#define M_TPL_SIZE		0x3a
+#define M_PRETBTT		0x96
+#define M_BCN_PHYCTL0		0xcc
+#define M_BCN_PHYCTL1		0xce
+#define M_BCN_TXANT		0xd0
+#define M_BCN_PHYCTL0_X		0x98
+#define M_BCN_PHYCTL1_X		0x9a
+#define M_BCN_LEN(i)		(0x160 + 2 * (i))
+#define M_BCN_PWR_OFF		0x190
+#define M_MBSS_BASE		0x308	/* base MAC, 3 words */
+#define M_MBSS_NBCN		0x30e	/* BSSes with beacons, 0xffff: busy */
+#define M_MBSS_IDXMASK		0x314
+#define M_MBSS_PRETBTT		0x31a	/* us */
+#define M_MBSS_NBCN2		0x320
+#define M_MBSS_BCMC_MAP		0x322	/* BSSes with BCMC frames */
+#define M_MBSS_TPL_END		0x324
+#define M_MBSS_BCMC_FID(i)	(0x348 + 2 * (i))
+#define M_MBSS_SSIDLEN(i)	(0x368 + ((i) & ~1))
+#define MBSS_PRETBTT_US		5000
+#define BCN_PHYCTL_CCK1		0x0a40
+#define BCN_PHYCTL_OFDM6	0x0b41
+#define CFPREP_CBI_SHIFT	6
+
+#define BRCMAX_NAMT		64
+#define AMT_IDX_BSSID		62
+#define AMT_IDX_MAC		63
+#define AMT_VALID		BIT(15)
+#define AMT_A1			BIT(3)
+#define AMT_A2			BIT(2)
+#define AMT_A3			BIT(1)
+#define M_EDCF_BLK(ac)		(0x240 + (ac) * 0x20)
+
+#define DBGST_ACTIVE		2
+#define DBGST_SUSPENDED		3
+
+/* AC-PHY registers */
+#define ACPHY_TBL_ID		0x00d
+#define ACPHY_TBL_OFFSET	0x00e
+#define ACPHY_TBL_DATA_LO	0x00f
+#define ACPHY_TBL_DATA_HI	0x010
+#define ACPHY_TBL_DATA_WIDE	0x011
+#define ACPHY_TXPWRCTRL		0x070
+#define  TXPWRCTRL_EN		GENMASK(15, 13)
+#define ACPHY_STALL_CTL		0x19e
+#define ACPHY_STALL_DIS		BIT(1)
+#define ACPHY_TDSFO		0x1278
+#define ACPHY_SMC_CTL0		0x1409
+#define ACPHY_SMC_CTL1		0x140b
+#define ACPHY_SMC_CTL2		0x1410
+#define ACPHY_TBL_SMC		0x2f
+
+#endif
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h b/drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h
new file mode 100644
index 000000000000..6de3368a8e3e
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h
@@ -0,0 +1,54 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* d11 rev 130 RX header, in front of every received frame */
+#ifndef BRCMAX_RXHDR_H
+#define BRCMAX_RXHDR_H
+
+#define RXH_LEN			0	/* pad + PLCP area + MPDU with FCS */
+#define RXH_MRXS		4
+#define  MRXS_PAD		BIT(3)	/* 2 byte pad before the PLCP area */
+#define RXH_STATUS1		20
+#define  RXS1_FCSERR		BIT(0)
+#define  RXS1_DECATT		BIT(3)	/* HW decrypt attempted */
+#define  RXS1_DECERR		BIT(4)
+#define RXH_STATUS2		22
+#define  RXS2_FT		GENMASK(10, 8)	/* frame type */
+#define   RXS2_FT_CCK		0
+#define   RXS2_FT_OFDM		1
+#define   RXS2_FT_HT		2
+#define   RXS2_FT_VHT		3
+#define   RXS2_FT_HE		4
+#define  RXS2_HEFMT		GENMASK(12, 11)	/* 0 SU, 1 ER SU, 2 MU, 3 TB */
+
+#define RXH_SEQ			34	/* bits 11:0, match with the STS */
+
+#define RXH_PLCP_AREA		14	/* in front of the MPDU */
+#define RXH_PLCP_OFF		4	/* PHY PLCP header in the PLCP area */
+#define RXH_PAD			2
+
+/* HT-SIG in the PLCP */
+#define HTSIG0_MCS		GENMASK(6, 0)
+#define HTSIG0_40		BIT(7)
+#define HTSIG3_AGG		BIT(3)
+#define HTSIG3_STBC		GENMASK(5, 4)
+#define HTSIG3_LDPC		BIT(6)
+#define HTSIG3_SGI		BIT(7)
+
+/* VHT-SIG-A1 (16 bits) and A2 byte 3 */
+#define VHTA1_BW		GENMASK(1, 0)
+#define VHTA1_STBC		BIT(3)
+#define VHTA1_NSTS		GENMASK(12, 10)
+#define VHTA2_SGI		BIT(0)
+#define VHTA2_LDPC		BIT(2)
+#define VHTA2_MCS		GENMASK(7, 4)
+
+/* HE-SIG-A (32 bits) and byte 4 */
+#define HESIGA_MCS		GENMASK(6, 3)
+#define HESIGA_DCM		BIT(7)
+#define HESIGA_BW		GENMASK(20, 19)
+#define HESIGA_GI		GENMASK(22, 21)
+#define HESIGA_NSTS		GENMASK(25, 23)
+#define HESIG4_LDPC		BIT(1)
+#define HESIG4_STBC		BIT(3)
+#define RXH_MIN_MPDU		14	/* ACK with FCS */
+
+#endif
-- 
2.56.1

