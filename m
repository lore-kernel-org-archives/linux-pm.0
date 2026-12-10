Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903819;
	b=b847npnWki7yhhAUj+5K5vJr5kvxwpV6RbJkSVC/0nWQoKmUAT+WJG6Na18nFdqsVmgp
	 p604Jsr+jgwfp4G+fFSEQGebM+w+ktJBY9rdWeT3Qij4irxyvJmdQ2A/DqfGIfiEI/H/6
	 scGXXon8RqHEOiZC8XNS6ktFr51e0hLDn514w4NTaTdgJwrD5Lsdt2X80+7oYbpSoR7rM
	 QYabVxvy2GHH9OWDUGC3pkweeDGBrBCJI19LTuhSwkDP9e9eBSzA0nMuxhRk4qyLWIxvL
	 ms/KdZywGa7pgHbKW7TdI7y//6iJQ1HNrBzyJr/A2GDY/7/CaZ7TT38Bw8vbOLjjNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903819;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=HlvmHGC7L5BJgJG2VbMOsEDTPt//+CkCvtuC0JAfxeA=;
	b=X7W1QdvBz88z9q1ih5tIUCMpwUbL0lSePJBr/mP98SkyWseyzW86tVdC1wQTs5KPSgVs
	 f6S13BinSu3qVNsPlIDOpzqjFN2iFvnuLe5QM3SevnjPxCfd3BcNUFMcnJWBcRv2eSdET
	 0FVtsrCVOwTypEODlHZRl7JARcgrb+nkAfa0GRhl6BtUVOWaAXI44z10iPy0nuGUZsnID
	 hnx6cK92IIUP9L0El4ko8c67aOCc7fPMD4B70Bfjz9pwnYOCVlTK35ovRkzVo0qSnqvMI
	 wVNKByV+DD6o1MFY/N/T+crIYww9GPXdW5E6q0D+rolg3IH+fnhBhir+EGnXlEzJ0oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H4cthhOa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KZK7vi6J;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CCF606A32D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CCF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H4cthhOa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KZK7vi6J
Date: Thu, 10 Dec 2026 11:56:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903816;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HlvmHGC7L5BJgJG2VbMOsEDTPt//+CkCvtuC0JAfxeA=;
	b=H4cthhOay0iRKMH5vStdQ/m2t9igi+uUGhTaF5AQzLm59EWE5aqI8LITc3eXMgKOrqeEvC
	Vbkq8WE9FizVjc84ERLlIAKMVJfuNe2+0NCC9b8MjO4S4SPVCPmrQG24h5HLmw5LhsvpDF
	DEseL/zdiRIC95bCe5dyvzvjBbO88VBkBf7lGyAskpjod+jMMKNUOcSItolZDbJejjOqMO
	suA8xzAFtZwrvL5OuaYVHqHlaHTX7j+fOpW+TJ1D/QaqQP0Eqp7/4V1/BZaVoAz3KDe52C
	SVbTv9i3RW33JA33TxcePBSvCWrU+TzgtNjsl33eXEfz8zu1a6d9pjyhXRky5Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903816;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HlvmHGC7L5BJgJG2VbMOsEDTPt//+CkCvtuC0JAfxeA=;
	b=KZK7vi6JneQBrqpbmy0K4djMBF9Pl2pn9NX541LG2ttmwsD62I7aA920C15qT3H8DnAWM9
	VErWGe1jS9d0w+Cg==
From: "thermal-bot for Arina Kharlamova" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/rzg2l: Release the TSU
 after the thermal zone is gone
Cc: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Biju Das <biju.das.jz@bp.renesas.com>
In-Reply-To: <20261129-s2p-d98-v2-1-a063d752cbe5@mbzuai.ac.ae>
References: <20261129-s2p-d98-v2-1-a063d752cbe5@mbzuai.ac.ae>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690381451.2286038.6664713486962227405.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     1b1de94e2a3bc0b2d6c2bf6b60d17eb6b4c5e971
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//1b1de94e2a3bc0b2d6c2bf6b60d17eb6b4c5e971
Author:        Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
AuthorDate:    Sun, 29 Nov 2026 15:28:46 +04:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 19:21:40 +01:00

