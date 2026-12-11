Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013751;
	b=G2AZ8ACjrXdN8OTaipIxNrsD4cq6b308jiHMmBFULt/Fl0r4KeHsjn0RlxCWsnC91/Yk
	 6SUaPTs/2iyRSLm2su9iBP3fIweeZSmyzETMnA1SEAVcZB8rNxfTOVbggP0O7sgidXwVq
	 v/BdtyE2jKaq5StrCwiJ3cQxxW2VKCwp0DhCKUvNB9kfWqGKBLkVOWabaVM7dhvhcS8zD
	 nR1pCBqIo2z/OaVL/q53y8Pds5MN3CgZNY/fMkYVRSB/cT/G42vKUZsK+bEoRNkAfKSwt
	 FFh+AWhbjH58dzie6m6mA0oYZ/vtQkIGlbJLNQMP9dfzEkzRcwJS8D/QbmVQofFeA3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013751;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5DzoRvLiBoZu25O5JVuqx5L/jF2LxfPZIvT9m7uhdNQ=;
	b=Z1FqHOQL/nPLOF9U8iMFoCGUqkjocqgVjLZYu6+qqVJdFdbxSLWwpF4MPo9m/zSI5glP
	 MnQyNqEU/teBcfxx8SrKNk2DOXdcQ2LVnp2fCmWgjY1e60ce9+UD16dAcfiHN+gJA5iJT
	 gBr3kaTALaO/5rat0AKFpqXbogpiHFR3J1BAqqWHFjH2ufxjsCc9h8YUD2Qf0E+L2h9lM
	 PL1LCRxdOhgBy0Q/I3MdMSo1Jp4RM7XB2G3jYgKtwLYblp1U/jWwFAOXazn9pf/3OoNRS
	 KZPbIy2TBSczywqwAx2IAN4BQ4d6fOWDlI1d7MEC5jyiaunXuRXNx803/n9y+keW/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XMxwQTVX;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C78606A31A;
	Fri, 11 Dec 2026 18:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XMxwQTVX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797013751; x=1828549751;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=5DzoRvLiBoZu25O5JVuqx5L/jF2LxfPZIvT9m7uhdNQ=;
  b=XMxwQTVXEv/LJ9YIVOGhNOJVzqhjcHXQgrwOz4okA3myn5qQVfuM9Il3
   exXF3Gjl3d6JhRCiDK7wvIyhwoAmF9fDxZ/7edSYmRNv3KG/XA+iR1SP/
   KFwcvnlgGVpVsjpYsFcaWqMre4ZQEoVcLLVP+wySCi8ugU3PJcZ7xH7sD
   IK1u4rc9ObVs9YiW5vVpYj03KkT+9wtUj9LFA0HlXTBAeCGtPd1B20JvU
   x+SG0UEV/yzzgDjYQ0OR4b2NDLiT0BrihQ20WRsf5TcLvqGrUZGfwGn6Y
   cy/eZjVYE97Fe4MCOxboVonlrr6b6mwmD1tgPnJ3tbX3cDyQTycOxynR8
   Q==;
X-CSE-ConnectionGUID: OhfWYrHnSpaWLs044kGO9g==
X-CSE-MsgGUID: 4ZM3uj7fRqKrCAlr64Gbnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5893102"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5893102"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 10:29:10 -0800
X-CSE-ConnectionGUID: N8Gpi/UNRBmpMKmx+hxvlw==
X-CSE-MsgGUID: eoD6ThWfR3mVVLT+eGiaXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15696701"
Received: from spandruv-desk.jf.intel.com ([10.54.55.20])
  by orviesa008.jf.intel.com with ESMTP; 11 Dec 2026 10:29:09 -0800
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	lukasz.luba@arm.com
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Subject: [PATCH] thermal: intel: int340x: Add 'quiet' to hidden choices of SoC power slider
Date: Fri, 11 Dec 2026 10:29:02 -0800
Message-ID: <20261211182902.1267547-1-srinivas.pandruvada@linux.intel.com>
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

