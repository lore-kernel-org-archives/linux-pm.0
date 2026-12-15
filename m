Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363887;
	b=Cr7iXzkafA40OuE4V2m0oN7nXOCJB4ASpq27l8XYuLN5ZiBHL2hGpsJuSLINiNg3sub6
	 zORzAOqa2YhiBxbYjMzy9VhnrFsPBmC+Xv6qy0mZG5ZER/bNP+vXPGatj2HRxiJFhqXPz
	 yMrdcd673dJlpcSLdYcWBd3lUNZUqOwBjVgoXe9b6tOn9anvw7nSNaFyHwP1WfT+heSCT
	 Qi1fadgV0ArAsSW9BdP4fI12+8W1kmqZhOnOcEDOARXqvDbtNupJ2HwTPv+Hp/NweJBR6
	 u2YYzrF4LsqvxIjNyCgph/GiPnpRvRy/tDyGUZ+vmR3vf2DC3KXceH7Q5j7IgAJRdoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=+jD+K3T/XUjcPE/V+aojg/m2LRC/r+cUmkGKc/Wb3do=;
	b=4+wTEwVxbBH0Z7LJickNtQbWk0hErxnHOsKpLTWIGtTE8gWXCJxe9RGjoArn3M//VwO2
	 qfXZIGT+oIY7JYh/uyOtz+CRGNPQdS/jxfjcoEMLGCKXwfLO+1rxnI/CtAaGg7gkUPQzQ
	 MNIqCXUR/5qLg7y232PjLlng8ohae6Cv7GBjy7ckHFvVpm+GCgRaUCkUDnYKHSuSYYx71
	 9P7GCVWGVrBrIJg6FOYSiM60kAkDD1Bn9OVNMS9zOwhGN5A7A5v2Ai7Ze41FeUHmkQ7Lp
	 prHcGE0pEdBEPgZsXM1XpFTaBWI7as9ZDSfyO+TrUzFl6fgS9M3tylYybtvBUGIH2hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KH4EmiTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6504606A31D;
	Tue, 15 Dec 2026 19:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KH4EmiTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8C361F01564;
	Tue, 15 Dec 2026 19:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363887;
	bh=+jD+K3T/XUjcPE/V+aojg/m2LRC/r+cUmkGKc/Wb3do=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KH4EmiTnKePLws+PKcbzIusKwJK3+3krRhPZh7/QDmYe8U1fAxRKeSqBjoWCYNCbU
	 1ZxszznwQ6J0MAh/BI4KSBNsmFruwMtnZh/aVtULPnCiPCm/wCTD0gkNB7xEHrFb/g
	 IbFQZxGKkZ0suDEI9Q4z3yyudHu9Ndl7UXTJoTraoS/TY5Eytt1OAGLx40aKWAQutA
	 sSxiiI+8+UDinMgh01oCnKlpAHNh8iy6nDeB7JE/UqG3jrs0sIxpKCQO3NBib6w8pF
	 W2AB4WGvuDAv7PjnrRDaKz2MoSvzYAPVK2oztRkG6GvazGKpDDEDGkMdpxqyCjFEt5
	 IB6DQz7j+F8iA==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 04/14] ACPI: PM: Add sanity checks to _PRW return package
 processing
Date: Tue, 15 Dec 2026 20:32:46 +0100
Message-ID: <10966831.nUPlyArG6x@rafael.j.wysocki>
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

If the _PRW return object is not a package, attempting to parse it
may lead to out-of-bounds accesses.  Moreover, if it is a package
and it contains an object reference that should point to a GPE
device, but points to an object that does not in fact represent a
device at all, an attempt to use it acpi_setup_gpe_for_wake() down
the road will crash the kernel.

To address these potential issues, use acpi_evaluate_object_typed()
for _PRW evaluation in acpi_bus_extract_wakeup_device_power_package()
and pass ACPI_TYPE_PACKAGE to it as the required type.  Also check
actual_type for the object reference mentioned above to ensure that
it points to a device object.

While at it, drop the pointless "_PRW" comment from
acpi_bus_extract_wakeup_device_power_package().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/scan.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index 9c9ab519bd10..247a173bbc9d 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -1003,8 +1003,8 @@ static int acpi_bus_extract_wakeup_device_power_package(struct acpi_device *dev)
 
 	INIT_LIST_HEAD(&wakeup->resources);
 
-	/* _PRW */
-	status = acpi_evaluate_object(handle, "_PRW", NULL, &buffer);
+	status = acpi_evaluate_object_typed(handle, "_PRW", NULL, &buffer,
+					    ACPI_TYPE_PACKAGE);
 	if (ACPI_FAILURE(status)) {
 		acpi_handle_info(handle, "_PRW evaluation failed: %s\n",
 				 acpi_format_exception(status));
@@ -1021,16 +1021,16 @@ static int acpi_bus_extract_wakeup_device_power_package(struct acpi_device *dev)
 		goto out;
 
 	if (element->type == ACPI_TYPE_PACKAGE) {
-		if ((element->package.count < 2) ||
-		    (element->package.elements[0].type !=
-		     ACPI_TYPE_LOCAL_REFERENCE)
-		    || (element->package.elements[1].type != ACPI_TYPE_INTEGER))
+		union acpi_object *elem = element->package.elements;
+
+		if (element->package.count < 2 ||
+		    elem[0].type != ACPI_TYPE_LOCAL_REFERENCE ||
+		    elem[0].reference.actual_type != ACPI_TYPE_DEVICE ||
+		    elem[1].type != ACPI_TYPE_INTEGER)
 			goto out;
 
-		wakeup->gpe_device =
-		    element->package.elements[0].reference.handle;
-		wakeup->gpe_number =
-		    (u32) element->package.elements[1].integer.value;
+		wakeup->gpe_device = elem[0].reference.handle;
+		wakeup->gpe_number = elem[1].integer.value;
 	} else if (element->type == ACPI_TYPE_INTEGER) {
 		wakeup->gpe_device = NULL;
 		wakeup->gpe_number = element->integer.value;
-- 
2.51.3




