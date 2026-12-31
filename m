Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751564;
	b=WC+UClg0gZkZh8GlHk0tuhOY6J1hs5MpLMyYuCNhe6u95Wq4WHBJODk0skKrm8v8S/SC
	 o/AP2M/zdzlgfNUL2W3aVljPYCxRIqhQUSAoyLXsarSAUIil2OjsJsfxDduN9v6Tgl+A4
	 aDQZ5xOjSarbMbwmwLGLSlsAw+0XPjxS+vOUPPsVdIBgs7S8jyykSgib08FOfOgvYT+D2
	 s5CO4+7lTYyC0DreCXMwzsnHHDpMPX5DuZjjWoqsf/WQKZFv/lqKzyiwLJH2D2cDqh7WN
	 v6lkkbAQWlS/f1bGAvvaArJ3V8deBOVZMW5tzGtSA3JPWWDIfl5l5tbjmcFP3y/W6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0FdAnGIT+wmSjwdDfxE/towodaAcO7J863RCM/lk99U=;
	b=XIlSGKSpTXOVLTwU+e26hrbrWXhYLBm0IYVwiTVAGlWjYGo2WlnDj4MQJAR/+rRro9z6
	 yMjLg5WihJyUSNwt2OiTfHQU5PModkaQZA5R33fKB+s87kIaAXrksDBTgxuwfhZMrZ8M6
	 Vc6fE90LbLZV7KOfVonqjb3yn0ElamiLyxnh0NgoefPiv6QHJJgRPDdyyX5pD6AOmeGbo
	 lCEe11GW23sQBDIJagVjPJVL5MNggKsNV0CNgt1XhD3Hxggbljqwtw0Wt/uESWSjUxwNd
	 lbgqnbwOLosBZixqrJz9aBXH7MHs1C1ANFE9EnydGEBCgW9mY6QCfT056BmjXGoK+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7My+SiQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613E4606A689;
	Thu, 31 Dec 2026 21:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7My+SiQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258B71F000CA;
	Thu, 31 Dec 2026 21:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798751564;
	bh=0FdAnGIT+wmSjwdDfxE/towodaAcO7J863RCM/lk99U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G7My+SiQTbnJRAweTETra+sKK7grtclw14KQgyX523oonibt84qPZDb4s0X6mHQlh
	 TWlFwcJCVdIpayPcFj/AF3GeOv42co/2OV/yFFcRyc8LLycP4Jf7KMT7C0nmr4Dulo
	 x3xfrAHcoEM4maXiRt0QnjOXVgzpJ2ERPRUFIu/ug4kb+Fo5N9SH+dc+I1X663nELC
	 NmV764cza6a42fNM5CqSpuUPVQqo5XOQSAxYwjOAJf/AmLHup/hPrgkUoB35skJS71
	 8/x+O9vyiMYLpLIOLV58IRAcquEwxCjz56V8cyPxk6b+zWU312z/WZc+/tGDuj83jH
	 fEUS+JS/POTpg==
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/4] power: supply: lenovo_yoga_c630_battery: fix deadlock on unit change
Date: Thu, 31 Dec 2026 16:12:37 -0500
Message-ID: <20261231211241.900903-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231211241.900903-1-sashal@kernel.org>
References: <20261231211241.900903-1-sashal@kernel.org>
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

When the EC reports the capacity of the battery in another unit, the
driver unregisters the battery supply and registers it again with
ecbat->lock held. power_supply_unregister() waits for the tasks that
are reading a property of the supply, and they wait for ecbat->lock in
yoga_c630_psy_bat_get_property(). The EC's interrupt thread and every
later reader of the battery or the adapter hang. The refresh sleeps for
100 ms with the lock held before it unregisters, so one read in that
time is enough. In a VM with an emulated EC:

  INFO: task irq/32-yoga_c63:365 blocked for more than 15 seconds.
  Call Trace:
   down_write+0x145/0x180
   power_supply_unregister+0x51/0x130
   yoga_c630_psy_notify+0xcf/0x280 [lenovo_yoga_c630_battery]
   notifier_call_chain+0x114/0x270
   blocking_notifier_call_chain+0x65/0x90
   yoga_c630_ec_thread_intr+0xf7/0x160 [lenovo_yoga_c630]
   irq_thread_fn+0x7e/0xd0
  INFO: task cat:4534 blocked for more than 15 seconds.
  Call Trace:
   __mutex_lock+0x5ea/0x1400
   yoga_c630_psy_bat_get_property+0x91/0xbc0 [lenovo_yoga_c630_battery]
   power_supply_get_property+0x66/0xa0
   power_supply_format_property+0x11b/0x6f0
   dev_attr_show+0x58/0xb0

