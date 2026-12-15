Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374341;
	b=ykqmQ/5aQ377VzUVBRl5YxsVKxTrPnGYI+/UU7dqgUF6VccsrT42u4ybHg9g3DtGRyTY
	 c03uDcwnNOaJWQDfCu5DY6RfLfNFAENqlIMDkT0b1NJc132JkcZJL9Orv0c92h6B99RIi
	 ilsATvJ7mMHcTqdL5DDHcoNVwnHs8+2kSN7fRRHKG6oGMSv0FoIifRSlOEWZtifgj4dkV
	 40ovHyelCURtITTvpOb7Hok5nD1nQaFTRBPLQzRGfTDryDG1umkkVnGlhhRtVU2CQNz8I
	 g953tlG4+sEZFrp8zHfGjNrMC90rPSLY5e6haugNXGOAi8c0147XwAWgIRhjKjR1HPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cnJ6YwbzqX5jLXG871+GY/nEDNqYnMKi2U0ExkqG7fI=;
	b=xX5dWn9QJnMbiuWbinqFfMC+r2f+V9ephbLEPQ8qxkE6zWLoEkOuS/p9xMwxJ72FYvJj
	 /VgGwHNBc2PhSoJhh6IUNP8TvjJ1O24GWQwRnaXSgmtvENNClyQwztAGOdYuhhEFFXwND
	 FhZxW0z9pdcFuiSzokGlGYhXGzWJof0GcnTC5WmNEV0d7SOhQBNTPtRqNeevnhvobVEqW
	 Y3I2Ci5V2vyzJ37y/fv/hsI4ZXLMzNwaZZ9UKngBz3gfi+XLRC2ZHhsZLujruX7GZwC9u
	 olhjqYXbkbON5khueFfTYV5v1RyCZRF7gMfj/mvE8nF/AAgu/voinQkjGMm1ZR62U2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2kxhuFw;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A84F606A334
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 22:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A84F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2kxhuFw
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso951969f8f.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374339; x=1797979139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cnJ6YwbzqX5jLXG871+GY/nEDNqYnMKi2U0ExkqG7fI=;
        b=C2kxhuFwuhWqFlBw+Yq4DB4S+ovaLTbWK3Qk0Wn4zStO/Nv2EuM3C+xYbxY6aLn7LD
         5XXIAXJnebbNG7T7vOsyttL3snvljbAyvugMbZEJ+lfPakCeE77NG7aVHP35Ss9hAjCz
         BbnJSBmmxdSWWUHQiMfOgwzSt8p6OUV9f2s2v2800XLqEasVd009KiGfxJ4sVhubZFj3
         bbrB0q67IgO7eNbM4uspI8K84eyboVYZre48a84mkavKDaQa7oDGoOU3ctrus3ZKDEdy
         AWlU4sUBqo7fdFPCt8oRD/GUKsDnkJ8/7DeMmZz/NXcv1O0AYwFX6cW1pyGqpw1b0hpi
         bAyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374339; x=1797979139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cnJ6YwbzqX5jLXG871+GY/nEDNqYnMKi2U0ExkqG7fI=;
        b=cRFiu0qhS0uXAulFPvLVo3yDHR3EAipjVFlAUdzk1trnZSKGX4wsTzr/71DGSBAcx3
         jLLagcK0tGOX810Z+Foqc4SYpTOkVI+0Ggj3ZgVPg5fgZL2t1JCCLxZyyMZ2Z0nFBlA+
         Hd7A38kcMtbmo5D7bigmG1Y6OaBTnEz2LqjPzdhdctsSTyX1m59K1BJkkv9HAp7t+mJ6
         H2y8d22GK+J/b6Gpr+XjtvKSF0P2uYXHzdbBhyQEXBf1MTeRqR63Qj5TTHIjuAoWwbVd
         6/6MSC4ZrJ/BazzOfAX4Hj5HdxGDyRzu5txSn3jnqiyUeblU7HweLAYlaHrfeaA/vdLA
         EorA==
