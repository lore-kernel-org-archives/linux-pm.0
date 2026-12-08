Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690278;
	b=tu2FrwGMTxXYmWi20Nl3RhahpsWUgTIBli860qhE8lZ1Mbe/m8fnahA18VotrkFsbYdm
	 KBS/bFDWUVM+FNj6YhEKZZ8qPdtvAT8Y9FDU8uSY8s1ADRDINNxc0NYkNIB0pV8yIw27S
	 9G6vaImKcfqyY/cWW++vt9nC0+TfFleePmq6o7ASuzoXciEEKpdsNgqACYFhcaD04kpgT
	 d2u7K5aL282KFSdD86P2h6fBuxNGBdLGVTLKvVWCujTi20uMhANoHgYaMixRicb3J/YZ2
	 VPkZOO7HtcLg0X+TdOzriZQNU9G8ztHl/W56dbdEJTgZ6VKbjd1rXeYJOzycgZSBIpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TkdynoazTWwOVXlK6AmcVb/Jt5Ll7sAJF1MUOeOr3GM=;
	b=qXlF08q58rz5wrcWq43Cl/4xX/9uea9DLbMh7vAPPn/NrvRU0s27buhejQUhnD18d2gE
	 EfWMrt/K/zBdI9T3pRGoejilgOcmvjKdFNfYpCwvqfuEd0DNAp/oFHsDQkmTJACvlYnI4
	 dkOjzmDxg3Jror/ex56/2gpIDpd10ps44IDMs42fMTJx7C++Fh4eANmGocoujKIrkng/g
	 rp7mzU/kGi9xgoLLip77qmcaOVy/qrCOjYtrM/nT+GXoORK9O9aJ7cvEq7tydbnK3fbn5
	 Q9kAAojkchnHoRy6NLQraSWGKE1p8H4KwHOYAPBNV5aprc5UrDSkdfvgoUq2cgJ5w4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iu27cgWI;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11505606A33F
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 00:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11505606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iu27cgWI
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2630046b3a.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 16:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690277; x=1797295077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkdynoazTWwOVXlK6AmcVb/Jt5Ll7sAJF1MUOeOr3GM=;
        b=iu27cgWIEOgcVmDO0aeCAlr8Xn9qZew29zCLk395wzXFiqwZhaLZCIOpxxpYEbhnwI
         Wk2fecgDKE8t+o993UOWdbrWlwTZMiHrzc41kjrWOR49vAVcgt46RTV5b+x40759eR+l
         EaGmoltmWp/yjS/3JC7naGXB0Dq4TJJt4Sd/WKigrHf9Aj5SqNjUCf4wTT6q1hB6aly7
         ePqX48zigroUwyGhDJTV6vCMJe1Qm9WdpSphIcOgWsq9AckKl4+kzFvbXZ2ASNZxh35r
         Znt/J9lRUzi4u1pWeMiR3sXgrHu/Z6Fv3kwQ64gaCor21ofQTRDxFgpg6cwLu7LOZg1Y
         Xo5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690277; x=1797295077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TkdynoazTWwOVXlK6AmcVb/Jt5Ll7sAJF1MUOeOr3GM=;
        b=26VTZOm8FRcTsVDFzoQM4S7C4/hEvFBETubAg1JBUBfthvXOXP5NumGSBEjyC/SFGc
         hQU2ZgaPzL+AdBpsNjz2fwzzXjdobF4SxjbjwdJ0T3C82XIcibJMVpbYecGOYfsRbdF5
         BB4JnwOM3Fta1W6nyiEVSt6FpbCSYxEtJ4kRCiRXGDJd7IwAhVchxoDDae0veFP/7An6
         mvpmCxcUyH0HAqyERqeDn5ZrdUnU0oUZoi/TYDlivSH+dQz8Wi0cZr17yFSURAmov9lR
         tE2PryxAZ1756MvgnMsLvNbP//gAfOrx5oQJeJAi8FK9yOsSbKrzoAdAQ1MRxjAK3XCl
         k89A==
