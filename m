Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363861;
	b=TpV9NCWBov+w2GDohPMvqTnCuLtTDueI4PeLnHDZx1CnAu/QjbxKSreZrCou/rCN6rmo
	 qTQGkO0AqSaJzLu1bmrjoRjb+Ufdn2XkJxxQj1qxWGWs6pDtlkuQ9S+3Jv1lX52mgXGnZ
	 EPqI5jL8j58ntpjNURby2mQUAfK35OY5AkE3XBS+HhpLtb+FNq7SNAAsq7tN6Yd4GCEa8
	 v5DTjSonG9i3qWttuUyUWsIWdB+yruTWAJoYq2p29EX+Ua0ZTcVTmhSdYBq0lnVDHlMzy
	 E7JxPIbuh6E2hBmez4uY0M09HwHM5kSTSPblEyUdwxy2dS3n5zC3r3QRR6rrkl5OGIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=2LAONFywiDql2satjWRu1m/k8jy6BLYdm63hAcfne4g=;
	b=T9FspjtReVDcw/as2pq8vrinZUd1mMA0j6aezh8Q3kyagr52m7gayLi0DSkY5q1aX1aJ
	 oPik1Zo8jIY5wAkiqHIst1nvpFQvBOaOZ/bfVPadKqfjFPC4bDd+7x/IaoZGwhjbJEtst
	 Q4J70w0/EB8zIRM4Z9n2UMur57jguVPnWMjsHTTnISksmgy9FBAgf3lygBV8VTcYfbp9R
	 232UuNVSJzxANNwxKn+V0XEjh+VP4f6qjPGcZa/k3hSm+5cgVnX5U00JXKcHTbi3UoVgT
	 hNGpZp8UTSVB+A11ICqf9jUvVsHrK15bifldVfS1s8fM/X2vLU4K9+n558kplVCaf0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NK+7oRYf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FBF606A31D;
	Tue, 15 Dec 2026 19:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NK+7oRYf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7191F00936;
	Tue, 15 Dec 2026 19:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363861;
	bh=2LAONFywiDql2satjWRu1m/k8jy6BLYdm63hAcfne4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NK+7oRYf93F2mFOt1EUUGEsKQDQr0GzFRuNi4EIZKKCrYEJcY14Vg5Xd37KCvrxia
	 BLu5y8jqMia4naAnk36ChY3DwNq6IRQ1VL6DB9E9IfIdDrsG6qgEykBUdknAte7+V+
	 akchPXsWOAb7NpYjZ43gjuWfzTWXDP6fqE/xgcrO6DsmVImB8Dlgw3YC8fvghyS3wa
	 R89z+j/91T33XrGYNynYW/a3VkpUwXqG2Jz1af/kIoYzxiGkGEN/4yT3xfOWckDPps
	 z3J6MS4bBEq9ySD53ZmXZSZJyRFbEZNNBpl8C9VLbvAprf9Al+eTvzMv3dli4ik474
	 goPx+CBVEoMMA==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 14/14] ACPI: PM: Use __free() for freeing _PRW and _PRx return
 objects
Date: Tue, 15 Dec 2026 20:39:36 +0100
Message-ID: <3931674.MHq7AAxBmi@rafael.j.wysocki>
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

Use acpi_object_free for auto-freeing the _PRW return object in
acpi_bus_extract_wakeup_device_power_package() which allows some
goto statements to be dropped from it.

Also use acpi_object_free for auto-freeing the _PRx return object in
acpi_bus_init_power_state() for consistency.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/scan.c | 29 ++++++++++++-----------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index ee242105be4e..bb81e0c22d43 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -996,11 +996,10 @@ static int acpi_bus_extract_wakeup_device_power_package(struct acpi_device *dev)
 	acpi_handle handle = dev->handle;
 	struct acpi_device_wakeup *wakeup = &dev->wakeup;
 	struct acpi_buffer buffer = { ACPI_ALLOCATE_BUFFER, NULL };
-	union acpi_object *package = NULL;
-	union acpi_object *element = NULL;
+	union acpi_object *element;
 	acpi_status status;
-	int err = -ENODATA;
 	int sleep_state;
+	int err;
 
 	INIT_LIST_HEAD(&wakeup->resources);
 
@@ -1009,17 +1008,17 @@ static int acpi_bus_extract_wakeup_device_power_package(struct acpi_device *dev)
 	if (ACPI_FAILURE(status)) {
 		acpi_handle_info(handle, "_PRW evaluation failed: %s\n",
 				 acpi_format_exception(status));
-		return err;
+		return -ENODATA;
 	}
 
-	package = (union acpi_object *)buffer.pointer;
+	union acpi_object *package __free(acpi_object_free) = buffer.pointer;
 
 	if (!package || package->package.count < 2)
-		goto out;
+		return -ENODATA;
 
 	element = &(package->package.elements[0]);
 	if (!element)
-		goto out;
+		return -ENODATA;
 
 	if (element->type == ACPI_TYPE_PACKAGE) {
 		union acpi_object *elem = element->package.elements;
@@ -1028,7 +1027,7 @@ static int acpi_bus_extract_wakeup_device_power_package(struct acpi_device *dev)
 		    elem[0].type != ACPI_TYPE_LOCAL_REFERENCE ||
 		    elem[0].reference.actual_type != ACPI_TYPE_DEVICE ||
 		    elem[1].type != ACPI_TYPE_INTEGER)
-			goto out;
+			return -ENODATA;
 
 		wakeup->gpe_device = elem[0].reference.handle;
 		wakeup->gpe_number = elem[1].integer.value;
@@ -1036,18 +1035,18 @@ static int acpi_bus_extract_wakeup_device_power_package(struct acpi_device *dev)
 		wakeup->gpe_device = NULL;
 		wakeup->gpe_number = element->integer.value;
 	} else {
-		goto out;
+		return -ENODATA;
 	}
 
 	element = &(package->package.elements[1]);
 	if (element->type != ACPI_TYPE_INTEGER)
-		goto out;
+		return -ENODATA;
 
 	wakeup->sleep_state = element->integer.value;
 
 	err = acpi_extract_power_resources(package, 2, &wakeup->resources);
 	if (err)
-		goto out;
+		return err;
 
 	sleep_state = acpi_power_wakeup_list_init(&wakeup->resources);
 	if (sleep_state < wakeup->sleep_state) {
@@ -1057,9 +1056,7 @@ static int acpi_bus_extract_wakeup_device_power_package(struct acpi_device *dev)
 		wakeup->sleep_state = sleep_state;
 	}
 
- out:
-	kfree(buffer.pointer);
-	return err;
+	return 0;
 }
 
 static bool acpi_wakeup_gpe_init(struct acpi_device *device)
@@ -1135,12 +1132,10 @@ static void acpi_bus_init_power_state(struct acpi_device *device, int state,
 		status = acpi_evaluate_object_typed(device->handle, pathname,
 						    NULL, &buffer, ACPI_TYPE_PACKAGE);
 		if (ACPI_SUCCESS(status)) {
-			union acpi_object *package = buffer.pointer;
+			union acpi_object *package __free(acpi_object_free) = buffer.pointer;
 
 			if (package && package->package.count)
 				acpi_extract_power_resources(package, 0, &ps->resources);
-
-			ACPI_FREE(buffer.pointer);
 		}
 	}
 
-- 
2.51.3




