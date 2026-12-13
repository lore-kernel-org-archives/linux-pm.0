Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161677;
	b=R1QksPRsdNAlR5WWlhE2E5bx6mJnLuzTaYk1KgtNH71a9BmTAcIG+4oxp1COv7+mST8g
	 v0UrqopNMFWud2ErWK67E2YC+eYkE9oXWN00s2PtLsEV3veNJ+gdpOT3IFZpBa9Qhc2fv
	 zd+d3/c7prWiL1/LaplmUTbhkQS1Duw/mSrVlXzmnsEFcRjr1o3mtkrX7Kp5rj5Jpzj17
	 INA9iJjoU34hZx5bMv74Y6KNx3oWkbTl6NOzHLR9AJjy+x0srwYC5Hx69GQSmB7uEFmob
	 ZEUealrWZNaXUkE1BKz+WIlFyEVtPuOPEpzKyTiLjAFI5OaD8UrMPcv5I46Kk5U/V2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
	b=GR035bJXr6EQhZK3XLM1YT9fR52ksLFoPgX/PKNqjyqaWWV5955BgSBkFixEfKvbYqI2
	 TjAktY7yi52LgItejEcWme6Z0wbBw8rWSE64WSoDE7ONcy8EW6O2cYNWjXpA9SVyCdQvd
	 9RfpXBeN1GBRPnGdm/eGGLV7GH+JseIjUYvboJxdkXOFzoVe65IXZKbIVAPzzz7vxsMef
	 mXa/pkCmjp1NhUVtjiQFq5xLjms5b8SUC1OVpXIo6N/RHFO2DdVimoNEtpDTr2egKfKuL
	 iZbVmhX17cOaY28FSE0hORU64WMbbycqL8dHSzlnGAmuxV/aleFyKveFnNqdS2qFVNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw3kSK91;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A884360A2623
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A884360A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw3kSK91
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3057971a12.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161675; x=1797766475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
        b=zw3kSK91NTHOKIULZxfVzCuHVtR8nTljKE3dngDhJWHG/NBjNmcybBW/pdpRKm7N70
         6pZsOhINSX3onJGTVDnoO5x2htR4WS7m05yK8q3lOlInFgXOamZkuGhoDGvQyu4uCBYb
         ayc/9aerWfzHe+BkTVfCn85FKtT6q9+bA/Xj1tpZmaSWYhWs4C4kuYLY89yIzEpYHJEO
         Qwx+mrTuRNQA9OGlJEDh49CzTB34ooZjipwp9vajcidN42Eo4ATRJtncFUcyfCBRzX10
         qPKzYVITZ/M7v6dksOZAWNR7nP8Ym/yrw2gvKr4oU+Q/gNdeArN+7zR9/1QNHwM05MX7
         r0lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161675; x=1797766475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
        b=2b9vaTGwSnkBKWg6sICzjKZHlYmgv5mJTIOtjO/xFC2ovmieq8yM9Wua0/yUbt5sZ2
         57WJsefOxlt9WtHOIDOmkDhVH/Xe6sce8zDdCFQFbagGwZ8Bxeziid4KtYyCkkapawKe
         6M1qRpcSaCjOFoSf/vX3DvTM0Rw7o8P/3WD7aSo4im9Cu7lMZPFHGmUnk6DyvozT3LzN
         qsuSelM8Pt0sy/EUyrWDO+xALrMX1DZlbD7qXMGRGHUJW+3T7Wy2id2UKqNlyLLVO4Rw
         GKoy0/+ysw/4HzLSQrqFup0vDFabGqN0KmOwMG/cmh0kC2NUB+axsPxgLZRnWS+rgDnR
         C0SA==
X-Forwarded-Encrypted: i=1; AL+hErGx+0o3nWkQRUI+e0MeovE1rfzAp58MDPfdF9MTC54o4J0JXSAN1wSHcIXm5tplpPLV0aOUB7TpMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0Yk3yg0zVYC/8oCpoassLW7RFj7wjFbKwEhtIN9euc1DvfnBp
	4EDeZPpDyHFiRie1k8HWGAvPPB6Cx/7p0p9hMFOVAVSfIAMZqA15hgqp
