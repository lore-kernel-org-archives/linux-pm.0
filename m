Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363893;
	b=lD76/lrDX/q9WKyeBpVnsNibrGC8cn67D3/VtqHqOAFOdaXXEc6MVybaKDR2AsQTnMiv
	 WJlhw4V/A2A4kPCn3AKRaGSIC7yYN4+wsDGpcWhWdA88IlPcdYFz7gyx73P2ZypDNt132
	 iiNVauZhxyGHjCFJlO+45AWMUD9FhbRWfqCV32tEJ+i/HvneN4vOHYGlF5F4+7TRm2A3Q
	 0FsyNM7rc6JeEgWQgNAWcUO5dd7QKlLCNgg3TSbQiBV9ktSEHFj6OSmFQaAM9cl902UAk
	 qMqkyvWIX7A/ufab0skA0lVSBZK3AC3lzW2Uest0Gdn9/GUZDRxMV2P/eZSs9tK4VSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=A7zH7G5Q65TKp57yaZ/PTMYsoAH0iU3kjX4lnThR0M0=;
	b=x5YA264OxglBwFYuk9/eQxH5YTayH5A2nnDbL28sh31+k62LE9cwniUY5YUHO3g8eNiC
	 MkbW9nJSHp5Vl1XJfFuaBYAAJoRJ81tS3Dbz6PXo1DymfFTxFkUmqsyfklnlw5YRr/Ju6
	 xpChEcDgMXH2XQ8uWT0tNFwwWl8D0jvzt0fzootR2vOrFoKib3EL2HE+30L2E4JRZkUfz
	 nMF23gUq0MBXwbHBT5PEZYkipRQjc8e3diUPqWO4dINZRlG1uDV6YlV+nz82DGy+2H/b5
	 MFo04pVSwgdNHwa4PdbQIKWaVo3rDEiwWLk/2ysB9QNgzhs9nBjKt4kHKxPXYvW72nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFJAATji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED00606A336;
	Tue, 15 Dec 2026 19:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFJAATji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192001F00936;
	Tue, 15 Dec 2026 19:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363892;
	bh=A7zH7G5Q65TKp57yaZ/PTMYsoAH0iU3kjX4lnThR0M0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QFJAATji/UpbNEyRDX9SFcQUD6JY3XFhBBQZtEe+UOKHvvcXNxOTq1+EVyOa9u/MR
	 +oZ0y0J10hiIAJgoIseM9szptzhBU/47fMMzhyx9Buxct2wDt5s8bIVlpkIwRGsZ3B
	 2MO8remumGCYeChCbhCfRZSleVhjeVfcSMu26pGdCdFvJ4WpOKz1d6OCJZ0urMgNtK
	 eBIJw4TEPmQeWrqbH2NIE+XmmE5YuJLqhMB3HWCNWuGPrSLhT6iAWmfO3YiLAtatv9
	 r7x9WkTADoWlULBNakvRyE64O2fV64cbL6tsMP64kl8na/XhkdN/xqfDe5W2ypvgQ6
	 kXgIY8D/sBLcg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 02/14] ACPI: PM: Avoid extracting power resources if there are none
 for D0
Date: Tue, 15 Dec 2026 20:31:26 +0100
Message-ID: <3079715.e9J7NaK4W3@rafael.j.wysocki>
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

If the power resource list for power state D0 is empty,
power.flags.power_resources remains unset which causes
acpi_free_power_resources_lists() to skip the removal of the
power resource lists associated with the deeper power states
and leak the entries in those lists, if not empty.

Address that by rearranging acpi_bus_get_power_flags() to initialize
power state D0 upfront and avoid extracting power resources for the
other states if there are none for D0, which involves updating
acpi_bus_init_power_state() to take an additional argument.

This also prevents power states D1 and D2 from being marked as valid
if _PSx are not present for those states and power resources are not
used because there are none for D0.

While at it, acpi_evaluate_object_typed() is used for _PRx evaluation
in acpi_bus_init_power_state() and one redundant sanity check is
dropped from that function.

Fixes: 956ad9d98b73 ("ACPI: PM: Avoid using power resources if there are none for D0")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/scan.c | 56 +++++++++++++++++++++++++--------------------
 1 file changed, 31 insertions(+), 25 deletions(-)

diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index dfab7f0d78bf..9c9ab519bd10 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -1129,26 +1129,29 @@ static void acpi_bus_get_wakeup_device_flags(struct acpi_device *device)
 		acpi_power_resources_list_free(&device->wakeup.resources);
 }
 
-static void acpi_bus_init_power_state(struct acpi_device *device, int state)
+static void acpi_bus_init_power_state(struct acpi_device *device, int state,
+				      bool extract_power_resources)
 {
 	struct acpi_device_power_state *ps = &device->power.states[state];
 	char pathname[5] = { '_', 'P', 'R', '0' + state, '\0' };
-	struct acpi_buffer buffer = { ACPI_ALLOCATE_BUFFER, NULL };
 	acpi_status status;
 
 	INIT_LIST_HEAD(&ps->resources);
 
-	/* Evaluate "_PRx" to get referenced power resources */
-	status = acpi_evaluate_object(device->handle, pathname, NULL, &buffer);
-	if (ACPI_SUCCESS(status)) {
-		union acpi_object *package = buffer.pointer;
+	if (extract_power_resources) {
+		struct acpi_buffer buffer = { ACPI_ALLOCATE_BUFFER, NULL };
+
+		/* Evaluate "_PRx" to get referenced power resources */
+		status = acpi_evaluate_object_typed(device->handle, pathname,
+						    NULL, &buffer, ACPI_TYPE_PACKAGE);
+		if (ACPI_SUCCESS(status)) {
+			union acpi_object *package = buffer.pointer;
 
-		if (buffer.length && package
-		    && package->type == ACPI_TYPE_PACKAGE
-		    && package->package.count)
-			acpi_extract_power_resources(package, 0, &ps->resources);
+			if (package && package->package.count)
+				acpi_extract_power_resources(package, 0, &ps->resources);
 
-		ACPI_FREE(buffer.pointer);
+			ACPI_FREE(buffer.pointer);
+		}
 	}
 
 	/* Evaluate "_PSx" to see if we can do explicit sets */
@@ -1194,8 +1197,19 @@ static void acpi_bus_get_power_flags(struct acpi_device *device)
 	/*
 	 * Enumerate supported power management states
 	 */
-	for (i = ACPI_STATE_D0; i <= ACPI_STATE_D3_HOT; i++)
-		acpi_bus_init_power_state(device, i);
+	acpi_bus_init_power_state(device, ACPI_STATE_D0, true);
+	/*
+	 * Use power resources only if the D0 list of them is populated, because
+	 * some platforms may provide _PR3 only to indicate D3cold support and
+	 * in those cases the power resources list returned by it may be bogus.
+	 */
+	if (!list_empty(&device->power.states[ACPI_STATE_D0].resources))
+		device->power.flags.power_resources = 1;
+
+	for (i = ACPI_STATE_D1; i <= ACPI_STATE_D3_HOT; i++) {
+		acpi_bus_init_power_state(device, i,
+					  device->power.flags.power_resources);
+	}
 
 	INIT_LIST_HEAD(&device->power.states[ACPI_STATE_D3_COLD].resources);
 
@@ -1205,19 +1219,11 @@ static void acpi_bus_get_power_flags(struct acpi_device *device)
 	device->power.states[ACPI_STATE_D3_HOT].flags.valid = 1;
 
 	/*
-	 * Use power resources only if the D0 list of them is populated, because
-	 * some platforms may provide _PR3 only to indicate D3cold support and
-	 * in those cases the power resources list returned by it may be bogus.
+	 * D3cold is supported if the D3hot (_PR3) list of power resources is
+	 * not empty.
 	 */
-	if (!list_empty(&device->power.states[ACPI_STATE_D0].resources)) {
-		device->power.flags.power_resources = 1;
-		/*
-		 * D3cold is supported if the D3hot list of power resources is
-		 * not empty.
-		 */
-		if (!list_empty(&device->power.states[ACPI_STATE_D3_HOT].resources))
-			device->power.states[ACPI_STATE_D3_COLD].flags.valid = 1;
-	}
+	if (!list_empty(&device->power.states[ACPI_STATE_D3_HOT].resources))
+		device->power.states[ACPI_STATE_D3_COLD].flags.valid = 1;
 
 	device->power.state = ACPI_STATE_UNKNOWN;
 }
-- 
2.51.3




