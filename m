Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363872;
	b=Rb6j3FXh8WfyiPX+6N0UFztGVtr9ijo9spHW8pMgUtaoLrsqpl4H+O+7DpCO3UI47RR7
	 1z8QS0Is5a/O+nFO08ib/tjG81nvANdkmgEaMIUhZB1TiGCLKmGZyp7O8Hep8Ube5eJSa
	 7gAjIbI4tEvrAPcnvdkKWdy+eUWTIySMVYRCPL1z8XNA5rQEgyqWS8HqRuXWICiTa38zI
	 g8qepnRvB8TGtsW2XvfZqx9HD9i+NCtYPbTy/cph7IemRQloONHpLv3rwVd2RiRCFYKel
	 HwqK5UTsZG6bzFQjxmrLq1T81M1ll4yniOUAQF9bccVp+4saYo7fnMBjLFqtecwEvzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363872;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=fEFPUkwE39ciJIyxMPPAlDRTcDer9zFatMO8DduxDPM=;
	b=4xfzE6VDdJrXc0XABP9rf9B1NFneJk/ybNQU5PRPok4i0GyWQrDF0zqahvmCVxNwoiaX
	 QgSRyRu4pm/zaclbMhrbEQrutZk4HBG9gBl3f5X2WsYnM75YbiO3zp2PLYOkCj32rFUDO
	 AVsbUFwnOw+9dfcUjWkP5lKriP6MOmWoz++YDoO+x9JGh/5JS2OK4zN5ipJUlflPTBEYc
	 XNyjQ10KqYqlksRcj3enrS4rpo4t1DytauZKvcqvTPlDO++uqkyfn08z1ZNHBKs71bnEy
	 kk9sKdo7RlR7aDjDNS75ayetPhs+oElopMfHMvVSZTjbDe+41nWWOxdCAba7ANvQsWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZsVkFWb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ADC60A261B;
	Tue, 15 Dec 2026 19:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZsVkFWb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6DA1F01D68;
	Tue, 15 Dec 2026 19:44:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363871;
	bh=fEFPUkwE39ciJIyxMPPAlDRTcDer9zFatMO8DduxDPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TZsVkFWbttDp4y0HpioHa0hvErgxPpm/w57kTwhXwE8LuFzV+vh/JHGsGt6cPg2vl
	 qSwFqN72iQSEIVZvOeqQfYl1wBoRYWSZ/l/wo2XbhzxrAVs7lb2GUVrey76pr2f81F
	 OEjTbAp0tYf0YJLBayQqN46ELvRydqIGQJrtLrE/YOF+J7jUWoZQMgeuLjnvaJw1wl
	 TcXyGDNSSreyBmwaZq5aquIwffGoDUhb4bftuv9Pf5WOA2iO+v0rMup4EenrIbmNuU
	 sIzCCdnyHJ8qXyGg0FgfzRJoI+1xGe14Rdww6OseNtafm2SPWx7doxxfgu5lkY/l7o
	 IYzw1T5lopqmw==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject: [PATCH v1 10/14] ACPI: PM: Use guards for power resources locking
Date: Tue, 15 Dec 2026 20:37:09 +0100
Message-ID: <2085176.usQuhbGJ8B@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
In-Reply-To: <5127992.GXAFRqVoOG@rafael.j.wysocki>
References: <5127992.GXAFRqVoOG@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

Use guards for acquiring mutexes throughout the ACPI power resources
management code to reduce its size and improve readability.

This allows the loop body in acpi_resume_power_resources() to be
adjusted to reduce the indentation level, so do that as well.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/power.c | 124 +++++++++++++++++--------------------------
 1 file changed, 48 insertions(+), 76 deletions(-)

diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index 0e76e8ba3c2a..f9bee4119fb4 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -235,9 +235,9 @@ static int acpi_power_get_list_state(struct list_head *list, u8 *state)
 		struct acpi_power_resource *resource = entry->resource;
 		int result;
 
-		mutex_lock(&resource->resource_lock);
+		guard(mutex)(&resource->resource_lock);
+
 		result = acpi_power_get_state(resource, &cur_state);
-		mutex_unlock(&resource->resource_lock);
 		if (result)
 			return result;
 
@@ -254,29 +254,25 @@ acpi_power_resource_add_dependent(struct acpi_power_resource *resource,
 				  struct device *dev)
 {
 	struct acpi_power_dependent_device *dep;
-	int ret = 0;
 
-	mutex_lock(&resource->resource_lock);
+	guard(mutex)(&resource->resource_lock);
+
 	list_for_each_entry(dep, &resource->dependents, node) {
 		/* Only add it once */
 		if (dep->dev == dev)
-			goto unlock;
+			return 0;
 	}
 
 	dep = kzalloc_obj(*dep);
-	if (!dep) {
-		ret = -ENOMEM;
-		goto unlock;
-	}
+	if (!dep)
+		return -ENOMEM;
 
 	dep->dev = dev;
 	list_add_tail(&dep->node, &resource->dependents);
 	dev_dbg(dev, "added power dependency to [%s]\n",
 		resource_dev_name(resource));
 
-unlock:
-	mutex_unlock(&resource->resource_lock);
-	return ret;
+	return 0;
 }
 
 static void
