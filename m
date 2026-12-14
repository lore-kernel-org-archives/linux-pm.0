Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235923;
	b=AOI9X759xLyO266xvp+pc37FODLZa45+6f+zdbrvTnXyPzZW/6+oTKMiL/Gb2Uda38/L
	 yXKsjlEEcnT7cvFsQK687JSZ60DPD2xgCkenSsZPYYZKLp0ru7LAsHZmeqmsmh0fDTrDJ
	 Bmdw9CzzKjlEDq/kAWdLpG5BaEFxX84yyNY5tPr9M5spMzsEiuotOSnvB/cGX/iqmnFOS
	 KanmSv/OZ4g4iEgtf1eMHhoUic4HtBiMnNo9fnaS4pP/6eDSmcU5u58fyy8PztjSeJB8/
	 3S85qzcRpZLmv1kHHzjD8epQViQvY0bMXKLn4jZQBe98vZADznnXg5ZJ5MaNTfNMpJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235923;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZS3RRGzYwDbhBMGhDSkN4ZnAwyJ8r41ZvKMb7Kg8Ltk=;
	b=ByQnWg+Nt9/XTE+LbPapsGI8OlbsJbNxfaE2Za/OkcrwE2/ir8iQIDMUjF/J+xDNsWum
	 VAaQyOaZNIuOZ1h4LKLfLWiW69jBvkZhaPu9+6IsSeJvM2M0q/KcoKqOM3fvpudVa7HeI
	 +M/9I7s7EwFVZCsd9NRbvsjx/BDQ7YkhijpLnRR12Tuq3+nJmX7Ph33zXX8xdOJRyubOE
	 JGKR+m8Oj7TJe1WYq9j6fdIWGmRdipxyzX8KH0sKyb46BgBkaNiFPhFrObl1xWOcu8J+S
	 1vqTmAaaAeVGo49EF3igSzw3WVu+Zv2Jg2h0bUNvkqx/gKvSSRmnRQqvqBR0QC2HX+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmULe5sR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0ED5606A690;
	Mon, 14 Dec 2026 08:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmULe5sR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235923;
	b=WoqYhGwuSrLVEpspx1JKvuqISwcOGoqeyUzMOptM9HxlxgAZkRQ/05DIlXF5bkEpFNAz
	 pACKv0sOvKSnKs3D7cGTpXC9sQ4lv929E8f8sKvzY5YgeOZhwuSBOqCenP679uLCPiIsj
	 MUpvs1l137lCVcGnsGMa5164xAOE1r7MW9NZ0UFA9f7BJIc+3wR0auU9kobwuvvKFVQTe
	 GKy2d+XaFEasEFN3TIs6lpRGgHwqZzsx3x/qL7PmXiktjAbYURZngXLTLRgJoT3XhZ8/h
	 y3glRDzKL97m1wSgmVAAuLdkYrXru1uLxsbi00KKISyeccCF/DiO3vS1It3gk2Sk4qA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235923;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZS3RRGzYwDbhBMGhDSkN4ZnAwyJ8r41ZvKMb7Kg8Ltk=;
	b=j71vhv56nIPFbFhrx/ssj+yypv6NQHIjUgLo5LsDlGDLcOL6S8riXJEvdRhSRpQ5KRZr
	 VqlwhgsOvFwsEco+BMIfpDsMGHANruLi28YOJsyDo+Y7knRopK8t9DtbMiaUNIYrgp1lM
	 nHnNUb6zqvICWvm3L9n376DGQoJvg5HJxg2X4ziKOqlHnsPx+qMMLJc3MS+rTeDFmZSzn
	 p0/HNcUIRfGLrajlAnthhZiNjGzeImzXg7SB2VYYh3X/hHX+TFyd3RPiDUQE4/Ht/d9Uu
	 DiVomThDhEbvSx5LECkIKSX/3u6j0sJCiuTq9rrWW3DRoQJg6Jug5wzaPsfDVtkf/KA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 489D81F0156B;
	Mon, 14 Dec 2026 08:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235923;
	bh=ZS3RRGzYwDbhBMGhDSkN4ZnAwyJ8r41ZvKMb7Kg8Ltk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZmULe5sRTtqkdEe5xP4PpCvEN0SCZHHdxMX9EVM2FFQr9h3AvZa/qGvZ1B9G9r9ns
	 Q7ptB1DsoA6QoARt9NJx1q31tTgnP2KUX4yPopRp+/N957qUXeubk2xmINPsxQXCPd
	 P+loJLdEs4H8LWSuR0Pj4PM43tSkcCJftljiMTvFOWYpC0Md9POFNI3dnNsmb4noMR
	 fQRuUNSfKOD7oRqUD0hh4ii8ciUrvZJyYSxgXCNmTqHYlkFmrV5lSDqfTZj7yrxDm4
	 TyiChinFdFNY3SG2aWxW2EgUND576QLytBt7mLN50l0yMMHOMP4Ly2dm1L0VvJrtgk
	 mAS5eQkSsXbKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A229253A84;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 14 Dec 2026 09:11:55 +0100
