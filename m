Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818506;
	b=fAVSQyYMWVqmtRmUOF+YxKKU49ii4vX8xeQGL7pjQfCzgUQr8sdyxCACeWMQWAKChHTk
	 08HtSdvJK9l8u16ruXg5d0LxeQeTDXrttY1187T35CYx7sQGc+7LZ+PGfonW0PZ2WhGYG
	 r/j9S+bFEuz8AbsC6h5TacnzPhch4BVe3CVMufprNrFrRuy3SRoNsnXdRktN46eUtl6gv
	 quVp/Od8vbpm0Mlgobit7a+k6kk7aVH3P1HmCGViShLrbexwsT5XnU82iB1WTW5lVF7vI
	 EeyJTCp7Wv7DL/JVdsU+7jReWA4kpPzwmediX7ROvHEl/HB2jLKRYvE5GRkn++2M2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818506;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yL34+E7DDSBbJ5qkpvAtK8kOXFiJRjUvX/eayUYJvQQ=;
	b=UpWnLua6mxSt/xZhmHTdtp0l4CndaeRJv3bPDXvHFCWwgMddkNtkQQf/I5CVFB5rsZS3
	 4f76tOBmp2FyUiOGvZ1/mGA983L3Aft61G4HfuaS9JlPCFeGUMIDrULD27Y3+MXw13iol
	 Ql0DzeLYskeh2AUJKP1Q342c9VyuRQtc2FjbKLzHLpT7PsOmSlky/wlb4qgtroXakoDjx
	 pQA7+AbnV5zpLeJLd00LlI9KKr68R0M+UbmsFAi59UjnKbZfbXXFp08UoOOkFJIjLsUwQ
	 dG2eP8E0nVVs1E5g9khS8Q/17EYwncPKr4jz6rUKUzWEvihs0q0CeEqGEFtU4yyBXqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SI+Qnz7m;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2E04606A31F;
	Fri,  1 Jan 2027 15:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SI+Qnz7m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=yL34+
	E7DDSBbJ5qkpvAtK8kOXFiJRjUvX/eayUYJvQQ=; b=SI+Qnz7mXJ6ixxVQmB74t
	hikxv3lDi8Ji3mnN4EEzieeuAbNjT8QW4TzCYa+2VFLKRBhGjOdAigTBZp/g35ku
	3hW9jgRNETZfeoYDu9NEiBkTz+mgwtm44rc/9KRV9TYL+s8Gu37hbIzm9lQ/Y5N/
	rH+jBTlUMO+1vbQHB/NspI=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web3 (Coremail) with UTF8SMTPA id ygQGZQAH6vW@yjdrqTUWAA--.7054S2;
	Fri, 01 Jan 2027 23:48:14 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal: tegra: soctherm: fix tz->lock self-deadlock on HOT trip update
Date: Fri,  1 Jan 2027 23:48:13 +0800
Message-ID: <20270101154813.6013-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:ygQGZQAH6vW@yjdrqTUWAA--.7054S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGrW3Kr13ZF4rur1kZF45Awb_yoWrKFyDpa
	yUGayUArWkGr48Xa4xAw48ArsIyw4rta4UZw1rK343urs8AFyaqFyYyFy5JFyrGF97GFyY
	vF1YyrZ8Cr1DArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBlb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6ryrMx
	AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWx
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8K0P3UUUUU==
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgITCWs21LB0lwADsD

trip_point_temp_store() holds tz->lock via guard(thermal_zone)(tz)
across tz->ops.set_trip_temp(), which calls
tegra_thermctl_set_trip_temp() in the Tegra SOCTHERM driver when writing
a changed temperature to a writable trip point.

When updating a THERMAL_TRIP_HOT trip point and at least one throttle
configuration slot in ts->throt_cfgs[] is initialized,
tegra_thermctl_set_trip_temp() calls thermal_trip_is_bound_to_cdev(),
which unconditionally acquires guard(thermal_zone)(tz) on the same
non-recursive mutex and deterministically self-deadlocks.

Add thermal_trip_is_bound_to_cdev_locked() in the thermal core helpers
that asserts tz->lock is already held, handles NULL cooling device
pointers (such as unbound overcurrent throttle entries), and queries
thermal_instance_present() under guard(cooling_dev)(cdev). Use it in
tegra_thermctl_set_trip_temp() while keeping
thermal_trip_is_bound_to_cdev() in tegra_soctherm_set_hwtrips(), which
runs during probe and resume without holding tz->lock.

