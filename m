Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494877;
	b=eKlRQ7GbLTTY48dbvDtlizuvucBRjJuCtj+7s4/4ucEYB8wTctXlDUnhMMjgIsjwEyoB
	 ZQ3A+3BRBJFPoeCI6F7KDQgr/Z0/jUBR4VEGzj5v2T9/yQSEpBS+atNowmLj907gcz6lI
	 sNQTaYjQxZU3FdQFzGSwQY52dJFi/3Vj3KIrS2Pd1bnJ3yifYDzrpKLVWXKIJvlo6rgwi
	 PYKxvdPHIPF56YI13EPG7YuA/93CD+ok5Gzob7slaKCBjZGz2f3ullTrNHhVhsi9AsCAS
	 MLCHmSn77wIj2rJysGh+CUe3NSXdO71XoRpDBqIitcIsLvRwCc+xUc9RizRVbrkML7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rl9xwUCNKrtZqwKD3FKKuJOzKZL6am8UgHjOjYSUfbs=;
	b=gDNew2l+yPP8SozUWwWlg2DmWbmYcUrrGS715BDEN1PRmzW2YU9HxmsjrFSCCx1ToDgJ
	 rAoHcqqJ+OevWzJuOSOuxvfyzsNt0LTCcxh3W5WZWZ5Xx2o+PQWr5WUrdcS28EwAqWK9P
	 8NTlqmCnTdhPaSEgHsVDaDw2pNS42CuVkklvaon1ZaVo6ZG3Lh1DsbFb5F2e1CShjVsi6
	 DuYZO74mjpAYoJtmnROUZoc7hbkITsRSCE0ONGi+B5stMEHLzDzMXVwvrguNPfsTZ85AE
	 zxdIi+XvTUsm8jNxGqE/40n9Dtc7aVoWR5oxtGKoxh8kWRHJ0QEyXEiV0Y++hHiCcKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhPpRS0z;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9345A606A322
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 18:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9345A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhPpRS0z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so19215705e9.3
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 10:21:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796494875; x=1797099675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rl9xwUCNKrtZqwKD3FKKuJOzKZL6am8UgHjOjYSUfbs=;
        b=FhPpRS0zswi/GPuTLJacPjJq7FQOd8dPRZC6FgBO/MTfgbcVKdOavog0oT80Eabbzs
         eENY/MsNH7M4HHn8U1fAVCYkTteztNKdEM02Jpwjixau2rv38E5TcZVhSQfEso/y2eFr
         xHNsgjBedSqtNXnWw82t/oQJSYT5Kw7rYLtsIhLFEhbRE3N5dezxH8Ce8SPVfjf3HcbY
         T13E15/zIleMdB7tU1+YuZd+Syg9vdKIf3VCqPhJ6EPSferJBNg6eMTkEZeLGLelIXVp
         8lnN/6dnWhZFJ4udC4MgcWkr7lszBHi79QGA+KqUNdN5HzX3Y0t2biLrHQxJ33tZl4th
         66UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796494875; x=1797099675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl9xwUCNKrtZqwKD3FKKuJOzKZL6am8UgHjOjYSUfbs=;
        b=nYhbViNx5T4VxBb167qILnk3rbEkSxTTW8SNnVVHeE1wZnBtu8kTu7tgVFW1I8Iq/v
         MkqrQs33hjTsLpKGYIGOHwOHtwzMhFzwFTi2XehHw4NG8gUCXK+uWJpOf/E1q37z+a8R
         ToTt3oGLHwLNZP8qh85zX5Ms8pPg+iFiHSXE3KPFbXGZyEUaDNOJwhmLpVKrLzUFUrcS
         wuN78iR3u3zTV3GmGH2qdix+ct2CqO9iHBzW/8tWnTw+Vxf5HqV7kRRqAAqp2bfoDHPU
         8WrqnGiwWPITwfENupZiy7HgWz/p9pUbfJOCOvBjThsjIgQD4r8u2quG2gnm2bFd70wG
         KWPQ==
X-Forwarded-Encrypted: i=1; AL+hErHf3kEqncYQZsCg1LOtqf9YkOhg20gmf2wgtSU8B9IBSth19Fpd4Bdj7V+ErZGSq5qDt05/RJYW4A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Tgtd3h55OlafeoylcTqe2XUdZzCqtAFDV6wjgB/AyoSE6sA0p
	0rXfnyP7f068+TUu+4qPR8aKHE9QVmhsiOGrmwmPuInINMyz4gkJy5Vz
X-Gm-Gg: AZFdTZeSP/DK+FKt8a3o2OncaZvx1mjNtJk2N0EpgPmxz+4qbiwDPmNcQStiexxfmEB
	FwF7bdtTFPGrMuSDDs/ft+j9rjkl2BBGs2a1FpYhsco0XNFkvvkVXA4OLHQ8w6F+L6CmU/pfhj1
	Odf77nvE+suIJ2FWZt0Azv8t/uYjNcI4Hovto6W3i5r/H8vtf4OYB+Eye7Etm8g150X/Hk5JRF7
	uSzjYWblP8mUHr/eeegBaOeoteWqQXU4oUYmhxqxL2FvAq7XbAaDhSvvmTdgOBKW6xx/e1cRTmQ
	GW+WU7UlQkh+U8hygJ8tGylwf9N28+12F9AMVsCoOXtZKbcoy66qerlfzFq05X4t8GaSJX4XjIr
	dqfunHuW4Xt7rXNlF+MkvOgCVNVVdhGmGa6+9nVseX3IP+0xms5iX3+dk8GIpgnzVc2Knrx82rJ
	3GsT2vYqDXMkRynUVqur6nOph0YXE08WP9P+Xi7NOc7YyQ+y2jEoHlDmoqlUePX6ZEXDOZDLuHG
	v98DtkUx21Fg7HzJoNaI0yCF5hgpF9BCiQM9L/KHMMTHB19lo39NPaiCANgwldfMfySQiN2kQIT
	gF78nulA0iSj/Sc7g/AXsNONaggL4whc25p46ghlniKdpyRGIZzhXfyONeuDXfP7aA1J0tS20SM
	0AF4eXqSqiyPvB1Ge7A==
