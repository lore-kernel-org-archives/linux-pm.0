Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363882;
	b=PoCTzHpGlmdzvdPYfEOGQ4cHd1lWREOBWp6Pi8UaWQdy0S8/6CTDsUUMfpoo1vnSR9ra
	 F54LebTZXpTEmzvZdp0oNsJ8IR00yX1jOxLTFTXh8nRiBfRuu0gTKCXP9b9kIPKnshabp
	 nXmXQrfRpcacX+482zqyTs+J5Bs+W5Yz+coFCUkvqR6CTji6WquWyoWuuD0rs15MrepcO
	 QBjLPJG0cbHWNHNjymZALnTLZCAPc4n8gB9tOpYMMr4YtBRe12nuqREVUQtYqHG1xKxRc
	 PFgBD+5gekGA3DPBGGSkolnJiahXyZKOt1RSscvOT2P1AOidy/DqHm/cdlZPLTxfrZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363882;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=nwoa9G9E7dmUN0U1XiWzhINrdTGCETF3teT5mbM3McM=;
	b=T4py75fJXZcWh0YqlW8PfeQYF3fKGzupzMpjX1sCm3T8a9FF2xhQ41A4eX/zVzJF6L2a
	 7A6pYYkF3DG9Am6m0DIbsTin76mSeA5seDEN9Y1GwYyP7QY+b185RqTUUmcvZluIX1TIA
	 NmjvzhQ4b4VhqyQd+RUbnQpexBWGsOZHZlL/b8vuL3MwHIEZU5wAgVqISIY5OiP+CXIYN
	 3yFiKyDjf/GObFVSOErlB6KRQH57G5x79SVviXymymlAiCwPdQKDsCDDN57+SAXAk8ynU
	 7D4T5SqqU8vGJVwEn2U/IoZV9ljPhiRvrm8oyXkqybXME9YgoYcfFNlk82mFrdhFvpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlL2H62P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777A7606A685;
	Tue, 15 Dec 2026 19:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlL2H62P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8861F1F01571;
	Tue, 15 Dec 2026 19:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363882;
	bh=nwoa9G9E7dmUN0U1XiWzhINrdTGCETF3teT5mbM3McM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QlL2H62PEYz2Dcrsz82nSPT3vu0QFKyEd5kN9UJluHtuxg1OsedOSp3hdroQ35kdQ
	 uj7SLcmIFM2oGo8fYWVQ8JlSk8UV5tK2c8b5YlrSTvensCNnC1/AMWNTZcRQRKEnWs
	 a/ksMDt+EjiwWIcCr+DMOQt7xb9Tyz/28p2It516rMP+z085yVciAHRaWnTfdyt3wW
	 xcE74uKhr/9XawEpXsW6MYokjho2kupfclXvMv++dC0xV4XMEoyGb3kg48v2O7a2RC
	 MW93P9AvP2eT73UehWjbU57F9PWsYwZ0AiDQbhlq5Iygx+MY/mgDm5+uLx0RFTZLtL
	 zSf3HbCl/Q2Zg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 06/14] ACPI: PM: Postpone adjustment of wakeup power resources
Date: Tue, 15 Dec 2026 20:34:09 +0100
Message-ID: <8031243.EvYhyI6sBW@rafael.j.wysocki>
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

During wakeup initialization, acpi_power_wakeup_list_init() adjusts
wakeup power resources to be off when they are not reference-counted,
but that happens too early.

Namely, on some systems wakeup power resources are also used for device
power management, so if they are turned off early during initialization,
they may need to be turned back on almost immediately thereafter, which
is undesirable.

