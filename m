Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363869;
	b=CuMUjMbCRrz3AM56nsoaKoJlQWLwdYVLOMuSYGa/8UmHqnD78XsOwYEXBt0Umq0NMGNE
	 DwzkK/lgyp1z++MdtR3kCFkLgJ4VUFMkyZ43cM098L8eB96kxFrwgmRrEYeoKED9RG8lt
	 Xpoa8y+Iq1Vzhv8knDHvbqaa0XcoPTYAio1qPtkz3mTlDcJMHTdllDiyjm8rDmVKjvdZd
	 7nRdLTc8XV8p/extP3CjMAPV/vrz10lYxpVZoEyRpJaYN92MdA0FIsXIDI8X/vIQ7We69
	 BG9gHiMucubf8TDutbt91wAGTIWdF1iIfATiCdgJZzlp79zJ6QTDDOgTrSXUqLcPXwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=FdCRkYTl5+Jx8UE/3m+0q6nIn+89Vjw16qxS1oJ+pP4=;
	b=jSK4lotKW54hZIZv2xpZ9S2sn5yVObeecGEp/2OuL09FX5SnQ9DZMWEiXYMELOrbi+Jb
	 aiIqU8HFiBSsKvUU9CvPyQzXJJV9O+huGapDifeZqg3Iz58gGMIEp70DYBZFrtQCfiOgQ
	 O9k7w86yz1ci2gYujFF/KworgYJbfDtu8u0TqYGWEygHqRazS4CyBUcFQX2O0aqmeDWdX
	 WpN+N1Tsvumn7pxJqa01puqqeodh1/9lM/sqKUhfVvQOi6AShZlFLQGSsXCAJqtO6kRVc
	 zz7fLWpFq+tPKJo/tC2GAF0eMWq4fElSKPuapDrTrNlpInVbyi4GaDSgq4JPHkY9+ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2j+sjK7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E06606A68D;
	Tue, 15 Dec 2026 19:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2j+sjK7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40E9D1F01573;
	Tue, 15 Dec 2026 19:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363869;
	bh=FdCRkYTl5+Jx8UE/3m+0q6nIn+89Vjw16qxS1oJ+pP4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N2j+sjK7vJ97uMkY//VY8QzoOfpEjs+Kfbga0HvpmpHrv8Jgo0B2Cjy7jisQRodRZ
	 GdlWcgXMij5o+LryEe9e4tP8AfLD1Ts++nPVf73J6A8w8ZNrgzrOOsmIrSyizEGTLS
	 vC1v2C2VGiTx9RBDlb8BjwQHm9pFyAAxB21JB8TDN1T7jkELkW0iGP5REFTjBJBzwF
	 rrXgTMvIfXgnTaARYEp3pjX7tVwMiUHgW6zKAZnePsT+Vh0RrH17WpnQVScBIk5Cdf
	 A+zGP+cJRJMBwizAAfcWyW86OkzxK3wkjdvy/wiEjVX2bAeD2l9t4kLw4cxIwlKNoj
	 mgXSYGgZZCYyQ==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject: [PATCH v1 11/14] ACPI: PM: Rename and adjust acpi_power_get_state()
Date: Tue, 15 Dec 2026 20:37:42 +0100
Message-ID: <1984597.CQOukoFCf9@rafael.j.wysocki>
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

Since acpi_power_get_state() returns resource->state through its
second argument, unless it returns an error, its callers may use
resource->state directly after calling it instead of passing the
second pointer argument to it.

Accordingly, drop the second argument from acpi_power_get_state(),
rename it to acpi_power_update_state(), and adjust all of its callers.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/power.c | 38 +++++++++++++++-----------------------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index f9bee4119fb4..d5d43ef64d1e 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -208,24 +208,17 @@ static int __get_state(acpi_handle handle, u8 *state)
 	return 0;
 }
 
