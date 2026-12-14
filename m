Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281739;
	b=qAhAgWECq6hl1Av1P5prr4Df7OM58tROJ7VXFehEWpnkmF+BBdfbAEy1k9dA4S+IQe3N
	 0P+fcJWUpNqOFl+OoOv3Z9C7NFMFlpSio7wzBm6ZMsz509D8LFAJmSe7PfWvnBP77Hrsh
	 mdog7NsDQc5HkN32LW4AmLw3uRkt6P1VIA5Bm/BobTvHDQovn0ef4JaST5YUs9roZcy1+
	 ZIrxmITxvSivXGT8Ux5CAclbrUDjDr8q6ktNQBKcaBv0qh5C1gYHHN0GvabpqP4gGkCA3
	 qXx/jEEdTsd/yBBIDEGysPL9xhw+STx2WosOdOiov1VSShreIL3uy4BatG+veHnjSpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281739;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TfwtN6gBSYvIe/Ng4j9w0Pb615A3lRHXTFWNeOgAQB0=;
	b=ub27op7eiOZNjUlc5+87BpzoOm5jzx58fBOEWl35wU+VQWUbGu0jWRWt8lL7yzlRG3Kw
	 tCnm26q2y8Fi8XDbhoQo9BQby40tX0GWm/VIrTeH/5Fm1ez+U3oClzLnHp0tvpjFtpCb2
	 YOEfzS+0p2JIGXQ6l6uSAbHS6y9wCxisJAtaB3xbgKwr769tFYvKtHFm7eWHVBvTd+fGu
	 1cFo3LfLfpaHqTN9N0DT80uerI1YZRYVRg6Ru5qXhY44b4Bp2RaaCOXIPFm/N0ed8tFjT
	 JUy32q+m/xhYV/njpIPmJMO+0arqR6YEr8EnDmUw/CcVeMiFP09VnJZFYzinrpoDlFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CVSXlhbG;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81210606A33D;
	Mon, 14 Dec 2026 20:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81210606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CVSXlhbG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797281738; x=1828817738;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=TfwtN6gBSYvIe/Ng4j9w0Pb615A3lRHXTFWNeOgAQB0=;
  b=CVSXlhbGWoXvsiqyf1/wACKf9O2k2DLWujLYWpth6wI9c77a2PrU78a+
   Y0lKaDXNCB7Ska6rytN9p7r20atFNlCo3aC8KMM8JsjBW5hQIANQJatfa
   igmmKiee4xZy480zENrY0w+3nXItVzObdp0TdupQTvvy1pkc4UDul/V4m
   7zq9FJLZqFByO1UIQYwwVlCMVzSgkI2jc4vsax3KK9efuBN2fu4titzJQ
   5WU2mz06CJFLnLHx384yc7Vd71C634FaH134ftB8MyXfb8sW/N0fKkpmN
   7I5+d10UbX8iutUHoJnr7VGJVXIXiNB7DcBx4BPO2Hlzj9wQ1fOHzarQF
   w==;
X-CSE-ConnectionGUID: EaVAaU8AQNaRE+pleP8BLw==
X-CSE-MsgGUID: EPSuE2QdTCa72997TBriYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6346079"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6346079"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:55:37 -0800
X-CSE-ConnectionGUID: zbrGrTO1QNSnYUbozYFFDA==
X-CSE-MsgGUID: mj5RJRgqSOKTLxeFrVe2VQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="18484965"
Received: from spandruv-desk.jf.intel.com ([10.54.55.20])
  by fmviesa011.fm.intel.com with ESMTP; 14 Dec 2026 12:55:36 -0800
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com
Cc: linux-pm@vger.kernel.org,
	david@hey.com,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	stable@vger.kernel.org,
	Karan Shukla <karan_shukla@live.com>
Subject: [PATCH] thermal: intel: int340x: soc_slider: Apply balanced params while balanced is active
Date: Mon, 14 Dec 2026 12:55:21 -0800
Message-ID: <20261214205521.2341330-1-srinivas.pandruvada@linux.intel.com>
X-Mailer: git-send-email 2.55.0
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

The slider_balance and slider_offset module params only take effect on
the next platform profile change. To apply a new value while the
balanced profile is already active, user space has to write "balanced"
to the platform profile again.

That write notifies every platform profile listener. Profile daemons
such as power-profiles-daemon and tuned-ppd treat a change they did not
make as a firmware hotkey and switch to it. When the write races with a
switch to another profile, the daemon ends up back in balanced, and the
user's choice is lost.

When either param is updated while the balanced profile is active,
program the new value into the slider register at once. The profile does
not change, so no notification is sent and user space has no reason to
rewrite it. In other profiles the update is still kept for the next
switch to balanced, as before. Also use the slider_balance param at
probe, so that a value given when the module is loaded is used from the
start, and report the param value when slider_balance is read, so that
it reads back the value written in every profile.

The param callbacks have no device, so keep a pointer to the bound one
and the profile last set on it, under slider_param_lock, and clear the
pointer when that device goes away. As the param callbacks now change
slider_values and the slider register without the platform profile lock,
also take slider_param_lock in the profile get callback.

