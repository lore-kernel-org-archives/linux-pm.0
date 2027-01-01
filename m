Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812411;
	b=0W3R087Wq5lW+nxJcSVVfcwSbxXwjxvL9mWfLM0fguHW5fSW+KeC7rHWYksqTWMm6e5l
	 5UMlwCv+aUDincbVacCDpw8uzhe214lJrYr3wPuq89YbbWa4kHpVLOwrZuaBS4fnviB4Z
	 yGfZiRUGeIpBT5sD9S+F6o8o9+q0WffRZonX/G2I8JxK5ZMNJmyb/iznd9MGzU0kzg/zS
	 gpeQfIf4/k6juBaLsdnF8y7HeDSCJjnIhrWlWIP2Qg7DFPmaGRGi4ik7/Nki90/fzsthG
	 1MvQwd9k1Z2vdIKM0Lr3XreGswyyyzjM2udf0NjXI0KpDj2/i35fLp4AHy7ak/Ja02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812411;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ykYkyphBvuBxn1vnqZKCGV4ZVhsRbHixNz7PWvnpq3g=;
	b=0m3zTclUJIyIsHuHApkaa1zEKayALfyE30DzE4GQazLCQX44ennQaYes5v91nb6blJGc
	 IWxMEJKNYQytCkg/TJ+jyvj8G+oODRCFlDI8wBRJ9gm+S7lXg2AeD1qYlNQZxFcfK95yE
	 jjGo/JxEXni4wlotjnL2L/Q5TVsNLPTgXKKeGCJw+0yslhdOlnZCAlRdzzYVjL/sPbR1C
	 LuQ08cVIezsQpAeUWp4tBlj0xgx9bRDxx/mhPvSHaI2en3gSimlMiTs1xqKJI+AnFGYYi
	 dccNVAXo9RGXtfXrCdQZX2wqZ76XcyqSj6xtMeqYJmCEsp/6fFx5mpafqQhTZDN9FvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="TwSy1/du";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C477606A31F;
	Fri,  1 Jan 2027 14:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C477606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TwSy1/du
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=yk
	YkyphBvuBxn1vnqZKCGV4ZVhsRbHixNz7PWvnpq3g=; b=TwSy1/dunVEa83Bmzo
	p2aGJfs1cVe9jhY9tBXbmmVxr9a/s8quCH6/jLE7swjpnUPrvWRgTujF2YuAw3Ly
	DQ0vkxLNVw8Aj4/gdS+p9gea1hkw/YSiOo8Xvtl7H9swimgpoeCweM+/xFrJ7ifF
	7A1EMaTSmhwoYagrTn8TJVtVg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCHZhLMsjdrkpNISw--.25615S2;
	Fri, 01 Jan 2027 22:06:05 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	sumeet.r.pawnikar@intel.com,
	srinivas.pandruvada@linux.intel.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] thermal: int340x: fix probe error-path UAF and data_vault leak
Date: Fri,  1 Jan 2027 22:06:04 +0800
Message-ID: <20270101140604.3171663-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wCHZhLMsjdrkpNISw--.25615S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF47tFWUJrWfJF4rWF1UGFg_yoW5ZFWfpa
	y8GryUGr95WF40vayDA3W8XFWUKw48K345WFy093yYy3W3ZrWftry0yFy8AFy0kFZ7KF4Y
	y34qyrW8ZrZrCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jSNtxUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+A2IHGs3ss174gAA3b

In int3400_thermal_probe(), failing to create imok_attribute_group jumps
to free_imok, which skips removing uuid_attribute_group and then frees
priv. Because the platform device remains registered on probe failure,
reading uuids/available_uuids or uuids/current_uuid dereferences the
freed priv (or stale drvdata) and triggers a use-after-free. It also
calls sysfs_remove_group() on imok_attribute_group even though creation
failed.

In addition, priv->data_vault allocated by int3400_setup_gddv() is only
freed under free_sysfs, so failures from
thermal_tripless_zone_device_register(), sysfs_create_group(), or
device_create_bin_file() leak priv->data_vault.

Order free_imok before free_uuid, jump to free_uuid when creating
imok_attribute_group fails (and free_imok when creating
bin_attr_data_vault fails), and move kfree(priv->data_vault) to
free_art_trt to match int3400_thermal_remove().

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: f1b07a14694b ("thermal/drivers/int340x: Use IMOK independently")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/thermal/intel/int340x_thermal/int3400_thermal.c |   13 ++++------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c b/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
index 5d70301d4a3d..f03acd2b352e 100644
--- a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
+++ b/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
@@ -612,13 +612,13 @@ static int int3400_thermal_probe(struct platform_device *pdev)
 	if (acpi_has_method(priv->adev->handle, "IMOK")) {
 		result = sysfs_create_group(&pdev->dev.kobj, &imok_attribute_group);
 		if (result)
-			goto free_imok;
+			goto free_uuid;
 	}
 
 	if (!ZERO_OR_NULL_PTR(priv->data_vault)) {
 		result = device_create_bin_file(&pdev->dev, &bin_attr_data_vault);
 		if (result)
-			goto free_uuid;
+			goto free_imok;
 	}
 
 	result = acpi_install_notify_handler(
@@ -637,20 +637,19 @@ static int int3400_thermal_probe(struct platform_device *pdev)
 	acpi_remove_notify_handler(priv->adev->handle, ACPI_DEVICE_NOTIFY,
 				   int3400_notify);
 free_sysfs:
-	if (!ZERO_OR_NULL_PTR(priv->data_vault)) {
+	if (!ZERO_OR_NULL_PTR(priv->data_vault))
 		device_remove_bin_file(&pdev->dev, &bin_attr_data_vault);
-		kfree(priv->data_vault);
-	}
-free_uuid:
-	sysfs_remove_group(&pdev->dev.kobj, &uuid_attribute_group);
 free_imok:
 	sysfs_remove_group(&pdev->dev.kobj, &imok_attribute_group);
+free_uuid:
+	sysfs_remove_group(&pdev->dev.kobj, &uuid_attribute_group);
 free_rel_misc:
 	if (!priv->rel_misc_dev_res)
 		acpi_thermal_rel_misc_device_remove(priv->adev->handle);
 	thermal_zone_device_unregister(priv->thermal);
 free_art_trt:
 	cleanup_odvp(priv);
+	kfree(priv->data_vault);
 	kfree(priv->trts);
 	kfree(priv->arts);
 free_priv:
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.54.0 (Apple Git-157)

