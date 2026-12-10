Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903925;
	b=OBTtF+1jGHsa6XJ2z6+Q9+mnGxXJNH9UnjLDcED7DM4/lZ/aeu530XdIMol3kn4xfYDh
	 l5Mu000ByQwgIBQ+aHJPc1H2o3fgBWWmHPIqc9932FgD0jkMOQ8A18q0RM1pyLmnsLNjk
	 zzbSZg+v81/QKzoKX4RUAzGTaaZBXBW7pqG9d6uskMrV0958HkD37YF93ZnAEZbEIZcFh
	 6prXv9e7bZRGn3q7YonTJviR7Is251NvQa/wslpgO607GxBIf4IF4lxIZO+qC2pUpoUWN
	 kCEAuvb8ele5llEi2CwlR5BI4smEggyKP8Y46yS+PV72DZmGLvjlVHV6UQ+tAh0rcLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903925;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=mXvVYuOEhv4i2rnEzrgDdmnzYF6x0NzQXqnul5e2N8k=;
	b=JGPw0KYwX5SiuqaRaYR3Ptun38IWCLtWbNkeosR7pTaoziRbAN3yKm0fHVKhoQE+7Unr
	 za2rC9NEChLiUcKIrv6e+YObHGqncmMEl7FOCk5AMf3T34jdikcI0WGMoe9EoOPgEKqAm
	 QMFTRggXGIFiP1DGxkC+zRycbk9S/JBQLSvdeXr/ykljB44UpjrlUQOCMz58XEfU5AAuH
	 0ZrJnaIeokHSL1hqG28wtaw0kofwlfdTB1J95RPRqIE3sZyrwAIf7PVbqeOBc0cx5w1D3
	 VYBia4ydUJryvsnOwqcgiAE/Xsc2/Yc/dCUPn4xOEcYne5qoBTqF1WQFANmR6dCti4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UWgDqwab;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wC8FoWMa;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E133E606A335
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E133E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UWgDqwab;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wC8FoWMa
Date: Thu, 10 Dec 2026 11:58:40 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903921;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mXvVYuOEhv4i2rnEzrgDdmnzYF6x0NzQXqnul5e2N8k=;
	b=UWgDqwabN9vCVGEaxCF223o1nM9m+/+TKX4FBz6nAaLjXTMtXeMvS92OyBVQFll6fnU6va
	arHx8hWgcEFNDK9/eEicNKLpjIMU7nOHVzu56mt0NmY9NLH4JygayNdWNn1uxtmJPmws9B
	Hw1ttKJPgvGH+OYEagc6mnq6gbFFyWmuFuPDE/Y3rLvYl6ACmpowsq7kh4HgmfHLoCCkTF
	qDJ+9F3z/HT3oTVVDMIpjjZuE0f5qpxD9Lpi6fAOUppc472tk69Kq2K5uvPmwu0Mte/BKL
	F0esjXHWSkNuZCAawGCLPHSHDtaJ7o1u4Ps5klyGF1mjRpldYB6ICwAaj4HAew==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903921;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mXvVYuOEhv4i2rnEzrgDdmnzYF6x0NzQXqnul5e2N8k=;
	b=wC8FoWMa6fttRy5hPfWFAHP+gZ7xLU4LNworMwnRvTmzj2aRJD0ipvgjbHJTLuPdqtbAlu
	LU/hU6r6yLtbwEBw==
From: "thermal-bot for Prasanth R" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] PM: wakeirq: Clear driver wake IRQs on unbind
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Prasanth R <prasanth.r@lineo.co.jp>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261128232509.3175087-1-ragaprasanth@gmail.com>
References: <20261128232509.3175087-1-ragaprasanth@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690392004.2286038.8662466390109621371.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     703cf55bc4b36fcec59ccb6007ca0d6128eca48c
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//703cf55bc4b36fcec59ccb6007ca0d6128eca48c
Author:        Prasanth R <ragaprasanth@gmail.com>
AuthorDate:    Sun, 29 Nov 2026 08:25:09 +09:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 02 Dec 2026 21:53:25 +01:00

PM: wakeirq: Clear driver wake IRQs on unbind

A wake IRQ set up by a driver with dev_pm_set_wake_irq() or
dev_pm_set_dedicated_wake_irq() stays attached to the device after the
driver is unbound, unless the driver or its bus clears it. Many drivers
don't, and unlike the I2C core, the platform and SPI buses don't either.
When the driver is bound again, dev_pm_set_wake_irq() warns "wake irq
already initialized" and returns -EEXIST. The same happens when probe
fails after setting the wake IRQ, for example with -EPROBE_DEFER.

