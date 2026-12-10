Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903849;
	b=34wPidFLj3apwbuyoKzkuUrVn8GD4wyyobvYkiv8Lmhzu0FfvuB2E1vrCwnPRTO3v7qf
	 UnE0bUdEH6seGZYVrajcJYQkRnyVw4/R6gl6qvT5bsJd6izkZfNa8Qv+1yDz0jR0gkkPi
	 Z4LevzQt0+D98Xl2gBOJJ15+8TPoUEE0uTNPTLMWJzQQshaGEfMY+hzyKk5PAeGk3y358
	 J8vz5cFEYsDJZTAS0B2Ln6J3qeiV9EyEjxKVRlr4EetIF83/QEYbocgfnvYvGFhUdBoxP
	 /ccM8SRonob+m/N5hEFqKfPURiacOBFYtk9A3M/O8BxWek0ikABmruq/UKpxhsPFU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903849;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=54H2tbAs7f6h36czWg40Q0YJGMt4dok6lhP5vq2bkCQ=;
	b=JrKxJx6J0G59jcru3n7zAu42cesErsNBQlr91Awlfc1TLVk8d6aAJoXoNs0LqLJkImXO
	 I+1vyurBoicUxJ1q0UJ6ui/YQqjhs+J6XF8ajqBV9beizoXFYiyyCMlrrUjT20A0IjRGK
	 pbEtKB4qO3CDZkkoK2bJ8R/b5Hg9VrvRou8gg1eS+NxirH0UEEjf6/VJdoIQuhbabQNYw
	 /xpGs3mN28Z603jDYxj5Vm9W0iJMmbsO3QedMaMYuGIfmMTuv8Kw8Rwwcl75IpAKwMuFN
	 GCQOB3ng5pxWIWB4uy0QIYl33BGBUmiGC9464cYtxXliVDiR2VCUFvNriXacCYJ/J7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Bd7k98R5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5t0xJVyy;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D52606A323
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D52606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Bd7k98R5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5t0xJVyy
Date: Thu, 10 Dec 2026 11:57:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903847;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=54H2tbAs7f6h36czWg40Q0YJGMt4dok6lhP5vq2bkCQ=;
	b=Bd7k98R5ZyE8BqAkqsyeCjranMlOUlr2shUjHDk3u/aCdVCJz5Cr2N1jS1CLmWCxKmlNN+
	bCJGoPrPvwdhHuS699uZDi1qeDArTuhbRyLL0opTQNtH+W/g0BgQj0X/gYU7J53PXfvFba
	IHHEM0gbchPu6aRpDNemzpXIVQBYUNlBKeV0o6/c/xl4Djm+OEzEjPKyjtN/22y1FAGLKD
	FNm/A85ceuJSPGSKCZu6dGVd3/q488ZbmiqXq2yxP5zdlb1D/QBL9rmv/w6zLMquCzCgBj
	Rdtx/glnYvhTFXkVLJekAxkNb9RZ3ZwzCMnSM2rVeXoA/kHuHm6yyTzToPN//A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903847;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=54H2tbAs7f6h36czWg40Q0YJGMt4dok6lhP5vq2bkCQ=;
	b=5t0xJVyyqVlz9mWTPsrZLzA2MaKd71N5Jj9xmLHMZ9jwGr/tfAWq2vLs19ZtEnqjVLgOdP
	yQCxlqfNUALW21Bg==
From: "thermal-bot for Julian Braha" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] thermal/drivers: Remove dead thermal_fw files
Cc: Julian Braha <julianbraha@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261205182111.3229485-1-julianbraha@gmail.com>
References: <20261205182111.3229485-1-julianbraha@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690384587.2286038.4812341770142864612.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     16df7749e18a9bfc2b2be1e68d45e4223f7dfe86
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//16df7749e18a9bfc2b2be1e68d45e4223f7dfe86
Author:        Julian Braha <julianbraha@gmail.com>
AuthorDate:    Sat, 05 Dec 2026 18:21:11=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:19:02 +01:00

thermal/drivers: Remove dead thermal_fw files

These two files:

    drivers/thermal/thermal-fw.c
    drivers/thermal/thermal_fw.c