-static int acpi_power_get_state(struct acpi_power_resource *resource, u8 *state)
+static int acpi_power_update_state(struct acpi_power_resource *resource)
 {
-	if (resource->state == ACPI_POWER_RESOURCE_STATE_UNKNOWN) {
-		int ret;
-
-		ret = __get_state(resource->device.handle, &resource->state);
-		if (ret)
-			return ret;
-	}
+	if (resource->state != ACPI_POWER_RESOURCE_STATE_UNKNOWN)
+		return 0;
 
-	*state = resource->state;
-	return 0;
+	return __get_state(resource->device.handle, &resource->state);
 }
 
 static int acpi_power_get_list_state(struct list_head *list, u8 *state)
 {
 	struct acpi_power_resource_entry *entry;
-	u8 cur_state = ACPI_POWER_RESOURCE_STATE_OFF;
 
 	if (!list || !state)
 		return -EINVAL;
@@ -237,15 +230,17 @@ static int acpi_power_get_list_state(struct list_head *list, u8 *state)
 
 		guard(mutex)(&resource->resource_lock);
 
-		result = acpi_power_get_state(resource, &cur_state);
+		result = acpi_power_update_state(resource);
 		if (result)
 			return result;
 
-		if (cur_state != ACPI_POWER_RESOURCE_STATE_ON)
-			break;
+		if (resource->state != ACPI_POWER_RESOURCE_STATE_ON) {
+			*state = ACPI_POWER_RESOURCE_STATE_OFF;
+			return 0;
+		}
 	}
 
-	*state = cur_state;
+	*state = ACPI_POWER_RESOURCE_STATE_ON;
 	return 0;
 }
 
@@ -913,7 +908,6 @@ struct acpi_device *acpi_add_power_resource(acpi_handle handle)
 	union acpi_object acpi_object;
 	struct acpi_buffer buffer = { sizeof(acpi_object), &acpi_object };
 	acpi_status status;
-	u8 state_dummy;
 	int result;
 
 	if (device)
@@ -941,7 +935,7 @@ struct acpi_device *acpi_add_power_resource(acpi_handle handle)
 	resource->state = ACPI_POWER_RESOURCE_STATE_UNKNOWN;
 
 	/* Get the initial state or just flip it on if that fails. */
-	if (acpi_power_get_state(resource, &state_dummy))
+	if (acpi_power_update_state(resource))
 		__acpi_power_on(resource);
 
 	acpi_handle_info(handle, "New power resource\n");
@@ -1007,16 +1001,16 @@ void acpi_resume_power_resources(void)
 
 	list_for_each_entry(resource, &acpi_power_resource_list, list_node) {
 		int result;
-		u8 state;
 
 		guard(mutex)(&resource->resource_lock);
 
 		resource->state = ACPI_POWER_RESOURCE_STATE_UNKNOWN;
-		result = acpi_power_get_state(resource, &state);
+		result = acpi_power_update_state(resource);
 		if (result)
 			continue;
 
-		if (state != ACPI_POWER_RESOURCE_STATE_OFF || !resource->ref_count)
+		if (resource->state == ACPI_POWER_RESOURCE_STATE_ON ||
+		    !resource->ref_count)
 			continue;
 
 		if (hp_eb_gp12pxp_quirk &&
@@ -1151,12 +1145,10 @@ void acpi_turn_off_unused_power_resources(bool full_sync)
 	guard(mutex)(&power_resource_list_lock);
 
 	list_for_each_entry_reverse(resource, &acpi_power_resource_list, list_node) {
-		u8 state;
-
 		guard(mutex)(&resource->resource_lock);
 
 		if (!resource->ref_count && ((resource->sync_state &&
-		     !acpi_power_get_state(resource, &state)) || full_sync) &&
+		     !acpi_power_update_state(resource)) || full_sync) &&
 		    resource->state == ACPI_POWER_RESOURCE_STATE_ON) {
 			acpi_handle_debug(resource->device.handle, "Unused, turning OFF\n");
 			__acpi_power_off(resource);
-- 
2.51.3