Subject: [PATCH v2 5/8] platform/surface: aggregator_registry: Add fans for
 Surface Book 3 (15")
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
Message-Id: <20261214-surface-sb3-dptf-v2-5-7d845d21032c@schellhasconsulting.de>
References: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
In-Reply-To: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Maximilian Luz <luzmaximilian@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Sebastian Reichel <sre@kernel.org>, 
 Ivor Wanders <ivor@iwanders.net>
Cc: platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235919; l=5189;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=oI5RPwvMwfkI0/1aKSUGGBLjaQlizRT6OJW3Ax71l8U=;
 b=fkr8Y1q25u98ufzWKegXgNLVihrriADhGq8IfBPcLWUZ408mTOWT0uBULXTpc691vAKcND8zA
 JC/J2YqCEkeCHs2PGjk9S1WinJIuAL9rfIiDDro946xOTnyo2pmX6AW
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de
Content-Transfer-Encoding: 7bit

From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>

The 15" Surface Book 3 has three fans: one on the main controller (SAM,
FAN instance 1) and two in the base (KIP, instances 1 and 2), which start
up under dGPU load. Add their fan speed nodes so that surface_fan can
bind to them, the base fans below the base hub like the other base
devices.

The 13.5" model has the same ACPI ID (MSHW0117), and its fans are not
known. The EC does not answer the fan speed request for a fan that does
not exist: on the 15" model, requests for the instances that do not
exist (SAM 2 and 3, KIP 3 and 4) were never answered and ran into the
3 s request timeout, while the existing fans answer within a few
milliseconds. A node for a missing fan would therefore stall every read
of its fan1_input for 3 s and occupy one of the controller's pending
request slots meanwhile. So add the fan nodes in a separate group that
is selected by the DMI product SKU of the 15" model (Surface_Book_3_1899)
and keep the other group for all other models.

The fan maximum already follows the platform profile on this device
(about 6000 to 8000 rpm from low-power to performance), so keep the
platform profile node without the has_fan property.

Tested on a Surface Book 3 (15", i7-1065G7) by registering the same
nodes from an out-of-tree module, together with the surface_fan match
entries from the previous patch: three surface_fan hwmon devices appear.
The DMI table was checked on the same device with a test module: it
matches there, and the same table with the 13.5" SKU
(Surface_Book_3_1900) does not. The registry with this patch has not
been run.

The analysis, the out-of-tree test module and this changelog were
prepared with the help of an AI coding assistant (Claude, Anthropic).
I reviewed the change and tested it on the device as described above.

Link: https://github.com/linux-surface/kernel/issues/117
Signed-off-by: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
---
 .../platform/surface/surface_aggregator_registry.c | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/drivers/platform/surface/surface_aggregator_registry.c
index 9bfe40b8c..257047f43 100644
--- a/drivers/platform/surface/surface_aggregator_registry.c
+++ b/drivers/platform/surface/surface_aggregator_registry.c
@@ -10,6 +10,7 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/dmi.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -107,6 +108,17 @@ static const struct software_node ssam_node_fan_speed = {
 	.parent = &ssam_node_root,
 };
 
+/* Fan speed functions of the Surface Book 3 base (KIP, two fans). */
+static const struct software_node ssam_node_fan_speed_sb3base_1 = {
+	.name = "ssam:01:05:02:01:01",
+	.parent = &ssam_node_hub_base,
+};
+
+static const struct software_node ssam_node_fan_speed_sb3base_2 = {
+	.name = "ssam:01:05:02:02:01",
+	.parent = &ssam_node_hub_base,
+};
+
 /* Tablet-mode switch via KIP subsystem. */
 static const struct software_node ssam_node_kip_tablet_switch = {
 	.name = "ssam:01:0e:01:00:01",
@@ -257,6 +269,32 @@ static const struct software_node *ssam_node_group_sb3[] = {
 	NULL,
 };
 
+/*
+ * Devices for Surface Book 3 (15"), selected by DMI: the devices of the
+ * Surface Book 3 group and the fans. The EC does not answer the fan speed
+ * request for a fan that does not exist, and the 13.5" model shares the ACPI
+ * ID, so only the model whose fans are known gets the fan nodes.
+ */
+static const struct software_node *ssam_node_group_sb3_15in[] = {
+	&ssam_node_root,
+	&ssam_node_hub_base,
+	&ssam_node_bat_ac,
+	&ssam_node_bat_main,
+	&ssam_node_bat_sb3base,
+	&ssam_node_tmp_perf_profile,
+	&ssam_node_tmp_sensors,
+	&ssam_node_tmp_sensors_sb3base,
+	&ssam_node_fan_speed,
+	&ssam_node_fan_speed_sb3base_1,
+	&ssam_node_fan_speed_sb3base_2,
+	&ssam_node_bas_dtx,
+	&ssam_node_hid_base_keyboard,
+	&ssam_node_hid_base_touchpad,
+	&ssam_node_hid_base_iid5,
+	&ssam_node_hid_base_iid6,
+	NULL,
+};
+
 /* Devices for Surface Laptop 3 and 4. */
 static const struct software_node *ssam_node_group_sl3[] = {
 	&ssam_node_root,
@@ -535,6 +573,17 @@ static const struct of_device_id ssam_platform_hub_of_match[] __maybe_unused = {
 	{ },
 };
 
+/* Surface Book 3 (15"), see ssam_node_group_sb3_15in. */
+static const struct dmi_system_id ssam_platform_hub_sb3_15in_dmi[] = {
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_SKU, "Surface_Book_3_1899"),
+		},
+	},
+	{ }
+};
+
 static int ssam_platform_hub_probe(struct platform_device *pdev)
 {
 	const struct software_node **nodes;
@@ -549,6 +598,9 @@ static int ssam_platform_hub_probe(struct platform_device *pdev)
 			return -ENODEV;
 	}
 
+	if (nodes == ssam_node_group_sb3 && dmi_check_system(ssam_platform_hub_sb3_15in_dmi))
+		nodes = ssam_node_group_sb3_15in;
+
 	/*
 	 * As we're adding the SSAM client devices as children under this device
 	 * and not the SSAM controller, we need to add a device link to the

-- 
2.43.0


