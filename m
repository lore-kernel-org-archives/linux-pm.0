Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903816;
	b=QQsdEGoWDl85146cL0Sds6ImH+EXCpsdfMdA5FYFC6vl56KXAYNI7+gf3P9g+v4+dVsH
	 H8asH+EqsJdH/yLwqKputTBBHzEVSay/DxJhTTl/O3si6ZaAwzCY0jDepn4z85zxEOQPr
	 AY+qKqCzoRul+L/dz47y+Ps5fxsI5kUDsEtR2GIfuz02XxxyHTMY207ULF/a4qAXxogN+
	 GiIzx1ReG+/HZWirqzvTaM6HU1Mbk68ZgDZeaQJV1jrgMjVKEsOZ18RbacK/Up8ftaUv0
	 Wz7ry5liqyRrrJTGsaaVL7UKei41LXoRvWfeApoZCclopzumxZ9Aj+la7P8Vw4SOPLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903816;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=m8SCT+K+aOdANjkUiXuo4OfTUT3cUwEk05c9jDyY1fk=;
	b=nn5h06IyzwklNH4Jga9H4ssgS/PEK21WqjacG7Np2V0xWHhhRlNXUA4VBd+7PvLav84s
	 FDq265M+IfxgjkwUYlK3dxJs6/0HhFpgGD5NNasB5fIuG/iIkfK1fwFxSeFDRqlZ5VKVO
	 uPZaZi2hKwL5ADXC3vAUFmryXBZ75Q4+dyIgD4MvxmFesaDctVMn4A8cxnKSHKlwSDW7X
	 kU0u/GC508Qy8AEe8WzcxnP0mTZACVH3fVgwInNVEIa32jLiilQy4hslbEyu/SNWqAKrW
	 ZnKAzxuM5fN8Z30UVr8m3muLeujluzjGfKF9Iree9NXltGWlMif2ZJ7vuTCwMFpldZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2jBQApA+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Co4dwWw8;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB953606A684
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB953606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2jBQApA+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Co4dwWw8
Date: Thu, 10 Dec 2026 11:56:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903814;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m8SCT+K+aOdANjkUiXuo4OfTUT3cUwEk05c9jDyY1fk=;
	b=2jBQApA+tuEf7Uh5fVbGFFaSAKUZgt9WUY/ZF/o3eBiIQ7fe8JANJRghKOaiX4EaHVhcOv
	vm4ryhUsTE44X7kGCfyGi2ofF34zJNUU/+2UP6EeusWmzwew9HFolEaFl5L/f6PQOwQMTF
	NM466nPo+NfH7x/ZqHkOh/a/DjQNVd5WH07U2ilPaOzVMxAlzYFXHHmGYnYj7ZszXdigrd
	w707CG31lHb4ghwalrJFoy8R7/t1vV6nxMl9RIt6FktqUVI3dn1aO5r3Ma9DrnAXSiqy44
	efIeJiKDx6lY7Nb1jjL8QyD9OW7fA1NBy+N4Cl+exX845UUHlqQisG/SZ3QVVg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903814;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m8SCT+K+aOdANjkUiXuo4OfTUT3cUwEk05c9jDyY1fk=;
	b=Co4dwWw8wY8Dj7qqZ+MYZpQ2V3c3lmgajF9l+9aFt6pkGddByW4tbEuGXkAYDvoMJI0ESk
	M0ZPP5Tb2LDXpBAw==
From: "thermal-bot for Arina Kharlamova" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/broadcom: Unmap PVTMON
 after the zone is gone
Cc: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261201-s2p-d96-v1-1-1237c7eeb3e7@mbzuai.ac.ae>
References: <20261201-s2p-d96-v1-1-1237c7eeb3e7@mbzuai.ac.ae>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690381278.2286038.6730628964827982407.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     250c2b2aeeb17b2c630f8e790ffd675c5b1c3b96
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//250c2b2aeeb17b2c630f8e790ffd675c5b1c3b96
Author:        Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
AuthorDate:    Tue, 01 Dec 2026 02:56:54 +04:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 19:29:02 +01:00

thermal/drivers/broadcom: Unmap PVTMON after the zone is gone

The thermal zone is registered with devm_thermal_of_zone_register(),
so it is unregistered only after ns_thermal_remove() has unmapped the
PVTMON registers. Until then a polling or sysfs temperature read calls
ns_thermal_get_temp(), which reads the unmapped address.

Unmap the registers from a devm action registered before the zone, and
drop the remove callback.

Fixes: a94cb7eeecc4 ("thermal: broadcom: add Northstar thermal driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261201-s2p-d96-v1-1-1237c7eeb3e7@mbzuai.ac.ae
---
 drivers/thermal/broadcom/ns-thermal.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/drivers/thermal/broadcom/ns-thermal.c b/drivers/thermal/broadcom=
/ns-thermal.c
index 8b5b32f..b18b67e 100644
--- a/drivers/thermal/broadcom/ns-thermal.c
+++ b/drivers/thermal/broadcom/ns-thermal.c
@@ -42,36 +42,36 @@ static const struct thermal_zone_device_ops ns_thermal_op=
s =3D {
 	.get_temp =3D ns_thermal_get_temp,
 };
=20
+static void ns_thermal_iounmap(void *data)
+{
+	iounmap((void __force __iomem *)data);
+}
+
 static int ns_thermal_probe(struct platform_device *pdev)
 {
 	struct device *dev =3D &pdev->dev;
 	struct thermal_zone_device *tz;
 	void __iomem *pvtmon;
+	int ret;
=20
 	pvtmon =3D of_iomap(dev_of_node(dev), 0);
 	if (WARN_ON(!pvtmon))
 		return -ENOENT;
=20
+	ret =3D devm_add_action_or_reset(dev, ns_thermal_iounmap,
+				       (void __force *)pvtmon);
+	if (ret)
+		return ret;
+
 	tz =3D devm_thermal_of_zone_register(dev, 0,
 					   pvtmon,
 					   &ns_thermal_ops);
-	if (IS_ERR(tz)) {
-		iounmap(pvtmon);
+	if (IS_ERR(tz))
 		return PTR_ERR(tz);
-	}
-
-	platform_set_drvdata(pdev, pvtmon);
=20
 	return 0;
 }
=20
-static void ns_thermal_remove(struct platform_device *pdev)
-{
-	void __iomem *pvtmon =3D platform_get_drvdata(pdev);
-
-	iounmap(pvtmon);
-}
-
 static const struct of_device_id ns_thermal_of_match[] =3D {
 	{ .compatible =3D "brcm,ns-thermal", },
 	{},
@@ -80,7 +80,6 @@ MODULE_DEVICE_TABLE(of, ns_thermal_of_match);
=20
 static struct platform_driver ns_thermal_driver =3D {
 	.probe		=3D ns_thermal_probe,
-	.remove		=3D ns_thermal_remove,
 	.driver =3D {
 		.name =3D "ns-thermal",
 		.of_match_table =3D ns_thermal_of_match,
