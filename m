Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079421;
	b=YTzecFo9xkjORAJDUhwpP/2jgOr4WTWQr1SGKz/eHdaP/T9Qx/6q3ZPS00oCeD51Swz3
	 MVsfQBTBULO2N3gw5ifShEbxj4OxKFreaoz93BoguPoT7d/JY1w9muF53Qu5OWQMvLJFB
	 KezXmz9GCordLkIH+Z71tIzIemkK3Kxrw9fTgz7Xi12/WYnysXL7NrdSRXgDX/ggmIo1k
	 G/EqGlUGw6NbNkzm7XGmA81MLNhFT8JznrX3IRubMJanRU0Syt/rbNDVX0C10DbfoqbFY
	 MIBJIUImtZFX43Y7Ll2ugW5nSOtuZS+Qe6ldf9e83PeE6d3t3CXQhNHtPUb4p1Bi7ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079421;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7Z+3sqT+Q6ZIuYzInONGEnkohTIqAG+/t2Np8ZeQgEg=;
	b=sw6OSxnxV+e28n4RLDhMZtO+mo1ImHIN3ZzRrjEVXN590RXhWTnJdxFPdsXOt7GC/BGz
	 uhfoyhd+bzhe4hPTyWHl5KkUWnRCF+NE/a1zdkbUO0HlUa6HRMZyQCV835UZGhziYsSzK
	 bsL+DJLOiSC4iurEi4i+84NacV3BOBg6ZoDvAX06Wwl9+CRHWtVpKVIbEqn72d5rW2NWY
	 ahAHQ7RA4SWznAnOxZ2WctZyazuXLwMnx/fjdn+SO2B2WD3B13iWJJCTSZcyk9UTY/8Xf
	 4PkabRHWjvOULZRkAzoJQSEVbWL1i6yQB+aa/EYuOZbo6HRvOVgGfQpRIX/daYU4tsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQcCVy1M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E6C606A31A
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQcCVy1M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079421;
	b=fuD+OPkfxi6/W+1bCUYKAwrrLQGvRsDxy5KNyD6Pc50TCM/Nvw6veUUTCrMOmTlGKU6m
	 0BTPthDL1A8epUB+5JlGXuPNB9U/XK3S3SmE/TZkLBqPjNGlA7XqDAb6+cYCf9TWR15RC
	 k+et+9bu8FXRJICn0rBMD06iIadEzxD9NE/cOTlQV6LPYua+ZgOyroH8+mePgaWqkh6t9
	 UteyWBd4ijHHhwx8TYp3U8Lcrtxc7bYjDFhKou6xRB23iJq36/ImwI7wGkRMsmEw/354I
	 Qpu6Y6cpXD5sukf8vEwN5V057sCMH/MMqAebhdiX5scE/BiVjSACxy0aT7TDNlyAgeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079421;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7Z+3sqT+Q6ZIuYzInONGEnkohTIqAG+/t2Np8ZeQgEg=;
	b=CK+npowdlpOhxp4MkMgrq6TKgGcDMe/ayBqOy83wKdux8xZHsf3ckQrC2izwE13hWMBO
	 W+frqmcsxjQdllFjKKdnGoYhln9Eq2NUhTytLbuXRbEoxHUbiDhIcJ+oeZeeNJ3lLoBXh
	 /fQaH0Rv3DiT3Zsj3TydlLWk1dLfnwFza3tS/XE5k2/wBIa+nZUxu+kBQjodRhBgKoyT3
	 BMdM0LRxYQkyHOz6nkbgedbK3NsvzMWS3X4O/npmoNEDVFiZ54oD3f5nnsT8Q0q+n9icG
	 +Ve1myFBFghlzlRCOaI9mhlA7d2y20exVLdT4TEEl9GfMJB3A9J9D/iiYD6YEmv5Uug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0FD7E1F00897;
	Mon, 30 Nov 2026 22:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079421;
	bh=7Z+3sqT+Q6ZIuYzInONGEnkohTIqAG+/t2Np8ZeQgEg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lQcCVy1MPGcYxLfmJ2Ax78fE1owSulYvDrDVwBZ3/TUuZ07Q8k70dxrIyCeLqsc1a
	 C3w7aw7e5k6e5X4Jc6yiunO2nuqUHLlYIBGXC/2OcObdXBbe2jrFRU+kaHLsSrw1sg
	 LHeWNi8puyyFYeis4oxxm6YsE2sODkyYK5OfY7wtVYGNySWneOxw9jU8Xm1qolKKCN
	 qcp0b05RRwAajFgb01JRtCz3vyC/NR+BbH4hxEHpr2BChUxLud3jV3mqCKBId5kV6u
	 ssWaPf6+XsxDQNBB+O0TeH98tNoDw6iPQ2RQsr+5Rc49gNPTiJ0EgJzYR50qvP0nn3
	 MIHmjV+yjKIMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 91BDC4EACE;
	Mon, 30 Nov 2026 22:56:57 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:56:54 +0400
