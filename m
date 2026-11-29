Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795951730;
	b=o8Ptz+W1Xina/1zsRQ5SO0fR7YqE9lEn6zZvY6bAaM9WdoDJaSA22T20YCmWrj3YrVss
	 +hlb7MeQRMyoAzC9+bdwKFpoSIsAbIYuOMv7HnCn5UtWhmXv+on7CkbnxZ4uBMaG7V/MK
	 ZmfB2m70+HXXBipwzfmIneF3mq7pw56SlUOXxJdJ29kc/ezfKJ1Bk9mQOCEdUbkIFyTcR
	 Eg2LFZmcD2VFfyXAU5BNN4uBMtzEeSu0IqfrYRI0106zl6zTh1B5LQw9hntQKgQ/mtzTP
	 rui0nqIfATUxbZObvaa4pY54YbYuOB/I1VAZxBuPbEPawbmuEOPAB3iC7kaqtApRncA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951730;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HRhGwtTs6JrPjycrexrH26VIV/DWMpl5hvIO6G0xUiU=;
	b=k1XUlgJi7JNxHRqn5eKMFI7Xg4vB9m4vozkjZcISPdCIvTrHSMIBc5mqZeqK+q6YFozi
	 kkdukfGgj2UcAxmySw0v+7nUoJmGnrcLQkJwAgkwY/bek+d5bXJ4W/M8v993g4qB+rOrr
	 QHHKxUxU0aDnnAmz1BAh1zPBR5ZtLmzxPbzF8tOoOZEWPnO1aP266FLbfHFyWxmCSPvAU
	 exseOx4lVrwu/aQxFi+O7u0vTkXDVAaFan1R/T3mOsDtMhR8Y3rcq6USF/Zhfh5QuvdgK
	 gq+/s9LMTYfJXYpMDwXrxA6mvpnypm7QwxAS0vN+AKsDisDwFy0MWzLCju2W0du+BHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQO0Mfh7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BF2606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 11:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQO0Mfh7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795951730;
	b=QfEXprt8fQIQW1T6d2RzzRzVoifhB7scRzz1Cs4SnVMRYfZuZGWvJvwWxUvw/pZTXhbL
	 AEpoJZ60Ip6A2kioHPPU45t0hNH4AoEEZYTg2vWsyW+hfrKjqnHTLVKmPyuHomqXplyKX
	 F8yfTweRC4u3AflEeCKJ45XHyn0TOGMgS5AXbI0Kl87XR7HLxq9UntUMNMPYdZ7GXEUgO
	 xKwXHA+q8ICb2dgjc+tkOPskJLOuLAgrGE8Kr+L9K2BhQATDSeq4B0jA0lENFAfydguLX
	 KqexMLSiwzEioBQfCbaWYOhck/LSu/wxAWMYnEv+zjaLCeaNqwR1LFRBKGPaIBeijkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795951730;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HRhGwtTs6JrPjycrexrH26VIV/DWMpl5hvIO6G0xUiU=;
	b=mpcy2icVgiCS6BCa/X1TP5njwqAIsmmkPN8BuJpCd6dR9eGTecb0PP+f1tpP/mra3W15
	 2WnyhmmGi7CyIf8t5ymv+mn/+FARVCxHt+lgPb563nlBROd9FLC06sg3ePh7I1n/a266G
	 59QPX/+QYghBcEFPpOjAxIo8TqJouhKSlUSvT3Og2VlHcG3rYCGWCBzaDE6FQ97f/mduJ
	 woFUaYXkcub6og193Vm15qq6SjhAszIdQQp6JlWiO6WnU3hQV8aADRk++YK7lz3xr0EAB
	 YpF8eS8uSBPtuWl9M0H21N5UL1qYH2MUkDdTVDccD8COShGtw7G0Uhz2o3P2ybdjcOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2F011F00896;
	Sun, 29 Nov 2026 11:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795951730;
	bh=HRhGwtTs6JrPjycrexrH26VIV/DWMpl5hvIO6G0xUiU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=MQO0Mfh76m2PNsUFz55/8R8uH4NB4B7zDY/XEUnyIieYf8I+VWCt5T2M8/D78VS55
	 14cHP6rpkMcAR3cqaec4+ySAeGXMUdfNXPlv7Uf5k8O48CA5YQNzg0TAyk9ur8Di5u
	 rgrn1gRDoKYCdSeI2vc7WSDRttnGiEm3erwfJ6yQrncbzvCs/FiaO9VCAv/6OoClSX
	 rhjf9hAQhb51wQLif9ti+NwKyoLZwPC05UUqB48Omre5MtEey6QGWxV+XKJkIGUA8C
	 DHanef2CgMeVBPEh8Yf5al+1n412NnDWMhYjwdeyHAgpiJRcZ6uJZOgpODaFwFfPZ8
	 3svbAZRlooTVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1617F4E448;
	Sun, 29 Nov 2026 11:28:49 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 15:28:46 +0400
Subject: [PATCH v2] thermal/drivers/rzg2l: Release the TSU after the
 thermal zone is gone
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
Message-Id: <20261129-s2p-d98-v2-1-a063d752cbe5@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNyw6CMBBFf4XM2hKmPGJd+R+GRR+DjIlAWiAq6
 b9LcenyJOeeu0EgzxTgkm3gaeXA47CDPGVgez3cSbDbGWQhG0SpRJCTcOoskJzD0tS16izs9uS
 p49dRurU/Dot5kJ3TPBk9h3n07+NqxeT9V1cUKIytVNHUpW6K6vo0n0Vzrm2uCdoY4xeTO4zjs
 wAAAA==
