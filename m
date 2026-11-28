Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908330;
	b=teChOb+rmXPdGWu9vg0bpcERisQ3pOvZjbEVlbZbrjkVpJdK5VxpmdRPphmUaUNOLzVp
	 7oRRkvSMM5b4NdIFKiMcyTCP7uBmsbWIJ7XQpiEWSPB6Gckiihol8MxURunoigyiqfPn+
	 e48XWdv8/a4O55ZmnneWR5hZKFHNO7dKoS3HkUgphJL4VL1+Wo93Ef+y6FjLaVfLwEdjI
	 iUJnR5FBnTV9bQ7USFuyByxAlTcqk+wltgZJTnPKQL3IlnJFWRcqpUs+C9UB+Cpeu91+b
	 d8ORSA+nfWriE7oD0ZpHgd8KOnh60lqmXGM7blQkJbwNU9VghDBk1gwTs0/K4MPgEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
	b=vzn2y7PfQtzm8B0ODS/0xkMuwODETworbGqQVm4uVM19JgBSeFIspa+pmgR6dptdqlGJ
	 j4Ll7scrNSvDQe3Yh11m57GwCfU74zEOUmYzP4Va89nLh3/gkQ+aqDYBc1QcPiRv4RUYn
	 4lEtaGirq31tgR2cM5kZlEQeyuztX+6vdzvkXUNaJgyzZuPR8/1BG4KZL1XqYTA/dQI8D
	 En+VjzLIw9z8uXT6oulG4s/n1ZZcie8dLgXWZcn3TKBI+h36E5PjtungCo0pJcfPe6qAc
	 9PAmYOMFSLrtReUbsVcA2JYiQRodoIuWujCrHN3oqNYHuYHqKVQJ2rtxPHs6SxbPaDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmd4N2qA;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9D6606A324
	for <linux-pm@vger.kernel.org>; Sat, 28 Nov 2026 23:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9D6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmd4N2qA
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-14394530ec6so3591179c88.1
        for <linux-pm@vger.kernel.org>; Sat, 28 Nov 2026 15:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908329; x=1796513129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=jmd4N2qAqtn39Iqg7Hu7ugX/hoH3rkAGGS7Y1ULsxgTlNP6C2xcgh4cQsjzbkh11t6
         4P8CZuc+OT1jKBOZqodOnspLiX8fnl7eMNj40nNf8tGTNQHaZfCI35xg+0YheQ2wTk1m
         ElR9H+wPJFo8QTgNPbCNFARhbzWuH3HRYLkW+CFXO1+4ILM2VKw/engxNuDtY/sApq66
         MqGBXxdc9j+kEEIFdCcCiWIVjckuULTJpnqQHsW1JNotuta1ED0S84mO/lEZjJHVnlGJ
         /tEdm1ZWXbF7k60V13DriW0uUZtWJOGUOrcC9HI5yACU7PQlQ8O9xDA1Dc0otLXzNKCT
         jdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908329; x=1796513129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=r0wqShRA53te85k3hsSCo+vSMFxH9fbJ3X86qkGYXoyvoNRehBk4d5mYa43mRY31yx
         +fPJw0dEdj3woq78gNagb1er2q4kUZVsYDvq0mjAtewL6QCZ1pomBL6uVGNrKakQe/FJ
         QdcZRGGoFWow5lz3nZ0VBvNZQE7vYI4KEmQt9HL63Ti0GGcI93ahVdK4b5DwOxJnVMnV
         w1CzitPI7pJj5kNaaTyhuKMOQFhQ6OtTsXmf0RXdb8PQhD2hHaIDQrK5p3sv60PBJhS5
         KpNJl7xXOtF4zR7GDmcVEBVtqyQY79WiTo1uSHPqRAklL+GaROLz0vw0GatDO9mKZMRy
         evUQ==
X-Forwarded-Encrypted: i=1; AL+hErGw/Jo773f7Ws/wi4bwGaBCvAdEUY5tHcmanZszIrvC6H0XxOwgPM3Ndgx+wV/PvMxVDUM00m1rrg==@vger.kernel.org
X-Gm-Message-State: APuU4Z987sI3cBk/Wp1DINdC9gQrfiNWYDokcEob+prz5cemc3kdFMLH
	X0nWvvCbyKDm95YxgcplTNCYA2GBBJHo917RyCqLgjFXXtTfZ2qUtGNm