This has become visible after commit 2f4ddf2bd1ba ("ACPI: scan: Stop
calling acpi_bus_init_power() early") because previously power
management was initialized earlier for ACPI device objects supporting
it, so if they were in D0 to start with, their power resources would
be reference-counted before initializing wakeup [1].  Still, it is more
of a useless overhead matter than a functional issue.

To avoid it, remove the power resource adjustment code from
acpi_power_wakeup_list_init() and sync wakeup power resource state
after carrying out both enumeration passes in acpi_bus_scan() with
the help of modified acpi_turn_off_unused_power_resources().

Mark the power resources processed during wakeup initialization so
that only their state is synced at the end of acpi_bus_scan(), and
keep the existing full sync behavior for the other callers.

Link: https://lore.kernel.org/linux-acpi/CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCaRw7ptF=e1zyFQ@mail.gmail.com/ [1]
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/internal.h |  2 +-
 drivers/acpi/power.c    | 26 ++++++++++++++------------
 drivers/acpi/scan.c     | 14 ++++++++++----
 drivers/acpi/sleep.c    |  2 +-
 4 files changed, 26 insertions(+), 18 deletions(-)

diff --git a/drivers/acpi/internal.h b/drivers/acpi/internal.h
index 472c383eaaec..b474c0eeba09 100644
--- a/drivers/acpi/internal.h
+++ b/drivers/acpi/internal.h
@@ -151,7 +151,7 @@ int acpi_device_sleep_wake(struct acpi_device *dev,
 int acpi_power_get_inferred_state(struct acpi_device *device, int *state);
 int acpi_power_on_resources(struct acpi_device *device, int state);
 int acpi_power_transition(struct acpi_device *device, int state);
-void acpi_turn_off_unused_power_resources(void);
+void acpi_turn_off_unused_power_resources(bool full_sync);
 
 /* --------------------------------------------------------------------------
                               Device Power Management
diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index bf839c7f981b..b27b2fafb308 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -53,6 +53,7 @@ struct acpi_power_resource {
 	u32 order;
 	unsigned int ref_count;
 	u8 state;
+	bool sync_state;
 	struct mutex resource_lock;
 	struct list_head dependents;
 };
@@ -619,18 +620,10 @@ int acpi_power_wakeup_list_init(struct list_head *list, int *system_level_p)
 
 	list_for_each_entry(entry, list, node) {
 		struct acpi_power_resource *resource = entry->resource;
-		u8 state;
 
 		mutex_lock(&resource->resource_lock);
 
-		/*
-		 * Make sure that the power resource state and its reference
-		 * counter value are consistent with each other.
-		 */
-		if (!resource->ref_count &&
-		    !acpi_power_get_state(resource, &state) &&
-		    state == ACPI_POWER_RESOURCE_STATE_ON)
-			__acpi_power_off(resource);
+		resource->sync_state = true;
 
 		if (system_level > resource->system_level)
 			system_level = resource->system_level;
@@ -1166,25 +1159,34 @@ static const struct dmi_system_id dmi_leave_unused_power_resources_on[] = {
 
 /**
  * acpi_turn_off_unused_power_resources - Turn off power resources not in use.
+ * @full_sync: If set, check all of the registered power resources.
+ *
+ * If @full_sync is not set, power resources with sync_state unset are skipped
+ * and quirks are not taken into account.
  */
-void acpi_turn_off_unused_power_resources(void)
+void acpi_turn_off_unused_power_resources(bool full_sync)
 {
 	struct acpi_power_resource *resource;
 
-	if (unused_power_resources_quirk)
+	if (full_sync && unused_power_resources_quirk)
 		return;
 
 	mutex_lock(&power_resource_list_lock);
 
 	list_for_each_entry_reverse(resource, &acpi_power_resource_list, list_node) {
+		u8 state;
+
 		mutex_lock(&resource->resource_lock);
 
-		if (!resource->ref_count &&
+		if (!resource->ref_count && ((resource->sync_state &&
+		     !acpi_power_get_state(resource, &state)) || full_sync) &&
 		    resource->state == ACPI_POWER_RESOURCE_STATE_ON) {
 			acpi_handle_debug(resource->device.handle, "Turning OFF\n");
 			__acpi_power_off(resource);
 		}
 
+		resource->sync_state = false;
+
 		mutex_unlock(&resource->resource_lock);
 	}
 
diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index 247a173bbc9d..2b285cf34931 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -2809,6 +2809,7 @@ fs_initcall(acpi_reserve_motherboard_resources);
 int acpi_bus_scan(acpi_handle handle)
 {
 	struct acpi_device *device = NULL;
+	int ret = 0;
 
 	/* Pass 1: Avoid enumerating devices with missing dependencies. */
 
@@ -2817,8 +2818,10 @@ int acpi_bus_scan(acpi_handle handle)
 				    acpi_bus_check_add_1, NULL, NULL,
 				    (void **)&device);
 
-	if (!device)
-		return -ENODEV;
+	if (!device) {
+		ret = -ENODEV;
+		goto exit;
+	}
 
 	/*
 	 * Set up ACPI _CRS CSI-2 software nodes using information extracted
@@ -2836,7 +2839,10 @@ int acpi_bus_scan(acpi_handle handle)
 
 	acpi_mipi_crs_csi2_cleanup();
 
-	return 0;
+exit:
+	acpi_turn_off_unused_power_resources(false);
+
+	return ret;
 }
 EXPORT_SYMBOL(acpi_bus_scan);
 
@@ -2965,7 +2971,7 @@ void __init acpi_scan_init(void)
 	if (!acpi_gbl_reduced_hardware)
 		acpi_bus_scan_fixed();
 
-	acpi_turn_off_unused_power_resources();
+	acpi_turn_off_unused_power_resources(true);
 
 	acpi_scan_initialized = true;
 
diff --git a/drivers/acpi/sleep.c b/drivers/acpi/sleep.c
index 641056e0252b..ccf2aa4437b5 100644
--- a/drivers/acpi/sleep.c
+++ b/drivers/acpi/sleep.c
@@ -538,7 +538,7 @@ static void acpi_pm_start(u32 acpi_state)
  */
 static void acpi_pm_end(void)
 {
-	acpi_turn_off_unused_power_resources();
+	acpi_turn_off_unused_power_resources(true);
 	acpi_scan_lock_release();
 	/*
 	 * This is necessary in case acpi_pm_finish() is not called during a
-- 
2.51.3




