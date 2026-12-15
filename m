Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363879;
	b=yp4Db79ABM0vBKbU5wg9g2IaenwGcDKOtkpUqLRJ0m6qa6qItf2VyImyaPoQ2ocqzIOA
	 yJZeSkLMH59M3sx94zjwJzmHSBEd8nwspsJmXlHiGNuOkcKRRI7ab6WducFUkcyf60PJk
	 pNDrSNEluM58Y22JgXujcGvFjsqbAtsWwuXqfiO3gIpPznoAV9D0DjWFL9CuKpzBiDBdV
	 NKZaMZD1/GDZhUNy4Slbru4rYUYyCZ5ru7OqikQ1tgU0jvj36NPWkBFlgnV6sGzb00Ix+
	 0Gs5qhoDk+FCyEbd4C9mdvgyTxbasXca7Dr7SZ71ZyRhtM7HHfhcRZPSF9xvbKZlHNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=uIK92pUEbZ79SZ0rKytcL4w+OrtaaI3WYneJ+V9q/FY=;
	b=5lZFjWwXjAHhonLAvEGAEvMHlHjx9eynvODw2/QtEHMQetuQvtD3cu2sTwLWVC3fWi2Y
	 E2G27ECM/p4Gd8OMjuVNGZT2SFIokOSZDLQpaa2n5rFkLMxVNFsST7JzLJHcuBxg7cmnc
	 ORu2Eb26rI1RZWbFJJePCYI50He8tZxC6BroBdjokND5YtSa5xzJSBqGLDnoujWZ7KwCX
	 o1t2a4FNAC3oIWOkzoleOEPhsHqmguqK5D3WMuumsa6C/kw+OjlXxwCxhs/InhS+snPoE
	 +0M6ekOERmeLMvKYbv/4r4in5ZgpmW+/pG7OzyJb3UiAscjkcoaa1z0islnjeGBVMew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcG5iduG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CCC606A6B2;
	Tue, 15 Dec 2026 19:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcG5iduG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2ED21F0156F;
	Tue, 15 Dec 2026 19:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363879;
	bh=uIK92pUEbZ79SZ0rKytcL4w+OrtaaI3WYneJ+V9q/FY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZcG5iduG3nJUew01m0uNFIiY4pHe7tlE7qbO3z1XDqFVLs58/CMq+VPW8lCDbqVtR
	 FWc6XW3RfSpHIh7Yexy0nxY/UH53pyqd1O9uTL8KFwJ5nr/GDizK0O71UxjVpoLgw4
	 Yk3FCCVPTzMwU1SEUw8rvvC8LDK8DQQ9xNTw7grntRwNCKGFaSBffnEv9Pith3P0U7
	 D0XeAyLfoR5r51YNgnHVcZaTSN3DS25bUiX+CxUir4Bpc5w9V6o4XfK9GWiUcgLlxR
	 cXSoUan7PW3OOrB3ldv1WzpPxqttFOYvs1dQIPr0MLCjQ8yRy31eIk9qEdMKfb7rqo
	 Q79ks4hwxSvsg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject: [PATCH v1 07/14] ACPI: PM: Simplify acpi_power_wakeup_list_init()
Date: Tue, 15 Dec 2026 20:34:51 +0100
Message-ID: <3736269.iIbC2pHGDl@rafael.j.wysocki>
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

Since acpi_power_wakeup_list_init() always returns 0, it need not take
the second argument to return the system level value.

Make it return the system level value directly and adjust its only
caller, acpi_bus_extract_wakeup_device_power_package(), accordingly.

If the wakeup resource list is empty, acpi_power_wakeup_list_init()
returns the maximum possible system level, so comparing its return
value with wakeup->sleep_state is sufficient in
acpi_bus_extract_wakeup_device_power_package() and the
list_empty() check can be dropped from there.  Moreover, doing so
also prevents using a sleep state deeper than S5 when the wakeup
power resource list is empty which does not make sense.

