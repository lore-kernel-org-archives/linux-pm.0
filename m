Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903966;
	b=lEgobYuscksKmXeWZ4pIGNPWnJt8s6WoCfxDu1sF/BcbwSQ1BR70q4Z1izRp2swX05Kt
	 O8XxButJsi6l4hMGZFzGTT5HB70g0nsA+S+4rzF5M3KwLGoxqHr9P/A4bDxrtHZLwd4Gf
	 qFr+R9aUUjuMq87Xv+tFg2S9u1Q3Q/tUsY71IsS5D6xQYUn36Os3E/HmQh3kgn7gaZlBz
	 ILa8T+MK9m/fH/+NZ5Cxrh+fLH7pya0Ugqw7B5RWHzZavLpvMeC7JSYQOsopxI66l4yID
	 7ze6Oek37nqgN5/eYpL3SaMSoOCAHMRtfFUWyEv4ZAVafJd1oYhLkvEDLku+wt75fWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903966;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=2AWZBu5A4Q4jbtN0l+dzKV9HwlHLS0Vjn1ciG7Hdt4s=;
	b=qUnFOA0SnltULMvxDlT4Q0oaskYkb0eJnrg8okixymisPe4BS3NZ4qMcfPZGR+r8J93B
	 R+yK0kuOlevIhe9R0huyE18d+ulGB2LYttg3kVmSUnOUHxPWTT7gsOgXFKudvynkNaKAl
	 JRuvbRQpF+HzbVclkUi89+aaYkGPPsFeckNGpuirxTOfcTdNaAiRgr8FmM47Bijb7sTMC
	 uhkbL7aViWmzwHBtJWCs5wURX6hvnAHgt/f9Vroh0K8oqciGeptpUQuH1COc33qWPzimx
	 WWutd7eOjVUWmwazvNh/Ai/OVnC3/HE0hu8lBitaiqtjnNnjzXGziq1grNbjulDXf7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RD+JHENw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wrWUtALc;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2D8606A32D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D2D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RD+JHENw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wrWUtALc
Date: Thu, 10 Dec 2026 11:59:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903964;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2AWZBu5A4Q4jbtN0l+dzKV9HwlHLS0Vjn1ciG7Hdt4s=;
	b=RD+JHENw79k5FIlIHUR3eWWV9or5eRucCj2PkS7W22/S3HrJ+WIN4yEraI1GBS2GcNFAlv
	tLM0aVGUYWu7B/1FkLYPV/lV584mJQZu+MXWs/T8X/SE0VWjfcnrxxkXP6MUCUoYUiPFIa
	LMIWRxpzzSHhcGbNTUYDRmFh6JJ07v251M40sJTBuNimCmwNn7+icGAerP3t8E6+KMkSOI
	BopwPVMuCH6T5u2idgBoq+/PuqeJGwukAywisJ+apsVdFwKM+TKfC8MuN3G29kW9LOgImq
	+4O3MUHZ3SVtTqvR0HRcDvpMYDVKDuiZhPZsdDVYPI+TgFK8dL2FJO3mV+rUjQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903964;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2AWZBu5A4Q4jbtN0l+dzKV9HwlHLS0Vjn1ciG7Hdt4s=;
	b=wrWUtALc+w/q9L/eiJx4aY9FbolopW0eTJeZMDDetih4iferYKOp7vFUUFd5PRY7uKSZhp
	Ue/FTcZgx/i8ZjAg==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: fan: Pass struct acpi_fan
 pointers to functions
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Armin Wolf <W_Armin@gmx.de>, daniel.lezcano@kernel.org
In-Reply-To: <1976174.tdWV9SEqCh@rafael.j.wysocki>
References: <1976174.tdWV9SEqCh@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690396279.2286038.8903872451256695743.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     28224a7a55da31774cb2c8a38e6ab36426b3e4a8
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//28224a7a55da31774cb2c8a38e6ab36426b3e4a8
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Wed, 25 Nov 2026 15:07:24 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 15:15:08 +01:00

ACPI: fan: Pass struct acpi_fan pointers to functions

Pass a struct acpi_fan pointer as an argument to several functions in
the ACPI fan driver either instead of or in addition to a struct
acpi_device or a struct device pointer.

This allows acpi_driver_data() usage to be reduced and some other
simplifications to be made.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Armin Wolf <W_Armin@gmx.de>
Link: https://patch.msgid.link/1976174.tdWV9SEqCh@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/fan.h      |  4 ++--
 drivers/acpi/fan_attr.c |  8 ++++----
 drivers/acpi/fan_core.c | 42 +++++++++++++++++-----------------------
 3 files changed, 24 insertions(+), 30 deletions(-)