X-Received: by 2002:a05:600c:8518:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bbeb6ca529mr104986065e9.1.1796494874678;
        Sat, 05 Dec 2026 10:21:14 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cdc0sm151550785e9.4.2026.12.05.10.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:21:14 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] thermal/fw: cleanup dead files
Date: Sat,  5 Dec 2026 18:21:11 +0000
Message-ID: <20261205182111.3229485-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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
---
 drivers/thermal/thermal-fw.c | 12 -----
 drivers/thermal/thermal_fw.c | 97 ------------------------------------
 2 files changed, 109 deletions(-)
 delete mode 100644 drivers/thermal/thermal-fw.c
 delete mode 100644 drivers/thermal/thermal_fw.c

diff --git a/drivers/thermal/thermal-fw.c b/drivers/thermal/thermal-fw.c
deleted file mode 100644
index 47c557e3244d..000000000000
--- a/drivers/thermal/thermal-fw.c
+++ /dev/null
@@ -1,12 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * of-thermal-testing.c - Generic Thermal Management device tree testing support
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
index 7c28bfada386..000000000000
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
- * thermal_fwnode_cooling_device_register() - register an thermal cooling device
- * @fwnode:	a pointer to a firmware node.
- * @fwn_index:	a cooling device index in the cooling controller
- * @type:	the thermal cooling device type.
- * @devdata:	device private data.
- * @ops:		standard thermal cooling devices callbacks.
- *
- * This function will register a cooling device with a firmware node reference.
- * This interface function adds a new thermal cooling device (fan/processor/...)
- * to /sys/class/thermal/ folder as cooling_device[0-*]. It tries to bind itself
- * to all the thermal zone devices registered at the same time.
- *
- * Return: a pointer to the created struct thermal_cooling_device or an
- * ERR_PTR. Caller must check return value with IS_ERR*() helpers.
- */
-struct thermal_cooling_device *
-thermal_fwnode_cooling_device_register(struct fwnode_handle *fwnode, int fwn_index,
-				       const char *type, void *devdata,
-				       const struct thermal_cooling_device_ops *ops)
-{
-	struct thermal_cooling_device *cdev;
-
-	cdev = __thermal_cooling_device_register(type, devdata, ops);
-	if (IS_ERR(cdev))
-		return cdev;
-
-	cdev->np = (struct device_node *)fwnode;
-	cdev->of_index = fwn_index;
-	thermal_cooling_device_init_complete(cdev);
-
-	return cdev;
-}
-EXPORT_SYMBOL_GPL(thermal_fwnode_cooling_device_register);
-
-static struct thermal_cooling_device *
-__devm_thermal_fwnode_cooling_device_register(struct device *dev, struct fwnode_handle *fwnode,
-					      int fwn_index, const char *type, void *devdata,
-					      const struct thermal_cooling_device_ops *ops)
-{
-	struct thermal_cooling_device **ptr, *tcd;
-
-	ptr = devres_alloc(thermal_cooling_device_release, sizeof(*ptr),
-			   GFP_KERNEL);
-	if (!ptr)
-		return ERR_PTR(-ENOMEM);
-
-	tcd = thermal_fwnode_cooling_device_register(fwnode, fwn_index, type, devdata, ops);
-	if (IS_ERR(tcd)) {
-		devres_free(ptr);
-		return tcd;
-	}
-
-	*ptr = tcd;
-	devres_add(dev, ptr);
-
-	return tcd;
-}
-
-/**
- * devm_thermal_fwnode_cooling_device_register() - register a thermal cooling device
- * @dev:	a valid struct device pointer of a sensor device.
- * @fwn_index:	a cooling device index in the cooling controller
- * @type:	the thermal cooling device type.
- * @devdata:	device private data.
- * @ops:	standard thermal cooling devices callbacks.
- *
- * This function will register a cooling device with a firmware node reference.
- * This interface function adds a new thermal cooling device (fan/processor/...)
- * to /sys/class/thermal/ folder as cooling_device[0-*]. It tries to bind itself
- * to all the thermal zone devices registered at the same time.
- *
- * Return: a pointer to the created struct thermal_cooling_device or an
- * ERR_PTR. Caller must check return value with IS_ERR*() helpers.
- */
-struct thermal_cooling_device *
-devm_thermal_fwnode_cooling_device_register(struct device *dev, int fwn_index,
-					    const char *type, void *devdata,
-					    const struct thermal_cooling_device_ops *ops)
-{
-	return __devm_thermal_fwnode_cooling_device_register(dev, dev_fwnode(dev), fwn_index,
-							     type, devdata, ops);
-}
-EXPORT_SYMBOL_GPL(devm_thermal_fwnode_cooling_device_register);
-
-
-- 
2.56.1

