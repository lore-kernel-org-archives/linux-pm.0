Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161667;
	b=4bVICzqN50t3xqt3hXJDJUpYgQYp4SFjOKikpmxVUqiKJB3XVh0zNizZJII9rTwRX4gj
	 b9Si4Bl/YVBUDywiOS5nsZU8UuVmx54uKibtTnSUzM0DvnEe8MpXJERxnPr4nJtdmVlcU
	 MmrVbog6d4XTKXCzwwJ8asYADQAejpBhoEsF3cQEvl2VHxHltYa3ClOSoRcabWYsMYNo/
	 Vs2C8TYxOWi3iF+wLTOEBTcAfo02QMcgnmGEp0pD9hjhyddb1J2ifj/uvH/9zyfAf3b2H
	 bmmDezvP59rWTdgTi2F+3N/Z/qiaGJbu2DVY1EUvThZRB+Nt5weg2yqXYeiCd0AkA7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KdRSAHGonxKVbvn3oCHMpYzhaI9IdLxxgkl3R06sHo0=;
	b=2UBxLyNwaYc3ep+BkTRBrTcNt5f2CFufI1MaBQB2TCQY3HuLaRlBmYaC49DrSoW+/sdY
	 6R8UnlMRMCoArNvdgtnW3Rd524EM0GiEhJ8WiZNGp+fPCANoVrz9l2tYiQBRiuUV0GYAu
	 xg+X/bSJREr73a0Se9lE5Q0wWzGhKFc1PquwawoeTQM05DtgyEho4mXukecfD2hQLA8IS
	 8vOuGva1E4fgvUJVozL2L/IbTdrbdTEfxlQG5zpZ+mrEgumjEqeO5yz/nkh20DeGjPo2N
	 JazPUK9d40fgseGV4mhRg9KJerK7Xzwvk6BC457+nIKtGGorhqKdSLICeEgJEMU3K0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0FXX/YVa";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0033A606A689
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0033A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FXX/YVa
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso2516931a12.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161664; x=1797766464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KdRSAHGonxKVbvn3oCHMpYzhaI9IdLxxgkl3R06sHo0=;
        b=0FXX/YVav2lvJb4FRsESknfy6cZreKlR9oQJaNrzzBWLirm4LxYPwXAWT2J2bl9tkf
         h+cqHkLogYSnT84KQTYUuheCj/H3z5tR28A589YCURSEYAbNL/1H7qZfqMuP8prWngZY
         2EIaNIWtAYh95SeKORuiIoHP2B80I0ms3QONZ636BhgDYAmvrui6H1p/GOfVsaBcsrbL
         QIXkFYa4DkjpRZDIsfZiuK8uxfMiusF0pdx6pL0CpPi/XSuSmpmcKd1mrPoP5MXyZqs0
         eSoJFWx8SLhR8m0bnM3TcLz2aKKrW5E08vhHtx+XN9jSPWq+WI1tuyj/4FG2tt+Ml5Nz
         lh/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161664; x=1797766464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KdRSAHGonxKVbvn3oCHMpYzhaI9IdLxxgkl3R06sHo0=;
        b=AwFBBAsV3jqMpzh1aXbr+4cJQrVGGZcUtruCb3fDgdxDyuZStiSObgptR4mC3kdtC6
         KbYJaPLfDF417TLPtjvlGNouZn0uBRchDQj2OQkCXxYP31jICk1yN2rz1gCrKCsSILBh
         CFvmvxvloo0I+YbzS15hIFfSjyQcyQnvnuCoa99o3tt3B/FapXAJxNJmMMtWk+j6S7SD
         jasySFf+cz24X91UCnfX1jwWjgiv7/9HDprpl5SE6SuI+73cnvB4SQ6dQm4ZIUd/yCUM
         TH/HhXbGQZkH26cD1XooDQVcHO64OyLFOeJ542rjf7SmFkisY9haiGuREWW1CK3lEjFv
         kI2w==
X-Forwarded-Encrypted: i=1; AL+hErGICKAE57g1pLYqD4SnvjHUGe3gA1ZqK1vf5lK0qrXjii3pWTbTKH6ZRjvo1q0aCCbNwO/cNS+Mhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYJQI/MN/OvfvjbYBIFIroLde5Ol68X/7vJ8AHqmOVXoUGCWXW
	DLKJC3/3y1Uj/CgjDkcwHK7h5XUYkU647QkB+ke86EU52127PXkTwIcH