A static concurrency/deadlock analysis tool flagged this issue. I
confirmed the locking dependency by inspecting the code.

Fixes: 05eeee2b51b4 ("thermal/core: Protect sysfs accesses to thermal operations with thermal zone mutex")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
An out-of-tree module reproduced the self-deadlock in a 5-vCPU SMP QEMU
VM (CONFIG_PROVE_LOCKING=y) by invoking trip_point_temp_store() on a
THERMAL_TRIP_HOT trip backed by tegra_thermctl_set_trip_temp(),
triggering a lockdep recursive locking warning and a task hang. With
the fix applied, trip_point_temp_store() on a HOT trip with an
initialized NULL-cdev overcurrent slot and an unbound HEAVY cooling
device slot completed without warnings or hangs (without hardware MMIO
writes), and thermal_trip_is_bound_to_cdev() was verified separately on
a bound cooling device and a NULL pointer. No physical NVIDIA Tegra
hardware was tested.

 drivers/thermal/tegra/soctherm.c  |  3 ++-
 drivers/thermal/thermal_helpers.c | 18 ++++++++++++++++--
 include/linux/thermal.h           |  3 +++
 3 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/thermal/tegra/soctherm.c b/drivers/thermal/tegra/soctherm.c
index 851fd287a2be..6d0ae6e13bb9 100644
--- a/drivers/thermal/tegra/soctherm.c
+++ b/drivers/thermal/tegra/soctherm.c
@@ -625,7 +625,8 @@ static int tegra_thermctl_set_trip_temp(struct thermal_zone_device *tz,
 				continue;
 
 			cdev = ts->throt_cfgs[i].cdev;
-			if (thermal_trip_is_bound_to_cdev(tz, trip, cdev))
+			if (thermal_trip_is_bound_to_cdev_locked(tz, trip,
+								 cdev))
 				stc = find_throttle_cfg_by_name(ts, cdev->type);
 			else
 				continue;
diff --git a/drivers/thermal/thermal_helpers.c b/drivers/thermal/thermal_helpers.c
index b1152ad7acc9..2bf8fb8d92ff 100644
--- a/drivers/thermal/thermal_helpers.c
+++ b/drivers/thermal/thermal_helpers.c
@@ -54,14 +54,28 @@ static bool thermal_instance_present(struct thermal_zone_device *tz,
 	return false;
 }
 
+bool thermal_trip_is_bound_to_cdev_locked(struct thermal_zone_device *tz,
+					  const struct thermal_trip *trip,
+					  struct thermal_cooling_device *cdev)
+{
+	lockdep_assert_held(&tz->lock);
+
+	if (!cdev)
+		return false;
+
+	guard(cooling_dev)(cdev);
+
+	return thermal_instance_present(tz, cdev, trip);
+}
+EXPORT_SYMBOL_GPL(thermal_trip_is_bound_to_cdev_locked);
+
 bool thermal_trip_is_bound_to_cdev(struct thermal_zone_device *tz,
 				   const struct thermal_trip *trip,
 				   struct thermal_cooling_device *cdev)
 {
 	guard(thermal_zone)(tz);
-	guard(cooling_dev)(cdev);
 
-	return thermal_instance_present(tz, cdev, trip);
+	return thermal_trip_is_bound_to_cdev_locked(tz, trip, cdev);
 }
 EXPORT_SYMBOL_GPL(thermal_trip_is_bound_to_cdev);
 
diff --git a/include/linux/thermal.h b/include/linux/thermal.h
index 306ad17aed89..8ca2af27faab 100644
--- a/include/linux/thermal.h
+++ b/include/linux/thermal.h
@@ -307,6 +307,9 @@ struct thermal_zone_device *thermal_zone_get_zone_by_name(const char *name);
 int thermal_zone_get_temp(struct thermal_zone_device *tz, int *temp);
 int thermal_zone_get_slope(struct thermal_zone_device *tz);
 int thermal_zone_get_offset(struct thermal_zone_device *tz);
+bool thermal_trip_is_bound_to_cdev_locked(struct thermal_zone_device *tz,
+					  const struct thermal_trip *trip,
+					  struct thermal_cooling_device *cdev);
 bool thermal_trip_is_bound_to_cdev(struct thermal_zone_device *tz,
 				   const struct thermal_trip *trip,
 				   struct thermal_cooling_device *cdev);
-- 
2.25.1