Subject: [PATCH] thermal/drivers/broadcom: Unmap PVTMON after the zone is
 gone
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
Message-Id: <20261201-s2p-d96-v1-1-1237c7eeb3e7@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBCF4avErBNSRLKrRIvSqaaFiVMRRHfPa
 vnB/94FjImQoSkuSHgQ0xoyZFmAm/swoSCfDapSRkplBasovDXCmXrUvbTOo4Zcx4Qjnd9T2/3
 mfVjQbe8c7vsBjp6aFmsAAAA=
X-Change-ID: 20261129-s2p-d96-c68f4a19cde4
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Jon Mason <jon.mason@broadcom.com>, Eduardo Valentin <edubezval@gmail.com>
Cc: linux-pm@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079416; l=2604;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=q+OMi9CMmthcbwiC3jEvVNWGPrY4hewOBrUWpjsxbV8=;
 b=/8hzJzMNgr4Zs4oy1URqqaLzX9+/iT7f6xZgg96Z0XoPQlKg6h8fLqzX58fGFIFJxSwOq7DKS
 8vlwRDZB5KIBzN4C2QjjB0ejp6eUParVEH9JiLN8OUlJY4cPdrtCQbr
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The thermal zone is registered with devm_thermal_of_zone_register(),
so it is unregistered only after ns_thermal_remove() has unmapped the
PVTMON registers. Until then a polling or sysfs temperature read calls
ns_thermal_get_temp(), which reads the unmapped address.

Unmap the registers from a devm action registered before the zone, and
drop the remove callback.

Fixes: a94cb7eeecc4 ("thermal: broadcom: add Northstar thermal driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/thermal/broadcom/ns-thermal.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/drivers/thermal/broadcom/ns-thermal.c b/drivers/thermal/broadcom/ns-thermal.c
index 8b5b32f749ee..b18b67e14eab 100644
--- a/drivers/thermal/broadcom/ns-thermal.c
+++ b/drivers/thermal/broadcom/ns-thermal.c
@@ -42,36 +42,36 @@ static const struct thermal_zone_device_ops ns_thermal_ops = {
 	.get_temp = ns_thermal_get_temp,
 };
 
+static void ns_thermal_iounmap(void *data)
+{
+	iounmap((void __force __iomem *)data);
+}
+
 static int ns_thermal_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct thermal_zone_device *tz;
 	void __iomem *pvtmon;
+	int ret;
 
 	pvtmon = of_iomap(dev_of_node(dev), 0);
 	if (WARN_ON(!pvtmon))
 		return -ENOENT;
 
+	ret = devm_add_action_or_reset(dev, ns_thermal_iounmap,
+				       (void __force *)pvtmon);
+	if (ret)
+		return ret;
+
 	tz = devm_thermal_of_zone_register(dev, 0,
 					   pvtmon,
 					   &ns_thermal_ops);
-	if (IS_ERR(tz)) {
-		iounmap(pvtmon);
+	if (IS_ERR(tz))
 		return PTR_ERR(tz);
-	}
-
-	platform_set_drvdata(pdev, pvtmon);
 
 	return 0;
 }
 
-static void ns_thermal_remove(struct platform_device *pdev)
-{
-	void __iomem *pvtmon = platform_get_drvdata(pdev);
-
-	iounmap(pvtmon);
-}
-
 static const struct of_device_id ns_thermal_of_match[] = {
 	{ .compatible = "brcm,ns-thermal", },
 	{},
@@ -80,7 +80,6 @@ MODULE_DEVICE_TABLE(of, ns_thermal_of_match);
 
 static struct platform_driver ns_thermal_driver = {
 	.probe		= ns_thermal_probe,
-	.remove		= ns_thermal_remove,
 	.driver = {
 		.name = "ns-thermal",
 		.of_match_table = ns_thermal_of_match,

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d96-c68f4a19cde4

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


