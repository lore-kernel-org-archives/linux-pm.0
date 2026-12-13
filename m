Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161697;
	b=fUHDKsAe1B0T8ZZCxk0h27OBagCS82w8gzyTLEDEMjpVQJKpkup3ZmEA0nacag9f/Ehi
	 DUm7WXoIBdf3qFumS4pJZRwAlSRFcQ7wLEYFZpbbYzehoVZ2RbUhMkKZDBCRAcWJN66dl
	 9c+LdrgtDLU+a8QVKV1YJXw/gt/JBThHY/rUN8SRZ7TxunNnwEVYsiMqb/jQJLI9NnbOo
	 tE2yB1ib1xTzkCJS9pYguSpnTvf1je//dl5CGECL6JusKg2EGq3mTtHi5ibZa9VLCftS/
	 GM90bCmvJ9X9vcGLjgmbUZ8x9Ko3lotOEvQfG8NDeb7CQPg23oRI+iXOzRfg74KDcdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/7UaOzsThuYX5jtGjTwoztDuBGKfyoob28R+57sQzdk=;
	b=hW9KsQSR7FIuZ0ur2TROCOdIITlGQAao15Eals1KlWNk88gLILyXP/gqAVn1wlfpGL6g
	 zs1xUcr6PzZ08sa/SmQyBLFzmahyZ34raGBIVv+yKNamp2XJKBGX7ZVUVTo4ykF0FPqte
	 CDLjlqsydEJrS3h3ex5sfiP+X2l1jfz6brRY0inbnY2+DV2Ct7dxqnY8IO/OExtoTlb9s
	 BZO2LS+vEV62RVgId8c6cxkbo6Mh8Jd46Dtob/hDZ2F2Et4agIzYMrxIEsuUi7yffGae5
	 eREAsPeiHosLlET76WJZKFh98tuEfc7Tsu52o30tT9QtCcLMrgEO9kPmUwaFvB7BeIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JVCD/AlN";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8568F606A6A7
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8568F606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVCD/AlN
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so3452312a12.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161695; x=1797766495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/7UaOzsThuYX5jtGjTwoztDuBGKfyoob28R+57sQzdk=;
        b=JVCD/AlNUbNdPCBJwm2aDPALQ/9sVmkm1D7tTxVXkVlrWc4K6yh+Qyz74nsIEoPIfX
         WGkPQ0tQq5pUu8N8sHwKYk1jIZNih3cqCPS3EKqiWOzttn/0r7mhdBz8yqZWZbKQZrRa
         NewQ5QUWVL3AF59JqLFV1T8URThxYYz+dGgcnRWujrf7re8AsF0HsXH2tvrnVCF9u9vv
         tj+5dQG9TnTALeYP87sEiYNZ7RfJzrcJr2Gq+z0JLwIijUpLaZgkbpxsFbhH4lPBH6wi
         3yZT9IbbgA4FNbiyfRPPH3f/yDzdP9wF9y1hr8pgRoMM86Z6RmHFo6zZW+7NmBcKF0r4
         HmAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161695; x=1797766495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/7UaOzsThuYX5jtGjTwoztDuBGKfyoob28R+57sQzdk=;
        b=tDqIkj1SxshiY7xa45cyBHSEcqq8hR8jguX3v06naUjQ0Zst6tqVKTOPzmFMmZKNm/
         uUkriEhjIEJ6mbf4MaYKw/M7yUcPyxRXGZWnZswoI+rbUySpJ38ixUnWc6JUg/X38VAF
         YKoV4vEfwbN8XjEFNfEOCKbmMh6KF+iSXEUpyv+jjjUXdS8o3hHofSs7PqYBOWunCPNt
         BtbAmvHazbEzO5tI0qMwno5B2ygom+NiuDclRJbDk+U+bxnLqp5rJYZrt/Nft1CEd3AL
         UgyTUzv6c6eHd185i8IoeZN6yqWmjCKBJlO312/cThgK41cgUiIPYCnU526QXWaG3SRK
         AJRg==