While at it, use ACPI_STATE_S5 as the maximum possible system level
in acpi_power_wakeup_list_init() instead of using the number 5
directly.

Fixes: 0596a52b8357 ("ACPI: Use system level attribute of wakeup power resources")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/internal.h |  2 +-
 drivers/acpi/power.c    |  8 ++++----
 drivers/acpi/scan.c     | 24 +++++++-----------------
 3 files changed, 12 insertions(+), 22 deletions(-)

diff --git a/drivers/acpi/internal.h b/drivers/acpi/internal.h
index b474c0eeba09..1f72fdc4a93c 100644
--- a/drivers/acpi/internal.h
+++ b/drivers/acpi/internal.h
@@ -145,7 +145,7 @@ int acpi_extract_power_resources(union acpi_object *package, unsigned int start,
 				 struct list_head *list);
 struct acpi_device *acpi_add_power_resource(acpi_handle handle);
 void acpi_power_add_remove_device(struct acpi_device *adev, bool add);
-int acpi_power_wakeup_list_init(struct list_head *list, int *system_level);
+int acpi_power_wakeup_list_init(struct list_head *list);
 int acpi_device_sleep_wake(struct acpi_device *dev,
 			   int enable, int sleep_state, int dev_state);
 int acpi_power_get_inferred_state(struct acpi_device *device, int *state);
diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index b27b2fafb308..67afb641d899 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -613,10 +613,10 @@ void acpi_power_add_remove_device(struct acpi_device *adev, bool add)
 				       &attr_groups[state], add);
 }
 
-int acpi_power_wakeup_list_init(struct list_head *list, int *system_level_p)
+int acpi_power_wakeup_list_init(struct list_head *list)
 {
 	struct acpi_power_resource_entry *entry;
-	int system_level = 5;
+	int system_level = ACPI_STATE_S5;
 
 	list_for_each_entry(entry, list, node) {
 		struct acpi_power_resource *resource = entry->resource;
@@ -630,8 +630,8 @@ int acpi_power_wakeup_list_init(struct list_head *list, int *system_level_p)
 
 		mutex_unlock(&resource->resource_lock);
 	}
-	*system_level_p = system_level;
-	return 0;
+
+	return system_level;
 }
 
 /* --------------------------------------------------------------------------
diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index 2b285cf34931..ee242105be4e 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -1000,6 +1000,7 @@ static int acpi_bus_extract_wakeup_device_power_package(struct acpi_device *dev)
 	union acpi_object *element = NULL;
 	acpi_status status;
 	int err = -ENODATA;
+	int sleep_state;
 
 	INIT_LIST_HEAD(&wakeup->resources);
 
@@ -1048,23 +1049,12 @@ static int acpi_bus_extract_wakeup_device_power_package(struct acpi_device *dev)
 	if (err)
 		goto out;
 
-	if (!list_empty(&wakeup->resources)) {
-		int sleep_state;
-
-		err = acpi_power_wakeup_list_init(&wakeup->resources,
-						  &sleep_state);
-		if (err) {
-			acpi_handle_warn(handle, "Retrieving current states "
-					 "of wakeup power resources failed\n");
-			acpi_power_resources_list_free(&wakeup->resources);
-			goto out;
-		}
-		if (sleep_state < wakeup->sleep_state) {
-			acpi_handle_warn(handle, "Overriding _PRW sleep state "
-					 "(S%d) by S%d from power resources\n",
-					 (int)wakeup->sleep_state, sleep_state);
-			wakeup->sleep_state = sleep_state;
-		}
+	sleep_state = acpi_power_wakeup_list_init(&wakeup->resources);
+	if (sleep_state < wakeup->sleep_state) {
+		acpi_handle_warn(handle,
+				 "Overriding _PRW sleep state (S%d) by inferred S%d\n",
+				 (int)wakeup->sleep_state, sleep_state);
+		wakeup->sleep_state = sleep_state;
 	}
 
  out:
-- 
2.51.3




