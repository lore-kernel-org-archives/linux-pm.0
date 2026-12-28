Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452772;
	b=oNbX8ytCugfsL3pywIDHrlUCKcNPT5LxyRajNZEYvbR6LrA3zaDBWrUOCcUnCsabSAdT
	 QwkP+kSGaRdUHDeQIEMGJUg9Y29lCIXiEL61OV6kIjexul6ppINzc7hA/nTvLM/+ZrIjq
	 OkmYF0PqIZ1aT1rXgR7E1SE7vSsNge4czCraOLHJrK1P/rtHa4hWrGWfxMk46U5U1Pdx+
	 6CNMIB1PY3Olc6+zEFRWIIvTJrhqDChCyVB3OK1ZmotVV+6gaH13f52/C/++znCxg3hII
	 jJFGvo9DM46kIuE/EuVsY41bAkZbBZKKyYbTnPLbhrTKOZQnyn/UOLGd89rkjqgKFqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qJvymf2tOjD0GFLn5L6mLTeKc0QxfbxC1VInCJBAGMw=;
	b=SKKFomJWKjVGyJXp2LGjXrg843lCa3w693fP5SLz4W+7kXlHKL5/2Nux8ho8sN3CMn0b
	 Gh6PLlQ+2l3ivVIEUdzd3NyYioGFNtkzLZxUvYePrkrpCUbIPBOOVkQqD8l1LtEUceDyY
	 4VAJrrTU+G2S4y0Qka60+7NCZ4sxEPMJ8zPRoz5GYZx72NJKelz6Q12osWxki0kaQW8F0
	 ZecidRwlPX62JzY3bFFINd7OYkdPHvZuK1o1qhhBOXz6fC2fX6Bn0O2tkzEm/TKFdCPy8
	 ieC91/SywLAtx0Lso1uc+K2fSnbFzS7W+ApHFjITYnK6AngoC+5kCPXkZDLTgs/4ICQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8s2Vvj0;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3078C606A68D
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 10:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3078C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q8s2Vvj0
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so2115564a12.1
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 02:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798452770; x=1799057570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qJvymf2tOjD0GFLn5L6mLTeKc0QxfbxC1VInCJBAGMw=;
        b=q8s2Vvj0sWaKp+Q+UpO+MGEE+lwcNkN8yb0uIwnuuEccPr218pfOC0fjEsIBolntxP
         07DRTEc5EMi6SeEIr8MThYITT6xtWJ7V422sFIkaF99ab/Hb1e9Vu+KU2X0kkwPRdsQh
         ZXKQzKcNQGm/kfxW16tDAD4js2lYC7c/dqN0JwGFh3z/XAf+vJzlKwVgIC1j0JdvgyB7
         eD5h2kztrRHZPwn64OZ2USwxiW6Xx9QS03u0lsG1uBnpbc8VBeOrgrGKkIgQyydhAzDw
         Fj4daaqXPnSVolgxKjnpg5hQa1rukEclCxqC/BiCJ0V584IJ2jxLr+xXYNaZfOFlwLZ1
         vUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452770; x=1799057570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJvymf2tOjD0GFLn5L6mLTeKc0QxfbxC1VInCJBAGMw=;
        b=Tu95hu/KrHNUuFXEZ9V/p4bHiR0SvXgthlczyYVWNgK4bANF7KtnJJH8xINmoOymWd
         uRZ0mQS+RKhqe8fVlXmHbOq09/Sev7vEOfnhdSWJcC2INRHrl3I9ZB3khMSszPkEb/+r
         kJBqGnWdwY0mhLTJbzyO9xMrj/SMdoD0hWfCLIUoiwEyf0BHDlF6Y1oxYcQmpz96uPQp
         sA5/bNWQP3J1J/slcdIcT3GZ0O8ue5RpDx2m4+AN5zwl7FpKgFbp2oi8elobVMcd7Die
         AoOaRsVwtR3ftoWQxCBI7FWmW+nn7GPr2zYD24hD4dWL79gACG7r5OdopybqfSYUJ2IP
         jYRQ==
X-Forwarded-Encrypted: i=1; AL+hErFlYBcPymrrRr9UphvBHc2/DbbSa1CJP3EFyjTbm8b3IzoXGK2Cpexandj3ImVfPH2rcJRJNAF6bw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDK+9ZShNGhub6bwvjR3mOAmtIfTtNmjXUqJbh+2BjwdNcw+qZ
	zSUyUajjFlOHj3tN2qwQRLejXU+Zrjt0nJVpxbdfJB5u4TrxgfMVe6/G
