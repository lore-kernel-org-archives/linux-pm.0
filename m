Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751566;
	b=uk4QJ2uipqqNJMnRBZEaOdtz/LIk7mGiZq8TSh4W1m66qMbj70h6RumjBPQHxQzJRHFt
	 583UVcY27AoOEWiDu53YzxvzKSzqjIjxA0IiwOYiWQVHGIzYrw3O06OUCn2LEuuNZfvWN
	 XxtYUl6TvtxkO+LQUd+IMP3JYaE7eDWvsdhRhnruK08gXv9CaJRad8UFn8elElZAn8oII
	 z8hHDoD4Dk9cVuPp6UVIvM2du/TNJnXQm3LosZrtteGw/j3W9qbX9CVWBABfviKQCMYSX
	 Li1i4UdW8L8DwBxuO5Z3GFZrhoNbus+ZUXUOG9UwCDBKFmybYz0p+ek2im5nM+w5KSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DzEp4q/8I1ZKhaSSantBnBXnlwf21u4DNqpOJMdiuEo=;
	b=ZH/UsNSWy1LePsS4jUIMZ191dELujEXgLMu3IRh2gSuAsZXwQBKEqVlwoBdsTgyKhJ1+
	 QD6yLiGYo9h5vp1124Vabp9rdJaD89iUWyWGseAB9ezkwXrLzLXhGPDYe8mQqBqjxPG5h
	 rQ5QJmuXNWbF0fTlEkUsyjWfg5uUJ/Zyjy890Tudq/1XsGOaRasoNVDsYo8QsQizEknn3
	 DCyuoXuTyRPiLRiSIIgmDjumCMCsA8zKk31BdbRDDhtAX97wiVpTYbLgrFtS4vougW5RG
	 EV1aKwjuOmpTa1G5s03jvlNvpvj1QqT4FP88r283oUfvyJmasE0C2cXIteMABfaEztw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ua3GY6+h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922E5606A683;
	Thu, 31 Dec 2026 21:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ua3GY6+h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A0C71F000CA;
	Thu, 31 Dec 2026 21:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798751566;
	bh=DzEp4q/8I1ZKhaSSantBnBXnlwf21u4DNqpOJMdiuEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ua3GY6+hh6KnXiCGeESOVlL5tIfThmQLIz+2TC+9jcWIQ0JSNRS5zozc72Pe8iR+Z
	 fxtYOEj5sbRnCbhfxpBFgucXf0UhjM5eEKENkDX6HNWp4jnzE2DNwPB/Mp8/3T6LXI
	 I2d90Wa5usnP2aWPu16baEqqH5ueDo6yxwza1iu6XSQ7ExEQsThRguB7C9v5NlOKKa
	 wOZQsIZtaSnif4YSWY1tqXlMp6motlr9Fa9vQopEaI7epDnIIxYyX+bSN5O7ApxIjJ
	 oDJXM3aNqmS/9xe3cpkOzGkqjTrkfZWTvyAbgbF2JEcqoK4sjBP1imhclvfOz64rMt
	 BpkzGHeAzz/4g==
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 3/4] power: supply: lenovo_yoga_c630_battery: handle a failed re-registration
Date: Thu, 31 Dec 2026 16:12:39 -0500
Message-ID: <20261231211241.900903-4-sashal@kernel.org>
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

If the battery supply cannot be registered again after a unit change,
ecbat->bat_psy is left as an error pointer. The next battery event
passes it to power_supply_changed(), the next unit change and the
removal of the driver pass it to power_supply_unregister(). With an
emulated EC and an allocation failure injected into the registration,
the next event ends in a general protection fault:

  KASAN: null-ptr-deref in range [0x00000000000005d0-0x00000000000005d7]
  RIP: 0010:do_raw_spin_lock+0x3c/0x260
  Call Trace:
   _raw_spin_lock_irqsave+0x4f/0x60
   power_supply_changed+0x2c/0xc0
   yoga_c630_psy_notify+0x1d2/0x280 [lenovo_yoga_c630_battery]
   notifier_call_chain+0x114/0x270
   blocking_notifier_call_chain+0x65/0x90
   yoga_c630_ec_thread_intr+0xf7/0x160 [lenovo_yoga_c630]

Set the pointer to NULL when the registration fails, skip the supply
where it is used, and try the registration again at the next battery
information event.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: db9cc848128e ("power: supply: lenovo_yoga_c630_battery: add Lenovo C630 driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/power/supply/lenovo_yoga_c630_battery.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/power/supply/lenovo_yoga_c630_battery.c b/drivers/power/supply/lenovo_yoga_c630_battery.c
index 7afc3d6e655ec..c03fd259ed348 100644
--- a/drivers/power/supply/lenovo_yoga_c630_battery.c
+++ b/drivers/power/supply/lenovo_yoga_c630_battery.c
@@ -376,8 +376,11 @@ static int yoga_c630_psy_register_bat_psy(struct yoga_c630_psy *ecbat)
 					       &yoga_c630_psy_bat_psy_desc_mWh,
 					       &bat_cfg);
 	if (IS_ERR(ecbat->bat_psy)) {
+		int ret = PTR_ERR(ecbat->bat_psy);
+
 		dev_err(ecbat->dev, "failed to register battery supply\n");
-		return PTR_ERR(ecbat->bat_psy);
+		ecbat->bat_psy = NULL;
+		return ret;
 	}
 
 	return 0;
@@ -392,7 +395,8 @@ static void yoga_c630_ec_refresh_bat_info(struct yoga_c630_psy *ecbat)
 
 		yoga_c630_psy_update_bat_info(ecbat);
 
-		if (current_unit == ecbat->unit_mA)
+		/* No supply: the last registration failed, try again. */
+		if (ecbat->bat_psy && current_unit == ecbat->unit_mA)
 			return;
 	}
 
@@ -400,7 +404,8 @@ static void yoga_c630_ec_refresh_bat_info(struct yoga_c630_psy *ecbat)
 	 * Not with the lock held: power_supply_unregister() waits for the
 	 * readers of the properties, and they take the lock.
 	 */
-	power_supply_unregister(ecbat->bat_psy);
+	if (ecbat->bat_psy)
+		power_supply_unregister(ecbat->bat_psy);
 	yoga_c630_psy_register_bat_psy(ecbat);
 }
 
@@ -417,7 +422,8 @@ static int yoga_c630_psy_notify(struct notifier_block *nb,
 		power_supply_changed(ecbat->adp_psy);
 		fallthrough;
 	case LENOVO_EC_EVENT_BAT_STATUS:
-		power_supply_changed(ecbat->bat_psy);
+		if (ecbat->bat_psy)
+			power_supply_changed(ecbat->bat_psy);
 		break;
 	}
 
@@ -482,7 +488,8 @@ static void yoga_c630_psy_remove(struct auxiliary_device *adev)
 	struct yoga_c630_psy *ecbat = auxiliary_get_drvdata(adev);
 
 	yoga_c630_ec_unregister_notify(ecbat->ec, &ecbat->nb);
-	power_supply_unregister(ecbat->bat_psy);
+	if (ecbat->bat_psy)
+		power_supply_unregister(ecbat->bat_psy);
 }
 
 static const struct auxiliary_device_id yoga_c630_psy_id_table[] = {
-- 
2.53.0