X-Forwarded-Encrypted: i=1; AL+hErGsnVqxkkN+8948AZH6sjm03bMQhFOz8SQwYz/+QxrF0D5NiMsqBILxYgnb1Ny4dznSjzsBeJWJvA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+M3xS0adY10oerIiI9D+XwigFMq0KaOBJu7TyQyAcZPXq+V/xH
	uZYlPTju+LGhkGK7VJEF09Yz6NNUsk73jhJgiTxrrfk8VLColRPV0XYh
X-Gm-Gg: AZFdTZfa2bU0DWmDThS6F6w5InP9/m0CA1V8G/w9HUICOXR+/p3tUc2bcguyQFMMXfw
	RRo6Q/ydmJMFdhAMTzUHtCOKrpdIJly1R14EJ4ID20dR8x7hhSzf2gBlGNWdvwCai8NhwnHx1+V
	b0aJyr4r4HFLG7SUIwLAw6vk+wC8goNhtJmAxa/4M1iwc4bYow/pKN2qLFyHT0Ue+McKOIKaWNN
	2Z3G3JWFr2V9I4CQ9ReGg6MXaozC7nt6wBLjJ/D6RP6lF/lTx0yrKnt0NALUYLOAKh822RoTJGg
	PxkQQNCy2gxllDAcJBgKhegbmo8P4s+G0d3qZaEjDa5mzrQBECHsuTBZIMDm4cB6lQMQ3CtWdcA
	/urUk57UNrlTv4UnySYVVPyK3P1YyhJRl4GmqMxluAdiUK6VNLokGMDtDkqeBq/wohxFDkR37kM
	jw8uYn7mKkUxgvnBczqd3yvf8avY33WE97GiGzXoWMxclFZawPJzqrMw3LiOvULVVsvUgufzfRe
	YsbuV0BUu3YoRxkYy6cFAJAqjjDtqBBoMC2ej4xXttChamin3llfofWJsbu92G8WiKMc5Gak243
	gl1uBxeBFcb9HVm7t25S4k/DxBubPVXkfUwpt9z+eVNR/topBL3VquYdx5Zkqj3YOjClxw==
X-Received: by 2002:a05:6a00:1391:b0:8e2:78ae:80dd with SMTP id d2e1a72fcca58-8e278ae826emr3409284b3a.3.1796690277304;
        Mon, 07 Dec 2026 16:37:57 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm2294450b3a.32.2026.12.07.16.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:37:56 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] power: supply: adc-battery-helper: Initialise work before psy registration
Date: Tue,  8 Dec 2026 08:37:17 +0800
Message-ID: <20261208003717.575670-2-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208003717.575670-1-ericyunlinchiang@gmail.com>
References: <20261208003717.575670-1-ericyunlinchiang@gmail.com>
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

adc_battery_helper_init() is documented to be called after registering
the power supply, but it sets up what the power supply callbacks use.
A supplier change in between makes external_power_changed() queue an
uninitialised work, and a get_property() in between takes an
uninitialised mutex and calls a NULL get_voltage_and_current_now(). On
detach devres releases in reverse order, so the work is cancelled while
the power supply is still registered, and a late supplier change can
queue it again to run after the driver data has been freed.

Split the helper. adc_battery_helper_init() now takes the device, sets
up the callback, lock and work, and is called before registering the
power supply. The new adc_battery_helper_start() takes the registered
power supply, checks its battery info and starts polling. init() leaves
the work disabled and start() enables it once help->psy is set, so a
supplier change before start() cannot run the work with a NULL psy;
start() polls right away, so the dropped event loses nothing. Convert both
users; ug3105_battery used this order before it switched to the helper.
external_power_changed() now takes the device from its own psy argument,
since help->psy is only set by adc_battery_helper_start().

Fixes: 6a93f5433397 ("power: supply: Add adc-battery-helper")
Fixes: dcf1e7b73797 ("power: supply: ug3105_battery: Switch to adc-battery-helper")
Fixes: 8c5795fe5527 ("power: supply: Add new Intel Dollar Cove TI battery driver")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Hans, this follows your review of the devm-helpers change [1]. I kept
the API change small: the existing init moves before registration and
loses the psy argument, and the psy-dependent part becomes a new call.
I also considered keeping adc_battery_helper_init() where it is and
adding an early call for just the lock and work, but get_property() can
run before init too and needs get_voltage_and_current_now(), so the
early call would have taken most of init's arguments anyway. With the
signature change, a caller still using the old order fails to build
instead of silently keeping it.