X-Gm-Gg: AZFdTZde1T/L1f773uTiSs4tnyDdHA6t82OE6x3fEHaPyLmEqzh7omPwipDiaoTCVmO
	Rycia1S8zDIlWr/l8/ZPp7WAXHC35XE3MMespaBUnxDQNryueQgm60PGT63RMlCyuSiOnLfCD0R
	lYkmD4A6YYTfsvCdPx3aM4Z//2Jq0cum8R0Wgx1doAQrqTkIruQUtS9r8LFi0oh+bZqDGGgJ7Su
	86vGWXthc7Qf3pW92ImBHr+KVe3+j/w9jx+yAEC2iulq0YbigAuJIx4jJwS+peJ29B4ywa4u06J
	hcVOAmFQ4648HHW4TC4J7h4nLfu//C/0vcWCB2s0hJoEYyDy/766yUIbcXx/mLJYDIQhKNQlLf7
	9Z6+nKeWw6scjEW8u16bcqBYwM3pb4d4HF7axZWiQkcucqyLdgHthfQqXHKItkreXRLBxQC7LD5
	+rxNLwtHxDmi73ddobSOWMkFOJ6XRAIlcXwjRc707xV6goTZ3dx0KeRex8AMql33BeS1Xconc+t
	tTGPgjdg8i6cFhAUpWRWTEQjhqt9TyW6ZzoK4NyM6iCfKcE85SMrE7nFS+PDWqOj1x1J44c3VEb
	JPgKsjg8U5+UU7NPMVdJCqji4WxgX6+Z9IuZGR19p6D1zBJYP5KZjSP7uaTBgbkD
X-Received: by 2002:a05:7023:b18:b0:168:3243:c937 with SMTP id a92af1059eb24-1b5568bcb9amr34237563c88.16.1795908329304;
        Sat, 28 Nov 2026 15:25:29 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm77413157c88.6.2026.11.28.15.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:25:28 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Frank Li <Frank.Li@nxp.com>,
	Marco Felsch <m.felsch@pengutronix.de>,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] PM: wakeirq: Clear driver wake IRQs on unbind
Date: Sun, 29 Nov 2026 08:25:09 +0900
Message-Id: <20261128232509.3175087-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
References: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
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

A wake IRQ set up by a driver with dev_pm_set_wake_irq() or
dev_pm_set_dedicated_wake_irq() stays attached to the device after the
driver is unbound, unless the driver or its bus clears it. Many drivers
don't, and unlike the I2C core, the platform and SPI buses don't either.
When the driver is bound again, dev_pm_set_wake_irq() warns "wake irq
already initialized" and returns -EEXIST. The same happens when probe
fails after setting the wake IRQ, for example with -EPROBE_DEFER.

Mark a wake IRQ that is set while a driver is bound, and clear it in
device_unbind_cleanup(), which runs on unbind and after a failed probe.
Wake IRQs set up without a driver, like the PCI WAKE# IRQ set when the
device is registered, stay in place.

Drivers and buses that already clear the wake IRQ, directly or with
devm_pm_set_wake_irq(), are not affected: it is gone by then.

Tested on an i.MX6Q SABRE-SD: the snvs RTC and power key drivers can be
unbound and bound again through sysfs without changes to the drivers.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Dmitry suggested doing this in the driver core instead of in each
driver [1].

- It fixes rebinding of the platform and SPI drivers in [1], for
  example rtc-snvs and snvs_pwrkey, which I tested.
- Only wake IRQs set while a driver is bound are cleared. The PCI
  WAKE# IRQ, set in pci_device_add(), is kept.
- I checked all 64 callers of the wake IRQ setters. None sets a wake
  IRQ on another device that has its own driver.
- Wakeup sources from device_init_wakeup() are not changed. Drivers
  that check its return value, like rtc-atcrtc100, still need
  devm_device_init_wakeup() to bind again.