Mark a wake IRQ that is set while a driver is present, and clear it in
device_unbind_cleanup(), which runs on unbind and after a failed probe.
Wake IRQs set up without a driver, like the PCI WAKE# IRQ set when the
device is registered, stay in place.

Drivers and buses that already clear the wake IRQ, directly or with
devm_pm_set_wake_irq(), are not affected: it is gone by then.

Tested on an i.MX6Q SABRE-SD: the snvs RTC and power key drivers can be
unbound and bound again through sysfs without changes to the drivers.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.=
jp
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
[ rjw: Renamed the new flag, changelog edits ]
Link: https://patch.msgid.link/20261128232509.3175087-1-ragaprasanth@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/base/dd.c            |  1 +
 drivers/base/power/power.h   |  3 +++
 drivers/base/power/wakeirq.c | 22 +++++++++++++++++++++-
 3 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 5212325..06ebe7e 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -596,6 +596,7 @@ static void device_unbind_cleanup(struct device *dev)
 	if (dev->driver->p_cb.post_unbind_rust)
 		dev->driver->p_cb.post_unbind_rust(dev);
 	devres_release_all(dev);
+	dev_pm_clear_driver_wake_irq(dev);
 	arch_teardown_dma_ops(dev);
 	kfree(dev->dma_range_map);
 	dev->dma_range_map =3D NULL;
diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
index 8823ace..6ee5095 100644
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -30,6 +30,7 @@ extern u64 pm_runtime_active_time(struct device *dev);
 					 WAKE_IRQ_DEDICATED_MANAGED | \
 					 WAKE_IRQ_DEDICATED_REVERSE)
 #define WAKE_IRQ_DEDICATED_ENABLED	BIT(3)
+#define WAKE_IRQ_CLEAR_ON_UNBIND	BIT(4)
=20
 struct wake_irq {
 	struct device *dev;
@@ -44,6 +45,7 @@ extern void dev_pm_enable_wake_irq_check(struct device *dev,
 					 bool can_change_status);
 extern void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_disa=
ble);
 extern void dev_pm_enable_wake_irq_complete(struct device *dev);
+void dev_pm_clear_driver_wake_irq(struct device *dev);
=20
 #ifdef CONFIG_PM_SLEEP
=20
@@ -90,6 +92,7 @@ static inline void pm_runtime_early_init(struct device *dev)
 static inline void pm_runtime_init(struct device *dev) {}
 static inline void pm_runtime_reinit(struct device *dev) {}
 static inline void pm_runtime_remove(struct device *dev) {}
+static inline void dev_pm_clear_driver_wake_irq(struct device *dev) {}
=20
 static inline int dpm_sysfs_add(struct device *dev) { return 0; }
 static inline void dpm_sysfs_remove(struct device *dev) {}
diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
index ad23f0f..2bda9b6 100644
--- a/drivers/base/power/wakeirq.c
+++ b/drivers/base/power/wakeirq.c
@@ -30,6 +30,10 @@ static int dev_pm_attach_wake_irq(struct device *dev, stru=
ct wake_irq *wirq)
 		return -EEXIST;
 	}
=20
+	/* The driver core clears this wake IRQ when the driver goes away */
+	if (dev->driver)
+		wirq->status |=3D WAKE_IRQ_CLEAR_ON_UNBIND;
+
 	dev->power.wakeirq =3D wirq;
 	device_wakeup_attach_irq(dev, wirq);
=20
@@ -106,6 +110,22 @@ void dev_pm_clear_wake_irq(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(dev_pm_clear_wake_irq);
=20
+/**
+ * dev_pm_clear_driver_wake_irq - Clear a wake IRQ set while a driver was bo=
und
+ * @dev: Device entry
+ *
+ * Called by the driver core after a driver is unbound or fails to probe.
+ * Wake IRQs set up without a driver, for example by the bus when the device
+ * is registered, stay in place.
+ */
+void dev_pm_clear_driver_wake_irq(struct device *dev)
+{
+	struct wake_irq *wirq =3D dev->power.wakeirq;
+
+	if (wirq && (wirq->status & WAKE_IRQ_CLEAR_ON_UNBIND))
+		dev_pm_clear_wake_irq(dev);
+}
+
 static void devm_pm_clear_wake_irq(void *dev)
 {
 	dev_pm_clear_wake_irq(dev);
@@ -209,7 +229,7 @@ static int __dev_pm_set_dedicated_wake_irq(struct device =
*dev, int irq, unsigned
 	if (err)
 		goto err_free_irq;
=20
-	wirq->status =3D WAKE_IRQ_DEDICATED_ALLOCATED | flag;
+	wirq->status |=3D WAKE_IRQ_DEDICATED_ALLOCATED | flag;
=20
 	return err;
=20