Tested: built with allmodconfig W=1 for x86_64 (all three files) and
ARM (adc-battery-helper and ug3105_battery; intel_dc_ti_battery is x86
only), no new warnings. Not tested on hardware.

[1] https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/power/supply/adc-battery-helper.c  | 31 +++++++++++++++-------
 drivers/power/supply/adc-battery-helper.h  |  4 ++-
 drivers/power/supply/intel_dc_ti_battery.c | 10 ++++---
 drivers/power/supply/ug3105_battery.c      |  8 ++++--
 4 files changed, 38 insertions(+), 15 deletions(-)

diff --git a/drivers/power/supply/adc-battery-helper.c b/drivers/power/supply/adc-battery-helper.c
index 6e0f5b6d7..8cad8ca3f 100644
--- a/drivers/power/supply/adc-battery-helper.c
+++ b/drivers/power/supply/adc-battery-helper.c
@@ -34,8 +34,10 @@
  *    the battery driver's data struct.
  * 2. Use adc_battery_helper_props[] or add the above properties to
  *    the list of properties in power_supply_desc
- * 3. Call adc_battery_helper_init() after registering the power_supply and
- *    before returning from the probe() function
+ * 3. Call adc_battery_helper_init() before registering the power_supply and
+ *    adc_battery_helper_start() after registering it, before returning from
+ *    the probe() function. Until adc_battery_helper_start() the work is
+ *    disabled; external_power_changed() calls before then do not queue it
  * 4. Use adc_battery_helper_get_prop() as the power-supply's get_property()
  *    method, or call it for the above properties.
  * 5. Use adc_battery_helper_external_power_changed() as the power-supply's
@@ -43,8 +45,8 @@
  * 6. Use adc_battery_helper_[suspend|resume]() as suspend-resume methods or
  *    call them from the driver's suspend-resume methods.
  *
- * The provided get_voltage_and_current_now() method will be called by this
- * helper at adc_battery_helper_init() time and later.
+ * The provided get_voltage_and_current_now() method may be called by this
+ * helper as soon as the power_supply is registered.
  *
  * Copyright (c) 2021-2025 Hans de Goede <hansg@kernel.org>
  */
@@ -250,7 +252,7 @@ void adc_battery_helper_external_power_changed(struct power_supply *psy)
 {
 	struct adc_battery_helper *help = power_supply_get_drvdata(psy);
 
-	dev_dbg(help->psy->dev.parent, "external power changed\n");
+	dev_dbg(psy->dev.parent, "external power changed\n");
 	mod_delayed_work(system_percpu_wq, &help->work, SETTLE_TIME);
 }
 EXPORT_SYMBOL_GPL(adc_battery_helper_external_power_changed);
@@ -264,14 +266,12 @@ static void adc_battery_helper_start_work(struct adc_battery_helper *help)
 	flush_delayed_work(&help->work);
 }
 