X-Gm-Gg: AZFdTZf2oms/q1BoesTCyhozeq4DXE7JgY+hcjBE6Zss69E5SZg7xxH+0DzXG11ztP5
	PA8nw2AeTe/qrsZbuBk7DFsJrmxiOPRd9DpAUY3JfE53dlIxEJSBQWYijcbAIq8PhQNxqcyy8cY
	b8BKTurtqLt1ps9LxyebVF3k9k0XqNEerqI0WYc/T0OjknQ/ISyJQ3wWJUbRS5h0rosi0peFb8U
	P5MRRL/N12ppknw5Blhb0CxVM2uZia6Ehk4/WBra44UwFN7F6OJLcYIf4Sn/AupkqBzxU0DyyTJ
	kwNJ8Md65088SaBxjzNg+tpF32GOrlF4COlroyv5gtWIkdVaPYU+1zK37GROGebUeQoo5sJXKAV
	rGsLf7RxqBiKoj8xCSXAFNHXuxa6i0BEaAGlbb1y7gSEMwsLjEVC2R0SrHtaWo898Wjotay5781
	XBxZaLcOycrCDG/yCHRhsda/S7GerRc3dr9zs0QLEPm0kkXK19tTL6vcKQQn57opuwpWGCej8MP
	1E9KRuhxeISCcy6N0NIlobFgSlUrnCyTqrhbET3sWeZ7UWDIMHrvODhIlMqTikRDaksBA1brhP0
	1ebW3V6NwBqFUuyLkd0TA76GywnF0cSalmRMwm4XltlFZ1C5V6H7RNEJPva+QyyPPg==
X-Received: by 2002:a05:6a20:2586:b0:42d:2212:c957 with SMTP id adf61e73a8af0-430dd031ff7mr16976921637.35.1798452770307;
        Mon, 28 Dec 2026 02:12:50 -0800 (PST)
