Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903965;
	b=Vrzg66aQJT/dqGqf2Nk93XBTQRX649AeItG2an04wZmk6G5XQI+kW0qU0+BWBsD/H182
	 t8UymTxgaZW9sVppYelwWpxTPOyhwhks7frttSWTlaoMDSNy4ZxYF2z07adK8WoTn+vly
	 NJ3kIRCU/cR7kyd5yMj3APoSM4vMlhqPdqjY3MhsFTPxK2tmRSFtWLpa5Lb4xdBtK5dqI
	 mtUo7axme/OiP1lbFDGz46dcVRlEunJ/5hk9fkcblYnlJohloimd2Tyx3agzgwPTRRsdY
	 8iLLRNWh/kNYs7vN6GTT7oC1/MilmjGe6tt3YGahFpu+U2HXktFd3c2DyUcmHQhEuTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903965;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=dL7To56YM3zWBIPloP+Ml4e7gKLbHJUBdR8a1kcMZzo=;
	b=Y2rsBiMNne3lthZ5J3rzkL+4GHbu6x1kte5LCLjU/GAVxyM9fpCBLMaf9R7FbCklC8NF
	 73oTGxLwsfS583D1pcgtq6n5S9TrPhFXuaXDo3tBlBCOHFGPelTdKWNyJjOpYRUQH/HAY
	 CifkKxoQFEvelEr3UF1nJHANprUImReS9iY0SbeBHmiIJIiLttWceYcc8a70pIE3GZcsN
	 GmGSE9IWQOqtiVZk1RyKI0EUN8IUuWVA15rqsmkP8WFblj1gz5v5NVrzAAyk8YmNmwvB9
	 Bf5Z4LI7koVwVB8UboRUVnp9ejFMwtS+4XyP/zHOwohC7Fj66L4BFy48eW5uCN11tzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BELZVDPZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wGSde481;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F6D606A32D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F6D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BELZVDPZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wGSde481
Date: Thu, 10 Dec 2026 11:59:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903962;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dL7To56YM3zWBIPloP+Ml4e7gKLbHJUBdR8a1kcMZzo=;
	b=BELZVDPZc/VdWcpx9OJG3hV/9p7C6OqdnqeuMKyiUY1blTUbP84ios+qcuUUnxBnCUd+YV
	mR7z/ovgiaDQ39iILkBio9FYhtYqcv0qCQe8fqLg6buSL5vCg3lCQYkEbGTCmY3KhVQyUQ
	+eG1O3cNFiJKD0lPRFDqmhurS2zK7UL74h8s7wtk/0R/mWgECp5Z33ZRsB8QdsstoFRW0f
	ZiAGScJSRw50YnuuHBonLbXaicYDQSU1o0lbP2H2jBLGuBu2jPf1gQyw0x/VKYfgDe/8P5
	LDGlidyevvjbw9gxDrRHKFdfX+K/AQy8J9I5EhA4+CiZleCHTI1R4jWXTSs5Bg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903962;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dL7To56YM3zWBIPloP+Ml4e7gKLbHJUBdR8a1kcMZzo=;
	b=wGSde481vyg0goq1jwEdV+fGGrmKCyXh2R4WW6kc27YY3SDRXrV86/wqlEzmGCktVgVPO9
	0mVy9CHFLl2Y4KCg==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: fan: Stop using driver_data
 pointer from struct acpi_device
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Armin Wolf <W_Armin@gmx.de>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 daniel.lezcano@kernel.org
In-Reply-To: <14143841.uLZWGnKmhe@rafael.j.wysocki>
References: <14143841.uLZWGnKmhe@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690396130.2286038.5271650108914357655.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     2573c1a24ffcbab9ad7ef4f62c60805bf11f7624
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//2573c1a24ffcbab9ad7ef4f62c60805bf11f7624
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Wed, 25 Nov 2026 15:07:30 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 15:15:08 +01:00

