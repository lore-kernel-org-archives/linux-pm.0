Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898730;
	b=Aah6EhUf55FVTGMTLDlmIOLi1Zq5F0Q9vSl9AhYsAXVKsA1wQvRQSbK7M8t/DyAH8B2U
	 Rqq/w1vo4BwdXIIDGDYHknaguFRFcnsYbBxgBciVDgfvQRoGCNojFn99pv/qMCqIwBv+O
	 XcYE0w0wp43NZxSteksz2mFvfmVcRU2e4zh9DHh6pFHSoEwByWWeE1OmFQnu1lQ6ViGHV
	 Juw4nBlV2VagxcckAGTGI/TCZb0WkSnkb31n8lMouqatbxVrxbAGyBIWPY9h2Q0yt4+09
	 ZpMxBkqP4EICVRxZ4uU+fZXSMSPkVVn/FW0nlnV4ZWSoxaZobi+5FKlrep5VLBu41hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
	b=2hAv+AlkuoZHcK3JITJV7bnpXZIIXhLHLc0mR/8SjEVxA/KWShEh7TUDKcPYaCDcdjQv
	 iXtjHyyHgj5DmJ4CNnA25XwmbuRMguKbtZy6eJ9EiLRlHoc7x0LTEYjfC7UKOWLlZVG1c
	 iEvSXuEMLfELRay+Keo4o0WUv7JJpmWgn6qcXewzIvk3lJQTQuzND6LoNB9J0fEpm+9EN
	 5EJl27dnWokIRNJSJoGddOgqaf6L1zcFvCCWToLFIaIBLar9FKBoDpnEP9PGTLNk2KeMr
	 ZZlIkqFR/kgmkta+oV2VCHvgI9Lwm4QvQPE4qerU/bZs8Sk0gqwYUYpsPEX0dB5ApZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgestAP1;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED713606A687
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED713606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgestAP1
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f59c999af7so63438725ad.2
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 06:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898728; x=1799503528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
        b=tgestAP1zGawpBCiweu60KOP689vjcak8Awv/2hfEKHAWW3rO7aG4Aghg375ZDM3bD
         gZdnAiFkqgcD6S7UiglYWyNKb6oCYZ6/UkeTWSrt9O8851UFrYQOZ0F45G+temIGGpU6
         oKI2uxsT5H+Oq+LHKZr+sbdWcS65WwqGeKNryeIU1XVuie2O6L6ZD2sreO7HlhJddKGL
         SsM+rRgSf7a+YMHw4yIx+69+7KonZznaLfqGiY8jZabRFI4Kg8CUHAmQhoD6aL56yoPD
         1tMhP1XBZofn4BQE4G0NjTPRT0XRAAb2bxjMnkz8JabvzYpvKv2u1BvVa3ytNKVMEv2z
         XD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898728; x=1799503528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
        b=AG0z5LFyBql7BGdmOf9cY9+Eks93RC56qpTVV3rfcVHnuuxijLAoGsr3UOeDkkQR0o
         XQnS4uRB6mcLBDDu2Fo7y08kzfklwAhFkrZOGjR1+aPGiEcaxtn5xG3tsEnAoYQCZkBN
         M7OzwNg3G1SHqdFiKng/PEKrXeN/wwZPYIzsX8WRcOcpdLJ1CaAvqxdEkLR30Q+xe6ga
         gTJ4Y3belVvW6NkOn1dfimEPjdXPPZn2t4TgeY0ex2DCPZp14YsWLHaC0PoS9nQ/jlCZ
         gV3eD1E6mMNQNleTVUaMh/achfzGYsL3mnfAgQsMegVYUCJ4w19bf0pzS2ppkfIJUKb8
         gNrA==
X-Forwarded-Encrypted: i=1; AL+hErEn9Z/2qKiz4VKIflfvr3ky5wT3rU1P76uMtAoZHZovUlrzIqWbN0Z542oMef9XxQ0e0aN9e807vA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGS7BF3O3zDqzcdaQqMgVb304MdWyOVlQJR5fjXmLJ5GKRJ6in
	PYG7NUabmoZ2wAQHEA4kRHGixd9yU6pl1CU9Qr+z9qUelypfRmg8frMd