Received: from fedora ([103.157.48.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a1aa88fsm3508351a12.9.2026.12.28.02.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:12:49 -0800 (PST)
From: Mulky Fauzan <qapkyy3@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>,
	Jelle van der Waa <jelle@vdwaa.nl>,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Mulky Fauzan <qapkyy3@gmail.com>
Subject: [PATCH v2] platform/x86: acer-wmi-battery: Add battery calibration and ANV16-71 support
Date: Mon, 28 Dec 2026 17:11:36 +0700
Message-ID: <20261228101136.44877-1-qapkyy3@gmail.com>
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
 Documentation/ABI/testing/sysfs-class-power |  19 ++++
 drivers/platform/x86/acer-wmi-battery.c     | 100 +++++++++++++-------
 2 files changed, 86 insertions(+), 33 deletions(-)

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
index 07a594f5c945..fbc2dd5a21b0 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -18,11 +18,13 @@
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
@@ -45,13 +47,8 @@
 #define ACER_BATTERY_INDEX	0x1
 
 static bool force;
-static bool calibration_supported;
-
 module_param_unsafe(force, bool, 0);
-module_param(calibration_supported, bool, 0444);
-
 MODULE_PARM_DESC(force, "Enable health mode control without checking for supported devices\n");
-MODULE_PARM_DESC(calibration_supported, "Shows whether battery calibration is supported by the device\n");
 
 struct get_battery_health_control_status_input {
 	u8 battery_no;
@@ -86,6 +83,9 @@ struct acer_wmi_battery_data {
 	struct acpi_battery_hook hook;
 	struct wmi_device *wdev;
 	const struct power_supply_ext *battery_ext;
+	/* Serializes health and calibration mode changes */
+	struct mutex lock;
+	bool calibration_supported;
 };
 
 static bool health_mode __ro_after_init;
@@ -141,24 +141,19 @@ static int acer_wmi_battery_get_health_control(struct acer_wmi_battery_data *dat
 }
 
 static int acer_wmi_battery_get_health_control_status(struct acer_wmi_battery_data *data,
-					   bool *state, u8 state_mode)
+						      bool *state, u8 mode)
 {
-	struct get_battery_health_control_status_output battery;
+	struct get_battery_health_control_status_output status;
 	int ret;
 
-	ret = acer_wmi_battery_get_health_control(data, &battery);
+	ret = acer_wmi_battery_get_health_control(data, &status);
 	if (ret)
 		return ret;
 
-	/* A mode that is not listed as supported is simply reported as off.
-	 * Since, HEALTH_MODE and CALIBRATION_MODE are alwyas 1 and 2, respectively.
-	 * So they can be used both as bit masks and as indices.
-	 */
-	if (state_mode != HEALTH_MODE && state_mode != CALIBRATION_MODE)
+	if (!(status.function_list & mode))
 		return -EINVAL;
 
-	*state = (battery.function_list & state_mode) &&
-		battery.function_status[state_mode - 1] > 0;
+	*state = status.function_status[mode - 1] > 0;
 
 	return 0;
 }
@@ -193,27 +188,60 @@ static int acer_wmi_battery_set_calibration(struct power_supply *psy,
 					    struct acer_wmi_battery_data *data,
 					    bool enable)
 {
+	struct get_battery_health_control_status_output status;
+	bool disable_health;
+	bool tmp;
 	int ret;
 
-	if (enable) {
-		union power_supply_propval status;
+	if (enable && power_supply_is_system_supplied() <= 0)
+		return -EBUSY;
 
-		/* _direct: the set path already hold psy->extensions_sem */
-		ret = power_supply_get_property_direct(psy, POWER_SUPPLY_PROP_STATUS,
-						       &status);
+	guard(mutex)(&data->lock);
 
-		if (ret)
-			return ret;
+	ret = acer_wmi_battery_get_health_control(data, &status);
+	if (ret)
+		return ret;
 
-		if (status.intval == POWER_SUPPLY_STATUS_DISCHARGING)
-			return -EBUSY;
+	/* The charge limit would keep the battery from reaching 100% */
+	disable_health = enable && (status.function_list & HEALTH_MODE) &&
+			 status.function_status[HEALTH_MODE - 1] > 0;
 
+	if (disable_health) {
 		ret = acer_wmi_battery_set_health_control(data, HEALTH_MODE, false);
 		if (ret)
 			return ret;
 	}
 
 	ret = acer_wmi_battery_set_health_control(data, CALIBRATION_MODE, enable);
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
 	if (ret)
 		return ret;
 
@@ -278,11 +306,13 @@ static int acer_battery_ext_property_set(struct power_supply *psy,
 
 	switch (psp) {
 	case POWER_SUPPLY_PROP_CHARGE_TYPES:
-		return acer_wmi_battery_set_health_control(data, HEALTH_MODE,
+		return acer_wmi_battery_set_health_mode(psy, data,
 				val->intval == POWER_SUPPLY_CHARGE_TYPE_LONGLIFE);
 	case POWER_SUPPLY_PROP_CALIBRATE:
-		return acer_wmi_battery_set_calibration(psy, data,
-				val->intval != 0);
+		if (val->intval != 0 && val->intval != 1)
+			return -EINVAL;
+
+		return acer_wmi_battery_set_calibration(psy, data, val->intval);
 	default:
 		return -EINVAL;
 	}
@@ -377,15 +407,19 @@ static int acer_wmi_battery_probe(struct wmi_device *wdev, const void *context)
 	dev_set_drvdata(&wdev->dev, data);
 	data->wdev = wdev;
 
-	ret = acer_wmi_battery_get_health_control(data, &status);
-	if (!ret && (status.function_list & CALIBRATION_MODE))
-		calibration_supported = true;
+	ret = devm_mutex_init(&wdev->dev, &data->lock);
+	if (ret)
+		return ret;
+
+	if (health_mode && !acer_wmi_battery_get_health_control(data, &status))
+		data->calibration_supported = status.function_list & CALIBRATION_MODE;
 
-	if (health_mode && calibration_supported)
+	if (data->calibration_supported)
 		data->battery_ext = &acer_wmi_battery_extension_v3;
+	else if (health_mode)
+		data->battery_ext = &acer_wmi_battery_extension_v2;
 	else
-		data->battery_ext = health_mode ? &acer_wmi_battery_extension_v2
-						: &acer_wmi_battery_extension_v1;
+		data->battery_ext = &acer_wmi_battery_extension_v1;
 
 	data->hook.name = "Acer Battery Extension";
 	data->hook.add_battery = acer_battery_add;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
prerequisite-patch-id: eaae157b22d57d7158b79ca9f55ab7cbba4891a9
-- 
2.98.0

