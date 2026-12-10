Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903962;
	b=j06LZjPH+BR2OmftbZlJv5KzSUtR3ee00E4fDS+zNnxySjxikW1Epr8E7RUG7xamYiRM
	 ayZ/FiBTn0ukpY0vtM1WPXlvFE2qn9YQSYZw+WxKYMpHl8n67/lxLJmROCAbmS9JDhQbO
	 XZnTMPmYQ4776KGZPSX5DjI8oDDB7T4EQ4anpxGIODmiGaOlpxN4XLIzv8qmfk54Js965
	 rxyLGBWbTLU8fXvU5NdUAH+4futNKvuhPRBBFi6KlnTheiB9NNcw030vMSQ1QVJfKLE80
	 zFOgI5mJEpKzhFNZgdayA+ygbVIRdzk92VCk+Wx/q8zVZpY9MWSEqmnt7z7p33PyBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903962;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=OOrgOUH274ASg/oom/HZhkV8HHlcMXfqt3kNdCEPR0Q=;
	b=qJtH5OU/Q7okV7swHmrg1zE3kqjeSm1/FzRrMRIqiZGgTvnW8/RBaG2Nyf6pDYaxitvC
	 qLUkAMeFVS6rRPFgqgIvGsA+q0jEXwQLqulKIjivxH9qcThZwi7Qi8xy01Nzd7yZmbhtu
	 rC+sLHfIPuOjJ8HWCykRXs+Rv+m/qOB1iiaPb21A0oHNIT5w1IVeo8Y04/G1YABiYEF1J
	 C2ZApMZ/sN0ZPp9dpYsNYG7akT42IcDsKcP6IgLXLm8joCYY29oX1/9tLLJpR+ZIBkqJa
	 YPU50GnLuDpKgwrEY33aBkWhzFUnIDP2tNJDZn1yDqaFvh09jFpUvBsfl5y/H2+MVMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nnZjw1sO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b+r126Ar;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F375606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F375606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nnZjw1sO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b+r126Ar
Date: Thu, 10 Dec 2026 11:59:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903959;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OOrgOUH274ASg/oom/HZhkV8HHlcMXfqt3kNdCEPR0Q=;
	b=nnZjw1sODFqWaf9qufpYQ2FdU/ggxU5G3Zpr3jTynB8pZktUBfDX7U4+C3fnG9R61/7wTS
	/oRZ7siN52HrJvBQ2BLLVAiTFsXKWvwAPYltG7ANfJjo445Jda39lW72/xemnn+0tSQ9Nf
	36mdDflAOmQDrcAdEY6iO0/lBKql9maV0xoqaw+aUAKYEo1TtU5m+ykq/rQ3xvYa7OAcQa
	yJ47Spx0Ou3EmbFBvMPrpa30OBINBfM8XYuBN2zZRg7X/0M1P1taGBERcFT0MGHj6FUiMI
	oeXjyDLdO6EZGQiytW4JSavxFOrMrfV7S+SAUPFyUEaVvmWgNHPwmOyZy5694A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903959;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OOrgOUH274ASg/oom/HZhkV8HHlcMXfqt3kNdCEPR0Q=;
	b=b+r126ArGEs43miXbUCuQ1cDSMZjQtELN0AU5JcpWBb9WMiscNim8rm4ZAn5EkDsUpoXpw
	O59xrrNqn60hU8BQ==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: fan: Add local variable dev to
 acpi_fan_probe()
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Armin Wolf <W_Armin@gmx.de>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 daniel.lezcano@kernel.org
In-Reply-To: <8764237.T7Z3S40VBb@rafael.j.wysocki>
References: <8764237.T7Z3S40VBb@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690395824.2286038.11400597698112558951.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e92597847a5df60ca1de0b62085cd0d64539ba64
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e92597847a5df60ca1de0b62085cd0d64539ba64
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Wed, 25 Nov 2026 15:09:34 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 15:15:08 +01:00

ACPI: fan: Add local variable dev to acpi_fan_probe()

In acpi_fan_probe(), use a new local variable called "dev" to store
a pointer to the dev field in the platform device object passed to it
and use that variable wherever the pointer held by it is needed.