X-Change-ID: 20261129-s2p-d98-1edd13b559fc
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-pm@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795951728; l=4006;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=2ej1ESkfIYHC9STWqo5He/ZxvY0UFz5/Zlw1PLcL0hs=;
 b=ouxcJx5K2/pTlAnOOZ1lv+FoFlaHHgkthp4NmYfEQoaqJLWicd5nKsXwOVUkN9SRxT/dgb+rv
 lHOGP8aGZxIBoM51DEAlHNVdvqN+IkddKSD572wmAwXBkv25ZATriXJ
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The thermal zone is registered with devm_thermal_of_zone_register(),
but remove() asserts the TSU reset, drops the runtime PM reference and
disables runtime PM by hand. devres unregisters the zone only after
remove() has returned, so in that window the polling work or a sysfs
read can still call rzg2l_thermal_get_temp() and read TSU_SAD from a
block held in reset. The probe error path does the same after the zone
is registered.

Register the reset and runtime PM teardown as a devres action right
after they are set up, so it runs after the zone is unregistered, and
drop the manual calls from remove() and the error path.

Fixes: 673c68bd4839 ("thermal/drivers: Add TSU driver for RZ/G2L")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
Changes in v2:
- Use dev_err_probe() for the two error messages in probe (Biju Das)
- Link to v1: https://patch.msgid.link/20261129-s2p-d98-v1-1-bc490653a604@mbzuai.ac.ae
---
 drivers/thermal/renesas/rzg2l_thermal.c | 35 +++++++++++++++------------------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/drivers/thermal/renesas/rzg2l_thermal.c b/drivers/thermal/renesas/rzg2l_thermal.c
index 90e2ba378a4b..b83304bab05f 100644
--- a/drivers/thermal/renesas/rzg2l_thermal.c
+++ b/drivers/thermal/renesas/rzg2l_thermal.c
@@ -140,12 +140,12 @@ static int rzg2l_thermal_init(struct rzg2l_thermal_priv *priv)
 				  RZG2L_TSU_SS_TIMEOUT_US);
 }
 
-static void rzg2l_thermal_reset_assert_pm_disable_put(struct platform_device *pdev)
+static void rzg2l_thermal_reset_assert_pm_disable_put(void *data)
 {
-	struct rzg2l_thermal_priv *priv = dev_get_drvdata(&pdev->dev);
+	struct rzg2l_thermal_priv *priv = data;
 
-	pm_runtime_put(&pdev->dev);
-	pm_runtime_disable(&pdev->dev);
+	pm_runtime_put(priv->dev);
+	pm_runtime_disable(priv->dev);
 	reset_control_assert(priv->rstc);
 }
 
@@ -154,7 +154,6 @@ static void rzg2l_thermal_remove(struct platform_device *pdev)
 	struct rzg2l_thermal_priv *priv = dev_get_drvdata(&pdev->dev);
 
 	thermal_remove_hwmon_sysfs(priv->zone);
-	rzg2l_thermal_reset_assert_pm_disable_put(pdev);
 }
 
 static int rzg2l_thermal_probe(struct platform_device *pdev)
@@ -185,6 +184,12 @@ static int rzg2l_thermal_probe(struct platform_device *pdev)
 	pm_runtime_enable(dev);
 	pm_runtime_get_sync(dev);
 
+	ret = devm_add_action_or_reset(dev,
+				       rzg2l_thermal_reset_assert_pm_disable_put,
+				       priv);
+	if (ret)
+		return ret;
+
 	priv->calib0 = rzg2l_thermal_read(priv, OTPTSUTRIM_REG(0));
 	if (priv->calib0 & OTPTSUTRIM_EN_MASK)
 		priv->calib0 &= OTPTSUTRIM_MASK;
@@ -199,32 +204,24 @@ static int rzg2l_thermal_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, priv);
 	ret = rzg2l_thermal_init(priv);
-	if (ret) {
-		dev_err(dev, "Failed to start TSU");
-		goto err;
-	}
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to start TSU\n");
 
 	zone = devm_thermal_of_zone_register(dev, 0, priv,
 					     &rzg2l_tz_of_ops);
-	if (IS_ERR(zone)) {
-		dev_err(dev, "Can't register thermal zone");
-		ret = PTR_ERR(zone);
-		goto err;
-	}
+	if (IS_ERR(zone))
+		return dev_err_probe(dev, PTR_ERR(zone),
+				     "Can't register thermal zone\n");
 
 	priv->zone = zone;
 	ret = thermal_add_hwmon_sysfs(priv->zone);
 	if (ret)
-		goto err;
+		return ret;
 
 	dev_dbg(dev, "TSU probed with %s calibration values",
 		rzg2l_thermal_read(priv, OTPTSUTRIM_REG(0)) ?  "hw" : "sw");
 
 	return 0;
-
-err:
-	rzg2l_thermal_reset_assert_pm_disable_put(pdev);
-	return ret;
 }
 
 static const struct of_device_id rzg2l_thermal_dt_ids[] = {

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d98-1edd13b559fc

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