ACPI: fan: Stop using driver_data pointer from struct acpi_device

Instead of using the driver_data pointer under struct acpi_device,
make the ACPI fan driver use the driver data under the dev member of
struct acpi_device and clean it up properly on driver removal and on
probe failures.

While at it, unify the code ordering of acpi_fan_delete_attributes()
with the rollback path in acpi_fan_create_attributes().

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Armin Wolf <W_Armin@gmx.de>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/14143841.uLZWGnKmhe@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/fan_attr.c | 20 ++++++++++----------
 drivers/acpi/fan_core.c |  1 -
 2 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/acpi/fan_attr.c b/drivers/acpi/fan_attr.c
index 38403ce..65287ae 100644
--- a/drivers/acpi/fan_attr.c
+++ b/drivers/acpi/fan_attr.c
@@ -65,8 +65,7 @@ static ssize_t show_fan_speed(struct device *dev, struct de=
vice_attribute *attr,
=20
 static ssize_t show_fine_grain_control(struct device *dev, struct device_att=
ribute *attr, char *buf)
 {
-	struct acpi_device *acpi_dev =3D container_of(dev, struct acpi_device, dev);
-	struct acpi_fan *fan =3D acpi_driver_data(acpi_dev);
+	struct acpi_fan *fan =3D dev_get_drvdata(dev);
=20
 	return sysfs_emit(buf, "%d\n", fan->fif.fine_grain_ctrl);
 }
@@ -89,6 +88,7 @@ int acpi_fan_create_attributes(struct acpi_fan *fan)
 	if (!fan->acpi4)
 		return 0;
=20
+	dev_set_drvdata(&device->dev, fan);
 	sysfs_attr_init(&fan->fine_grain_control.attr);
 	fan->fine_grain_control.show =3D show_fine_grain_control;
 	fan->fine_grain_control.store =3D NULL;
@@ -123,6 +123,7 @@ rem_fine_grain_attr:
 	sysfs_remove_file(&device->dev.kobj, &fan->fine_grain_control.attr);
=20
 rem_fst_attr:
+	dev_set_drvdata(&device->dev, NULL);
 	sysfs_remove_file(&device->dev.kobj, &fan->fst_speed.attr);
=20
 	return status;
@@ -131,15 +132,14 @@ rem_fst_attr:
 void acpi_fan_delete_attributes(struct acpi_fan *fan)
 {
 	struct acpi_device *device =3D fan->adev;
-	int i;
-
-	sysfs_remove_file(&device->dev.kobj, &fan->fst_speed.attr);
=20
-	if (!fan->acpi4)
-		return;
+	if (fan->acpi4) {
+		for (int i =3D 0; i < fan->fps_count; ++i)
+			sysfs_remove_file(&device->dev.kobj, &fan->fps[i].dev_attr.attr);
=20
-	for (i =3D 0; i < fan->fps_count; ++i)
-		sysfs_remove_file(&device->dev.kobj, &fan->fps[i].dev_attr.attr);
+		sysfs_remove_file(&device->dev.kobj, &fan->fine_grain_control.attr);
+		dev_set_drvdata(&device->dev, NULL);
+	}
=20
-	sysfs_remove_file(&device->dev.kobj, &fan->fine_grain_control.attr);
+	sysfs_remove_file(&device->dev.kobj, &fan->fst_speed.attr);
 }
diff --git a/drivers/acpi/fan_core.c b/drivers/acpi/fan_core.c
index 9b4b576..d4f1d9a 100644
--- a/drivers/acpi/fan_core.c
+++ b/drivers/acpi/fan_core.c
@@ -478,7 +478,6 @@ static int acpi_fan_probe(struct platform_device *pdev)
 	}
=20
 	fan->adev =3D device;
-	device->driver_data =3D fan;
 	platform_set_drvdata(pdev, fan);
=20
 	if (acpi_has_method(device->handle, "_FST")) {
