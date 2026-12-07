Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656970;
	b=Eq+NSIxNxl1cM39BasMeOTYc0Ivu55wDN23IM5USRin0P8V0oi315Sd0LxhTu5ncxDTh
	 7Y7f/VmuyeVfK8kdmgUhEwlXGP2GWAx5qOm+vbvalLnf8PSuHz4gnZVNMA7ZDepDUJs1Q
	 l46lxRFtjlmGmjD41fXq4MOoR7gQAGc60nMWK9038H0//eYDTrvRH5nvvIHIil4UTIhEM
	 1RVpWo4+iurmN5YcXvcXh8dmCekQzL6gqsgKcF+wh278wWkuQ0MV6Vd48L8YeK45ma+xS
	 ffyzonX0GlZsOfrwCwPbJyVRzLDQ7qwBrww81xw1/PtLqYH6y8pIr6Z0mRrQAzqfF+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656970;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n3UXC5girmR3VYW1Iahymdf6vdwpzWPsvm6zzbuzVlg=;
	b=s0x48ChIxA0ijcHXZbFs5lV55BFr+sGU2Ri295qUkj5pdkNFpPHxShebCXdTlrDRLZUi
	 atZO5oTbwKde/IfAxuGt21teb27akOP7j3oz4w9uZv0xi7bvLcsz7Kav2VMDoZniBRw1R
	 kD8giwMYBD5mOfgiwj+IhIX+ag6CKCjLoKxI0nCda/wJzNwaJDu4GZFtGQvdmvueDNhyD
	 gxwa6hbMCam9zM3A4a0D5DqJlhS2RNIdA02RB8ldUm5i7ogyM1U4KLtQE532/MG7qsILd
	 FZbrDk4IYbITeI/5AJsloolucxLjXm1X3ePcQYekZ3P/lV326fjHTht8c0bBVSAqv/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwbRVd6e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F40606A6AB;
	Mon,  7 Dec 2026 15:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwbRVd6e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796656969;
	b=GNExebopVqY7+GbCtMy9JcmjTPUnq9iOi+mvvFuFAbMERpmsjlaScEJIdhvdBHMYsTE5
	 kl1ED6r5/0GYLioN7qqDn3DDHAyAkfpjoEU/j0Q9oksv5P/BTkIk1I6dR53Ep8XzA1D87
	 fkl9NUJWWXS7wARaEEEgVauNUtMCNSqo10NhNe6Ez8HR+ffJXT7L+1CoZT5JRHwl2/ioh
	 E2qZo7MPnz9PxDWtY5IbYfQyWSGbaZ8BBAvP8P78hST3bpitkj4nRZPyXzVpbr0+FAYKP
	 2glb837KNarjP67OkAegvq1gXfIeVhehhPDNmJd1BBJ46S9z4GDSz/wbZRNzv8UYIYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656969;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n3UXC5girmR3VYW1Iahymdf6vdwpzWPsvm6zzbuzVlg=;
	b=TsmFnnOraob53G1yhnl5mjkBG5tbfxMAVoYsfxqDkRsRjQx7aHhpfEsoqKCRlxOu8K1g
	 XxnspMa4i/qtXJ10dQ1w/sE+74cm2YlwsSvU2FYIOeUfq+GCECvyPbLc6ORmVdRLwEIqE
	 SIf/Nrq2BNkIA9EEXKREEKTWcS7tTIoqh6IzWXPsnzqu+HeDERm7tU1L59FnWjbW2UY7U
	 1hYmQCraeAvmYmqfJcfF6DqN1okWjpJYpz9ELgVy87P/NY3myJARh/ZOgTVv2JXlxk0ep
	 KszC2BR6awU50m80DGp6NIGkJ0wPJXbVJ+yorzNoyV1po1OvwngQxSh8rHIetzVErJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 808981F00936;
	Mon,  7 Dec 2026 15:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656969;
	bh=n3UXC5girmR3VYW1Iahymdf6vdwpzWPsvm6zzbuzVlg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iwbRVd6eTsbPKm+ZDNeG66FtGRQ01rP9tou6uBl0+t9TC5mL7hQCScYoLLKONg2Jk
	 CPDSBkQoiK5c/C7AkO4UPDwCzpXLeB1/+8V/xtpHUm63X5YWpZSzdcaSZ4UkgVx//d
	 VnCzPYi3OE0eQtMYVyKlsvMQ4Bbs4naQDDHnDVo4jDm0jVRdVS/o+TI17/HaUPcLu9
	 ktnYH2R9njgSdOlFl9kxhVdrj30O4nzko7H54f6VWWMYHVoPzll5f42tRcwSa+6vs8
	 hMvuHUKCp+4oqepZaSvlVS8KhMzI0xKoDODeejWMQPX2dWM0DPVerGPzAtbAYTIZ40
	 Ygl/WFTBZ09+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0826750DD6;
	Mon,  7 Dec 2026 15:22:48 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Date: Mon, 07 Dec 2026 16:22:14 +0100
