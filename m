Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454471;
	b=jk9jh6wozD1ar2j70zAOt2Zgc+E+tnFNt6IZMnRfWTE65sBzaAcLj/aHgtXyWfW6N7Jj
	 fw64+3MHnyWoypnHwPHGHGH+ihAxPYtuRPqrOqU+anyx//MFiZtU43yJffYvyrcEfOKNv
	 ZTOxi2mBBDzsSymV0aCeoLnY/GPDjhw+lojAGD5aG5Imfg1G7csXYY4e0Dp810NHM5iVx
	 ljYiFnx0dOqBqhgXjmYb65qi9gxEkX7yena/p/BphXf9/lLoVcGPi/HZ/0BXx3mEE4gyo
	 712EAIiojLdGgDYyFTkdgAKvJ9f8OSk1/O2a6QYgm5wSiDraj8KAnafNkoUvgafSm7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gn2h8jRlu5VHKVCsf/pFRG31+oLZ4UfuvQEhbqHb4WM=;
	b=EWuTCGTyl1CYEwH9X1Fvdg0swKhrCGyRT+N5J8ZuHpt0UgyS7fW9XToHYMuaJOqsnhD1
	 91UTiemTOOKeLL5Yb0CGL4zW8GTbQzTHX6Vf3fc0E0ApGd3VvhE0TCK+w/A0d7E4/SwV6
	 HIhpMglxRejU9+NHGFRTIY1Pk5kln5FshvY0SCYvclnhQZyZlGPTVSh89jrAnb4+CSxo7
	 q5SEbIdM86CCiUZ+D+DHEESZDz68FT694UCatagN2hhEraTdGd8HerLyLlSrWg2/xRcfd
	 O/IGSJ73LizHJq4AgQkPiEpuF+kGarXJ5wUthuQ5ejDdhwVaKQsEZqA27YC+4j4E1Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXgbp09F;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0511F606A684
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 10:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0511F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXgbp09F
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso1639589a91.3
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 02:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454470; x=1799059270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gn2h8jRlu5VHKVCsf/pFRG31+oLZ4UfuvQEhbqHb4WM=;
        b=uXgbp09FjwhmOVIInEMSfrpNmHsGvaBwPS4VJI6p4RXCcELVUDpL8b9BGQPfXqSklc
         qEg8UkgwuykDmWklLkm3m8QXZ9KXNI7BA/Qi9nEMWHaP6bt0kRagJDItlk+DM9TpYZXw
         dmqRHIOJtQpYxvjNYRXqAAh40JSjFDWvxHJcAldoSxa3Yv5tHtD++bo3YM26mluRPEaj
         uD6i9yXcjTMZ3XA0fBjuXY2HDY2XmZewrmximWElgKwDz72m/Y550237QXg1dDccvmRt
         APvJaH3rNhcYuaQiwUTFnUQjb6wujAfBHPEKiDiEYov7LsgFoxs/N3/XfhmNfVx4wHBG
         MtEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454470; x=1799059270;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gn2h8jRlu5VHKVCsf/pFRG31+oLZ4UfuvQEhbqHb4WM=;
        b=yUXbeoGnOdlGHIp8vdayL1v8v0mHIIhHmwC5f1l7+4qlOAbX+R7D7eQz8V0XlRsFpl
         EA1s2BZD/Ucq1AcmGN9Q7w+aSyikWDg6FRIzq5ukk8tnci966M5+9BkZCGX8xLEMbcrS
         jwx28FRZh5/D101pkSXCfbmUn4+TssfHt+VZHjZAVSsQXjRXPY5VZMBCI+oMB5oiJJsD
         r0WrlDuKQttvmt+cUjcw/9Uhpa5ug07oQ4scI3K6/0J1A+uHCjJOsLzE77EU6amR0cx1
         DjurHWzGV1AGbbqvpNBriSxX7YVVI0UEjVn4u2McK8+ieEMV4c+O6Sq0mnKkmrx9MRqR
         Qp1Q==
X-Forwarded-Encrypted: i=1; AL+hErH59QyMSlK7l4Jpfe39yQHCCrP3gPJdsB2kEcIWFXzizlBePwcxluA71N5eCouPxu5Ym1Vm/CoJRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmTg1cmX0kBD4TqZgu33lgVjyCRe31DjmAJtRcdUvJz/mPbOqo
	2E/ppf4ye40PPHde3k5nbadE0ZpPrLH2GTHIz4j2wd9wkKHnuVt4zULh