-int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply *psy,
+int adc_battery_helper_init(struct adc_battery_helper *help, struct device *dev,
 			    adc_battery_helper_get_func get_voltage_and_current_now,
 			    struct gpio_desc *charge_finished_gpio)
 {
-	struct device *dev = psy->dev.parent;
 	int ret;
 
-	help->psy = psy;
 	help->get_voltage_and_current_now = get_voltage_and_current_now;
 	help->charge_finished = charge_finished_gpio;
 
@@ -283,6 +283,18 @@ int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply
 	if (ret)
 		return ret;
 
+	/* The work needs help->psy, adc_battery_helper_start() enables it */
+	disable_delayed_work(&help->work);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(adc_battery_helper_init);
+
+int adc_battery_helper_start(struct adc_battery_helper *help, struct power_supply *psy)
+{
+	struct device *dev = psy->dev.parent;
+
+	help->psy = psy;
+
 	if (!help->psy->battery_info ||
 	    help->psy->battery_info->factory_internal_resistance_uohm == -EINVAL ||
 	    help->psy->battery_info->constant_charge_voltage_max_uv == -EINVAL ||
@@ -299,10 +311,11 @@ int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply
 	help->intern_res_avg_index = 1;
 	help->intern_res_poll_count = 1;
 
+	enable_delayed_work(&help->work);
 	adc_battery_helper_start_work(help);
 	return 0;
 }
-EXPORT_SYMBOL_GPL(adc_battery_helper_init);
+EXPORT_SYMBOL_GPL(adc_battery_helper_start);
 
 int adc_battery_helper_suspend(struct device *dev)
 {
diff --git a/drivers/power/supply/adc-battery-helper.h b/drivers/power/supply/adc-battery-helper.h
index 4e42181c8..37ef2f2c9 100644
--- a/drivers/power/supply/adc-battery-helper.h
+++ b/drivers/power/supply/adc-battery-helper.h
@@ -10,6 +10,7 @@
 
 #define ADC_BAT_HELPER_MOV_AVG_WINDOW_SIZE		8
 
+struct device;
 struct power_supply;
 struct gpio_desc;
 
@@ -45,9 +46,10 @@ extern const enum power_supply_property adc_battery_helper_properties[];
 /* Must be const cannot be an external. Asserted in adc-battery-helper.c */
 #define ADC_HELPER_NUM_PROPERTIES 7
 
-int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply *psy,
+int adc_battery_helper_init(struct adc_battery_helper *help, struct device *dev,
 			    adc_battery_helper_get_func get_voltage_and_current_now,
 			    struct gpio_desc *charge_finished_gpio);
+int adc_battery_helper_start(struct adc_battery_helper *help, struct power_supply *psy);
 /*
  * The below functions can be directly used as power-supply / suspend-resume
  * callbacks. They cast the power_supply_get_drvdata() / dev_get_drvdata() data
diff --git a/drivers/power/supply/intel_dc_ti_battery.c b/drivers/power/supply/intel_dc_ti_battery.c
index 5414e8ea4..405aba95e 100644
--- a/drivers/power/supply/intel_dc_ti_battery.c
+++ b/drivers/power/supply/intel_dc_ti_battery.c
@@ -363,14 +363,18 @@ static int dc_ti_battery_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, chip);
 
+	ret = adc_battery_helper_init(&chip->helper, dev,
+				      dc_ti_battery_get_voltage_and_current_now,
+				      charge_finished);
+	if (ret)
+		return ret;
+
 	psy_cfg.drv_data = chip;
 	chip->psy = devm_power_supply_register(dev, &dc_ti_battery_psy_desc, &psy_cfg);
 	if (IS_ERR(chip->psy))
 		return PTR_ERR(chip->psy);
 
-	return adc_battery_helper_init(&chip->helper, chip->psy,
-				       dc_ti_battery_get_voltage_and_current_now,
-				       charge_finished);
+	return adc_battery_helper_start(&chip->helper, chip->psy);
 }
 
 static DEFINE_RUNTIME_DEV_PM_OPS(dc_ti_battery_pm_ops, adc_battery_helper_suspend,
diff --git a/drivers/power/supply/ug3105_battery.c b/drivers/power/supply/ug3105_battery.c
index ff29a3ab6..6eebfb0b1 100644
--- a/drivers/power/supply/ug3105_battery.c
+++ b/drivers/power/supply/ug3105_battery.c
@@ -152,6 +152,11 @@ static int ug3105_probe(struct i2c_client *client)
 	/* Datasheet says 8.1 uV per unit for the current ADC */
 	chip->ua_per_unit = 8100000 / curr_sense_res_uohm;
 
+	ret = adc_battery_helper_init(&chip->helper, dev,
+				      ug3105_get_voltage_and_current_now, NULL);
+	if (ret)
+		goto stop;
+
 	psy_cfg.drv_data = chip;
 	chip->psy = devm_power_supply_register(dev, &ug3105_psy_desc, &psy_cfg);
 	if (IS_ERR(chip->psy)) {
@@ -159,8 +164,7 @@ static int ug3105_probe(struct i2c_client *client)
 		goto stop;
 	}
 
-	ret = adc_battery_helper_init(&chip->helper, chip->psy,
-				      ug3105_get_voltage_and_current_now, NULL);
+	ret = adc_battery_helper_start(&chip->helper, chip->psy);
 	if (ret)
 		goto stop;
 
-- 
2.53.0

