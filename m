Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838080;
	b=aAaMAyf62gbGp5tm0jTKjTwonBt63P91wJAZ6k6f0CMxI1G9czaEBWSEBOsPJLxp55QB
	 wQjNBZSUbAQscqs5s2C3hiRPt52krA9YEpTb32PFhzivC8m+7S9kHcOvZcJh145Xa3HAj
	 wEUfCvKErCA4U/xolO7zH0Yw9aTBey+ekYTrR81Ph2qLH0qioRDsmO4zN1UW4fdgMvkMu
	 zuWXQnEHlCQVozOFRAxvvqjT0/ODOonyjmwQw6ec2tGUifxJ92BXLe6w2nEVYTEI5KF01
	 iwPJW82RC1ThG8bUJH1wtZQaynmqdtOiU2N8WvIvsZe/B+8X30nUmY+4/XXHaJx/f0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=n9X9xRRh4BE8haYxqfLm1gt1qjQsFuYgvylfEdkGBFk=;
	b=jAjqc2A2p1oe3Xc0DsvkhituapmyLfYyHVUcnv+zMBHIxE2NCwUZfuTl+yCj2P5ijYUk
	 li8/QTjuTsDN8IbKpk8UbAsQL08xPFwDDYbq5lgKp/5HB+JoinSYcxxP03aKUrK+228i5
	 xM7AP/dCm76MoC1A9gprD0kJa/hH+RXM0DmAl0A2YPegeP8ysC4f+WZK1VTBworE6jkjC
	 negltm1f9+/DFJSB53dv+Q8D5nC+u+eUUFH6LRGiYY2gBDyNNEfCmpaMI/xn2mH4rZIoM
	 aJhDH35SaLZw4PG+Cp7qj/MYMsKwJ/Xl4PYrDfgZ0U84ZsWCCBxiG9CM/BkEVkeStBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E89SjbAU;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C05D606A330
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 17:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C05D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E89SjbAU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso12220815e9.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 09:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796838077; x=1797442877; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n9X9xRRh4BE8haYxqfLm1gt1qjQsFuYgvylfEdkGBFk=;
        b=E89SjbAUm8ApwM6m6+JSJrVycItuQpzdvCcu0+Z4W2oJIHPC2413jCKCWZcZztFYm7
         WLhPI0Jtz5bNdFb4sI6Wm9458TjMLs/TrrwDhi8FM1ZEEQvmS7eZkerjNw4/AzOZrbgW
         7FydhMKnRVFeLDh8jnAKi75HFNz48ic36+HrOIc1RI/4/ioDoBA6cjXsHmXgTC0enQ17
         186NzZKgXk6DOcObZWRT+hGw0dJgD8F6/3ybSZ4EFWLc/pFY1n1CHbh1U02DAwcn5lvM
         +/TlSSud1q8MD0WtTExYLsgAdtoYzVJmED6ACn9VR9//YvlyHbBFkGrwDRFhrNwxR16y
         36wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838077; x=1797442877;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n9X9xRRh4BE8haYxqfLm1gt1qjQsFuYgvylfEdkGBFk=;
        b=s9QmdA+LSJbkE8pM1yT8L86x2FIha9Vkzyq/MuSCvmGwt/rlSRh86Z/N+3Ih3JYVXm
         /JCIaHaib5ErFpw/ZKwyf0S7tHqk1vijmmgU7uB3WJwlNUAsbaxlqYcDUZQG3xvrAPtY
         GCRTGmwJ+Ipv9DazVJ5qSa0s3vLXeegUiyDOCRGXdEJbwjBGUHXEABhoG9rRtcVa9r7i
         O50VPcMxP5TSpxbE6QOhM9g3VyKnd4XofwroTOCaN/t/5KF1q5fYAg1AbRijYByPaoI0
         nnmtaV3xbuQlUUak2Fj+A0ukQv5J95Eo3EgMCctHLZGs+uGPNrzDwQiyV++L8FEK7680
         4+tA==