X-Gm-Gg: AZFdTZfwinaGMXBcXsKvknoYBcJebZGfoTHkB6SUmiPJiDO3ebXCFdhPVvm0ABVcSz0
	SYhyz/fLfdx1nJ+lDicDUF9NDdQn7SwKGzYHO0XfDosMKY9NJ83kdmBOIJiPlYZnO6S4/C13dHH
	Dhc0TFJ1u5QVGormn6dtMNgjzLjTeJE3qMYN6QmUfqCVwqU/HXaTz02+0etGd0KgE/lyHN7iA4n
	M6B9yzKGgbWxQLdodHSlyVW6TfmFZFJA4ZO4T5lUAYnHd4VX0sm26fHbUpusrHvkHV6fIZF4xs5
	xuIBbJf9FZEr9oqObUIzm6B9czMLQfPUST/Gi13NeCB9pmuoguyoRA5OUnX+1kQI+rZ62nQx8OI
	679DGbbmfM6BTwAnM5s8DqfbsE+xJ3AxZtsgRpMgv1geKvsLpZ8+udVsk5qhWwWD+5w5JDuHD0d
	2eiyjmqAADBkWmvORUduHgqJL3d7iWDL+Ph+kfO0nFzlNZRXbf+J0cbGWTWByWfQlRMYyLBG9DQ
	OfF+xu+TRaVI49wAkN0QxjpI8m1KMmd8jYHAgbAx9pDtNNLuc/hX09ZbWCBFmM+ZFG6Rr3Dn6Hc
	W+09YtYf84Z9fGkiV6Xi7WQuvYLng+TTKIOzw+TQKS+y
X-Received: by 2002:a17:90b:3f8f:b0:3b3:af45:6a6b with SMTP id 98e67ed59e1d1-3bbbaeb6a03mr15547442a91.3.1798454470247;
        Mon, 28 Dec 2026 02:41:10 -0800 (PST)