X-Gm-Gg: AZFdTZeuw9YlfvouKC0yy6viniaa8CBMW7a51d+nLrF7MiqI9r5G1vzryvstcUEML6o
	AfP8PikqKrdP5UrNd7nPMD7CBllEPzNUJQLJ4Hvxb18rpUBfOP682c7SDP1muCx4YwmSI3CfNoo
	vKKk6YlgsGIqhHJuMTEF+fAIq2McqjRDVc7okdmYh10eAbCwVJy1ARwN2igguXYGuCR3KTJswzF
	LA/bCYma1tQ8qVMsMRHCCdqV6xiaRhrYDGkskhCOEouxL2MkVB1zsyCow7Jge0ariv0K1lz6f7r
	HGHk5vYc2GjrLNosfkGpFZLH6efcHc+VC+8GhF4jkWy8Aw9uec7z6eALkelvK6/Xqcs1axuPvKL
	feG3gs7lIZcZh+XO7G2xcUQ/Q6+xW+A3U78Dmzvw1ZrIpANAM5/YJprG1Ya7JyC0v+ja1/fjD7S
	BXMN5HOhIy4OTtbcbfezJQ9KvWxSYpMPekQn+GTthvrQ27ksx4PV7KZJr9QGrc6rgSI7wtOFeCs
	saZqxM4NAaf47dQSHHrLC3OHeADKXsVPxgPkXZFVOiHzP/h59Ll+0H14Uk18jg3HaB2Ibg6jZPz
	Rj5BPMzdkX0auG2Babf9rZeelg==
X-Received: by 2002:a05:6402:4504:b0:6bc:ab23:6f79 with SMTP id 4fb4d7f45d1cf-6c3c3abc80dmr1455697a12.5.1797161675091;
        Sun, 13 Dec 2026 03:34:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm1031457a12.31.2026.12.13.03.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:34 -0800 (PST)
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
Subject: [RFC PATCH 11/25] bcma: Reset the second master wrapper
Date: Sun, 13 Dec 2026 12:33:46 +0100
Message-ID: <20261213113411.2139181-12-wafgo01@gmail.com>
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

The d11 core on the BCM47622 WLAN bus has two master wrappers. The
vendor driver puts both into reset and takes them out again, the
second one first. bcma only knew the first one.

Remember the second master wrapper, map it on the BCM47622 WLAN bus
and handle it in bcma_core_enable() and bcma_core_disable().

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c       | 70 +++++++++++++++++++++++++++++----------
 drivers/bcma/main.c       |  2 ++
 drivers/bcma/scan.c       | 18 ++++++++++
 include/linux/bcma/bcma.h |  2 ++
 4 files changed, 74 insertions(+), 18 deletions(-)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 37a5ffe673d5..1cda615a5a21 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -9,14 +9,30 @@
 #include <linux/export.h>
 #include <linux/bcma/bcma.h>
 