X-Forwarded-Encrypted: i=1; AL+hErGLecndyzsFX8ejP/lKF/2fL68aOTB6V7QLMrCLqOdDm5WX8tzvXAWegExiR69ZuogFqNlMrnhWfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHEKkMHn8QimsXC7TIj5uqCgoXsGXWfvOYz6EohJ2e5CMEYs9jL
	RzRFQDqq4OziKVWFzoAyOipYUMKF6J21IKmH1nxcGH84qgA3oyV5LYKC
X-Gm-Gg: AZFdTZfOvKiUoaM4dO0i0gyVQtcb5hNds+MIQI3uQJlRLyfz4m5c/9tmeXkOzcd/8NV
	xJDpGU2mFcTgi5zhoP/gUkoUUzW7V6CHO353BouoamjVShXdAoed6BlWF4L616NJeLGeI6Gvlsn
	YmXsycEPkrRkQw8TqbyZQnlglLLP7B+j/jqbd1NTCEAV0uE1z7+v5dLNB/aHCqE4U/TwGH9HG2O
	qZ93YdS+RrhWmEV5VVhAOvuXMF7fkPhF4SUJgZih5OlNKDMaOoTNPgNThSbUjZWySL3+P43bT84
	2AzI7tjg588NQQEI+48VsGnjGKD35xlp3BWdLqPtFkyVT+2U34TcQ8KFnZchPvgylhVCSGo1VCA
	nuZvYG5EIP6GmpVkM6p0iHVewBg7oPxavLQ9NMLi6hovwftodvJx7HJdVyDCGRcU8s1W7YnaQqJ
	NpYOHtYYoisQpZn00AKFfMI3+pIKg0Pq+sG98GzSo9X6wpAnZ2F5WGMQiFwbu2RiW9W6DB1XA+W
	DyaTQc14nkcXAJA9YT099G+7L1O/PYfbAfLbLZyYrh98lUxLwVP358cbJEdUA+ctmQHNhTH0rTs
	tHZSkpnGc9A/Xqoyvle+Y9c9umY=
X-Received: by 2002:a05:6000:2dc5:b0:4ea:8875:f632 with SMTP id ffacd0b85a97d-4ea8875f675mr383752f8f.51.1797374338693;
        Tue, 15 Dec 2026 14:38:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1253113f8f.20.2026.12.15.14.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:38:58 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 1/3] pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
Date: Tue, 15 Dec 2026 23:38:54 +0100
Message-ID: <20261215223856.177803-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223856.177803-1-wafgo01@gmail.com>
References: <20261215223856.177803-1-wafgo01@gmail.com>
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

Newer SoCs like the BCM47622 use a different PMB access path and a
different BPCM register layout. Put the domain table, the access
functions and the layout offsets into one match data struct, so a
second backend can be added.

No functional change.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/pmdomain/bcm/bcm-pmb.c | 98 ++++++++++++++++++++++++----------
 1 file changed, 70 insertions(+), 28 deletions(-)

diff --git a/drivers/pmdomain/bcm/bcm-pmb.c b/drivers/pmdomain/bcm/bcm-pmb.c
index d074c8cf2038..d43e3ea5e758 100644
--- a/drivers/pmdomain/bcm/bcm-pmb.c
+++ b/drivers/pmdomain/bcm/bcm-pmb.c
@@ -66,13 +66,7 @@
 #define  BPCM_ZONE_FREQ_SCALAR_CONTROL			0x0c
 #define  BPCM_ZONE_SIZE					0x10
 