X-Gm-Message-State: APuU4Z/jW0/SjrTwwEcIJzoLioY3FlAQlTDt6p1QCIDB1eamLGVsY/xp
	pAqPKb3YGR3CwT2WTynzF2f1GaIvZEkLzaeL9mu5yYSuT4VTmAFhGdb1bWPCdBOVDdo=
X-Gm-Gg: AZFdTZcZeYQjFhkmHums8sURM4YDHFAq6q0XCELlndGG/Aa14uAh5/YMwtP/YuiMpEU
	Wy4l21hbOg+Tbc1L1MEuBDlx4BXyG9fZdSkDvbpGX5kQFHG2QauF/a217wl2QbjzkTkjaJpiEET
	IwdAUHQ09PfMj19nnrf7bb0Abuq4URzzvf+VFN/6anR6fGe5wXrIvxzvUvfZlPcvPS6L/kFUt0P
	mdgBh/GiHOy4QRPqnIT1AT+eETYR3fmDZ/ysj0M8/wxQViVGX3mV26P9C9HpvYFHFDR6ChjT5Eb
	nDGHmnhguRxPg3aLuaoYeIJNBWz/5FznOkIuz/Uw9bD4Ex7WLdqBpfi13gvj0t2zOAraEcBqYvu
	HGbDlTYtiDgeTd3VWRmfVhRXqIYMM4X19sZtgVXKJIIyAEdDNo0Nm44RVIALbLn+sh7odK2cLiR
	U8HdMsXJlXTFTLPHFAqqKJRH9BaVULi0LiF7fm98h2MW5u2eElDy7t+Au6sV+oHVA0SSCoGlT4g
	4KGAckctJBsmXGO3vfmjLHJcXjMIML/G7PEfArQRyCQ2QET4pakSvqODZ1eT93PXL80rb8SdcLq
	TObMjc/stsB6drJWe9K5oiqa8W6i/o6UNncc+w==
X-Received: by 2002:a05:600c:c4a4:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bc0ed28519mr71805595e9.27.1796838077580;
        Wed, 09 Dec 2026 09:41:17 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm2373735e9.9.2026.12.09.09.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:41:17 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Wed, 09 Dec 2026 17:41:11 +0000
Subject: [PATCH] pmdomain: imx8mp-blk-ctrl: Fix HDMIMIX hang due to adb400
 left out of reset
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-imx8mp-hdmimix-adb400-reset-v1-1-48b55f32ae89@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHESaXKV0Ec1YZxEriUhAv
 LvQd4B3oWoxrQh0oehp1X4bAvUdYV7j9lW2hEAQJ2MvzrPl9so7rylbtsYxTYNzXLTqwSo+joO
 XuOiEjrAXXaz99/fnvh+qQyZLbQAAAA==
X-Change-ID: 20261209-imx8mp-hdmimix-adb400-reset-e29a6492afeb
To: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Lucas Stach <l.stach@pengutronix.de>
Cc: linux-pm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3

The i.MX8MP HDMI BLK-CTRL controls the HDMIMIX blocks reset lines
including the ADB400 bus bridge. The BLK-CTRL bus power notifier takes
the ADB400 out of reset for each power up, but nothing asserts the reset
again. The resets also keep their state while the HDMIMIX power domain
is off.

This means that on a subsequent power up, imx_pgc_power_up() runs with
the ADB400 unexpectedly out of reset, which can hang the whole SoC.

Move the reset to the PRE_ON stage, with the required clocks also
enabled for register access, so that the GPC power on request operates
from the expected state. This is consistent with the sequence in NXP's
imx_gpc_pm_domain_enable() TF-A implementation.

Fixes frequent hangs during boot and HDMIMIX runtime power management on
FRDM-i.MX8MP.

Fixes: e3442022f543 ("soc: imx: add i.MX8MP HDMI blk-ctrl")
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c | 32 ++++++++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
index 212d491c75e4..7c8c855bc30f 100644
--- a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
@@ -35,6 +35,8 @@
 
 struct imx8mp_blk_ctrl_domain;
 