-static bool bcma_core_wait_value(struct bcma_device *core, u16 reg, u32 mask,
-				 u32 value, int timeout)
+static u32 bcma_wrap_read32(struct bcma_device *core, bool second, u16 offset)
+{
+	if (second)
+		return readl(core->io_wrap2 + offset);
+	return bcma_aread32(core, offset);
+}
+
+static void bcma_wrap_write32(struct bcma_device *core, bool second,
+			      u16 offset, u32 value)
+{
+	if (second)
+		writel(value, core->io_wrap2 + offset);
+	else
+		bcma_awrite32(core, offset, value);
+}
+
+static bool bcma_core_wait_value(struct bcma_device *core, bool second,
+				 u16 reg, u32 mask, u32 value, int timeout)
 {
 	unsigned long deadline = jiffies + timeout;
 	u32 val;
 
 	do {
-		val = bcma_aread32(core, reg);
+		val = bcma_wrap_read32(core, second, reg);
 		if ((val & mask) == value)
 			return true;
 		cpu_relax();
@@ -39,37 +55,55 @@ bool bcma_core_is_enabled(struct bcma_device *core)
 }
 EXPORT_SYMBOL_GPL(bcma_core_is_enabled);
 
-void bcma_core_disable(struct bcma_device *core, u32 flags)
+static void bcma_core_disable_wrap(struct bcma_device *core, bool second,
+				   u32 flags)
 {
-	if (bcma_aread32(core, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
+	if (bcma_wrap_read32(core, second, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
 		return;
 
-	bcma_core_wait_value(core, BCMA_RESET_ST, ~0, 0, 300);
+	bcma_core_wait_value(core, second, BCMA_RESET_ST, ~0, 0, 300);
 
-	bcma_awrite32(core, BCMA_RESET_CTL, BCMA_RESET_CTL_RESET);
-	bcma_aread32(core, BCMA_RESET_CTL);
+	bcma_wrap_write32(core, second, BCMA_RESET_CTL, BCMA_RESET_CTL_RESET);
+	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
-	bcma_awrite32(core, BCMA_IOCTL, flags);
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL, flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(10);
 }
+
+void bcma_core_disable(struct bcma_device *core, u32 flags)
+{
+	if (core->io_wrap2)
+		bcma_core_disable_wrap(core, true, flags);
+	bcma_core_disable_wrap(core, false, flags);
+}
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
-int bcma_core_enable(struct bcma_device *core, u32 flags)
+static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
+				  u32 flags)
 {
-	bcma_core_disable(core, flags);
+	bcma_core_disable_wrap(core, second, flags);
 
-	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags));
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL,
+			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 
-	bcma_awrite32(core, BCMA_RESET_CTL, 0);
-	bcma_aread32(core, BCMA_RESET_CTL);
+	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
+	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
-	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | flags));
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
+}
+
+int bcma_core_enable(struct bcma_device *core, u32 flags)
+{
+	/* Like the vendor code: second wrapper first */
+	if (core->io_wrap2)
+		bcma_core_enable_wrap(core, true, flags);
+	bcma_core_enable_wrap(core, false, flags);
 
 	return 0;
 }
diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
index 4b35604260b7..9b67b3db6ae0 100644
--- a/drivers/bcma/main.c
+++ b/drivers/bcma/main.c
@@ -123,6 +123,8 @@ static void bcma_release_core_dev(struct device *dev)
 		iounmap(core->io_addr);
 	if (core->io_wrap)
 		iounmap(core->io_wrap);
+	if (core->io_wrap2)
+		iounmap(core->io_wrap2);
 	kfree(core);
 }
 
diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 7c4dbac4206d..70a037addedf 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -185,6 +185,12 @@ static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
 			goto out;
 	}
 
+	if (core->wrap2) {
+		core->wrap2 = bcma_scan_xlate(bus, core->wrap2);
+		if (!core->wrap2)
+			goto out;
+	}
+
 	return 0;
 out:
 	bcma_warn(bus, "Core 0x%03X is outside of the bus window, skipping\n",
@@ -446,6 +452,8 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 			} else {
 				if (i == 0 && j == 0)
 					core->wrap = tmp;
+				else if (i == 1 && j == 0)
+					core->wrap2 = tmp;
 			}
 		}
 	}
@@ -484,6 +492,16 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 				return -ENOMEM;
 			}
 		}
+		/* Only tested on the BCM47622 WLAN bus so far */
+		if (core->wrap2 && bus->embedded_wlan) {
+			core->io_wrap2 = ioremap(core->wrap2, BCMA_CORE_SIZE);
+			if (!core->io_wrap2) {
+				if (core->io_wrap)
+					iounmap(core->io_wrap);
+				iounmap(core->io_addr);
+				return -ENOMEM;
+			}
+		}
 	}
 	return 0;
 }
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index 74ff88ef0bec..aa306df8a53d 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -281,9 +281,11 @@ struct bcma_device {
 	u32 addr;
 	u32 addr_s[8];
 	u32 wrap;
+	u32 wrap2;	/* second master wrapper, 0 if none */
 
 	void __iomem *io_addr;
 	void __iomem *io_wrap;
+	void __iomem *io_wrap2;
 
 	void *drvdata;
 	struct list_head list;
-- 
2.56.1