@@ -285,7 +281,8 @@ acpi_power_resource_remove_dependent(struct acpi_power_resource *resource,
 {
 	struct acpi_power_dependent_device *dep;
 
-	mutex_lock(&resource->resource_lock);
+	guard(mutex)(&resource->resource_lock);
+
 	list_for_each_entry(dep, &resource->dependents, node) {
 		if (dep->dev == dev) {
 			list_del(&dep->node);
@@ -295,7 +292,6 @@ acpi_power_resource_remove_dependent(struct acpi_power_resource *resource,
 			break;
 		}
 	}
-	mutex_unlock(&resource->resource_lock);
 }
 
 /**
@@ -413,12 +409,9 @@ static int acpi_power_on_unlocked(struct acpi_power_resource *resource)
 
 static int acpi_power_on(struct acpi_power_resource *resource)
 {
-	int result;
+	guard(mutex)(&resource->resource_lock);
 
-	mutex_lock(&resource->resource_lock);
-	result = acpi_power_on_unlocked(resource);
-	mutex_unlock(&resource->resource_lock);
-	return result;
+	return acpi_power_on_unlocked(resource);
 }
 
 static int __acpi_power_off(struct acpi_power_resource *resource)
@@ -462,12 +455,9 @@ static int acpi_power_off_unlocked(struct acpi_power_resource *resource)
 
 static int acpi_power_off(struct acpi_power_resource *resource)
 {
-	int result;
+	guard(mutex)(&resource->resource_lock);
 
-	mutex_lock(&resource->resource_lock);
-	result = acpi_power_off_unlocked(resource);
-	mutex_unlock(&resource->resource_lock);
-	return result;
+	return acpi_power_off_unlocked(resource);
 }
 
 static int acpi_power_off_list(struct list_head *list)
@@ -619,14 +609,12 @@ int acpi_power_wakeup_list_init(struct list_head *list)
 	list_for_each_entry(entry, list, node) {
 		struct acpi_power_resource *resource = entry->resource;
 
-		mutex_lock(&resource->resource_lock);
+		guard(mutex)(&resource->resource_lock);
 
 		resource->sync_state = true;
 
 		if (system_level > resource->system_level)
 			system_level = resource->system_level;
-
-		mutex_unlock(&resource->resource_lock);
 	}
 
 	return system_level;
@@ -705,24 +693,24 @@ int acpi_device_sleep_wake(struct acpi_device *dev,
  */
 int acpi_enable_wakeup_device_power(struct acpi_device *dev, int sleep_state)
 {
-	int err = 0;
+	int err;
 
 	if (!dev || !dev->wakeup.flags.valid)
 		return -EINVAL;
 
-	mutex_lock(&acpi_device_lock);
+	guard(mutex)(&acpi_device_lock);
 
 	dev_dbg(&dev->dev, "Enabling wakeup power (count %d)\n",
 		dev->wakeup.prepare_count);
 
 	if (dev->wakeup.prepare_count++)
-		goto out;
+		return 0;
 
 	err = acpi_power_on_list(&dev->wakeup.resources);
 	if (err) {
 		dev_err(&dev->dev, "Cannot turn on wakeup power resources\n");
 		dev->wakeup.flags.valid = 0;
-		goto out;
+		return err;
 	}
 
 	/*
@@ -733,14 +721,12 @@ int acpi_enable_wakeup_device_power(struct acpi_device *dev, int sleep_state)
 	if (err) {
 		acpi_power_off_list(&dev->wakeup.resources);
 		dev->wakeup.prepare_count = 0;
-		goto out;
+		return err;
 	}
 
 	dev_dbg(&dev->dev, "Wakeup power enabled\n");
 
- out:
-	mutex_unlock(&acpi_device_lock);
-	return err;
+	return 0;
 }
 
 /*
@@ -752,26 +738,26 @@ int acpi_enable_wakeup_device_power(struct acpi_device *dev, int sleep_state)
 int acpi_disable_wakeup_device_power(struct acpi_device *dev)
 {
 	struct acpi_power_resource_entry *entry;
-	int err = 0;
+	int err;
 
 	if (!dev || !dev->wakeup.flags.valid)
 		return -EINVAL;
 
-	mutex_lock(&acpi_device_lock);
+	guard(mutex)(&acpi_device_lock);
 
 	dev_dbg(&dev->dev, "Disabling wakeup power (count %d)\n",
 		dev->wakeup.prepare_count);
 
 	/* Do nothing if wakeup power has not been enabled for this device. */
 	if (dev->wakeup.prepare_count <= 0)
-		goto out;
+		return 0;
 
 	if (--dev->wakeup.prepare_count > 0)
-		goto out;
+		return 0;
 
 	err = acpi_device_sleep_wake(dev, 0, 0, 0);
 	if (err)
-		goto out;
+		return err;
 
 	/*
 	 * All of the power resources in the list need to be turned off even if
@@ -787,14 +773,12 @@ int acpi_disable_wakeup_device_power(struct acpi_device *dev)
 	if (err) {
 		dev_err(&dev->dev, "Cannot turn off wakeup power resources\n");
 		dev->wakeup.flags.valid = 0;
-		goto out;
+		return err;
 	}
 
 	dev_dbg(&dev->dev, "Wakeup power disabled\n");
 
- out:
-	mutex_unlock(&acpi_device_lock);
-	return err;
+	return 0;
 }
 
 int acpi_power_get_inferred_state(struct acpi_device *device, int *state)
@@ -883,9 +867,8 @@ static void acpi_release_power_resource(struct device *dev)
 
 	resource = container_of(device, struct acpi_power_resource, device);
 
-	mutex_lock(&power_resource_list_lock);
-	list_del(&resource->list_node);
-	mutex_unlock(&power_resource_list_lock);
+	scoped_guard(mutex, &power_resource_list_lock)
+		list_del(&resource->list_node);
 
 	acpi_free_pnp_ids(&device->pnp);
 	kfree(resource);
@@ -909,7 +892,7 @@ static void acpi_power_sysfs_remove(struct acpi_device *device)
 
 static void acpi_power_add_resource_to_list(struct acpi_power_resource *resource)
 {
-	mutex_lock(&power_resource_list_lock);
+	guard(mutex)(&power_resource_list_lock);
 
 	if (!list_empty(&acpi_power_resource_list)) {
 		struct acpi_power_resource *r;
@@ -917,13 +900,10 @@ static void acpi_power_add_resource_to_list(struct acpi_power_resource *resource
 		list_for_each_entry(r, &acpi_power_resource_list, list_node)
 			if (r->order > resource->order) {
 				list_add_tail(&resource->list_node, &r->list_node);
-				goto out;
+				return;
 			}
 	}
 	list_add_tail(&resource->list_node, &acpi_power_resource_list);
-
- out:
-	mutex_unlock(&power_resource_list_lock);
 }
 
 struct acpi_device *acpi_add_power_resource(acpi_handle handle)
@@ -1023,37 +1003,33 @@ void acpi_resume_power_resources(void)
 {
 	struct acpi_power_resource *resource;
 
-	mutex_lock(&power_resource_list_lock);
+	guard(mutex)(&power_resource_list_lock);
 
 	list_for_each_entry(resource, &acpi_power_resource_list, list_node) {
 		int result;
 		u8 state;
 
-		mutex_lock(&resource->resource_lock);
+		guard(mutex)(&resource->resource_lock);
 
 		resource->state = ACPI_POWER_RESOURCE_STATE_UNKNOWN;
 		result = acpi_power_get_state(resource, &state);
-		if (result) {
-			mutex_unlock(&resource->resource_lock);
+		if (result)
 			continue;
-		}
 
-		if (state == ACPI_POWER_RESOURCE_STATE_OFF
-		    && resource->ref_count) {
-			if (hp_eb_gp12pxp_quirk &&
-			    resource_is_gp12pxp(resource->device.handle)) {
-				acpi_resume_on_eb_gp12pxp(resource);
-			} else {
-				acpi_handle_debug(resource->device.handle,
-						  "Refcount out of sync, turning ON\n");
-				__acpi_power_on(resource);
-			}
+		if (state != ACPI_POWER_RESOURCE_STATE_OFF || !resource->ref_count)
+			continue;
+
+		if (hp_eb_gp12pxp_quirk &&
+		    resource_is_gp12pxp(resource->device.handle)) {
+			acpi_resume_on_eb_gp12pxp(resource);
+			continue;
 		}
 
-		mutex_unlock(&resource->resource_lock);
-	}
+		acpi_handle_debug(resource->device.handle,
+				  "Refcount out of sync, turning ON\n");
 
-	mutex_unlock(&power_resource_list_lock);
+		__acpi_power_on(resource);
+	}
 }
 #endif
 
@@ -1172,12 +1148,12 @@ void acpi_turn_off_unused_power_resources(bool full_sync)
 	if (full_sync && unused_power_resources_quirk)
 		return;
 
-	mutex_lock(&power_resource_list_lock);
+	guard(mutex)(&power_resource_list_lock);
 
 	list_for_each_entry_reverse(resource, &acpi_power_resource_list, list_node) {
 		u8 state;
 
-		mutex_lock(&resource->resource_lock);
+		guard(mutex)(&resource->resource_lock);
 
 		if (!resource->ref_count && ((resource->sync_state &&
 		     !acpi_power_get_state(resource, &state)) || full_sync) &&
@@ -1187,11 +1163,7 @@ void acpi_turn_off_unused_power_resources(bool full_sync)
 		}
 
 		resource->sync_state = false;
-
-		mutex_unlock(&resource->resource_lock);
 	}
-
-	mutex_unlock(&power_resource_list_lock);
 }
 
 void __init acpi_power_resources_init(void)
-- 
2.51.3