X-Gm-Gg: AZFdTZf9cwLKVKXOZTbIg2nYZPDQ9O9P8tTgEasoJF3qDfOADngsMQ39P/V4qn4bPTE
	gxu4kRvUegUuJXO4sr+eu3vw6AxAyOgTlqr6CKuUpGJFvVtNPdOlZdt/S1Ob1zOdbFkaYJSo5Ti
	wFE+pXcaxjKG417PCfGaGgecH9SFUFmCMaPDJkwIeduIpdo13c2PeeqCtcZdYiSRNsxpjFIPfoS
	jfzk1uxGKy8Ax5q6wiCJtGpPXx+OrVpkCOZdTd+VFvK8EF+UA6dp1s1mgwhyZrel9j6dh6VUasM
	f/7Lbi8Gbps7FUjeUhkW1ZVEG2Uq6Yp7H9pKDtTmvMtFl/dcpw9kDfQCqKq4qPpGeoY74LoZPKR
	SHJcdUJvIEL7dLInEsnyB97LNIFieC0sdVcH8a5o3XOIIsNOXiF3v7KyEJokvpRr+PTi5nfBZ9i
	tEEzjPFNXP6DZrd1x0yCf7GK35y/oOoZbL+Hd3t1thi9Mj9rowmPI6S9YKhSSjnX8eSi9A8qkfU
	JxbbPM0+b32/ZOD8iWJzYcMv93I/qoU0i1Fx3bedMyZFZYXDj4E3v7L2wAgH9tGbr52MJI1fgLM
	TQrUJApLSOapY3vDaD1QZon3u0VdbaJpssQ3bp0TRbGVDi8=
X-Received: by 2002:a05:6402:27c7:b0:6ba:1347:5cd with SMTP id 4fb4d7f45d1cf-6c3c214d4f1mr1531673a12.2.1797161664261;
        Sun, 13 Dec 2026 03:34:24 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c4ff79a6c3sm387572a12.35.2026.12.13.03.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:23 -0800 (PST)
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
Subject: [RFC PATCH 03/25] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Sun, 13 Dec 2026 12:33:38 +0100
Message-ID: <20261213113411.2139181-4-wafgo01@gmail.com>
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

On the BCM47622 the PMB is reached through a PMC3 keyhole with a
hardware mutex, and the BPCM registers have another layout. Add this
backend and two power domains, one per WLAN slice. Each slice has three
BPCM devices (MAC and two PHYs). They are switched on in the same order
as the vendor code does it.

I could not power them off with direct BPCM writes, zone 0 gets stuck
in the power down sequence. The vendor code uses a PMC firmware command
for this, so I keep the domains always on for now.

The bootloader leaves the domains on, so I could only test the
already-on path. Power up from the off state is not tested.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/pmdomain/bcm/bcm-pmb.c | 172 ++++++++++++++++++++++++++++++++-
 1 file changed, 170 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/bcm/bcm-pmb.c b/drivers/pmdomain/bcm/bcm-pmb.c
index 7d6b73e7514b..0ac8170baaa4 100644
--- a/drivers/pmdomain/bcm/bcm-pmb.c
+++ b/drivers/pmdomain/bcm/bcm-pmb.c
@@ -5,7 +5,10 @@
  */
 
 #include <dt-bindings/soc/bcm-pmb.h>
+#include <linux/bitfield.h>
+#include <linux/delay.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -66,6 +69,24 @@
 #define  BPCM_ZONE_FREQ_SCALAR_CONTROL			0x0c
 #define  BPCM_ZONE_SIZE					0x10
 