I'm holding v2 of [1] until this is decided.

[1] https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp

I used an AI assistant (Claude) to find this and write the change.

 drivers/base/dd.c            |  1 +
 drivers/base/power/power.h   |  3 +++
 drivers/base/power/wakeirq.c | 22 +++++++++++++++++++++-
 3 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 521232519..06ebe7ee8 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -596,6 +596,7 @@ static void device_unbind_cleanup(struct device *dev)
 	if (dev->driver->p_cb.post_unbind_rust)
 		dev->driver->p_cb.post_unbind_rust(dev);
 	devres_release_all(dev);
+	dev_pm_clear_driver_wake_irq(dev);
 	arch_teardown_dma_ops(dev);
 	kfree(dev->dma_range_map);
 	dev->dma_range_map = NULL;
diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
index 8823aceea..e8b7611ec 100644
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -30,6 +30,7 @@ extern u64 pm_runtime_active_time(struct device *dev);
 					 WAKE_IRQ_DEDICATED_MANAGED | \
 					 WAKE_IRQ_DEDICATED_REVERSE)
 #define WAKE_IRQ_DEDICATED_ENABLED	BIT(3)
+#define WAKE_IRQ_DRIVER_BOUND		BIT(4)
 
 struct wake_irq {
 	struct device *dev;
@@ -44,6 +45,7 @@ extern void dev_pm_enable_wake_irq_check(struct device *dev,
 					 bool can_change_status);
 extern void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_disable);
 extern void dev_pm_enable_wake_irq_complete(struct device *dev);
+void dev_pm_clear_driver_wake_irq(struct device *dev);
 
 #ifdef CONFIG_PM_SLEEP
 
@@ -90,6 +92,7 @@ static inline void pm_runtime_early_init(struct device *dev)
 static inline void pm_runtime_init(struct device *dev) {}
 static inline void pm_runtime_reinit(struct device *dev) {}
 static inline void pm_runtime_remove(struct device *dev) {}
+static inline void dev_pm_clear_driver_wake_irq(struct device *dev) {}
 
 static inline int dpm_sysfs_add(struct device *dev) { return 0; }
 static inline void dpm_sysfs_remove(struct device *dev) {}
diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
index ad23f0fa5..6280c007c 100644
--- a/drivers/base/power/wakeirq.c
+++ b/drivers/base/power/wakeirq.c
@@ -30,6 +30,10 @@ static int dev_pm_attach_wake_irq(struct device *dev, struct wake_irq *wirq)
 		return -EEXIST;
 	}
 
+	/* The driver core clears this wake IRQ when the driver goes away */
+	if (dev->driver)
+		wirq->status |= WAKE_IRQ_DRIVER_BOUND;
+
 	dev->power.wakeirq = wirq;
 	device_wakeup_attach_irq(dev, wirq);
 
@@ -106,6 +110,22 @@ void dev_pm_clear_wake_irq(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(dev_pm_clear_wake_irq);
 
+/**
+ * dev_pm_clear_driver_wake_irq - Clear a wake IRQ set while a driver was bound
+ * @dev: Device entry
+ *
+ * Called by the driver core after a driver is unbound or fails to probe.
+ * Wake IRQs set up without a driver, for example by the bus when the device
+ * is registered, stay in place.
+ */
+void dev_pm_clear_driver_wake_irq(struct device *dev)
+{
+	struct wake_irq *wirq = dev->power.wakeirq;
+
+	if (wirq && (wirq->status & WAKE_IRQ_DRIVER_BOUND))
+		dev_pm_clear_wake_irq(dev);
+}
+
 static void devm_pm_clear_wake_irq(void *dev)
 {
 	dev_pm_clear_wake_irq(dev);
@@ -209,7 +229,7 @@ static int __dev_pm_set_dedicated_wake_irq(struct device *dev, int irq, unsigned
 	if (err)
 		goto err_free_irq;
 
-	wirq->status = WAKE_IRQ_DEDICATED_ALLOCATED | flag;
+	wirq->status |= WAKE_IRQ_DEDICATED_ALLOCATED | flag;
 
 	return err;
 
-- 
2.43.0