X-Gm-Gg: AZFdTZeshXtee3xshPoc4tNbAFr+j6k8eFrwYW1LAgsnpDW42ZNyF98RNxtdI9RxdrB
	boOwiPKcuOok0+WYXpNiQRs+prc41/vXJmu+/an8DSpw3HvOT96pleWVyksilS820VhM+y2koFa
	4PaoMs56DV5rkC3spZ3dnOEMJyITFpDfo9r/d1tAm6FweD81FTS2hgzofbAa8OCA/IBwz99swWk
	9D/3UM76kazx3ex1MDKzzNuLtkB+FPFzYB0LbzUmkuSkjv4oQHfU8478wKi7ymHp15CD3NGLovE
	Py7KHtCchvLCk/T2YGAohKxdJWowJGX41rvjmlLh9gUCZxvdoQq08qT6G5645xqd14fUllwnc4s
	VFCiJF2k3ry3UCHmqtq2RIOt2OgsXiA7nf69HkY8XzYoVGcyosN/kv7eap5QVD+ZsQlEkUkqBlL
	CVqot/dxCOcDK1sAHLqkt2tNejxhGbth+gvjSM5sPJqp03tS9AQgYetPoag0OI1YgsDtMYEooC5
	FDd6iItkHL0dvJkZaGR2rzYB5CtlACiVvprr+5PAodDH9CbmlUN8gCQvtEQ2wUOJ32OOjOXcGJu
	esore6sPYhmic/CLclSsydDvkt2BKyPYnYsAVjoMiBR81tUUufa/DoOn5JRtFZkR4JyWg/kMLKc
	ZSTMc+N4F/mmiyabjH+GWSmskGcIv+2TcAIwnhIIFIIVMYf6W
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id d9443c01a7336-2f7722ff46cmr273049835ad.34.1798898728189;
        Sat, 02 Jan 2027 06:05:28 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:27 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:57 +0800
Message-ID: <20270102140417.1204477-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 keyhole interface to the Power Management
Bus as the BCM6846.

Move the cells to match data and add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/mfd/Kconfig           |  3 ++-
 drivers/mfd/bcmbca_pmc3_pmb.c | 38 ++++++++++++++++++++++++++++++++---
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index b2cee8a493d9..e72ee103fca2 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -209,7 +209,8 @@ config MFD_BCMBCA_PMB
 	select REGMAP
 	help
 	  Provide shared Power Management Bus (PMB) access through the third
-	  generation Power Management Controller (PMC3) on BCM6846.
+	  generation Power Management Controller (PMC3) on BCM6846 and
+	  BCM47622.
 	  This driver provides a shared register map for the power-domain,
 	  clock, reset and hardware monitoring drivers.
 
diff --git a/drivers/mfd/bcmbca_pmc3_pmb.c b/drivers/mfd/bcmbca_pmc3_pmb.c
index c49bf3de8d48..f25b6b8bfc2d 100644
--- a/drivers/mfd/bcmbca_pmc3_pmb.c
+++ b/drivers/mfd/bcmbca_pmc3_pmb.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/workqueue.h>
 
@@ -49,6 +50,32 @@ static const struct mfd_cell bcm6846_pmb_cells[] = {
 		    "brcm,bcm6846-pmb-pvtmon"),
 };
 
+static const struct mfd_cell bcm47622_pmb_cells[] = {
+	MFD_CELL_OF("bcm47622-pmb-power", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-power"),
+	MFD_CELL_OF("bcm47622-pmb-clock", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-clock"),
+	MFD_CELL_OF("bcm47622-pmb-reset", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-reset"),
+	MFD_CELL_OF("bcm47622-pmb-pvtmon", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-pvtmon"),
+};
+
+struct bcmbca_pmb_data {
+	const struct mfd_cell *cells;
+	unsigned int num_cells;
+};
+
+static const struct bcmbca_pmb_data bcm6846_pmb_data = {
+	.cells = bcm6846_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm6846_pmb_cells),
+};
+
+static const struct bcmbca_pmb_data bcm47622_pmb_data = {
+	.cells = bcm47622_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm47622_pmb_cells),
+};
+
 struct bcmbca_pmb {
 	struct device *dev;
 	void __iomem *base;
@@ -228,11 +255,15 @@ static void bcmbca_pmb_stop(void *data)
 static int bcmbca_pmb_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	const struct bcmbca_pmb_data *data;
 	struct bcmbca_pmb *pmb;
 	struct regmap *regmap;
 	struct resource *res;
 	int ret;
 
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
 	pmb = devm_kzalloc(dev, sizeof(*pmb), GFP_KERNEL);
 	if (!pmb)
 		return -ENOMEM;
@@ -263,8 +294,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "failed to register PMB regmap\n");
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, bcm6846_pmb_cells,
-				   ARRAY_SIZE(bcm6846_pmb_cells), NULL, 0, NULL);
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, data->cells,
+				   data->num_cells, NULL, 0, NULL);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register PMB functions\n");
 
@@ -272,7 +303,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb" },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm47622_pmb_data },
+	{ .compatible = "brcm,bcm6846-pmb", .data = &bcm6846_pmb_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_match);
-- 
2.98.0

