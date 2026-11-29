Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937475;
	b=CCYtBAAOpn7PWFqC0+0AGDKbQp+NHkEMQQll6Z56t0Ytx4dkJZV/H2TjmGbrtqnHr5Kq
	 zwLlQePfibHzrVp9g+9/Pye+rZbMlMQ1BZKlswb87eEhr/Pi683ej5SJ11tnQt+dI+dGI
	 k/0hYYsTBdw53b3EYYR7ykU2EkY7GlNAz/sjK0KNhALOJK7cmbNFewnaNV4WF6KphFFZv
	 QJA79WTASQSinPOjkekb8/UPPR0cStKZjEdQuaD70ayrKxPqMGIu+oJukPBZvHGdnb/dt
	 w/hmEoqSleSPspit+axGMrkuu5Y7yOHkVd2nkaqA9ijjm+w/4phkv3g9W0ekDlKU1VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937475;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1EwG0xfUr0pj/ZjxXTbZP1AhMyVLHcP7ztavaQTk6Zs=;
	b=HmzgwZl81bfpzE3Ajez3wM9A/z+5gBXIICOUKFR7DMHFQIIHgo+ctbrYO6hYLCUXqDVb
	 BQBhDhmTdF5uUj3Q36dP/eoddkf50NisIBJrp18xZzCnketbQeP9G2iKnrs7xBbYX1T+P
	 93Xs/cgnsA76NkhgwNkYkopzr/loxyI7LD70VwJNdGmRaC4ZA58ArIpg2Cg0nuJn3gw+0
	 9V+cLs5FKJATlDP4GCbrxZHr2kZj4acWIM2oFHuvm5WxUXesNyHan2LamAZodfgSwgCIT
	 6zjzWeJcIHqexU72UiUBnX3N58LnciWVnvvt2SRSQR67z5GrgOXvcXIgDWdq7bMm4Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0x8JZhj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B33E606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 07:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0x8JZhj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937475;
	b=K0yGJUe32FMS3/febkIHdxqnxFr+BrVyqLSxVzy3hLk+7hiFH3huIcpbnYkWqpE0bcVT
	 Cc3kiMeLCYDst9M8VPqLMvy+wTenuIYGQCyruwQj1heBSC3y9u4ZSp92YzQSfUldZJwQU
	 y8BqiduRuOeus7BZKjVyJLleL/D+WcxRQTMq2igssTjkQxbdNrZHMv2nQNh5w0P3iL78A
	 S/y0C/6Ayg95/8PKHoTdWOI2twP+h+1KErqHpVKZNv7yVTz8V0ZPPb+O7cl8ajxBQypOx
	 LUCz+uL/nyGmc0B6HjYb4i71uBCpBZdhAsxstDjWemWvtmLFlxzJCNlELAsU7PggWJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1EwG0xfUr0pj/ZjxXTbZP1AhMyVLHcP7ztavaQTk6Zs=;
	b=b9khFDyIZ5RI4nrZuy1o3Tx1CaqPm6uKiDZI1iFGYJKpEQ4lJYuiOC/Y2KeLkaAHiBUq
	 NzVgHTfqPpHqjLcsA/aXlTIe67UYu150kGOAIZ6Rz2ge0qgt8qsncCTWZKWF0K31Ixrrf
	 +ToWsZilWF4hw+BuSr1AdBgiT9WsHZjXjO0SRCUYvIoU8CdKq1rK+KAVGpDfrxUGhr8e2
	 /O1obL+oifBeMMB6dO5ccf71QFpUKi2EBZRE2JoYgqGxPU5r5Q/48mFVuOpkqYEx9/Own
	 Y23L0xu5xOaBtUFGfG/VGi4mP8lzQOvrzxKxsb62cRtREJfaM/SS6nW2vwhkt7xbmhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D737A1F0089A;
	Sun, 29 Nov 2026 07:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937475;
	bh=1EwG0xfUr0pj/ZjxXTbZP1AhMyVLHcP7ztavaQTk6Zs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=V0x8JZhj1vvslsW+Rc9pfSsC1dKuQ5ZNhxCP6fo35W7fSyB5GgOleRIa3H+OoHtdJ
	 f8hHKMlpeZuLZJNn+PdUSZGjzxoxFAnVVbQyYGJkTH/Tr+46dY9zvkuZ7YMFm6fKbp
	 py0KXJ6E84o3FSKzb6Xn3rkYh3eN0ZvQ8LKZfnV4h45Hw2xgij7Mci63ecHz0rQZ9s
	 zdHeViJB8Pscvg12HIuC+/J71fllSeCrMRYZP9PdIkYsQUcCEBOTvJ6K1AmitMpF4Y
	 OpbVLQ/lD0K1DqoMIACBgtyo5lpJZkqsucPKn7aW42jFn1TC2a4ZJPDSHnzSl6hG11
	 qW2pjqwhekD1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 633E54E390;
	Sun, 29 Nov 2026 07:31:10 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:31:09 +0400
