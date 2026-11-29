Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937487;
	b=rPeiGkWbNGFHGw0FLaDngdCTevWIzhxyLEG1fq7f2IVRwYlxXZjakdWBiOo7r6sXxRK3
	 vRZK3Eyr2q0KAkdmbhaYJJ28RF1EEFzxO18Nfnapjg/QieofFrbGkCaBEUCR7ivW9t78z
	 d6yHPIHtpolt9/DBWZ2h06LfyZ0yWJp/yNf70O39oO2h/l53YvG8PSj4T4vdaMzhxT1W5
	 IKOxv3VP9z9WgUNRF4aPRYkAu0BWdokaV/0AsTsE9L5zPoohMV8tMhpyjH1z7Hr5n39b5
	 6dJ9RRYbofJozc6oQZEnNysN/lqJ/c0TsxwPbxX/w7Fl6qOkFhbBrRR5+Pi4oqZonxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937487;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=so+qyFWPUr/4V9TZpRSwQnIoT4Dg1ePRQUYO26Yly+g=;
	b=xSNrvwqv1McKduwCNbh6UASyzDzgZcbECP86Z04xz5hOGmWOTS82RsoXHLtmpcA+02X0
	 jxKjKibGbqf9fOWBE6JX5EZm0HZRoRZ6xoQ8VxyYAAnbpvBQflVt/Hrfh2oSDjpdXJnn5
	 B39cki9mIWBrD4k6zRt+275UlHmWV08cesBRXkw3hUIgkX9afWC+nwN6DY9v13IlzXOzF
	 +2HEXJK3fHHl964XLiA+gWQkLhD8C7bTk8kcwjNXsF7DMExJEUpNusOMJFrlGIsuNqiYm
	 QZrvQt24pVJgkjVRVtgeePVAhWYvjn/4UN6+TDHg9V8sbcfimSpOAhHYRTtl8KWzgqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gn1a7uIm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC75606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 07:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gn1a7uIm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937487;
	b=Qpp8sPFSE2I/bV48P49+NtEe/1aRoDfScvGZ9hGq9XaY7YyndWswG0arIcoxndzPwl9V
	 iqJwK/lh8MST2deWBU36PSxJpIb3aLAHE1/Eotk2U25IDkDEBYXJdFxMylKtY85PRRlZl
	 SdMEgMMKNJNeAHkNWK6ZZgFeySldIVV8X1gJQfRIyV2rTAf5Y+Zj/+G8x2JOLL24v6ouC
	 2wTd53HWZN2Kruntz8aTH7J9F5Cy2zKbxUCR9m0qBM/46IDmyp7IDHa1RM/4o5fEf1n/I
	 4XKxADUVptCi2ZsFgLThqWa6YlFQGsSOqwodrgyxOkpTqnsroBJ8ILa4vIqLl07MtRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937487;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=so+qyFWPUr/4V9TZpRSwQnIoT4Dg1ePRQUYO26Yly+g=;
	b=VUfkpJwt8MUwtSx9UsOfG6F7947Rvq5yF7Xhgr+WSuULtKb94rnncH9G/xyyxKkawYTz
	 8GmQ+L+lbWdHmIr3QkcmjvL/GUJfvTh8A6pW8YSI1wz7lgiiYLu+2cEYWw0vfu4t3uBci
	 ogM1qqaKsuE7NO88l/mRvwBiZZNDSSuXqt8kFmLpDXkCf1i02AU15er2d2AbEwX6hFbGS
	 gTZHVmJ4gt14Thw5rfMLrl1hnIbQNXeQwLhv7ftTUXg3t9U++v8Ws4TWycpn0CyyyUbkN
	 Pem0+OTv1C1D0IIniYtAR7YiHryI9PcLZJqMMwZfw/FTlShJEHc5ZxZIqqSkVwvLB2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CDE11F00925;
	Sun, 29 Nov 2026 07:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937487;
	bh=so+qyFWPUr/4V9TZpRSwQnIoT4Dg1ePRQUYO26Yly+g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Gn1a7uImeGruU0jd6r6iKo0ciZY/aHIqTxqeibqk2rJH+0mGopZLaRBO6heSYoTCl
	 jYq5VPKUH/AqlfbnhmsykhSq1fW2gGULfi7ZeuJj4UjowHen+AfDJnLd9AjT1WOTy2
	 1Lbh61EHDAnD4AopGOKyM7eAfg6DwVHc2dc7Y+hM4M4lLjE2jfX56WVRDcSo2CYHtX
	 zXr2IG60RHQL7U3McZ5WH8ZInmAV7rRSvOeoZR4QR4YfQoZwCZRuJZyw7HGBuJWVzt
	 YWWVRmdnc3VPrX8DLCQhzN9D7tL4ls5myfklkpZ8AX0qRfQ93cgdFqLM/DEt46mA1f
	 TFu6SvIOC3umA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AECAB4E388;
	Sun, 29 Nov 2026 07:31:20 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:31:18 +0400
Subject: [PATCH] thermal/drivers/rzg2l: Release the TSU after the thermal
 zone is gone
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
Message-Id: <20261129-s2p-d98-v1-1-bc490653a604@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDUxFaKuIhbaDsYC6SAScXfF8
 kv+9y4QCkwCdXJBoIOFlzkC0wTc2M0DKfbRoDNdImqjRK/Km0oheY+5LQrTO4j1Gqjn83tq2t+
 y24nc9s7hvh/IrMRTawAAAA==
X-Change-ID: 20261129-s2p-d98-1edd13b559fc
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-pm@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937479; l=3638;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=/RPBL1sInF/YK7mHsxWop5bac84oaZraBjPsAAr6RUg=;
 b=7iHqBZyns869JVnGA/Vdr1i7vNb1mMnjLrMTFSwI+Udu1Y3rqinwF15vvdq9DvwoygV1yu/UK
 FHfeH7tB1U9Awg+dxEtjxVrtIqTv/y69U/r8TdgE7jmlhn33sYY4Djm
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
 drivers/thermal/renesas/rzg2l_thermal.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/thermal/renesas/rzg2l_thermal.c b/drivers/thermal/renesas/rzg2l_thermal.c
index 90e2ba378a4b..08441ec4b68e 100644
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
@@ -201,30 +206,25 @@ static int rzg2l_thermal_probe(struct platform_device *pdev)
 	ret = rzg2l_thermal_init(priv);
 	if (ret) {
 		dev_err(dev, "Failed to start TSU");
-		goto err;
+		return ret;
 	}
 
 	zone = devm_thermal_of_zone_register(dev, 0, priv,
 					     &rzg2l_tz_of_ops);
 	if (IS_ERR(zone)) {
 		dev_err(dev, "Can't register thermal zone");
-		ret = PTR_ERR(zone);
-		goto err;
+		return PTR_ERR(zone);
 	}
 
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


