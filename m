Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161675;
	b=Dx4E4xnSKKkEaItiBa5fwAeD/1oNoskhMPdENEx84OPBDqYY052opilEAnYgg1Vn/88I
	 zro6IY5z0WAntbXOj6lHqJHjYTKHv5c37Ek9eBNs7adrHUAnLGSRhKGma7gZY7qb1biMk
	 njofjrkgMvGHae6JLf8y5p6iZJCVlwsuRM/JC75fDDDeHlW5GTpa5+a05F3ol/zhOVGTx
	 90NsCImtBtnergHDvlnvpEo/mjuBba3LP8wNdzSiNgfMXSOV+M75KehROnj0I2YmA7YAI
	 7u8WJcvS8JrJuAPSksOEBQ2sgCPyN5NXdOQJozLHlMS9TxBl6COAuBz4jEBW5J1IIyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
	b=i9ht4XDi0KSHKlZtA0L0trWsfNdp2rM971iJ91c19RQQ6eQ9uzPaLIp5iqdOiwA9KRZI
	 G99/Bu/LJRb3/fnjL+cLE7iBZjVLAcyS/NXDUt1sr4sGQH+GGOegQYKd3wCLaud4yRw/3
	 xfyR1uV1kJhSfjnyUdKydOYC7fx5aF8Qj0EGy4LQGEnjQZPRUJ+CVxH6xe4OeHIuDgEJz
	 LVL1eJLR9QyuQsJdayNJWNyCY9R7I2HcdZhn+THa6Ckp5E4tpJ/B6sznmc5tMTE+2ja90
	 dv+uW7d5RhX5Cy3JTivIrtcOWFNUZx1EnX5XbrUJGJOhyW1PIKhnSIndhmFc9zwCncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuNtbYjF;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EE460A3815
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EE460A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuNtbYjF
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c530a7692bcso325657866b.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161674; x=1797766474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
        b=zuNtbYjF1BtfkFTkg1dXNh0dtS9SLgTkvCwA1os7Z3iMKaDsbZobb87cCLyyy9hlkx
         tJAJ0JsJrHPyEyqqFoxBwMdVqtuSx4XeukLrfJryDpT6AIM7lZZLEwgYH2OScEQYzkxY
         QDlyBHFRpYsD22PnXGo7ILZtXuFwFBhR9nTqLBbEFiMglUb+r/tH89VEyfbc68jeTSBg
         gOJeD3zYP2/cgQCZKU2z3VB6FhHjEGyXxESQFxbwEVphPLtOwVCitHtPZdKIMZzo4YOj
         qX3Kbc7FdWXRCXFqOnSHRi9o61jljUb5xwgeqPC3AP2LbMHrAp2HoPSY/Vz4tJfW7KUy
         ymug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161674; x=1797766474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YxETzujCV2XXizfnbL78ehMLhEVET+PZMnnR2Hpc89s=;
        b=SgEiQC6/wXczJ6bNc+LYQolzoSDnP8Qn6gUI+GR1VzEo8COg3f+7ptU+QE9pJgtiOh
         d55B4kal+qIOrq801J3hZ5O9foo3STyZEFJ8DAbGMu1dsznLIbMFllc+XnDAuyLCSwAz
         jw89xWrv1sinTpa+1xlleQydu4+T2ErCRjDpPFQfC2FkBI/jf1Ept5TQ0ux/ECHnSBNg
         RxgH9nvS8wp1gMy8fp5Uwb+KEJ5lvbjdpdblA1fQKmVJClgnXhJfjgaMA8o+jpbgnJf0
         0sbDvTPGS1rX33jMK7hMiF343zrkZl6AGECLFg2yA/GyiXx5Nq7tgNK2kztkofkMKpmk
         jUoQ==
X-Forwarded-Encrypted: i=1; AL+hErEBImNAT2bFqXB+0d82oU2iM+ZIC4pkDNyrJZqa2Oc6Js9PsFJoc4A/zLqDunF/QupZ1GDA5GTM8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuFIXVZbNpU59/y5AALAwF+EvqlEggJPjTohuJeFF3+S2iEOHB
	Yf5TULpEu0NlLWGf/PHG0E2lAcSENjvR6m7lWZ2eKaB0x/1QTJUzcToY