X-Forwarded-Encrypted: i=1; AL+hErGrR4NbInijriOI+gF3lqxBFoLbMo76J4nnUt0g4i3WRkFxBBRmY7wgpTpeQkn0NYCawiDS2dgOrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtjV4M/wHhPgdntEtoIMtUKZpXKvnZOZF2as26O6Qh0iRju+LK
	pJjpXdVtMZokZn/XHmt97KA3jNvP91q0pVZ/puOmxdd1l4LP/M2BWWQy
X-Gm-Gg: AZFdTZfzUnZ8OUw3SQaijIRdRIg6xLZcoPJLyi46jBQn6MxjC54cOpQcoQVOTZoYQmc
	TRu7Vc1kanIrlqVvhO1PkLBsW/CwXj5oKbuR9+grqr/QpmWsaRA6uI4Qr7Gjdqz/xasc5u5Rk9a
	jGpZjIdZVJSybdfG3h+hYUmCB/R9sS7ol7nmu/12hABYXJaD9hy7Oin0dr1uZHLPlnXgKgWbqvm
	A/AVS1TvoxWpmNK5sQXXrk6FRuH7a2UjnK7qNuXzCVFyztqFv+a0Gur5dAwrgzA/61ioAssIDaI
	61dHXNUj1f5nvZsMgvy06YSHZzuRDWyKtdE3WYbzm2I6lI6QdFWabqHx/+FIrC9bHc9WHpfO01P
	jaDyKK/npn8b4vOldbZzL2NHHrzZrqL7KI3vEoeVs/qL+aAO7BsUjJpMejC1Q9bfKmPNaJZlYh8
	0gnpwLDe0hmL4jRptD2tYjLH7UTS28xw6m4tml+yyFdbgvpdAypdabCvejNV2qtJyIbtLuUT1d4
	QCLel2Q5Q2cM4NHg0yvYtzbLMTCwt72gx+cvzcKvq1Vn5658vV1mZ0uaAzBFJN41QCY4G6i8ads
	aDs8QCeXe0IkcfULSG/LB1eLDjCED/rrWRY71PUwWgcnaS4u
X-Received: by 2002:a05:6402:c4ce:10b0:6b5:4baf:ad96 with SMTP id 4fb4d7f45d1cf-6c36cc3b29dmr1100613a12.17.1797161694797;
        Sun, 13 Dec 2026 03:34:54 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e5d883esm967369a12.37.2026.12.13.03.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:54 -0800 (PST)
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
Subject: [RFC PATCH 21/25] wifi: brcmax: add DMA, buffer memory and RX status ring
Date: Sun, 13 Dec 2026 12:33:56 +0100
Message-ID: <20261213113411.2139181-22-wafgo01@gmail.com>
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

Add the DMA rings, the buffer memory controller setup and the PHY RX
status ring, which gives the signal per frame.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../wireless/broadcom/brcm80211/brcmax/bmc.c  | 177 ++++++++++++++
 .../wireless/broadcom/brcm80211/brcmax/dma.c  | 219 ++++++++++++++++++
 .../wireless/broadcom/brcm80211/brcmax/sts.c  | 199 ++++++++++++++++
 3 files changed, 595 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c