Subject: [PATCH 8/8] power: supply: surface_charger: Add the adapter rating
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
Message-Id: <20261207-surface-sb3-dptf-v1-8-491025abc4f8@schellhasconsulting.de>
References: <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
In-Reply-To: <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Maximilian Luz <luzmaximilian@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Sebastian Reichel <sre@kernel.org>, 
 Ivor Wanders <ivor@iwanders.net>
Cc: platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656965; l=6374;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=WfX8p8L2Gr516VRZSOHLaWHRdorqqSVyJefpmymUjG8=;
 b=2RFBNGxJ6yxy1HD4jlvBRJTzy611rTm5LkOE17rMoKw8pY9gsWcgCNtPA9Cd/3nMYVHuD6TAz
 6vbgxsbTOKcCaKyOVnn0jJfSFwsPVqyeAhFLywOjci0x4Q5GhLwZvpN
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de
Content-Transfer-Encoding: 7bit

From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>

The EC also reports the power rating of the connected adapter (DPTF
ARTG, command 0x0f), next to the power source (PSRC, 0x0d) that the
driver already reads. Expose it as dptf/adapter_rating_mw on the AC
device, with the name and unit of the DPTF power participant
(drivers/acpi/dptf/dptf_power.c, INT3407). The group name is neutral on
purpose: the driver does not implement that participant's interface.
On the Surface Book 3 it reads 0 while no adapter is connected. The EC
answers 0x80000000 if it has no value to give (seen for a battery
instance that does not exist), and reading then fails with ENODATA. The
driver requests the value on every read and caches nothing, so it is
never stale after resume.

An EC that does not support the command does not answer the request and
the request runs into a timeout, so the driver cannot use the request to
find out about the support. It creates the attribute only on devices
that have the "has_dptf" device property, which the Surface Aggregator
registry sets for the devices that support it, and sends no request
otherwise.