+#define BUS_MAX_CLKS 2
+
 struct imx8mp_blk_ctrl {
 	struct device *dev;
 	struct notifier_block power_nb;
@@ -44,6 +46,8 @@ struct imx8mp_blk_ctrl {
 	struct genpd_onecell_data onecell_data;
 	void (*power_off) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	void (*power_on) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
+	struct clk_bulk_data bus_clks[BUS_MAX_CLKS];
+	int num_bus_clks;
 };
 
 struct imx8mp_blk_ctrl_domain_data {
@@ -78,7 +82,9 @@ struct imx8mp_blk_ctrl_data {
 	void (*power_off) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	void (*power_on) (struct imx8mp_blk_ctrl *bc, struct imx8mp_blk_ctrl_domain *domain);
 	const struct imx8mp_blk_ctrl_domain_data *domains;
+	const char * const *bus_clk_names;
 	int num_domains;
+	int num_bus_clks;
 };
 
 static inline struct imx8mp_blk_ctrl_domain *
@@ -420,16 +426,24 @@ static int imx8mp_hdmi_power_notifier(struct notifier_block *nb,
 	struct imx8mp_blk_ctrl *bc = container_of(nb, struct imx8mp_blk_ctrl,
 						 power_nb);
 
+	if (action == GENPD_NOTIFY_PRE_ON) {
+		/* Ensure resets are asserted before GPC power up. */
+		if (clk_bulk_prepare_enable(bc->num_bus_clks, bc->bus_clks))
+			return NOTIFY_BAD;
+		regmap_write(bc->regmap, HDMI_RTX_RESET_CTL0, 0x0);
+		clk_bulk_disable_unprepare(bc->num_bus_clks, bc->bus_clks);
+		return NOTIFY_OK;
+	}
+
 	if (action != GENPD_NOTIFY_ON)
 		return NOTIFY_OK;
 
 	/*
 	 * Contrary to other blk-ctrls the reset and clock don't clear when the
-	 * power domain is powered down. To ensure the proper reset pulsing,
-	 * first clear them all to asserted state, then enable the bus clocks
-	 * and then release the ADB reset.
+	 * power domain is powered down. To ensure proper reset pulsing,
+	 * the resets were asserted on PRE_ON, next we clear the clocks to gated
+	 * state, then enable the bus clocks and then release the ADB reset.
 	 */
-	regmap_write(bc->regmap, HDMI_RTX_RESET_CTL0, 0x0);
 	regmap_write(bc->regmap, HDMI_RTX_CLK_CTL0, 0x0);
 	regmap_write(bc->regmap, HDMI_RTX_CLK_CTL1, 0x0);
 	regmap_set_bits(bc->regmap, HDMI_RTX_CLK_CTL0,
@@ -514,6 +528,8 @@ static const struct imx8mp_blk_ctrl_data imx8mp_hdmi_blk_ctl_dev_data = {
 	.power_on = imx8mp_hdmi_blk_ctrl_power_on,
 	.power_off = imx8mp_hdmi_blk_ctrl_power_off,
 	.power_notifier_fn = imx8mp_hdmi_power_notifier,
+	.bus_clk_names = (const char *[]){ "apb", "axi" },
+	.num_bus_clks = 2,
 	.domains = imx8mp_hdmi_domain_data,
 	.num_domains = ARRAY_SIZE(imx8mp_hdmi_domain_data),
 };
@@ -652,6 +668,14 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 	if (!bc->onecell_data.domains)
 		return -ENOMEM;
 
+	bc->num_bus_clks = bc_data->num_bus_clks;
+	for (i = 0; i < bc->num_bus_clks; i++)
+		bc->bus_clks[i].id = bc_data->bus_clk_names[i];
+
+	ret = devm_clk_bulk_get(dev, bc->num_bus_clks, bc->bus_clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get bus clocks\n");
+
 	bc->bus_power_dev = dev_pm_domain_attach_by_name(dev, "bus");
 	if (IS_ERR(bc->bus_power_dev))
 		return dev_err_probe(dev, PTR_ERR(bc->bus_power_dev),

---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261209-imx8mp-hdmimix-adb400-reset-e29a6492afeb

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>