new file mode 100644
index 000000000000..92916dffe8f7
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c
@@ -0,0 +1,177 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Buffer memory controller (BMC). It holds the TX/RX fifo memory. Each
+ * slice has its own backplane with one d11 core, so this is the single
+ * core unit setup of the vendor driver: 512 byte buffers, one template
+ * area and no second init pass.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/iopoll.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+#define BMC_NFIFO		41
+#define BMC_FIFO_TPL		38	/* template memory */
+#define BMC_FIFO_RX0		39
+#define BMC_FIFO_RX1		40
+#define BMC_TPL_BUFS		42
+#define BMC_TPL_BUFS2		0x54
+#define BMC_TX_MINBUFS		16
+#define BMC_RX0_BUFS		192
+#define BMC_LINKS		42
+#define BMC_LINK_SPAN		2
+
+#define BMC_CTL_INIT		BIT(0)
+#define BMC_CTL_BUF512		BIT(2)	/* 512 byte buffers */
+
+#define BMC_CMD_TYPE_RX		0x100
+#define BMC_CMD_TYPE_TPL	0x200
+#define BMC_CMD_ALLOC		BIT(10)
+#define BMC_CMD_INIT		0x500
+#define BMC_LINK_BUSY		BIT(15)
+
+/* command word for 0x9d2: queue info and type of a fifo */
+static u16 brcmax_bmc_qinfo(unsigned int fifo, unsigned int *type)
+{
+	switch (fifo) {
+	case BMC_FIFO_TPL:
+		*type = 2;
+		return 0;
+	case BMC_FIFO_RX0:
+		*type = 1;
+		return 0;
+	case BMC_FIFO_RX1:
+		*type = 1;
+		return 1;
+	default:
+		*type = 0;
+		return fifo;
+	}
+}
+
+/* fifo order: template first, then TX fifos, then the RX fifos */
+static unsigned int brcmax_bmc_fifo(unsigned int i)
+{
+	if (i == 0)
+		return BMC_FIFO_TPL;
+	return i - 1 + (i > BMC_FIFO_TPL ? 1 : 0);
+}
+
+static int brcmax_bmc_links(struct bcma_device *c, unsigned int first,
+			    u16 tag)
+{
+	unsigned int i, last;
+	u16 v;
+	int ret;
+
+	for (i = 0; i < BMC_LINKS; i++) {
+		last = min(first + i + BMC_LINK_SPAN, first + BMC_LINKS - 1);
+		bcma_write16(c, D11_BMC_LINK_FIRST, first + i);
+		bcma_write16(c, D11_BMC_LINK_LAST, last);
+		bcma_write16(c, D11_BMC_LINK_CNT, last - first - i + 1);
+		bcma_write16(c, D11_BMC_LINK_CMD, BMC_LINK_BUSY | i << 4 | tag);
+		ret = read_poll_timeout_atomic(bcma_read16, v,
+					       !(v & BMC_LINK_BUSY), 10, 200,
+					       false, c, D11_BMC_LINK_CMD);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+int brcmax_bmc_init(struct brcmax *bx)
+{
+	static const u16 rxq_sel[] = { 0x800, 0xa00, 0xc00, 0x1800 };
+	static const u8 rxq_fifo[] = { 0, 0x80, 0x81 };
+	struct device *dev = &bx->core->dev;
+	struct bcma_device *s0 = bx->core;
+	unsigned int i, j, fifo, type;
+	u16 memsz, qinfo, v;
+	int ret;
+
+	/* fifo memory size in 512 byte units */
+	memsz = FIELD_GET(GENMASK(17, 7), brcmax_r32(bx, D11_BMC_MEMSZ)) << 2;
+
+	bcma_set32(s0, D11_MACCONTROL, MCTL_IHR_EN);
+	bcma_write16(s0, D11_BMC_B60, 0);
+	bcma_write16(s0, D11_BMC_MAXBUF, memsz);
+
+	bcma_write16(s0, D11_BMC_CTL, BMC_CTL_BUF512 | BMC_CTL_INIT);
+	ret = read_poll_timeout_atomic(bcma_read16, v, !(v & BMC_CTL_INIT),
+				       10, 200, false, s0, D11_BMC_CTL);
+	if (ret) {
+		dev_err(dev, "BMC reset timed out, ctl %#x\n", v);
+		return ret;
+	}
+	bcma_write16(s0, D11_BMC_CONFIG, BRCMAX_BMC_CONFIG);
+
+	for (i = 0; i < BMC_NFIFO; i++) {
+		u16 maxb, minb, desc, len;
+
+		fifo = brcmax_bmc_fifo(i);
+		qinfo = brcmax_bmc_qinfo(fifo, &type);
+		switch (fifo) {
+		case BMC_FIFO_TPL:
+			maxb = BMC_TPL_BUFS;
+			minb = BMC_TPL_BUFS;
+			desc = BMC_TPL_BUFS;
+			len = BMC_TPL_BUFS - 4;
+			break;
+		case BMC_FIFO_RX0:
+			maxb = BMC_RX0_BUFS;
+			minb = BMC_RX0_BUFS;
+			desc = 2;
+			len = 2;
+			break;
+		case BMC_FIFO_RX1:
+			maxb = 0;
+			minb = 0;
+			desc = 2;
+			len = 2;
+			break;
+		default:
+			maxb = memsz - BMC_TPL_BUFS;
+			minb = BMC_TX_MINBUFS;
+			desc = 2;
+			len = 2;
+			break;
+		}
+		bcma_write16(s0, D11_BMC_CMD, qinfo | type << 8);
+		bcma_write16(s0, D11_BMC_MAXBUFS, maxb);
+		bcma_write16(s0, D11_BMC_MINBUFS, minb);
+		bcma_write16(s0, D11_BMC_9E0, 1);
+		bcma_write16(s0, D11_BMC_DESC, desc);
+		bcma_write16(s0, D11_BMC_A12, len);
+		bcma_write16(s0, D11_BMC_CD6, 8);
+		bcma_write16(s0, D11_BMC_CMD, qinfo | type << 8 |
+			     (fifo != BMC_FIFO_RX1 ? BMC_CMD_ALLOC : 0));
+		if (fifo == BMC_FIFO_TPL) {
+			v = brcmax_r16(bx, D11_BMC_TPL_STAT0);
+			if (v != BMC_TPL_BUFS)
+				dev_warn(dev, "BMC template status %#x\n", v);
+		}
+		if (fifo != BMC_FIFO_TPL)
+			continue;
+
+		/* second template area */
+		bcma_write16(s0, D11_BMC_MAXBUFS, BMC_TPL_BUFS2);
+		bcma_write16(s0, D11_BMC_MINBUFS, BMC_TPL_BUFS2);
+		bcma_write16(s0, D11_BMC_DESC, (u16)(len << 11) | BMC_TPL_BUFS2);
+		bcma_write16(s0, D11_BMC_CMD, qinfo | BMC_CMD_INIT | type << 6);
+		v = brcmax_r16(bx, D11_BMC_TPL_STAT1);
+		if (v != BMC_TPL_BUFS2)
+			dev_dbg(dev, "BMC template 2 status %#x\n", v);
+	}
+
+	for (i = 0; i < ARRAY_SIZE(rxq_fifo); i++)
+		for (j = 0; j < ARRAY_SIZE(rxq_sel); j++)
+			brcmax_w16(bx, D11_BMC_RXQ_SEL,
+				   rxq_sel[j] | rxq_fifo[i]);
+
+	ret = brcmax_bmc_links(s0, 0, 0);
+	if (ret)
+		dev_err(dev, "BMC link setup timed out\n");
+	return ret;
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c
new file mode 100644
index 000000000000..334f830bb39d
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c
@@ -0,0 +1,219 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Minimal RX DMA on RX fifo 0. Frames are only counted and dropped, the
+ * buffers are posted again right away. Without a posted RX descriptor the
+ * ucode stalls on the first received frame.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/dma-mapping.h>
+#include <linux/iopoll.h>
+#include <linux/slab.h>
+
+#include "brcmax.h"
+#include "regs.h"
+
+/* the RX descriptor ring must be 8 KiB aligned */
+#define BRCMAX_RING_ALIGN	SZ_8K
+
+static struct device *brcmax_dma_dev(struct brcmax *bx)
+{
+	return bx->core->dma_dev;
+}
+
+void brcmax_dma_rx_free(struct brcmax *bx)
+{
+	struct brcmax_dma_rx *rx = &bx->rx;
+	struct device *dev = brcmax_dma_dev(bx);
+	int i;
+
+	for (i = 0; i < BRCMAX_NRXD; i++) {
+		if (!rx->buf[i])
+			continue;
+		dma_unmap_single(dev, rx->buf_pa[i], BRCMAX_RXBUFSZ,
+				 DMA_BIDIRECTIONAL);
+		kfree(rx->buf[i]);
+		rx->buf[i] = NULL;
+	}
+	if (rx->ring)
+		dma_free_coherent(dev, BRCMAX_RING_ALIGN, rx->ring,
+				  rx->ring_pa);
+	rx->ring = NULL;
+}
+
+int brcmax_dma_rx_alloc(struct brcmax *bx)
+{
+	struct brcmax_dma_rx *rx = &bx->rx;
+	struct device *dev = brcmax_dma_dev(bx);
+	int i;
+
+	BUILD_BUG_ON(BRCMAX_NRXD * sizeof(*rx->ring) > BRCMAX_RING_ALIGN);
+	BUILD_BUG_ON(!is_power_of_2(BRCMAX_NRXD));
+
+	rx->ring = dma_alloc_coherent(dev, BRCMAX_RING_ALIGN, &rx->ring_pa,
+				      GFP_KERNEL);
+	if (!rx->ring)
+		return -ENOMEM;
+	if (!IS_ALIGNED(rx->ring_pa, BRCMAX_RING_ALIGN) ||
+	    upper_32_bits(rx->ring_pa)) {
+		dev_err(&bx->core->dev, "RX ring at %pad not usable\n",
+			&rx->ring_pa);
+		goto err;
+	}
+
+	for (i = 0; i < BRCMAX_NRXD; i++) {
+		void *buf = kzalloc(BRCMAX_RXBUFSZ, GFP_KERNEL);
+		dma_addr_t pa;
+
+		if (!buf)
+			goto err;
+		pa = dma_map_single(dev, buf, BRCMAX_RXBUFSZ,
+				    DMA_BIDIRECTIONAL);
+		if (dma_mapping_error(dev, pa) || upper_32_bits(pa)) {
+			if (!dma_mapping_error(dev, pa))
+				dma_unmap_single(dev, pa, BRCMAX_RXBUFSZ,
+						 DMA_BIDIRECTIONAL);
+			kfree(buf);
+			goto err;
+		}
+		rx->buf[i] = buf;
+		rx->buf_pa[i] = pa;
+	}
+	return 0;
+
+err:
+	brcmax_dma_rx_free(bx);
+	return -ENOMEM;
+}
+
+static void brcmax_dma_rx_post(struct brcmax *bx, unsigned int i)
+{
+	struct brcmax_dma_rx *rx = &bx->rx;
+	struct brcmax_dma64dd *dd = &rx->ring[i];
+
+	dd->ctrl1 = cpu_to_le32(i == BRCMAX_NRXD - 1 ? D64_CTRL1_EOT : 0);
+	dd->ctrl2 = cpu_to_le32(FIELD_PREP(D64_CTRL2_BC, BRCMAX_RXBUFSZ));
+	dd->addrlo = cpu_to_le32(lower_32_bits(rx->buf_pa[i]));
+	dd->addrhi = 0;
+}
+
+/*
+ * The HW fills descriptors up to, not including, rcvptr. One descriptor
+ * stays unposted, so a full ring is not seen as empty.
+ */
+static void brcmax_dma_rx_ptr(struct brcmax *bx)
+{
+	struct brcmax_dma_rx *rx = &bx->rx;
+	unsigned int out = (rx->rxin - 1) & (BRCMAX_NRXD - 1);
+
+	brcmax_w32(bx, D11_RCV_PTR, lower_32_bits(rx->ring_pa) +
+		   out * sizeof(*rx->ring));
+}
+
+int brcmax_dma_rx_init(struct brcmax *bx)
+{
+	struct brcmax_dma_rx *rx = &bx->rx;
+	int i;
+
+	if (!rx->ring)
+		return -EINVAL;
+
+	brcmax_w32(bx, D11_RCV_CONTROL, 0);
+	memset(rx->ring, 0, BRCMAX_NRXD * sizeof(*rx->ring));
+	rx->rxin = 0;
+	rx->skip = 0;
+	brcmax_w32(bx, D11_RCV_ADDRLOW, lower_32_bits(rx->ring_pa));
+	brcmax_w32(bx, D11_RCV_ADDRHIGH, 0);
+	brcmax_w32(bx, D11_RCV_CONTROL, BRCMAX_RCV_CONTROL);
+	for (i = 0; i < BRCMAX_NRXD; i++)
+		brcmax_dma_rx_post(bx, i);
+	/* descriptors must be in memory before the HW sees the pointer */
+	wmb();
+	brcmax_dma_rx_ptr(bx);
+	return 0;
+}
+
+int brcmax_dma_rx_reset(struct brcmax *bx)
+{
+	u32 v;
+	int ret;
+
+	brcmax_w32(bx, D11_RCV_CONTROL, 0);
+	ret = read_poll_timeout_atomic(brcmax_r32, v,
+				       FIELD_GET(D64_RS0_RS, v) ==
+				       D64_RS_DISABLED,
+				       10, 10000, false, bx, D11_RCV_STATUS0);
+	if (ret)
+		dev_err(&bx->core->dev, "RX DMA did not stop, status %#x\n",
+			v);
+	return ret;
+}
+
+/* NAPI context, no lock: hand up to @budget completed frames on */
+int brcmax_dma_rx_poll(struct brcmax *bx, int budget)
+{
+	struct brcmax_dma_rx *rx = &bx->rx;
+	struct device *dev = brcmax_dma_dev(bx);
+	unsigned int cur;
+	int n = 0;
+	u32 st, len;
+
+	cur = (FIELD_GET(D64_RS0_CD, brcmax_r32(bx, D11_RCV_STATUS0)) -
+	       (lower_32_bits(rx->ring_pa) & D64_RS0_CD)) /
+	      sizeof(*rx->ring);
+	cur &= BRCMAX_NRXD - 1;
+	/* the STS of a frame is written before its RX buffer completes */
+	brcmax_sts_poll(bx);
+
+	while (rx->rxin != cur && n < budget) {
+		unsigned int i = rx->rxin;
+		__le32 *hdr = rx->buf[i];
+
+		dma_sync_single_for_cpu(dev, rx->buf_pa[i], BRCMAX_RXBUFSZ,
+					DMA_BIDIRECTIONAL);
+		if (rx->skip) {
+			/* rest of a frame that did not fit one buffer */
+			rx->skip--;
+		} else {
+			st = le32_to_cpup(hdr);
+			len = FIELD_GET(D64_RXST_LEN, st);
+			/*
+			 * Status not in memory yet. Its IRQ is already acked,
+			 * so poll again instead of waiting for the next frame.
+			 */
+			if (!len) {
+				dma_sync_single_for_device(dev, rx->buf_pa[i],
+							   BRCMAX_RXBUFSZ,
+							   DMA_BIDIRECTIONAL);
+				n = budget;
+				break;
+			}
+			rx->skip = FIELD_GET(D64_RXST_DSCRCNT, st);
+			if (rx->skip) {
+				bx->rxdrop_multi++;
+				brcmax_sts_skip(bx, hdr);
+			} else if (len + BRCMAX_HWRXOFF > BRCMAX_RXBUFSZ) {
+				bx->rxerr++;
+				brcmax_sts_skip(bx, hdr);
+			} else {
+				bx->rxframes++;
+				bx->rxbytes += len;
+				brcmax_rx_frame(bx, (const u8 *)hdr, len);
+			}
+			n++;
+		}
+		/*
+		 * Clear the status, so a buffer the HW has not written yet
+		 * reads as len 0. Bidirectional, so the sync writes it back.
+		 */
+		*hdr = 0;
+		dma_sync_single_for_device(dev, rx->buf_pa[i], BRCMAX_RXBUFSZ,
+					   DMA_BIDIRECTIONAL);
+		brcmax_dma_rx_post(bx, i);
+		rx->rxin = (i + 1) & (BRCMAX_NRXD - 1);
+	}
+	/* reposted descriptors before the new rcvptr */
+	wmb();
+	brcmax_dma_rx_ptr(bx);
+	return n;
+}
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c b/drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c
new file mode 100644
index 000000000000..216e3566566f
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c
@@ -0,0 +1,199 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * PHY RX status (STS). On d11 rev 130 the per frame PHY status, with the
+ * RSSI, is not in the RX header. The M2M DMA core copies it from the d11
+ * into a host ring, one 160 byte entry per frame, matched by sequence.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/dma-mapping.h>
+#include <linux/unaligned.h>
+
+#include "brcmax.h"
+#include "regs.h"
+#include "rxhdr.h"
+
+#define BCMA_CORE_M2MDMA	0x844
+
+#define M2M_CHAN_CTL0		0x2c0
+#define M2M_CHAN_CTL1		0x2e0
+#define  M2M_CHAN_EN		BIT_U32(0)
+#define  M2M_CHAN_BURST		GENMASK_U32(20, 18)
+#define M2M_INTCTL		0x008
+#define  M2M_INTCTL_STS		BIT(31)
+
+#define M2M_STS			0x900		/* RX status ring */
+#define  STS_CTL		(M2M_STS + 0x00)
+#define   STS_CTL_EN		BIT_U32(0)
+#define  STS_CFG		(M2M_STS + 0x04)
+#define   STS_CFG_EN		BIT(0)
+#define   STS_CFG_LOW		GENMASK(5, 0)
+#define   STS_CFG_SIZE		GENMASK(29, 22)
+#define  STS_ADDRLO		(M2M_STS + 0x10)
+#define  STS_ADDRHI		(M2M_STS + 0x14)
+#define  STS_NENT		(M2M_STS + 0x18)
+#define  STS_WR			(M2M_STS + 0x1c)
+#define  STS_RD			(M2M_STS + 0x20)
+#define  STS_MODE		(M2M_STS + 0x24)
+#define   STS_MODE_SOC		0x12
+#define  STS_SRCLO		(M2M_STS + 0x28)
+#define  STS_SRCHI		(M2M_STS + 0x2c)
+
+/* d11 STS buffer, backplane address (d11 slave port 1 + 0xd9000) */
+#define STS_SRC			0x848d9000
+#define D11_STS_CTL		0x7b2
+#define  D11_STS_CTL_ON		0x1500
+
+#define STS_SEQ_LO		2
+#define STS_SEQ_HI		3
+#define STS_INVALID		8		/* u16 0xffff: no status */
+#define STS_RSSI		14		/* int8 per core, -128: none */
+
+static void brcmax_sts_chan(struct bcma_device *m2m, bool on)
+{
+	bcma_mask32(m2m, M2M_CHAN_CTL0, ~M2M_CHAN_EN);
+	bcma_mask32(m2m, M2M_CHAN_CTL1, ~M2M_CHAN_EN);
+	if (!on)
+		return;
+	bcma_set32(m2m, M2M_CHAN_CTL0, M2M_CHAN_EN);
+	bcma_set32(m2m, M2M_CHAN_CTL1, M2M_CHAN_EN);
+}
+
+int brcmax_sts_init(struct brcmax *bx)
+{
+	struct brcmax_sts *sts = &bx->sts;
+	struct device *dev = bx->core->dma_dev;
+	struct bcma_device *m2m;
+	u32 v;
+
+	m2m = bcma_find_core(bx->core->bus, BCMA_CORE_M2MDMA);
+	if (!m2m)
+		return -ENODEV;
+	if (!bcma_core_is_enabled(m2m))
+		bcma_core_enable(m2m, 0);
+
+	sts->ring = dma_alloc_coherent(dev, BRCMAX_NSTS * BRCMAX_STS_LEN,
+				       &sts->ring_pa, GFP_KERNEL);
+	if (!sts->ring)
+		return -ENOMEM;
+	sts->m2m = m2m;
+	sts->rd = 0;
+	memset(sts->seq, 0, sizeof(sts->seq));
+
+	bcma_maskset32(m2m, M2M_CHAN_CTL0, ~M2M_CHAN_BURST,
+		       FIELD_PREP(M2M_CHAN_BURST, 2));
+	bcma_maskset32(m2m, M2M_CHAN_CTL1, ~M2M_CHAN_BURST,
+		       FIELD_PREP(M2M_CHAN_BURST, 2));
+	brcmax_sts_chan(m2m, false);
+	bcma_mask32(m2m, STS_CTL, ~STS_CTL_EN);
+	bcma_write32(m2m, STS_SRCLO, STS_SRC);
+	bcma_write32(m2m, STS_SRCHI, 0);
+	bcma_write32(m2m, STS_ADDRLO, lower_32_bits(sts->ring_pa));
+	bcma_write32(m2m, STS_ADDRHI, 0);
+	bcma_write32(m2m, STS_MODE, STS_MODE_SOC);
+	bcma_write32(m2m, STS_NENT, BRCMAX_NSTS);
+	bcma_write32(m2m, STS_RD, 0);
+	bcma_write32(m2m, STS_WR, 0);
+	v = bcma_read32(m2m, STS_CFG);
+	v &= ~(STS_CFG_SIZE | STS_CFG_LOW);
+	v |= FIELD_PREP(STS_CFG_SIZE, BRCMAX_STS_LEN) | STS_CFG_EN;
+	bcma_write32(m2m, STS_CFG, v);
+	bcma_set32(m2m, STS_CTL, STS_CTL_EN);
+	bcma_write32(m2m, M2M_INTCTL, M2M_INTCTL_STS);
+	brcmax_sts_chan(m2m, true);
+
+	brcmax_w16(bx, D11_STS_CTL, D11_STS_CTL_ON);
+	return 0;
+}
+
+void brcmax_sts_exit(struct brcmax *bx)
+{
+	struct brcmax_sts *sts = &bx->sts;
+
+	if (!sts->m2m)
+		return;
+	brcmax_w16(bx, D11_STS_CTL, 0);
+	bcma_mask32(sts->m2m, STS_CTL, ~STS_CTL_EN);
+	brcmax_sts_chan(sts->m2m, false);
+	/* let a running copy end before the ring goes away */
+	usleep_range(100, 200);
+	dma_free_coherent(bx->core->dma_dev, BRCMAX_NSTS * BRCMAX_STS_LEN,
+			  sts->ring, sts->ring_pa);
+	sts->ring = NULL;
+	sts->m2m = NULL;
+}
+
+/* NAPI context: store the RSSI of all new STS entries by sequence */
+void brcmax_sts_poll(struct brcmax *bx)
+{
+	struct brcmax_sts *sts = &bx->sts;
+	unsigned int wr, n = 0;
+
+	if (!sts->m2m)
+		return;
+	wr = bcma_read32(sts->m2m, STS_WR);
+	if (wr >= BRCMAX_NSTS) {
+		sts->bad_wr++;
+		sts->last_wr = wr;
+		return;
+	}
+	while (sts->rd != wr) {
+		const u8 *e = sts->ring + sts->rd * BRCMAX_STS_LEN;
+		struct brcmax_sts_seq *s;
+		unsigned int seq, c;
+
+		memcpy(sts->last, e, sizeof(sts->last));
+		seq = e[STS_SEQ_LO] | (e[STS_SEQ_HI] & 0xf0) << 4;
+		s = &sts->seq[seq];
+		if (get_unaligned_le16(e + STS_INVALID) == 0xffff) {
+			/* the frame has no status, drop an old one */
+			s->valid = false;
+			sts->invalid++;
+		} else {
+			for (c = 0; c < BRCMAX_NCORES; c++)
+				s->rssi[c] = e[STS_RSSI + c];
+			s->valid = true;
+			s->stamp = sts->entries++;
+		}
+		sts->rd = (sts->rd + 1) & (BRCMAX_NSTS - 1);
+		n++;
+	}
+	sts->last_wr = wr;
+	if (n)
+		bcma_write32(sts->m2m, STS_RD, sts->rd);
+}
+
+/*
+ * NAPI context: signal of the frame with this sequence, as the vendor does it
+ * without the board gain error correction. Returns false if there is no
+ * status for it.
+ */
+bool brcmax_sts_signal(struct brcmax *bx, u16 seq, s8 *signal,
+		       s8 chain[BRCMAX_NCORES])
+{
+	struct brcmax_sts *sts = &bx->sts;
+	struct brcmax_sts_seq *s = &sts->seq[seq & 0xfff];
+	int c, best = S8_MIN;
+
+	/* kept: all MPDUs of an A-MPDU have the same sequence */
+	if (!s->valid)
+		return false;
+	/* older than one ring: the status of an earlier frame */
+	if ((u32)sts->entries - s->stamp > BRCMAX_NSTS)
+		return false;
+	for (c = 0; c < BRCMAX_NCORES; c++) {
+		chain[c] = s->rssi[c];
+		if (s->rssi[c] != S8_MIN && s->rssi[c] > best)
+			best = s->rssi[c];
+	}
+	if (best == S8_MIN)
+		return false;
+	*signal = best;
+	return true;
+}
+
+/* NAPI context: a frame that is not passed on, forget its status */
+void brcmax_sts_skip(struct brcmax *bx, const void *rxh)
+{
+	bx->sts.seq[get_unaligned_le16(rxh + RXH_SEQ) & 0xfff].valid = false;
+}
-- 
2.56.1