Fixes: 4a64a748e45c ("thermal: intel: int340x: Add module parameter for balanced Slider")
Cc: stable@vger.kernel.org
Reported-by: Karan Shukla <karan_shukla@live.com>
Closes: https://github.com/intel/intel-lpmd/pull/163
Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
---
 .../processor_thermal_soc_slider.c            | 58 ++++++++++++++++++-
 1 file changed, 55 insertions(+), 3 deletions(-)

diff --git a/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.c b/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.c
index e161b95828e8..2602972d2837 100644
--- a/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.c
+++ b/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.c
@@ -58,6 +58,16 @@ static DEFINE_MUTEX(slider_param_lock);
 
 static int slider_balanced_param = SOC_SLIDER_VALUE_BALANCE;
 
+/*
+ * The bound device and the profile last set on it, so that a module param
+ * update can be applied at once while the balanced profile is active.
+ * Protected by slider_param_lock.
+ */
+static struct proc_thermal_device *slider_proc_priv;
+static enum platform_profile_option slider_profile = PLATFORM_PROFILE_BALANCED;
+
+static void apply_balanced_params(void);
+
 static int slider_def_balance_set(const char *arg, const struct kernel_param *kp)
 {
 	u8 slider_val;
@@ -74,6 +84,7 @@ static int slider_def_balance_set(const char *arg, const struct kernel_param *kp
 		return -EINVAL;
 
 	slider_balanced_param = slider_val;
+	apply_balanced_params();
 
 	return 0;
 }
@@ -81,7 +92,7 @@ static int slider_def_balance_set(const char *arg, const struct kernel_param *kp
 static int slider_def_balance_get(char *buf, const struct kernel_param *kp)
 {
 	guard(mutex)(&slider_param_lock);
-	return sysfs_emit(buf, "%02x\n", slider_values[SOC_POWER_SLIDER_BALANCE]);
+	return sysfs_emit(buf, "%02x\n", slider_balanced_param);
 }
 
 static const struct kernel_param_ops slider_def_balance_ops = {
@@ -109,6 +120,7 @@ static int slider_def_offset_set(const char *arg, const struct kernel_param *kp)
 		return -EINVAL;
 
 	slider_offset = offset;
+	apply_balanced_params();
 
 	return 0;
 }
@@ -197,7 +209,27 @@ static void set_soc_power_profile(struct proc_thermal_device *proc_priv, int sli
 	write_soc_slider(proc_priv, val);
 }
 
-/* profile get/set callbacks are called with a profile lock, so no need for local locks */
+/*
+ * The balanced slider value and the offset are used only in the balanced
+ * profile. Apply an update to them at once while it is active, instead of
+ * waiting for the next profile change. The profile itself does not change,
+ * so no platform profile notification is sent. Called with
+ * slider_param_lock held.
+ */
+static void apply_balanced_params(void)
+{
+	if (!slider_proc_priv || slider_profile != PLATFORM_PROFILE_BALANCED)
+		return;
+
+	slider_values[SOC_POWER_SLIDER_BALANCE] = slider_balanced_param;
+	set_soc_power_profile(slider_proc_priv, slider_balanced_param);
+}
+
+/*
+ * The profile get/set callbacks are called with the platform profile lock
+ * held. They also take slider_param_lock, because the module param callbacks
+ * update slider_values and the slider register without the profile lock.
+ */
 
 static int power_slider_platform_profile_set(struct device *dev,
 					     enum platform_profile_option profile)
@@ -218,6 +250,7 @@ static int power_slider_platform_profile_set(struct device *dev,
 		return slider;
 
 	set_soc_power_profile(proc_priv, slider);
+	slider_profile = profile;
 
 	return 0;
 }
@@ -233,6 +266,8 @@ static int power_slider_platform_profile_get(struct device *dev,
 	if (!proc_priv)
 		return -EOPNOTSUPP;
 
+	guard(mutex)(&slider_param_lock);
+
 	val = read_soc_slider(proc_priv);
 	slider = FIELD_GET(SLIDER_MASK, val);
 
@@ -260,11 +295,28 @@ static const struct platform_profile_ops power_slider_platform_profile_ops = {
 	.profile_set = power_slider_platform_profile_set,
 };
 
+static void power_slider_clear_device(void *data)
+{
+	guard(mutex)(&slider_param_lock);
+	if (slider_proc_priv == data)
+		slider_proc_priv = NULL;
+}
+
 int proc_thermal_soc_power_slider_add(struct pci_dev *pdev, struct proc_thermal_device *proc_priv)
 {
 	struct device *ppdev;
+	int ret;
+
+	scoped_guard(mutex, &slider_param_lock) {
+		slider_values[SOC_POWER_SLIDER_BALANCE] = slider_balanced_param;
+		set_soc_power_profile(proc_priv, slider_values[SOC_POWER_SLIDER_BALANCE]);
+		slider_proc_priv = proc_priv;
+		slider_profile = PLATFORM_PROFILE_BALANCED;
+	}
 
-	set_soc_power_profile(proc_priv, slider_values[SOC_POWER_SLIDER_BALANCE]);
+	ret = devm_add_action_or_reset(&pdev->dev, power_slider_clear_device, proc_priv);
+	if (ret)
+		return ret;
 
 	ppdev = devm_platform_profile_register(&pdev->dev, "SoC Power Slider", proc_priv,
 					       &power_slider_platform_profile_ops);
-- 
2.56.0

