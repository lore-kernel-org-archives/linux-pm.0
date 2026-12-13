Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161702;
	b=xKJ12dGoVxk4NaHweosyCfmzEGIhyJ5KH7pn5Fwg5wQFmHf5sWxQgSXfv3cdoaILcebm
	 GRAnkD+S0gEpfeeJRjHObcJBm1r4t7XK2DL102V03DTEOr0rliEIK5mb29d0YTPn8rqj1
	 n3+3fQJKPT5qLin7dimQtSeQeFzudpQLG0XEIVuP2kEYGuainlYk0xkQmyQmECyTJ1+LY
	 7sM4mYumXdA41AMOqtzkerfh+sSKCDwA8uvIiZDRaqpO5Ju46BtTafbDRAJ15ns7MYMey
	 J2suuRX5p0E5cYmmonGoo8Ukd/OTbhOJjkAADBfzTALRJSMhcT3gBsBL60jlBkdGxwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
	b=oDOqQRG5GArkE92UaU1fODXeiicST6uA7/jGGbAo4muW4/mmgv0pC6+ZWuH7VgUV2dAS
	 Uo5/DYUiouvzCzdifg6V3W2XIrelxmIXBrboXIbRpq4AVnLgHMN0HWKb1XJjs4UofAxA+
	 5PIBhHqz00jzFTVQZ/UYVd32JU+1m8q61afJNSoBMlgwRqCp2u9ZZSIixkLC2bGIvb1L2
	 jA2QWvDAT1PapZ+oCd5M7TvpLhvj+bIyXMQKzlhZiuE1cVEx3rxFOwyVOON/7ua8FHCEc
	 tkvE25ikNbS9bJZWvGk43mlPKxhH0LvLTxb6CWkGNjDca1nTnNGPW1x7OZsfZaorHtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJdXzoYu;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059C8606B11A
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059C8606B11A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJdXzoYu
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5235be7be9so314113066b.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161699; x=1797766499; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
        b=DJdXzoYu6fuJYdrMuufwiwuo2xh3TVYvXrcpX6+BIeToqlp1iG9LPMcUM9A48tqVLM
         7u247deonNSrN7JdcDqzqyJI1FfblySRK/HT2XyPXayIK9w47CVg81YVrhHOBzSTvWxZ
         8MAhgYYjbUsMgQhWADktZufSqyU4PNEzSvoJB/YNd4vWr/d3nijkwtYqYvCbYM2azNLO
         4TZTYj0L6Zwk0NPOt0cjULCZIG4JVjAh4tqFZXRxtKZdYXVpFSemoadqTu6Dyjn63Ym2
         HL1dkdZu7llU7Bbn2maCpJLsgpANJYAsCJXjyNEJY0KGB/T9TQHtyArc2281d1j0Hspz
         ND1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161699; x=1797766499;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlQOSbNLD9D11kInBLHomNqqrNx42I+xxwQC7nY/U2U=;
        b=h51xN6hH3GamocMlcgcsdAmdbmPeyX1M50ILp2NhqTonigZDbqLvqGpNpvOnF5ZNhK
         v7fMHSxp9Cx2LmKyCntedmcdb7QDWeskOqu8O8np/zfOo62g3ZakIg1ln5qxB/udfwrm
         w5Azu+KUhnNWc/2Gs4/RyEZnqvhtQqnDcNkwC2+Pck+Ku5ft13EV4SkJ8VsCG2Y7b+iN
         RCMTygpqv74+ZZHkxDqCMOdC67efDy3WCh/r/nnZOBoTYel6g+lCtARx851JNgV8Tf8c
         7a29bS15Z+VqdqDDmOkdpkVZD/k7RS00cmd9wirh25TvRnj/UxI5WPMAP46DdOCpyH5L
         STXA==
X-Forwarded-Encrypted: i=1; AL+hErEkeG9lsviDqOGX7ne2J/h981mkzRcMgLgTG9vLqSuz9ZALX2lKrOjFp+ROYPgz+r/IPybMCS7hLg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8cSWaHJQNsSropQ2zXpt1Ik7kA59p23gX8LmfXuHf7vSUsLVEJ
	g3D7ppQoubnoWAlCI66asMbN19IoZPDZ7N538KmBzzqqXxIDOurp9hQf
X-Gm-Gg: AZFdTZdCkyKASKiQNkLHA4L/D7DS56Cr3Q5DJWouPBpzxCbmnE6VoVxt8MR3GGs/9I1
	9MBiYym8RI0kPZXb2F38XtzKWfkmJw76YxY/zWPCsUWLICtlf/CvqXDGkTC1GIdOuanjnyq+wPi
	AFlQQBBrhqTgbm3fXbovXyYZS9C6L3BLIbCW8nSvNNGQPQUZxFT64SUgAqqE4RD8N38LIUi0Rgz
	JUr4NG2L0fcK3jlbZ47eMBa0ikfNtEuWW2jtU5hUxaUoKDYmesbjiqIPI9bLUY5bdiMQVWH2GGk
	8kJPdEHtTFzI76LMCKohPXzvf8xP/r1Qbhyyop1tOss52bLlOGzvj9nsguP/GALwongW/kH4s6V
	qFucwoVXx9TU9P4IoJafMBQqBva7GPeok1T7J3ZWPA8B5Um1QHtAvxUSXJoU/IEyAGK5wQn01rs
	oXhlvqTrCvFejkY38/+ARI5zY+skCcX3hVwY/Hzh/+AzL9U453AU3+HPmI9mC7P+fa0VE2Qni1H
	yJOVTErQmaK3ZEwlS8yWuHzSGneH334K2BLDCaoZbZwaa/0dF96CBmotcocOxcluFjonKik0Dhv
	mLIVzvtzI9BeNiWhdIMiovIVZg==
