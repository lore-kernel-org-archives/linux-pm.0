Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903821;
	b=SsH2a2sGbH+/daiP5/2lF95xlpTyY2GsLLYjzirhJYtCslLldDRdHzXP+fzxZNRKXfzX
	 n8IUByI6Tz8D2EQ7hvDSvlMzA40PPl/47L2+uXN6/IWLH7nGn8pM/saUUAiX0PzWV+1Xu
	 o/ycxZ1QFvGTv4dgQiybjEsWW77msaZQpZ46/USOP0AXmScJrDHCzkbAOjpijUOVO9Ux1
	 GcVyV9Nh9vPIxhRVg+oUATChxOQ+gVxLtKbecTj+r/8fvJ2uFnnLw0Gc4uQIgBmgI+FSG
	 Km/ViDyCz15lssttoNmNerFejh0c1Kzk7VDqt5iF6D924xNKZJnfKohpJ6xcg4CheXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903821;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=+NPg1RNQmWJ0p1Vf6aQTn0d5ecIWIsBlP/mtSQhn1Ds=;
	b=kyrYz+6qCIRzM1OhXFg6oYZ3PDAWgU3Ty93KnXEm+2QAMDNfGCWr8G8xqfAyNoTiIXwh
	 ZxXLm/GojqYlJ4pBTfX/9noHNxyKThUbmmZXcBcZGew95fvYc1ljtyzwCGjijcK5dONXl
	 +sjh2ivNZR6kOQViW5d9s2dTakRsOGkcJ9+w2bA+cRfPA99nYe1rGK+cC2+8nWZEpzHxg
	 Haettv8GbO1/R2ylBMMcerDf/LM2Lo57OuFvqxpLdpq1vWClmsqRupZeXMYADCRCYaplT
	 mLHRFwElRP3hgZIVjMG1/HmiPb1EoZ60kuhOgZXUneLOlE70ZT//Qe1KWmO34SWtlHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="hS3nU/bL";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=nrDdKMtF;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB28D606A32D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB28D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=hS3nU/bL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=nrDdKMtF
Date: Thu, 10 Dec 2026 11:56:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903819;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+NPg1RNQmWJ0p1Vf6aQTn0d5ecIWIsBlP/mtSQhn1Ds=;
	b=hS3nU/bLWpBrgp08Dv5wxrJnHSCC7zRRkfpzyQtNnGbD1PyIz5sMVdo1OUMpr0GEQ+2MCe
	mjrVFOiCxv1B0bAQQmn1nxw/IIn7nM/pcICfjVIpU/mUMvy6f09qnarSoQAzSlF/qJ5Ghn
	eSgyBE7DC555VTIW+qoL+hfizCl7afERsUQXZNdcfWLdZ1lHtiZSych33adDwl+fPPZQk3
	6ZRUWnoaMmaSFP6/wmfykKY4dF68mZQo2MI9xseWD5p7erGA6rmuIS4F0OWDHtpoFJEEuG
	9NR4vuBZhrKl/WcxR7ivuOcI4m+AqaInCKFTJ9uUY2m+p7oV643RGxfTh8I2AQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903819;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+NPg1RNQmWJ0p1Vf6aQTn0d5ecIWIsBlP/mtSQhn1Ds=;
	b=nrDdKMtF1qMaeGlqtv/1ft0NXmARWBi/uBfvV23W2IwqzmikQ3QeD459MUtixNtAr65ZUL
	rPyvXrIe+Pt1lrAA==
From: "thermal-bot for Arina Kharlamova" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/amlogic: Disable the
 sensor after the zone is gone
Cc: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261129-s2p-d95-v1-1-3618c6d48854@mbzuai.ac.ae>
References: <20261129-s2p-d95-v1-1-3618c6d48854@mbzuai.ac.ae>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690381775.2286038.16039381546918432774.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e0487a1e53449fae07253e75d286726d075a06a7
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e0487a1e53449fae07253e75d286726d075a06a7
Author:        Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
AuthorDate:    Sun, 29 Nov 2026 11:31:09 +04:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 18:07:47 +01:00

thermal/drivers/amlogic: Disable the sensor after the zone is gone

The thermal zone is registered with devm_thermal_of_zone_register(),
so it is unregistered only after amlogic_thermal_remove() has run. The
remove callback disables the sensor and its clocks, and until the
devres release a polling or sysfs temperature read accesses the sensor
registers with the clocks off.

Enable the sensor before the zone is registered and disable it from a
devm action, so that the zone is unregistered first. This also means
the first temperature read at registration sees an enabled sensor.

Fixes: 421eda108e6c ("thermal: amlogic: Add thermal driver to support G12 SoC=
s")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261129-s2p-d95-v1-1-3618c6d48854@mbzuai.ac.ae
---
 drivers/thermal/amlogic_thermal.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_ther=
mal.c
index 5f2565d..8971c53 100644
--- a/drivers/thermal/amlogic_thermal.c
+++ b/drivers/thermal/amlogic_thermal.c
@@ -160,6 +160,11 @@ static void amlogic_thermal_disable(struct amlogic_therm=
al *data)
 	clk_bulk_disable_unprepare(data->num_clks, data->clks);
 }
=20
+static void amlogic_thermal_disable_action(void *data)
+{
+	amlogic_thermal_disable(data);
+}
+
 static int amlogic_thermal_get_temp(struct thermal_zone_device *tz, int *tem=
p)
 {
 	unsigned int tval;
@@ -336,6 +341,14 @@ static int amlogic_thermal_probe(struct platform_device =
*pdev)
 	if (ret)
 		return ret;
=20
+	ret =3D amlogic_thermal_enable(pdata);
+	if (ret)
+		return ret;
+
+	ret =3D devm_add_action_or_reset(dev, amlogic_thermal_disable_action, pdata=
);
+	if (ret)
+		return ret;
+
 	pdata->tzd =3D devm_thermal_of_zone_register(&pdev->dev,
 						   0,
 						   pdata,
@@ -348,16 +361,7 @@ static int amlogic_thermal_probe(struct platform_device =
*pdev)
=20
 	devm_thermal_add_hwmon_sysfs(&pdev->dev, pdata->tzd);
=20
-	ret =3D amlogic_thermal_enable(pdata);
-
-	return ret;
-}
-
-static void amlogic_thermal_remove(struct platform_device *pdev)
-{
-	struct amlogic_thermal *data =3D platform_get_drvdata(pdev);
-
-	amlogic_thermal_disable(data);
+	return 0;
 }
=20
 static int amlogic_thermal_suspend(struct device *dev)
@@ -387,7 +391,6 @@ static struct platform_driver amlogic_thermal_driver =3D {
 		.of_match_table =3D of_amlogic_thermal_match,
 	},
 	.probe =3D amlogic_thermal_probe,
-	.remove =3D amlogic_thermal_remove,
 };
=20
 module_platform_driver(amlogic_thermal_driver);