It is not known whether the EC of a C630 changes the unit at run time.
The driver also sees a change if there is no battery when it is probed
and one that reports mA appears later.

Kernels before commit 9f7f7a859451 ("power_supply: serialize property
access with unregister") hang too, in cancel_work_sync() or in the
removal of the sysfs files.

The probe registers the supply under the same lock. That alone does not
hang, but since that commit lockdep reports the lock order whenever the
driver is loaded.

Drop the lock before the supply is unregistered or registered, as
acpi_battery_refresh() does. ecbat->bat_psy needs no lock: after the
probe only the EC notifier uses it, in the EC's one interrupt thread,
and remove unregisters the notifier first.

Found with slockdep, a static lock-order checker.

Fixes: db9cc848128e ("power: supply: lenovo_yoga_c630_battery: add Lenovo C630 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../power/supply/lenovo_yoga_c630_battery.c   | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/drivers/power/supply/lenovo_yoga_c630_battery.c b/drivers/power/supply/lenovo_yoga_c630_battery.c
index a083e22d3b516..01d356bd538bd 100644
--- a/drivers/power/supply/lenovo_yoga_c630_battery.c
+++ b/drivers/power/supply/lenovo_yoga_c630_battery.c
@@ -22,10 +22,11 @@ struct yoga_c630_psy {
 	struct fwnode_handle *fwnode;
 	struct notifier_block nb;
 
-	/* guards all battery properties and registration of power supplies */
+	/* serializes the EC reads and the updates of the values below */
 	struct mutex lock;
 
 	struct power_supply *adp_psy;
+	/* no lock: after the probe only the EC notifier uses it */
 	struct power_supply *bat_psy;
 
 	unsigned long last_status_update;
@@ -386,16 +387,21 @@ static void yoga_c630_ec_refresh_bat_info(struct yoga_c630_psy *ecbat)
 {
 	bool current_unit;
 
-	guard(mutex)(&ecbat->lock);
-
-	current_unit = ecbat->unit_mA;
+	scoped_guard(mutex, &ecbat->lock) {
+		current_unit = ecbat->unit_mA;
 
-	yoga_c630_psy_update_bat_info(ecbat);
+		yoga_c630_psy_update_bat_info(ecbat);
 
-	if (current_unit != ecbat->unit_mA) {
-		power_supply_unregister(ecbat->bat_psy);
-		yoga_c630_psy_register_bat_psy(ecbat);
+		if (current_unit == ecbat->unit_mA)
+			return;
 	}
+
+	/*
+	 * Not with the lock held: power_supply_unregister() waits for the
+	 * readers of the properties, and they take the lock.
+	 */
+	power_supply_unregister(ecbat->bat_psy);
+	yoga_c630_psy_register_bat_psy(ecbat);
 }
 
 static int yoga_c630_psy_notify(struct notifier_block *nb,
@@ -454,12 +460,12 @@ static int yoga_c630_psy_probe(struct auxiliary_device *adev,
 		ret = yoga_c630_psy_update_bat_info(ecbat);
 		if (ret)
 			goto err_unreg_bat;
-
-		ret = yoga_c630_psy_register_bat_psy(ecbat);
-		if (ret)
-			goto err_unreg_bat;
 	}
 
+	ret = yoga_c630_psy_register_bat_psy(ecbat);
+	if (ret)
+		goto err_unreg_bat;
+
 	ret = yoga_c630_ec_register_notify(ecbat->ec, &ecbat->nb);
 	if (ret)
 		goto err_unreg_bat;
-- 
2.53.0