X-Received: by 2002:a17:907:86a5:b0:c52:77bb:df6f with SMTP id a640c23a62f3a-c55edd7a134mr175172366b.28.1797161699332;
        Sun, 13 Dec 2026 03:34:59 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm56163766b.83.2026.12.13.03.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:59 -0800 (PST)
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
Subject: [RFC PATCH 25/25] wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry
Date: Sun, 13 Dec 2026 12:34:00 +0100
Message-ID: <20261213113411.2139181-26-wafgo01@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the brcmax driver and add a MAINTAINERS entry for it.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 MAINTAINERS                                        |  6 ++++++
 drivers/net/wireless/broadcom/Makefile             |  1 +
 drivers/net/wireless/broadcom/brcm80211/Kconfig    | 14 ++++++++++++++
 drivers/net/wireless/broadcom/brcm80211/Makefile   |  1 +
 .../wireless/broadcom/brcm80211/brcmax/Makefile    |  6 ++++++
 5 files changed, 28 insertions(+)
 create mode 100644 drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile

diff --git a/MAINTAINERS b/MAINTAINERS
index 9ce38a52a838..101efc7c8b13 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5345,6 +5345,12 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/media/brcm,bcm2835-unicam.yaml
 F:	drivers/media/platform/broadcom/bcm2835-unicam*
 
+BROADCOM BCM47622 802.11AX WIRELESS DRIVER
+M:	Wadim Mueller <wafgo01@gmail.com>
+L:	linux-wireless@vger.kernel.org
+S:	Maintained
+F:	drivers/net/wireless/broadcom/brcm80211/brcmax/
+
 BROADCOM BCM47XX MIPS ARCHITECTURE
 M:	Hauke Mehrtens <hauke@hauke-m.de>
 M:	Rafał Miłecki <zajec5@gmail.com>
diff --git a/drivers/net/wireless/broadcom/Makefile b/drivers/net/wireless/broadcom/Makefile
index 1a8384daed2c..fb42a9b4c5b9 100644
--- a/drivers/net/wireless/broadcom/Makefile
+++ b/drivers/net/wireless/broadcom/Makefile
@@ -4,3 +4,4 @@ obj-$(CONFIG_B43LEGACY)		+= b43legacy/
 
 obj-$(CONFIG_BRCMFMAC)	+= brcm80211/
 obj-$(CONFIG_BRCMSMAC)	+= brcm80211/
+obj-$(CONFIG_BRCMAX)	+= brcm80211/
diff --git a/drivers/net/wireless/broadcom/brcm80211/Kconfig b/drivers/net/wireless/broadcom/brcm80211/Kconfig
index 19d0c003f626..64b275d52a3c 100644
--- a/drivers/net/wireless/broadcom/brcm80211/Kconfig
+++ b/drivers/net/wireless/broadcom/brcm80211/Kconfig
@@ -22,6 +22,20 @@ config BRCMSMAC_LEDS
 	  BCMA_DRIVER_GPIO driver, and it only works if LED support
 	  is enabled and reachable from the driver module.
 
+config BRCMAX
+	tristate "Broadcom BCM47622 802.11ax SoftMAC WLAN driver"
+	depends on MAC80211
+	depends on BCMA_POSSIBLE
+	depends on ARCH_BCMBCA || COMPILE_TEST
+	select BCMA
+	select CORDIC
+	select FW_LOADER
+	help
+	  This module adds support for the 802.11ax d11 cores inside the
+	  Broadcom BCM47622 family SoCs (for example BCM6755). It needs the
+	  firmware file brcm/bcm47622-d11.bin. If you choose to build a module,
+	  the driver will be called brcmax.ko.
+
 source "drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig"
 
 config BRCM_TRACING
diff --git a/drivers/net/wireless/broadcom/brcm80211/Makefile b/drivers/net/wireless/broadcom/brcm80211/Makefile
index 88115d072624..33c0158f3c0f 100644
--- a/drivers/net/wireless/broadcom/brcm80211/Makefile
+++ b/drivers/net/wireless/broadcom/brcm80211/Makefile
@@ -11,3 +11,4 @@ subdir-ccflags-$(CONFIG_BRCMDBG)	+= -DDEBUG
 obj-$(CONFIG_BRCMUTIL)	+= brcmutil/
 obj-$(CONFIG_BRCMFMAC)	+= brcmfmac/
 obj-$(CONFIG_BRCMSMAC)	+= brcmsmac/
+obj-$(CONFIG_BRCMAX)	+= brcmax/
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
new file mode 100644
index 000000000000..34620ca2b0d6
--- /dev/null
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_BRCMAX) += brcmax.o
+brcmax-y := bmc.o cal.o core.o dma.o iqcal.o mac.o mac80211.o noise.o \
+	     phy.o phy_ac.o radio20704.o seq.o shm.o sts.o tx.o ucode.o \
+	     beacon.o key.o rate.o tpc.o
+brcmax-$(CONFIG_DEBUG_FS) += debugfs.o
-- 
2.56.1