diff --git a/drivers/acpi/fan.h b/drivers/acpi/fan.h
index 3faa247..66dbcc1 100644
--- a/drivers/acpi/fan.h
+++ b/drivers/acpi/fan.h
@@ -101,8 +101,8 @@ static inline bool acpi_fan_power_valid(u64 power)
 }
=20
 int acpi_fan_get_fst(acpi_handle handle, struct acpi_fan_fst *fst);
-int acpi_fan_create_attributes(struct acpi_device *device);
-void acpi_fan_delete_attributes(struct acpi_device *device);
+int acpi_fan_create_attributes(struct acpi_fan *fan);
+void acpi_fan_delete_attributes(struct acpi_fan *fan);
=20
 #if IS_REACHABLE(CONFIG_HWMON)
 int devm_acpi_fan_create_hwmon(struct device *dev);
diff --git a/drivers/acpi/fan_attr.c b/drivers/acpi/fan_attr.c
index 6b3d91c..38403ce 100644
--- a/drivers/acpi/fan_attr.c
+++ b/drivers/acpi/fan_attr.c
@@ -71,9 +71,9 @@ static ssize_t show_fine_grain_control(struct device *dev, =
struct device_attribu
 	return sysfs_emit(buf, "%d\n", fan->fif.fine_grain_ctrl);
 }
=20
-int acpi_fan_create_attributes(struct acpi_device *device)
+int acpi_fan_create_attributes(struct acpi_fan *fan)
 {
-	struct acpi_fan *fan =3D acpi_driver_data(device);
+	struct acpi_device *device =3D fan->adev;
 	int i, status;
=20
 	/* _FST is present if we are here */
@@ -128,9 +128,9 @@ rem_fst_attr:
 	return status;
 }