have been dead since they were added in
commit 55c16e15ff9f ("thermal/drivers: Remove redundant error messages on
IRQ request failure") and may have been checked in with the commit by
accident.

No Makefile includes these files as targets, and no C file includes them.
Let's cleanup this dead code.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261205182111.3229485-1-julianbraha@gmail.com
---
 drivers/thermal/thermal-fw.c | 12 +----
 drivers/thermal/thermal_fw.c | 97 +-----------------------------------
 2 files changed, 109 deletions(-)
 delete mode 100644 drivers/thermal/thermal-fw.c
 delete mode 100644 drivers/thermal/thermal_fw.c

diff --git a/drivers/thermal/thermal-fw.c b/drivers/thermal/thermal-fw.c
deleted file mode 100644
index 47c557e..0000000
--- a/drivers/thermal/thermal-fw.c
+++ /dev/null
@@ -1,12 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * of-thermal-testing.c - Generic Thermal Management device tree testing sup=
port
- *
- * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
- */
-#include <linux/platform_device.h>
-#include <linux/fwnode.h>
-#include <linux/module.h>
-
-
-
diff --git a/drivers/thermal/thermal_fw.c b/drivers/thermal/thermal_fw.c
deleted file mode 100644
index 7c28bfa..0000000
--- a/drivers/thermal/thermal_fw.c
+++ /dev/null
@@ -1,97 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- *  thermal-fw.c - Thermal components creation from firmware description
- *
- * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
- */
-#include <linux/fwnode.h>
-#include <linux/module.h>
-#include <linux/platform_device.h>
-#include <linux/thermal.h>
-
-/**
- * thermal_fwnode_cooling_device_register() - register an thermal cooling de=
vice
- * @fwnode:	a pointer to a firmware node.
- * @fwn_index:	a cooling device index in the cooling controller
- * @type:	the thermal cooling device type.
- * @devdata:	device private data.
- * @ops:		standard thermal cooling devices callbacks.
- *
- * This function will register a cooling device with a firmware node referen=
ce.
- * This interface function adds a new thermal cooling device (fan/processor/=
...)
- * to /sys/class/thermal/ folder as cooling_device[0-*]. It tries to bind it=
self
- * to all the thermal zone devices registered at the same time.
- *
- * Return: a pointer to the created struct thermal_cooling_device or an
- * ERR_PTR. Caller must check return value with IS_ERR*() helpers.
- */
-struct thermal_cooling_device *
-thermal_fwnode_cooling_device_register(struct fwnode_handle *fwnode, int fwn=
_index,
-				       const char *type, void *devdata,
-				       const struct thermal_cooling_device_ops *ops)
-{
-	struct thermal_cooling_device *cdev;
-
-	cdev =3D __thermal_cooling_device_register(type, devdata, ops);
-	if (IS_ERR(cdev))
-		return cdev;
-
-	cdev->np =3D (struct device_node *)fwnode;
-	cdev->of_index =3D fwn_index;
-	thermal_cooling_device_init_complete(cdev);
-
-	return cdev;
-}
-EXPORT_SYMBOL_GPL(thermal_fwnode_cooling_device_register);
-
-static struct thermal_cooling_device *
-__devm_thermal_fwnode_cooling_device_register(struct device *dev, struct fwn=
ode_handle *fwnode,
-					      int fwn_index, const char *type, void *devdata,
-					      const struct thermal_cooling_device_ops *ops)
-{
-	struct thermal_cooling_device **ptr, *tcd;
-
-	ptr =3D devres_alloc(thermal_cooling_device_release, sizeof(*ptr),
-			   GFP_KERNEL);
-	if (!ptr)
-		return ERR_PTR(-ENOMEM);
-
-	tcd =3D thermal_fwnode_cooling_device_register(fwnode, fwn_index, type, dev=
data, ops);
-	if (IS_ERR(tcd)) {
-		devres_free(ptr);
-		return tcd;
-	}
-
-	*ptr =3D tcd;
-	devres_add(dev, ptr);
-
-	return tcd;
-}
-
-/**
- * devm_thermal_fwnode_cooling_device_register() - register a thermal coolin=
g device
- * @dev:	a valid struct device pointer of a sensor device.
- * @fwn_index:	a cooling device index in the cooling controller
- * @type:	the thermal cooling device type.
- * @devdata:	device private data.
- * @ops:	standard thermal cooling devices callbacks.
- *
- * This function will register a cooling device with a firmware node referen=
ce.
- * This interface function adds a new thermal cooling device (fan/processor/=
...)
- * to /sys/class/thermal/ folder as cooling_device[0-*]. It tries to bind it=
self
- * to all the thermal zone devices registered at the same time.
- *
- * Return: a pointer to the created struct thermal_cooling_device or an
- * ERR_PTR. Caller must check return value with IS_ERR*() helpers.
- */
-struct thermal_cooling_device *
-devm_thermal_fwnode_cooling_device_register(struct device *dev, int fwn_inde=
x,
-					    const char *type, void *devdata,
-					    const struct thermal_cooling_device_ops *ops)
-{
-	return __devm_thermal_fwnode_cooling_device_register(dev, dev_fwnode(dev), =
fwn_index,
-							     type, devdata, ops);
-}
-EXPORT_SYMBOL_GPL(devm_thermal_fwnode_cooling_device_register);
-
-