On Panther Lake systems, the SoC Power Slider registers a platform
profile handler alongside the vendor platform profile driver. The two
handlers share no low-power choice, so the legacy
/sys/firmware/acpi/platform_profile interface, which only exposes the
intersection of all handlers' choices, offers only "balanced
performance".

For example, on ASUS GU606AW (also reported on GU606AX):

  SoC Power Slider: low-power balanced performance
  asus-wmi:         quiet balanced performance

and on Dell XPS 14 (2026, Core Ultra X7 358H):

  SoC Power Slider: low-power balanced performance
  dell-pc:          cool quiet balanced performance

As a result, the Quiet mode can't be selected through asusctl or the Fn
key on ASUS systems. power-profiles-daemon can't select a low-power
firmware mode in power-saver either.

Follow the same approach as commit 44e94fece517 ("platform/x86/amd: pmf:
Add 'quiet' to hidden choices") and add 'quiet' as a hidden choice that
maps to the same slider value as 'low-power'. With this, the legacy
choices become "quiet balanced performance" on both systems.

Unlike amd-pmf, this driver derives the current profile from the
hardware slider value. So remember the last requested profile, so that
'quiet' is reported back. Otherwise the legacy interface would show
"custom".

Fixes: 0d50f4d6ec5a ("thermal: intel: int340x: Add support for power slider")
Closes: https://github.com/OpenGamingCollective/asusctl/issues/387
Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
---
 .../processor_thermal_soc_slider.c            | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.c b/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.c
index 91f291627132..daa26ff4723c 100644
--- a/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.c
+++ b/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.c
@@ -132,11 +132,18 @@ static const struct kernel_param_ops slider_offset_ops = {
 module_param_cb(slider_offset, &slider_offset_ops, NULL, 0644);
 MODULE_PARM_DESC(slider_offset, "Set slider offset");
 
+/*
+ * Last profile requested via platform profile. Used to report back "quiet"
+ * hidden choice, which maps to the same slider value as "low-power".
+ */
+static enum platform_profile_option slider_cur_profile = PLATFORM_PROFILE_BALANCED;
+
 /* Convert from platform power profile option to SoC slider value */
 static int convert_profile_to_power_slider(enum platform_profile_option profile)
 {
 	switch (profile) {
 	case PLATFORM_PROFILE_LOW_POWER:
+	case PLATFORM_PROFILE_QUIET:
 		return slider_values[SOC_POWER_SLIDER_POWERSAVE];
 	case PLATFORM_PROFILE_BALANCED:
 		return slider_values[SOC_POWER_SLIDER_BALANCE];
@@ -216,6 +223,7 @@ static int power_slider_platform_profile_set(struct device *dev,
 		return slider;
 
 	set_soc_power_profile(proc_priv, slider);
+	slider_cur_profile = profile;
 
 	return 0;
 }
@@ -238,6 +246,9 @@ static int power_slider_platform_profile_get(struct device *dev,
 	if (ret < 0)
 		return ret;
 
+	if (ret == PLATFORM_PROFILE_LOW_POWER && slider_cur_profile == PLATFORM_PROFILE_QUIET)
+		ret = PLATFORM_PROFILE_QUIET;
+
 	*profile = ret;
 
 	return 0;
@@ -252,8 +263,16 @@ static int power_slider_platform_profile_probe(void *drvdata, unsigned long *cho
 	return 0;
 }
 
+static int power_slider_platform_profile_hidden_choices(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_QUIET, choices);
+
+	return 0;
+}
+
 static const struct platform_profile_ops power_slider_platform_profile_ops = {
 	.probe = power_slider_platform_profile_probe,
+	.hidden_choices = power_slider_platform_profile_hidden_choices,
 	.profile_get = power_slider_platform_profile_get,
 	.profile_set = power_slider_platform_profile_set,
 };
-- 
2.56.0