thermal/drivers/rzg2l: Release the TSU after the thermal zone is gone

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
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
Link: https://patch.msgid.link/20261129-s2p-d98-v2-1-a063d752cbe5@mbzuai.ac.ae
---
 drivers/thermal/renesas/rzg2l_thermal.c | 35 ++++++++++--------------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/drivers/thermal/renesas/rzg2l_thermal.c b/drivers/thermal/renesa=
s/rzg2l_thermal.c
index 90e2ba3..b83304b 100644
--- a/drivers/thermal/renesas/rzg2l_thermal.c
+++ b/drivers/thermal/renesas/rzg2l_thermal.c
@@ -140,12 +140,12 @@ static int rzg2l_thermal_init(struct rzg2l_thermal_priv=
 *priv)
 				  RZG2L_TSU_SS_TIMEOUT_US);
 }
=20
-static void rzg2l_thermal_reset_assert_pm_disable_put(struct platform_device=
 *pdev)
+static void rzg2l_thermal_reset_assert_pm_disable_put(void *data)
 {
-	struct rzg2l_thermal_priv *priv =3D dev_get_drvdata(&pdev->dev);
+	struct rzg2l_thermal_priv *priv =3D data;
=20
-	pm_runtime_put(&pdev->dev);
-	pm_runtime_disable(&pdev->dev);
+	pm_runtime_put(priv->dev);
+	pm_runtime_disable(priv->dev);
 	reset_control_assert(priv->rstc);
 }
=20
@@ -154,7 +154,6 @@ static void rzg2l_thermal_remove(struct platform_device *=
pdev)
 	struct rzg2l_thermal_priv *priv =3D dev_get_drvdata(&pdev->dev);
=20
 	thermal_remove_hwmon_sysfs(priv->zone);
-	rzg2l_thermal_reset_assert_pm_disable_put(pdev);
 }
=20
 static int rzg2l_thermal_probe(struct platform_device *pdev)
@@ -185,6 +184,12 @@ static int rzg2l_thermal_probe(struct platform_device *p=
dev)
 	pm_runtime_enable(dev);
 	pm_runtime_get_sync(dev);
=20
+	ret =3D devm_add_action_or_reset(dev,
+				       rzg2l_thermal_reset_assert_pm_disable_put,
+				       priv);
+	if (ret)
+		return ret;
+
 	priv->calib0 =3D rzg2l_thermal_read(priv, OTPTSUTRIM_REG(0));
 	if (priv->calib0 & OTPTSUTRIM_EN_MASK)
 		priv->calib0 &=3D OTPTSUTRIM_MASK;
@@ -199,32 +204,24 @@ static int rzg2l_thermal_probe(struct platform_device *=
pdev)
=20
 	platform_set_drvdata(pdev, priv);
 	ret =3D rzg2l_thermal_init(priv);
-	if (ret) {
-		dev_err(dev, "Failed to start TSU");
-		goto err;
-	}
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to start TSU\n");
=20
 	zone =3D devm_thermal_of_zone_register(dev, 0, priv,
 					     &rzg2l_tz_of_ops);
-	if (IS_ERR(zone)) {
-		dev_err(dev, "Can't register thermal zone");
-		ret =3D PTR_ERR(zone);
-		goto err;
-	}
+	if (IS_ERR(zone))
+		return dev_err_probe(dev, PTR_ERR(zone),
+				     "Can't register thermal zone\n");
=20
 	priv->zone =3D zone;
 	ret =3D thermal_add_hwmon_sysfs(priv->zone);
 	if (ret)
-		goto err;
+		return ret;
=20
 	dev_dbg(dev, "TSU probed with %s calibration values",
 		rzg2l_thermal_read(priv, OTPTSUTRIM_REG(0)) ?  "hw" : "sw");
=20
 	return 0;
-
-err:
-	rzg2l_thermal_reset_assert_pm_disable_put(pdev);
-	return ret;
 }
=20
 static const struct of_device_id rzg2l_thermal_dt_ids[] =3D {