+#define PMC3_CONFIG				0x00
+#define  PMC3_CONFIG_NREGS			GENMASK(29, 20)
+#define PMC3_KH_CTRL				0x10
+#define  PMC3_KH_CTRL_START			BIT(31)
+#define  PMC3_KH_CTRL_TIMEOUT			BIT(30)
+#define  PMC3_KH_CTRL_SLAVE_ERR			BIT(29)
+#define  PMC3_KH_CTRL_BUSY			BIT(28)
+#define  PMC3_KH_CTRL_WRITE			BIT(24)
+#define  PMC3_KH_CTRL_BUS			GENMASK(21, 20)
+#define  PMC3_KH_CTRL_ADDR			GENMASK(19, 0)
+#define PMC3_KH_WR_DATA				0x14
+#define PMC3_KH_MUTEX				0x18
+#define PMC3_KH_RD_DATA				0x1c
+
+#define BPCM_PMC3_SR_CONTROL			0x14
+#define BPCM_PMC3_ZONE0				0x80
+#define BPCM_PMC3_ZONE_SIZE			0x20
+
 struct bcm_pmb;
 
 struct bcm_pmb_pd_data {
@@ -73,6 +94,8 @@ struct bcm_pmb_pd_data {
 	int id;
 	u8 bus;
 	u8 device;
+	u8 num_devices;
+	bool always_on;
 };
 
 struct bcm_pmb_data {
@@ -255,6 +278,108 @@ static int bcm_pmb_power_on_sata(struct bcm_pmb *pmb, int bus, u8 device)
 	return err;
 }
 
+static int bcm_pmb_pmc3_op(struct bcm_pmb *pmb, int bus, u8 device,
+			   int offset, bool write, u32 *val)
+{
+	u32 nregs, addr, ctrl, tmp;
+	int err;
+
+	err = readl_poll_timeout_atomic(pmb->base + PMC3_KH_MUTEX, tmp,
+					tmp & BIT(0), 0, 1000);
+	if (err)
+		return err;
+
+	nregs = FIELD_GET(PMC3_CONFIG_NREGS, readl(pmb->base + PMC3_CONFIG));
+	addr = device * nregs + offset / 4;
+
+	if (write)
+		writel(*val, pmb->base + PMC3_KH_WR_DATA);
+
+	ctrl = PMC3_KH_CTRL_START | FIELD_PREP(PMC3_KH_CTRL_BUS, bus) |
+	       FIELD_PREP(PMC3_KH_CTRL_ADDR, addr);
+	if (write)
+		ctrl |= PMC3_KH_CTRL_WRITE;
+	writel(ctrl, pmb->base + PMC3_KH_CTRL);
+
+	err = readl_poll_timeout_atomic(pmb->base + PMC3_KH_CTRL, ctrl,
+					!(ctrl & PMC3_KH_CTRL_BUSY), 0, 1000);
+	if (!err && (ctrl & (PMC3_KH_CTRL_TIMEOUT | PMC3_KH_CTRL_SLAVE_ERR)))
+		err = -EIO;
+	if (!err && !write)
+		*val = readl(pmb->base + PMC3_KH_RD_DATA);
+
+	writel(BIT(0), pmb->base + PMC3_KH_MUTEX);
+
+	return err;
+}
+
+static int bcm_pmb_pmc3_read(struct bcm_pmb *pmb, int bus, u8 device,
+			     int offset, u32 *val)
+{
+	return bcm_pmb_pmc3_op(pmb, bus, device, offset, false, val);
+}
+
+static int bcm_pmb_pmc3_write(struct bcm_pmb *pmb, int bus, u8 device,
+			      int offset, u32 val)
+{
+	return bcm_pmb_pmc3_op(pmb, bus, device, offset, true, &val);
+}
+
+static int bcm_pmb_wait_zone(struct bcm_pmb *pmb, int bus, u8 device,
+			     int zone, u32 mask)
+{
+	int offset = pmb->data->zone0 + zone * pmb->data->zone_size +
+		     BPCM_ZONE_CONTROL;
+	u32 val;
+	int err;
+	int i;
+
+	for (i = 0; i < 1000; i++) {
+		err = bcm_pmb_bpcm_read(pmb, bus, device, offset, &val);
+		if (err)
+			return err;
+		if (val & mask)
+			return 0;
+		usleep_range(10, 20);
+	}
+
+	return -ETIMEDOUT;
+}
+
+static int bcm_pmb_power_on_wlan(struct bcm_pmb *pmb,
+				 const struct bcm_pmb_pd_data *data)
+{
+	u32 caps;
+	int err;
+	int i, z;
+
+	for (i = 0; i < data->num_devices; i++) {
+		u8 device = data->device + i;
+
+		err = bcm_pmb_bpcm_read(pmb, data->bus, device,
+					BPCM_CAPABILITIES, &caps);
+		if (err)
+			return err;
+
+		for (z = 0; z < (caps & BPCM_CAP_NUM_ZONES); z++) {
+			err = bcm_pmb_power_on_zone(pmb, data->bus, device, z);
+			if (err)
+				return err;
+			err = bcm_pmb_wait_zone(pmb, data->bus, device, z,
+						BPCM_ZONE_CONTROL_PWR_ON_STATE);
+			if (err)
+				return err;
+		}
+
+		err = bcm_pmb_bpcm_write(pmb, data->bus, device,
+					 pmb->data->sr_control, 0);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 static int bcm_pmb_power_on(struct generic_pm_domain *genpd)
 {
 	struct bcm_pmb_pm_domain *pd = container_of(genpd, struct bcm_pmb_pm_domain, genpd);
@@ -270,6 +395,9 @@ static int bcm_pmb_power_on(struct generic_pm_domain *genpd)
 		return bcm_pmb_power_on_device(pmb, data->bus, data->device);
 	case BCM_PMB_SATA:
 		return bcm_pmb_power_on_sata(pmb, data->bus, data->device);
+	case BCM_PMB_WLAN0:
+	case BCM_PMB_WLAN1:
+		return bcm_pmb_power_on_wlan(pmb, data);
 	default:
 		dev_err(pmb->dev, "unsupported device id: %d\n", data->id);
 		return -EINVAL;
@@ -289,6 +417,10 @@ static int bcm_pmb_power_off(struct generic_pm_domain *genpd)
 		return bcm_pmb_power_off_zone(pmb, data->bus, data->device, 0);
 	case BCM_PMB_HOST_USB:
 		return bcm_pmb_power_off_device(pmb, data->bus, data->device);
+	case BCM_PMB_WLAN0:
+	case BCM_PMB_WLAN1:
+		/* Needs the PMC firmware, direct BPCM writes get stuck */
+		return -EBUSY;
 	default:
 		dev_err(pmb->dev, "unsupported device id: %d\n", data->id);
 		return -EINVAL;
@@ -344,17 +476,35 @@ static int bcm_pmb_probe(struct platform_device *pdev)
 		pd->genpd.power_on = bcm_pmb_power_on;
 		pd->genpd.power_off = bcm_pmb_power_off;
 
-		pm_genpd_init(&pd->genpd, NULL, true);
+		if (e->always_on) {
+			err = bcm_pmb_power_on(&pd->genpd);
+			if (err) {
+				dev_err(dev, "failed to power on %s: %d\n",
+					e->name, err);
+				goto err_remove;
+			}
+			pd->genpd.flags |= GENPD_FLAG_ALWAYS_ON;
+			pm_genpd_init(&pd->genpd, NULL, false);
+		} else {
+			pm_genpd_init(&pd->genpd, NULL, true);
+		}
 		pmb->genpd_onecell_data.domains[e->id] = &pd->genpd;
 	}
 
 	err = of_genpd_add_provider_onecell(dev->of_node, &pmb->genpd_onecell_data);
 	if (err) {
 		dev_err(dev, "failed to add genpd provider: %d\n", err);
-		return err;
+		goto err_remove;
 	}
 
 	return 0;
+
+err_remove:
+	for (e = pmb->data->domains; e->name; e++)
+		if (pmb->genpd_onecell_data.domains[e->id])
+			pm_genpd_remove(pmb->genpd_onecell_data.domains[e->id]);
+
+	return err;
 }
 
 static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
@@ -365,6 +515,14 @@ static const struct bcm_pmb_pd_data bcm_pmb_bcm4908_domains[] = {
 	{ },
 };
 
+static const struct bcm_pmb_pd_data bcm_pmb_bcm47622_domains[] = {
+	{ .name = "wlan0", .id = BCM_PMB_WLAN0, .bus = 0, .device = 5, .num_devices = 3,
+	  .always_on = true, },
+	{ .name = "wlan1", .id = BCM_PMB_WLAN1, .bus = 0, .device = 8, .num_devices = 3,
+	  .always_on = true, },
+	{ },
+};
+
 static const struct bcm_pmb_pd_data bcm_pmb_bcm63138_domains[] = {
 	{ .name = "sata", .id = BCM_PMB_SATA, .bus = 0, .device = 3, },
 	{ },
@@ -379,6 +537,15 @@ static const struct bcm_pmb_data bcm_pmb_bcm4908_data = {
 	.sr_control = BPCM_SR_CONTROL,
 };
 
+static const struct bcm_pmb_data bcm_pmb_bcm47622_data = {
+	.domains = bcm_pmb_bcm47622_domains,
+	.read = bcm_pmb_pmc3_read,
+	.write = bcm_pmb_pmc3_write,
+	.zone0 = BPCM_PMC3_ZONE0,
+	.zone_size = BPCM_PMC3_ZONE_SIZE,
+	.sr_control = BPCM_PMC3_SR_CONTROL,
+};
+
 static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
 	.domains = bcm_pmb_bcm63138_domains,
 	.read = bcm_pmb_legacy_read,
@@ -390,6 +557,7 @@ static const struct bcm_pmb_data bcm_pmb_bcm63138_data = {
 
 static const struct of_device_id bcm_pmb_of_match[] = {
 	{ .compatible = "brcm,bcm4908-pmb", .data = &bcm_pmb_bcm4908_data, },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm_pmb_bcm47622_data, },
 	{ .compatible = "brcm,bcm63138-pmb", .data = &bcm_pmb_bcm63138_data, },
 	{ },
 };
-- 
2.56.1