=20
-void acpi_fan_delete_attributes(struct acpi_device *device)
+void acpi_fan_delete_attributes(struct acpi_fan *fan)
 {
-	struct acpi_fan *fan =3D acpi_driver_data(device);
+	struct acpi_device *device =3D fan->adev;
 	int i;
=20
 	sysfs_remove_file(&device->dev.kobj, &fan->fst_speed.attr);
diff --git a/drivers/acpi/fan_core.c b/drivers/acpi/fan_core.c
index 4324ff5..9b4b576 100644
--- a/drivers/acpi/fan_core.c
+++ b/drivers/acpi/fan_core.c
@@ -222,10 +222,9 @@ static const struct thermal_cooling_device_ops fan_cooli=
ng_ops =3D {
  * --------------------------------------------------------------------------
 */
=20
-static int acpi_fan_get_fif(struct acpi_device *device)
+static int acpi_fan_get_fif(struct acpi_fan *fan, struct acpi_device *device)
 {
 	struct acpi_buffer buffer =3D { ACPI_ALLOCATE_BUFFER, NULL };
-	struct acpi_fan *fan =3D acpi_driver_data(device);
 	struct acpi_buffer format =3D { sizeof("NNNN"), "NNNN" };
 	u64 fields[4];
 	struct acpi_buffer fif =3D { sizeof(fields), fields };
@@ -269,9 +268,9 @@ static int acpi_fan_speed_cmp(const void *a, const void *=
b)
 	return fps1->speed - fps2->speed;
 }
=20
-static int acpi_fan_get_fps(struct device *dev, struct acpi_device *device)
+static int acpi_fan_get_fps(struct acpi_fan *fan, struct device *dev,
+			    struct acpi_device *device)
 {
-	struct acpi_fan *fan =3D acpi_driver_data(device);
 	struct acpi_buffer buffer =3D { ACPI_ALLOCATE_BUFFER, NULL };
 	acpi_status status;
 	int i;
@@ -310,7 +309,7 @@ static int acpi_fan_get_fps(struct device *dev, struct ac=
pi_device *device)
 	return 0;
 }
=20
-static int acpi_fan_dsm_init(struct device *dev)
+static int acpi_fan_dsm_init(struct acpi_fan *fan, struct device *dev)
 {
 	union acpi_object dummy =3D {
 		.package =3D {
@@ -319,7 +318,6 @@ static int acpi_fan_dsm_init(struct device *dev)
 			.elements =3D NULL,
 		},
 	};
-	struct acpi_fan *fan =3D dev_get_drvdata(dev);
 	acpi_handle fan_handle =3D fan->adev->handle;
=20
 	if (!acpi_check_dsm(fan_handle, &acpi_fan_microsoft_guid, 0,
@@ -344,7 +342,7 @@ static int acpi_fan_dsm_init(struct device *dev)
 	return 0;
 }
=20
-static int acpi_fan_dsm_set_trip_points(struct device *dev, u64 upper, u64 l=
ower)
+static int acpi_fan_dsm_set_trip_points(struct acpi_fan *fan, u64 upper, u64=
 lower)
 {
 	union acpi_object args[2] =3D {
 		{
@@ -360,7 +358,6 @@ static int acpi_fan_dsm_set_trip_points(struct device *de=
v, u64 upper, u64 lower
 			},
 		},
 	};
-	struct acpi_fan *fan =3D dev_get_drvdata(dev);
 	union acpi_object in =3D {
 		.package =3D {
 			.type =3D ACPI_TYPE_PACKAGE,
@@ -377,9 +374,8 @@ static int acpi_fan_dsm_set_trip_points(struct device *de=
v, u64 upper, u64 lower
 	return 0;
 }
=20
-static int acpi_fan_dsm_start(struct device *dev)
+static int acpi_fan_dsm_start(struct acpi_fan *fan)
 {
-	struct acpi_fan *fan =3D dev_get_drvdata(dev);
 	int ret;
=20
 	if (!fan->fan_trip_granularity)
@@ -401,11 +397,11 @@ static int acpi_fan_dsm_start(struct device *dev)
 	 * overlap, meaning that the current fan speed needs to be outside at
 	 * least one range.
 	 */
-	ret =3D acpi_fan_dsm_set_trip_points(dev, fan->fan_trip_granularity, 0);
+	ret =3D acpi_fan_dsm_set_trip_points(fan, fan->fan_trip_granularity, 0);
 	if (ret < 0)
 		return ret;
=20
-	return acpi_fan_dsm_set_trip_points(dev, fan->fan_trip_granularity * 3,
+	return acpi_fan_dsm_set_trip_points(fan, fan->fan_trip_granularity * 3,
 					    fan->fan_trip_granularity * 2);
 }
=20
@@ -431,7 +427,7 @@ static int acpi_fan_dsm_update_trips_points(struct device=
 *dev, struct acpi_fan_
 		lower =3D rounddown((u32)fst->speed - min_trip_distance, fan->fan_trip_gra=
nularity);
 	}
=20
-	return acpi_fan_dsm_set_trip_points(dev, upper, lower);
+	return acpi_fan_dsm_set_trip_points(fan, upper, lower);
 }
=20
 static void acpi_fan_notify_handler(acpi_handle handle, u32 event, void *con=
text)
@@ -493,17 +489,17 @@ static int acpi_fan_probe(struct platform_device *pdev)
 	}
=20
 	if (fan->acpi4) {
-		result =3D acpi_fan_get_fif(device);
+		result =3D acpi_fan_get_fif(fan, device);
 		if (result)
 			return result;
=20
-		result =3D acpi_fan_get_fps(&pdev->dev, device);
+		result =3D acpi_fan_get_fps(fan, &pdev->dev, device);
 		if (result)
 			return result;
 	}
=20
 	if (fan->has_fst) {
-		result =3D acpi_fan_dsm_init(&pdev->dev);
+		result =3D acpi_fan_dsm_init(fan, &pdev->dev);
 		if (result)
 			return result;
=20
@@ -518,13 +514,13 @@ static int acpi_fan_probe(struct platform_device *pdev)
 		if (result)
 			return result;
=20
-		result =3D acpi_fan_dsm_start(&pdev->dev);
+		result =3D acpi_fan_dsm_start(fan);
 		if (result) {
 			dev_err(&pdev->dev, "Failed to start Microsoft fan extensions\n");
 			return result;
 		}
=20
-		result =3D acpi_fan_create_attributes(device);
+		result =3D acpi_fan_create_attributes(fan);
 		if (result)
 			return result;
 	}
@@ -556,7 +552,7 @@ static int acpi_fan_probe(struct platform_device *pdev)
=20
 err_end:
 	if (fan->has_fst)
-		acpi_fan_delete_attributes(device);
+		acpi_fan_delete_attributes(fan);
=20
 	return result;
 }
@@ -565,11 +561,9 @@ static void acpi_fan_remove(struct platform_device *pdev)
 {
 	struct acpi_fan *fan =3D platform_get_drvdata(pdev);
=20
-	if (fan->has_fst) {
-		struct acpi_device *device =3D ACPI_COMPANION(&pdev->dev);
+	if (fan->has_fst)
+		acpi_fan_delete_attributes(fan);
=20
-		acpi_fan_delete_attributes(device);
-	}
 	thermal_cooling_device_unregister(fan->cdev);
 }
=20
@@ -591,7 +585,7 @@ static int acpi_fan_resume(struct device *dev)
 	int result;
=20
 	if (fan->has_fst) {
-		result =3D acpi_fan_dsm_start(dev);
+		result =3D acpi_fan_dsm_start(fan);
 		if (result)
 			dev_err(dev, "Failed to start Microsoft fan extensions: %d\n", result);
 	}