Subject: [PATCH] thermal/drivers/amlogic: Disable the sensor after the zone
 is gone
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
Message-Id: <20261129-s2p-d95-v1-1-3618c6d48854@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRSqV1FbEoHYwF0kEk0rsrl
 l/yv3cDYyBkqLMbAp7EtC4JMs+gn9wyoiCfDKpQlZTKClab8FYLaQc0pTFeuwpSvQUc6PqemvY
 3H92M/f7OIcYH1xYDhGsAAAA=
X-Change-ID: 20261129-s2p-d95-19fe8388d5a6
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Amit Kucheria <amit.kucheria@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937469; l=2821;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=ilu4f67cwd67PEIeQR4BuPXRB7qhgkfhzQEYZFGdePg=;
 b=ey6wm5E4NvGwrt17e9KTvvlYxKYN6aEIIrNzrhqMmETp1wP5xqlsVRJZqGUmdjqluP+jInTYt
 k2IBgqC/hSkDoNK6btSjMTAUmusmWxJZ+sJi3GUYCLwUsFMrbUMAJo1
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The thermal zone is registered with devm_thermal_of_zone_register(),
so it is unregistered only after amlogic_thermal_remove() has run. The
remove callback disables the sensor and its clocks, and until the
devres release a polling or sysfs temperature read accesses the sensor
registers with the clocks off.

Enable the sensor before the zone is registered and disable it from a
devm action, so that the zone is unregistered first. This also means
the first temperature read at registration sees an enabled sensor.

Fixes: 421eda108e6c ("thermal: amlogic: Add thermal driver to support G12 SoCs")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/thermal/amlogic_thermal.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_thermal.c
index 5f2565d02829..8971c5304e5d 100644
--- a/drivers/thermal/amlogic_thermal.c
+++ b/drivers/thermal/amlogic_thermal.c
@@ -160,6 +160,11 @@ static void amlogic_thermal_disable(struct amlogic_thermal *data)
 	clk_bulk_disable_unprepare(data->num_clks, data->clks);
 }
 
+static void amlogic_thermal_disable_action(void *data)
+{
+	amlogic_thermal_disable(data);
+}
+
 static int amlogic_thermal_get_temp(struct thermal_zone_device *tz, int *temp)
 {
 	unsigned int tval;
@@ -336,6 +341,14 @@ static int amlogic_thermal_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = amlogic_thermal_enable(pdata);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(dev, amlogic_thermal_disable_action, pdata);
+	if (ret)
+		return ret;
+
 	pdata->tzd = devm_thermal_of_zone_register(&pdev->dev,
 						   0,
 						   pdata,
@@ -348,16 +361,7 @@ static int amlogic_thermal_probe(struct platform_device *pdev)
 
 	devm_thermal_add_hwmon_sysfs(&pdev->dev, pdata->tzd);
 
-	ret = amlogic_thermal_enable(pdata);
-
-	return ret;
-}
-
-static void amlogic_thermal_remove(struct platform_device *pdev)
-{
-	struct amlogic_thermal *data = platform_get_drvdata(pdev);
-
-	amlogic_thermal_disable(data);
+	return 0;
 }
 
 static int amlogic_thermal_suspend(struct device *dev)
@@ -387,7 +391,6 @@ static struct platform_driver amlogic_thermal_driver = {
 		.of_match_table = of_amlogic_thermal_match,
 	},
 	.probe = amlogic_thermal_probe,
-	.remove = amlogic_thermal_remove,
 };
 
 module_platform_driver(amlogic_thermal_driver);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d95-19fe8388d5a6

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