Tested on a Surface Book 3 (15", i7-1065G7, 7.3.4-1-surface) with the
three patches built out of tree: it reads 120000 with the Surface PSU,
matching the raw EC data read through the SSAM debug device, and 65000
while only a 65 W USB-C charger was connected.

With the driver built for linux-surface 7.3.6-1 it reads 120000 with the
Surface PSU and 0 on battery, and a test build looking for another
property name creates no "dptf" directory.

The analysis, the patch and this changelog were prepared with the help
of an AI coding assistant (Claude, Anthropic). I reviewed the change.

Link: https://github.com/linux-surface/surface-aggregator-module/issues/29
Signed-off-by: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
---
 .../ABI/testing/sysfs-class-power-surface          | 14 +++++
 drivers/power/supply/surface_charger.c             | 67 ++++++++++++++++++++++
 2 files changed, 81 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-power-surface b/Documentation/ABI/testing/sysfs-class-power-surface
index 3323b526e..4b5436497 100644
--- a/Documentation/ABI/testing/sysfs-class-power-surface
+++ b/Documentation/ABI/testing/sysfs-class-power-surface
@@ -105,3 +105,17 @@ Description:
 		controller is known to provide the data.
 
 		Access: Read
+
+What:		/sys/class/power_supply/<supply_name>/dptf/adapter_rating_mw
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
+Description:
+		Power rating of the connected adapter, in mW (DPTF ARTG), as
+		reported by the embedded controller. It reads 0 while no adapter
+		is connected (seen on the Surface Book 3). Reading it fails with
+		ENODATA if the embedded controller has no value to give. The
+		attribute is only present on devices whose embedded controller
+		is known to provide the value.
+
+		Access: Read
diff --git a/drivers/power/supply/surface_charger.c b/drivers/power/supply/surface_charger.c
index e8e790f65..ed51a670e 100644
--- a/drivers/power/supply/surface_charger.c
+++ b/drivers/power/supply/surface_charger.c
@@ -11,6 +11,8 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/power_supply.h>
+#include <linux/property.h>
+#include <linux/sysfs.h>
 #include <linux/types.h>
 
 #include <linux/surface_aggregator/device.h>
@@ -40,6 +42,19 @@ SSAM_DEFINE_SYNC_REQUEST_CL_R(ssam_bat_get_psrc, __le32, {
 });
 
 
+/* Get the power rating of the connected adapter (DPTF ARTG), in mW. */
+SSAM_DEFINE_SYNC_REQUEST_CL_R(ssam_bat_get_artg, __le32, {
+	.target_category = SSAM_SSH_TC_BAT,
+	.command_id      = 0x0f,
+});
+
+/*
+ * ARTG value the EC returns when it has no value to give (seen for a battery
+ * instance that does not exist). Without an adapter the Surface Book 3
+ * reports 0.
+ */
+#define SPWR_AC_ARTG_UNKNOWN		0x80000000
+
 /* -- Device structures. ---------------------------------------------------- */
 
 struct spwr_psy_properties {
@@ -59,6 +74,7 @@ struct spwr_ac_device {
 	struct mutex lock;  /* Guards access to state below. */
 
 	__le32 state;
+	bool has_artg;	/* the device supports the ARTG request (device property) */
 };
 
 
@@ -164,6 +180,50 @@ static int spwr_ac_get_property(struct power_supply *psy, enum power_supply_prop
 }
 
 
+/* -- DPTF attributes. ------------------------------------------------------ */
+
+static ssize_t adapter_rating_mw_show(struct device *dev, struct device_attribute *attr, char *buf)
+{
+	struct spwr_ac_device *ac = power_supply_get_drvdata(dev_to_psy(dev));
+	__le32 artg;
+	int status;
+
+	status = ssam_retry(ssam_bat_get_artg, ac->sdev, &artg);
+	if (status)
+		return status;
+
+	if (le32_to_cpu(artg) == SPWR_AC_ARTG_UNKNOWN)
+		return -ENODATA;
+
+	return sysfs_emit(buf, "%u\n", le32_to_cpu(artg));
+}
+static DEVICE_ATTR_RO(adapter_rating_mw);
+
+static struct attribute *spwr_ac_dptf_attrs[] = {
+	&dev_attr_adapter_rating_mw.attr,
+	NULL,
+};
+
+static bool spwr_ac_dptf_group_visible(struct kobject *kobj)
+{
+	struct spwr_ac_device *ac = power_supply_get_drvdata(dev_to_psy(kobj_to_dev(kobj)));
+
+	return ac->has_artg;
+}
+
+DEFINE_SIMPLE_SYSFS_GROUP_VISIBLE(spwr_ac_dptf);
+
+static const struct attribute_group spwr_ac_dptf_group = {
+	.name = "dptf",
+	.attrs = spwr_ac_dptf_attrs,
+	.is_visible = SYSFS_GROUP_VISIBLE(spwr_ac_dptf),
+};
+
+static const struct attribute_group *spwr_ac_groups[] = {
+	&spwr_ac_dptf_group,
+	NULL,
+};
+
 /* -- Device setup. --------------------------------------------------------- */
 
 static char *battery_supplied_to[] = {
@@ -208,7 +268,14 @@ static int spwr_ac_register(struct spwr_ac_device *ac)
 	if ((le32_to_cpu(sta) & SAM_BATTERY_STA_OK) != SAM_BATTERY_STA_OK)
 		return -ENODEV;
 
+	/*
+	 * An EC that does not support the ARTG request does not answer it, so
+	 * only send it on devices marked as supporting it.
+	 */
+	ac->has_artg = device_property_read_bool(&ac->sdev->dev, "has_dptf");
+
 	psy_cfg.drv_data = ac;
+	psy_cfg.attr_grp = spwr_ac_groups;
 	psy_cfg.supplied_to = battery_supplied_to;
 	psy_cfg.num_supplicants = ARRAY_SIZE(battery_supplied_to);
 

-- 
2.43.0