X-Gm-Gg: AZFdTZf3ltMM7cG25ukr+No7TfNC+uzQ/zGkM7EzmZmBtDUsOLu5SVm5/ZDM0IQz9I4
	bmllujMwIgpUP33jhzzY4DhzoexlCtKVHSzgfp86LdGPru4VdguX+OTiDqzEc5l3iKon8rWQqTg
	xsb9jOw9jxDMOKXxKNAVKsfoloQArlNZcQchQhbOOz115nmV4UMDmJKQ4+DL6dOBppSkWlChB+g
	9fNc3kJEg2AK4aueC3STbcS6Oav2R29yJJvGSbbVtrFqnE2BQBo6e2+ZRozseuwqCVMmDjx1Jnh
	ijpQoT06P6w5lP2uJ9i5nzcXxNxCvUJEnuvMaEk2xooBC7w6RbG77bwp8jyyYuDiREu6TBvmXUU
	ODCdT8oAw/zQHenyWkdjQTJf9V/H7QGHb4NwuSWhJnyD/JfDNpHg276D/o2+/qI/+MQuMHIGEk+
	tgiYDCTwkTr9wGCENZosXJA7AZGb8wq7N6SfXVlbDLI3/p621lHPeYYeir+uplVBlcA+bvtUV7H
	zPnv3f3XuAjdQeoC213UAxNilNptlNlDSMlkK1uzRH+r26rDNOk/L481OiD897yONRE+JiB5JdS
	KL6u7/y9tx2VAFeIFFJ9grB5CkRal4sdVYzxxazH0Y3dASQ=
X-Received: by 2002:a17:907:519a:b0:c52:3373:80bb with SMTP id a640c23a62f3a-c55f3841e88mr193809066b.6.1797161673623;
        Sun, 13 Dec 2026 03:34:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f56sm58094366b.22.2026.12.13.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:33 -0800 (PST)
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
Subject: [RFC PATCH 10/25] bcma: Add BCM63178 chip ID
Date: Sun, 13 Dec 2026 12:33:45 +0100
Message-ID: <20261213113411.2139181-11-wafgo01@gmail.com>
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

The WLAN slices of the BCM47622 report chip ID 63178 (0xf6ca). The
vendor driver uses a fixed 50 MHz ALP clock for them
(CASE_EMBEDDED_2x2AX_CORE). I did not use this clock yet.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/driver_chipcommon_pmu.c | 3 +++
 include/linux/bcma/bcma.h            | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
index 263ef6fa1d0f..9100783dca20 100644
--- a/drivers/bcma/driver_chipcommon_pmu.c
+++ b/drivers/bcma/driver_chipcommon_pmu.c
@@ -340,6 +340,9 @@ u32 bcma_pmu_get_alp_clock(struct bcma_drv_cc *cc)
 			return 40000 * 1000;
 		else
 			return 20000 * 1000;
+	case BCMA_CHIP_ID_BCM63178:
+		/* always 50Mhz */
+		return 50000 * 1000;
 	default:
 		bcma_warn(bus, "No ALP clock specified for %04X device, pmu rev. %d, using default %d Hz\n",
 			  bus->chipinfo.id, cc->pmu.rev, BCMA_CC_PMU_ALP_CLOCK);
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index b7e79176dd3b..74ff88ef0bec 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -209,6 +209,7 @@ struct bcma_host_ops {
 #define BCMA_CHIP_ID_BCM53573	53573
 #define  BCMA_PKG_ID_BCM53573	0
 #define  BCMA_PKG_ID_BCM47189	1
+#define BCMA_CHIP_ID_BCM63178	63178	/* also the WLAN slices of BCM47622 */
 
 /* Board types (on PCI usually equals to the subsystem dev id) */
 /* BCM4313 */
-- 
2.56.1