While at it, adjust a leftover message printing statement that printed
a message relative to the fan device's ACPI companion by mistake and
remove a redundant error message after a memory allocation failure,
also printed relative to the fan device's ACPI companion.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Armin Wolf <W_Armin@gmx.de>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/8764237.T7Z3S40VBb@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/fan_core.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/drivers/acpi/fan_core.c b/drivers/acpi/fan_core.c
index d000bf0..f1efa0d 100644
--- a/drivers/acpi/fan_core.c
+++ b/drivers/acpi/fan_core.c
@@ -462,20 +462,19 @@ static void acpi_fan_notify_handler(acpi_handle handle,=
 u32 event, void *context
=20
 static int acpi_fan_probe(struct platform_device *pdev)
 {
+	struct device *dev =3D &pdev->dev;
+	struct acpi_device *device =3D ACPI_COMPANION(dev);
 	int result =3D 0;
 	struct thermal_cooling_device *cdev;
 	struct acpi_fan *fan;
-	struct acpi_device *device =3D ACPI_COMPANION(&pdev->dev);
 	char *name;
=20
 	if (!device)
 		return -ENODEV;
=20
-	fan =3D devm_kzalloc_obj(&pdev->dev, *fan);
-	if (!fan) {
-		dev_err(&device->dev, "No memory for fan\n");
+	fan =3D devm_kzalloc_obj(dev, *fan);
+	if (!fan)
 		return -ENOMEM;
-	}
=20
 	fan->adev =3D device;
 	platform_set_drvdata(pdev, fan);
@@ -492,30 +491,29 @@ static int acpi_fan_probe(struct platform_device *pdev)
 		if (result)
 			return result;
=20
-		result =3D acpi_fan_get_fps(fan, &pdev->dev, device);
+		result =3D acpi_fan_get_fps(fan, dev, device);
 		if (result)
 			return result;
 	}
=20
 	if (fan->has_fst) {
-		result =3D acpi_fan_dsm_init(fan, &pdev->dev);
+		result =3D acpi_fan_dsm_init(fan, dev);
 		if (result)
 			return result;
=20
-		result =3D devm_acpi_fan_create_hwmon(&pdev->dev);
+		result =3D devm_acpi_fan_create_hwmon(dev);
 		if (result)
 			return result;
=20
-		result =3D devm_acpi_install_notify_handler(&pdev->dev,
-							  ACPI_DEVICE_NOTIFY,
+		result =3D devm_acpi_install_notify_handler(dev, ACPI_DEVICE_NOTIFY,
 							  acpi_fan_notify_handler,
-							  &pdev->dev);
+							  dev);
 		if (result)
 			return result;
=20
 		result =3D acpi_fan_dsm_start(fan);
 		if (result) {
-			dev_err(&pdev->dev, "Failed to start Microsoft fan extensions\n");
+			dev_err(dev, "Failed to start Microsoft fan extensions\n");
 			return result;
 		}
=20
@@ -527,7 +525,7 @@ static int acpi_fan_probe(struct platform_device *pdev)
 	if (!fan->acpi4) {
 		result =3D acpi_device_update_power(device, NULL);
 		if (result) {
-			dev_err(&device->dev, "Failed to set initial power state\n");
+			dev_err(dev, "Failed to set initial power state\n");
 			goto err_end;
 		}
 	}
@@ -537,13 +535,13 @@ static int acpi_fan_probe(struct platform_device *pdev)
 	else
 		name =3D acpi_device_bid(device);
=20
-	cdev =3D thermal_cooling_device_create(&pdev->dev, name, fan, &fan_cooling_=
ops);
+	cdev =3D thermal_cooling_device_create(dev, name, fan, &fan_cooling_ops);
 	if (IS_ERR(cdev)) {
 		result =3D PTR_ERR(cdev);
 		goto err_end;
 	}
=20
-	dev_dbg(&pdev->dev, "registered as cooling_device%d\n", cdev->id);
+	dev_dbg(dev, "registered as cooling_device%d\n", cdev->id);
=20
 	fan->cdev =3D cdev;
=20