-struct bcm_pmb {
-	struct device *dev;
-	void __iomem *base;
-	spinlock_t lock;
-	bool little_endian;
-	struct genpd_onecell_data genpd_onecell_data;
-};
+struct bcm_pmb;
 
 struct bcm_pmb_pd_data {
 	const char * const name;
@@ -81,40 +75,71 @@ struct bcm_pmb_pd_data {
 	u8 device;
 };
 
+struct bcm_pmb_data {
+	const struct bcm_pmb_pd_data *domains;
+	int (*read)(struct bcm_pmb *pmb, int bus, u8 device, int offset, u32 *val);
+	int (*write)(struct bcm_pmb *pmb, int bus, u8 device, int offset, u32 val);
+	u16 zone0;		/* byte offset of zone 0 control */
+	u16 zone_size;		/* bytes per zone */
+	u16 sr_control;		/* byte offset of SR control */
+};
+
+struct bcm_pmb {
+	struct device *dev;
+	void __iomem *base;
+	spinlock_t lock;
+	bool little_endian;
+	const struct bcm_pmb_data *data;
+	struct genpd_onecell_data genpd_onecell_data;
+};
+
 struct bcm_pmb_pm_domain {
 	struct bcm_pmb *pmb;
 	const struct bcm_pmb_pd_data *data;
 	struct generic_pm_domain genpd;
 };
 
+static int bcm_pmb_legacy_read(struct bcm_pmb *pmb, int bus, u8 device,
+			       int offset, u32 *val)
+{
+	int err;
+
+	err = bpcm_rd(pmb->base + bus * 0x20, device, offset, val);
+	if (!err)
+		*val = pmb->little_endian ? le32_to_cpu(*val) : be32_to_cpu(*val);
+
+	return err;
+}
+
+static int bcm_pmb_legacy_write(struct bcm_pmb *pmb, int bus, u8 device,
+				int offset, u32 val)
+{
+	val = pmb->little_endian ? cpu_to_le32(val) : cpu_to_be32(val);
+
+	return bpcm_wr(pmb->base + bus * 0x20, device, offset, val);
+}
+
 static int bcm_pmb_bpcm_read(struct bcm_pmb *pmb, int bus, u8 device,
 			     int offset, u32 *val)
 {
-	void __iomem *base = pmb->base + bus * 0x20;
 	unsigned long flags;
 	int err;
 
 	spin_lock_irqsave(&pmb->lock, flags);
-	err = bpcm_rd(base, device, offset, val);
+	err = pmb->data->read(pmb, bus, device, offset, val);
 	spin_unlock_irqrestore(&pmb->lock, flags);
 
-	if (!err)
-		*val = pmb->little_endian ? le32_to_cpu(*val) : be32_to_cpu(*val);
-
 	return err;
 }
 
 static int bcm_pmb_bpcm_write(struct bcm_pmb *pmb, int bus, u8 device,
 			      int offset, u32 val)
 {
-	void __iomem *base = pmb->base + bus * 0x20;
 	unsigned long flags;
 	int err;
 
-	val = pmb->little_endian ? cpu_to_le32(val) : cpu_to_be32(val);
-
 	spin_lock_irqsave(&pmb->lock, flags);
-	err = bpcm_wr(base, device, offset, val);
+	err = pmb->data->write(pmb, bus, device, offset, val);
 	spin_unlock_irqrestore(&pmb->lock, flags);
 
 	return err;
@@ -127,7 +152,7 @@ static int bcm_pmb_power_off_zone(struct bcm_pmb *pmb, int bus, u8 device,
 	u32 val;
 	int err;
 
-	offset = BPCM_ZONE0 + zone * BPCM_ZONE_SIZE + BPCM_ZONE_CONTROL;
+	offset = pmb->data->zone0 + zone * pmb->data->zone_size + BPCM_ZONE_CONTROL;
 
 	err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
 	if (err)
@@ -148,7 +173,7 @@ static int bcm_pmb_power_on_zone(struct bcm_pmb *pmb, int bus, u8 device,
 	u32 val;
 	int err;
 
-	offset = BPCM_ZONE0 + zone * BPCM_ZONE_SIZE + BPCM_ZONE_CONTROL;
+	offset = pmb->data->zone0 + zone * pmb->data->zone_size + BPCM_ZONE_CONTROL;
 
 	err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
 	if (err)
@@ -174,7 +199,7 @@ static int bcm_pmb_power_off_device(struct bcm_pmb *pmb, int bus, u8 device)
 	int err;
 
 	/* Entire device can be powered off by powering off the 0th zone */
-	offset = BPCM_ZONE0 + BPCM_ZONE_CONTROL;
+	offset = pmb->data->zone0 + BPCM_ZONE_CONTROL;
 
 	err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
 	if (err)
@@ -221,11 +246,11 @@ static int bcm_pmb_power_on_sata(struct bcm_pmb *pmb, int bus, u8 device)
 	if (err)
 		return err;
 
-	err = bcm_pmb_bpcm_write(pmb, bus, device, BPCM_SR_CONTROL, 0xffffffff);
+	err = bcm_pmb_bpcm_write(pmb, bus, device, pmb->data->sr_control, 0xffffffff);
 	if (err)
 		return err;
 
-	err = bcm_pmb_bpcm_write(pmb, bus, device, BPCM_SR_CONTROL, 0);
+	err = bcm_pmb_bpcm_write(pmb, bus, device, pmb->data->sr_control, 0);
 
 	return err;
 }
@@ -273,7 +298,6 @@ static int bcm_pmb_power_off(struct generic_pm_domain *genpd)
 static int bcm_pmb_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	const struct bcm_pmb_pd_data *table;
 	const struct bcm_pmb_pd_data *e;
 	struct bcm_pmb *pmb;
 	int max_id;
@@ -293,12 +317,12 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 
 	pmb->little_endian = !of_device_is_big_endian(dev->of_node);
 
-	table = of_device_get_match_data(dev);
-	if (!table)
+	pmb->data = of_device_get_match_data(dev);
+	if (!pmb->data)
 		return -EINVAL;
 
 	max_id = 0;
-	for (e = table; e->name; e++)
+	for (e = pmb->data->domains; e->name; e++)
 		max_id = max(max_id, e->id);
 
 	pmb->genpd_onecell_data.num_domains = max_id + 1;
@@ -308,7 +332,7 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 	if (!pmb->genpd_onecell_data.domains)
 		return -ENOMEM;
 
-	for (e = table; e->name; e++) {
+	for (e = pmb->data->domains; e->name; e++) {
 		struct bcm_pmb_pm_domain *pd = devm_kzalloc_obj(dev, *pd);
 
 		if (!pd)
@@ -333,7 +357,7 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 	return 0;
 }
 
-static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_data[] = {
+static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
 	{ .name = "pcie2", .id = BCM_PMB_PCIE2, .bus = 0, .device = 2, },
 	{ .name = "pcie0", .id = BCM_PMB_PCIE0, .bus = 1, .device = 14, },
 	{ .name = "pcie1", .id = BCM_PMB_PCIE1, .bus = 1, .device = 15, },
@@ -341,11 +365,29 @@ static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_data[] = {
 	{ },
 };
 
-static const struct bcm_pmb_pd_data bcm_pmb_bcm63138_data[] = {
+static const struct bcm_pmb_pd_data bcm_pmb_bcm63138_domains[] = {
 	{ .name = "sata", .id = BCM_PMB_SATA, .bus = 0, .device = 3, },
 	{ },
 };
 
+static const struct bcm_pmb_data bcm_pmb_bcm4908_data = {
+	.domains = bcm_pmb_bcm4908_domains,
+	.read = bcm_pmb_legacy_read,
+	.write = bcm_pmb_legacy_write,
+	.zone0 = BPCM_ZONE0,
+	.zone_size = BPCM_ZONE_SIZE,
+	.sr_control = BPCM_SR_CONTROL,
+};
+
+static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
+	.domains = bcm_pmb_bcm63138_domains,
+	.read = bcm_pmb_legacy_read,
+	.write = bcm_pmb_legacy_write,
+	.zone0 = BPCM_ZONE0,
+	.zone_size = BPCM_ZONE_SIZE,
+	.sr_control = BPCM_SR_CONTROL,
+};
+
 static const struct of_device_id bcm_pmb_of_match[] = {
 	{ .compatible = "brcm,bcm4908-pmb", .data = &bcm_pmb_bcm4908_data, },
 	{ .compatible = "brcm,bcm63138-pmb", .data = &bcm_pmb_bcm63138_data, },
-- 
2.56.1