Received: from fedora ([103.157.48.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm5262722a91.4.2026.12.28.02.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:41:09 -0800 (PST)
From: Mulky Fauzan <qapkyy3@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	Jelle van der Waa <jelle@vdwaa.nl>,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Mulky Fauzan <qapkyy3@gmail.com>
Subject: [PATCH v3] platform/x86: acer-wmi-battery: Add battery calibration and ANV16-71 support
Date: Mon, 28 Dec 2026 17:40:39 +0700
Message-ID: <20261228104039.47556-1-qapkyy3@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Expose POWER_SUPPLY_PROP_CALIBRATE on health mode devices whose firmware
reports calibration support, and document it in sysfs-class-power.

Calibration needs a full charge, so Long_Life is turned off when it
starts and cannot be selected while it is active. External power is
required.

Revision typo (typing mistake) issue from v1 commit message:
From POWER_SUPPLY_CHARGE_FULL_DESIGN=15400000 to
POWER_SUPPLY_CHARGE_FULL_DESIGN=3815000

Thanks,
Mulky Fauzan

Signed-off-by: Mulky Fauzan <qapkyy3@gmail.com>

---
Changes in v2, fixing problems found in v1:

- v1 queried WMI method 20 on every laptop. Now only health mode
  devices are queried, as not all laptops implement it.
- The calibration_supported module parameter could be forced on at load
  time. It is now per-device state.
- A failed calibration start left Long_Life off. It is now restored.
- Long_Life could be enabled during calibration, and concurrent writes
  could enable both modes. This now returns -EBUSY and is serialized
  by a mutex.
- Any non-zero value started calibration. Only 0 and 1 are accepted.
- The battery status check did not prove that AC was connected.
- Reading charge_types returns -EINVAL again if health mode is missing
  from function_list.
- Add ABI documentation for calibrate.

Compatibility: devices without health mode keep temperature reporting
only. Note that sc27xx_fuel_gauge interprets "calibrate" differently;
the ABI text mentions this.

v1: https://lore.kernel.org/all/20261222182506.56790-1-qapkyy3@gmail.com/

Tested v2 on Acer Nitro ANV16-71 (BIOS V1.09):
 - calibrate=1 without AC returns -EBUSY
 - calibrate=2 returns -EINVAL
 - selecting Long_Life during calibration returns -EBUSY
 - Long_Life can be selected again after calibrate=0
---
 Documentation/ABI/testing/sysfs-class-power |  19 +++
 drivers/platform/x86/acer-wmi-battery.c     | 170 ++++++++++++++++++--
 2 files changed, 175 insertions(+), 14 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-class-power b/Documentation/ABI/testing/sysfs-class-power
index fdc6cd543c22..2470806bd755 100644
--- a/Documentation/ABI/testing/sysfs-class-power
+++ b/Documentation/ABI/testing/sysfs-class-power
@@ -376,6 +376,25 @@ Description:
 
 		Valid values: 0 - 100 (percent)
 
+What:		/sys/class/power_supply/<supply_name>/calibrate
+Date:		December 2026
+Contact:	platform-driver-x86@vger.kernel.org
+Description:
+		Start or cancel a firmware battery calibration cycle. Writing
+		1 starts calibration and 0 cancels it. Reading returns whether
+		calibration is active. This describes acer-wmi-battery; other
+		drivers (e.g. sc27xx_fuel_gauge) interpret this attribute
+		differently.
+
+		On acer-wmi-battery, starting calibration requires external
+		power and turns off the "Long Life" charge type, which is not
+		restored automatically. Selecting "Long Life" while calibration
+		is active fails with EBUSY.
+
+		Access: Read, Write
+
+		Valid values: 0, 1
+
 What:		/sys/class/power_supply/<supply_name>/charge_type
 Date:		July 2009
 Contact:	linux-pm@vger.kernel.org
diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index ecdd7a347203..fbc2dd5a21b0 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -1,10 +1,11 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- * acer-wmi-battery.c: Acer battery health control driver
+ * acer-wmi-battery.c: Acer battery calibration and health control driver
  *
  * This is a driver for the WMI battery health control interface found
  * on some Acer laptops.  This interface allows to enable/disable a
- * battery charge limit ("health mode") and exposes the battery temperature.
+ * battery charge limit ("health mode"), exposes the battery temperature and
+ * battery calibration mode.
  *
  * Based on acer-wmi-battery https://github.com/frederik-h/acer-wmi-battery/
  *
@@ -17,11 +18,13 @@
 #include <linux/byteorder/generic.h>
 #include <linux/cleanup.h>
 #include <linux/compiler_attributes.h>
+#include <linux/device.h>
 #include <linux/dmi.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
 #include <linux/limits.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/power_supply.h>
 #include <linux/slab.h>
 #include <linux/types.h>
@@ -45,7 +48,7 @@
 
 static bool force;
 module_param_unsafe(force, bool, 0);
-MODULE_PARM_DESC(force, "Enable health mode control without checking for supported devices");
+MODULE_PARM_DESC(force, "Enable health mode control without checking for supported devices\n");
 
 struct get_battery_health_control_status_input {
 	u8 battery_no;
@@ -80,6 +83,9 @@ struct acer_wmi_battery_data {
 	struct acpi_battery_hook hook;
 	struct wmi_device *wdev;
 	const struct power_supply_ext *battery_ext;
+	/* Serializes health and calibration mode changes */
+	struct mutex lock;
+	bool calibration_supported;
 };
 
 static bool health_mode __ro_after_init;
@@ -103,8 +109,8 @@ static int acer_wmi_battery_get_information(struct acer_wmi_battery_data *data,
 	return 0;
 }
 
-static int acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_data *data,
-						      bool *health_mode)
+static int acer_wmi_battery_get_health_control(struct acer_wmi_battery_data *data,
+				    struct get_battery_health_control_status_output *status)
 {
 	/*
 	 * Acer Care Center seems to always call the WMI method
@@ -129,10 +135,25 @@ static int acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_da
 
 	struct get_battery_health_control_status_output *status_output __free(kfree) = output.data;
 
-	if (!(status_output->function_list & HEALTH_MODE))
+	*status = *status_output;
+
+	return 0;
+}
+
+static int acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_data *data,
+						      bool *state, u8 mode)
+{
+	struct get_battery_health_control_status_output status;
+	int ret;
+
+	ret = acer_wmi_battery_get_health_control(data, &status);
+	if (ret)
+		return ret;
+
+	if (!(status.function_list & mode))
 		return -EINVAL;
 
-	*health_mode = status_output->function_status[0] > 0;
+	*state = status.function_status[mode - 1] > 0;
 
 	return 0;
 }
@@ -156,12 +177,79 @@ static int acer_wmi_battery_set_health_control(struct acer_wmi_battery_data *dat
 		return ret;
 
 	struct set_battery_health_control_output *status_output __free(kfree) = output.data;
+
 	if (le16_to_cpu(status_output->ret) != 0)
 		return -EIO;
 
 	return 0;
 }
 
+static int acer_wmi_battery_set_calibration(struct power_supply *psy,
+					    struct acer_wmi_battery_data *data,
+					    bool enable)
+{
+	struct get_battery_health_control_status_output status;
+	bool disable_health;
+	bool tmp;
+	int ret;
+
+	if (enable && power_supply_is_system_supplied() <= 0)
+		return -EBUSY;
+
+	guard(mutex)(&data->lock);
+
+	ret = acer_wmi_battery_get_health_control(data, &status);
+	if (ret)
+		return ret;
+
+	/* The charge limit would keep the battery from reaching 100% */
+	disable_health = enable && (status.function_list & HEALTH_MODE) &&
+			 status.function_status[HEALTH_MODE - 1] > 0;
+
+	if (disable_health) {
+		ret = acer_wmi_battery_set_health_control(data, HEALTH_MODE, false);
+		if (ret)
+			return ret;
+	}
+
+	ret = acer_wmi_battery_set_health_control(data, CALIBRATION_MODE, enable);
+	tmp = ret && disable_health;
+	if (tmp && acer_wmi_battery_set_health_control(data, HEALTH_MODE, true))
+		dev_warn(&data->wdev->dev, "Failed to restore health mode\n");
+
+	power_supply_changed(psy);
+
+	return ret;
+}
+
+static int acer_wmi_battery_set_health_mode(struct power_supply *psy,
+					    struct acer_wmi_battery_data *data,
+					    bool enable)
+{
+	bool calibrating;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	if (enable && data->calibration_supported) {
+		ret = acer_wmi_battery_get_health_control_status(data, &calibrating,
+								 CALIBRATION_MODE);
+		if (ret)
+			return ret;
+
+		if (calibrating)
+			return -EBUSY;
+	}
+
+	ret = acer_wmi_battery_set_health_control(data, HEALTH_MODE, enable);
+	if (ret)
+		return ret;
+
+	power_supply_changed(psy);
+
+	return 0;
+}
+
 static int acer_battery_ext_property_get(struct power_supply *psy,
 					 const struct power_supply_ext *ext,
 					 void *ext_data,
@@ -169,18 +257,19 @@ static int acer_battery_ext_property_get(struct power_supply *psy,
 					 union power_supply_propval *val)
 {
 	struct acer_wmi_battery_data *data = ext_data;
-	bool health_mode;
+	bool state_condition;
 	u32 value;
 	int ret;
 
 	switch (psp) {
 	case POWER_SUPPLY_PROP_CHARGE_TYPES:
-		ret = acer_wmi_battery_get_health_control_status(data, &health_mode);
+		ret = acer_wmi_battery_get_health_control_status(data, &state_condition,
+								 HEALTH_MODE);
 		if (ret)
 			return ret;
 
-		val->intval = health_mode ? POWER_SUPPLY_CHARGE_TYPE_LONGLIFE
-					  : POWER_SUPPLY_CHARGE_TYPE_STANDARD;
+		val->intval = state_condition ? POWER_SUPPLY_CHARGE_TYPE_LONGLIFE
+						: POWER_SUPPLY_CHARGE_TYPE_STANDARD;
 		break;
 	case POWER_SUPPLY_PROP_TEMP:
 		ret = acer_wmi_battery_get_information(data, 0x8, ACER_BATTERY_INDEX, &value);
@@ -192,6 +281,14 @@ static int acer_battery_ext_property_get(struct power_supply *psy,
 
 		val->intval = value + ABSOLUTE_ZERO_MILLICELSIUS / MILLIDEGREE_PER_DECIDEGREE;
 		break;
+	case POWER_SUPPLY_PROP_CALIBRATE:
+		ret = acer_wmi_battery_get_health_control_status(data, &state_condition,
+								 CALIBRATION_MODE);
+		if (ret)
+			return ret;
+
+		val->intval = state_condition;
+		break;
 	default:
 		return -EINVAL;
 	}
@@ -209,8 +306,13 @@ static int acer_battery_ext_property_set(struct power_supply *psy,
 
 	switch (psp) {
 	case POWER_SUPPLY_PROP_CHARGE_TYPES:
-		return acer_wmi_battery_set_health_control(data, HEALTH_MODE,
+		return acer_wmi_battery_set_health_mode(psy, data,
 				val->intval == POWER_SUPPLY_CHARGE_TYPE_LONGLIFE);
+	case POWER_SUPPLY_PROP_CALIBRATE:
+		if (val->intval != 0 && val->intval != 1)
+			return -EINVAL;
+
+		return acer_wmi_battery_set_calibration(psy, data, val->intval);
 	default:
 		return -EINVAL;
 	}
@@ -222,6 +324,8 @@ static int acer_battery_ext_property_is_writeable(struct power_supply *psy,
 						  enum power_supply_property psp)
 {
 	switch (psp) {
+	case POWER_SUPPLY_PROP_CALIBRATE:
+		return true;
 	case POWER_SUPPLY_PROP_CHARGE_TYPES:
 		return true;
 	default:
@@ -238,6 +342,12 @@ static const enum power_supply_property acer_battery_properties_v2[] = {
 	POWER_SUPPLY_PROP_CHARGE_TYPES,
 };
 
+static const enum power_supply_property acer_battery_properties_v3[] = {
+	POWER_SUPPLY_PROP_TEMP,
+	POWER_SUPPLY_PROP_CHARGE_TYPES,
+	POWER_SUPPLY_PROP_CALIBRATE,
+};
+
 static const struct power_supply_ext acer_wmi_battery_extension_v1 = {
 	.name			= DRIVER_NAME,
 	.properties		= acer_battery_properties_v1,
@@ -256,6 +366,17 @@ static const struct power_supply_ext acer_wmi_battery_extension_v2 = {
 	.property_is_writeable	= acer_battery_ext_property_is_writeable,
 };
 
+static const struct power_supply_ext acer_wmi_battery_extension_v3 = {
+	.name			= DRIVER_NAME,
+	.properties		= acer_battery_properties_v3,
+	.num_properties		= ARRAY_SIZE(acer_battery_properties_v3),
+	.charge_types		= BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
+				  BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE),
+	.get_property		= acer_battery_ext_property_get,
+	.set_property		= acer_battery_ext_property_set,
+	.property_is_writeable	= acer_battery_ext_property_is_writeable,
+};
+
 static int acer_battery_add(struct power_supply *battery, struct acpi_battery_hook *hook)
 {
 	struct acer_wmi_battery_data *data = container_of(hook, struct acer_wmi_battery_data, hook);
@@ -276,6 +397,8 @@ static int acer_battery_remove(struct power_supply *battery, struct acpi_battery
 static int acer_wmi_battery_probe(struct wmi_device *wdev, const void *context)
 {
 	struct acer_wmi_battery_data *data;
+	struct get_battery_health_control_status_output status;
+	int ret;
 
 	data = devm_kzalloc_obj(&wdev->dev, *data);
 	if (!data)
@@ -283,8 +406,21 @@ static int acer_wmi_battery_probe(struct wmi_device *wdev, const void *context)
 
 	dev_set_drvdata(&wdev->dev, data);
 	data->wdev = wdev;
-	data->battery_ext = health_mode ? &acer_wmi_battery_extension_v2
-					: &acer_wmi_battery_extension_v1;
+
+	ret = devm_mutex_init(&wdev->dev, &data->lock);
+	if (ret)
+		return ret;
+
+	if (health_mode && !acer_wmi_battery_get_health_control(data, &status))
+		data->calibration_supported = status.function_list & CALIBRATION_MODE;
+
+	if (data->calibration_supported)
+		data->battery_ext = &acer_wmi_battery_extension_v3;
+	else if (health_mode)
+		data->battery_ext = &acer_wmi_battery_extension_v2;
+	else
+		data->battery_ext = &acer_wmi_battery_extension_v1;
+
 	data->hook.name = "Acer Battery Extension";
 	data->hook.add_battery = acer_battery_add;
 	data->hook.remove_battery = acer_battery_remove;
@@ -375,6 +511,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV15-51"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Nitro ANV16-71"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

