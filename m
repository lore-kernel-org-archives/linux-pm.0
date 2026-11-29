Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795955217;
	b=PILaA42Wn+AiFOOH1zT3JUfPSufo+xr4HBNXaXV7ripFiI6YRsiRnttWJUVFZ57zogcK
	 c65mc6ERll8DfjXN2w02nK2oG+W2Q8JXmKC/72qY+IzMUPREwgqwNKsL8iJObyKeTvv5y
	 JXgY8dIT14ol+ysH9IjVvADqFNTrwFvpidf/iY6lvIssJecl0LJyJTq8e5BQmlGvHqmui
	 dT0nvBBi3QLen040ebOhMg/i6/f8Wv1iarb0eyhvPfTfjonSvVnnil8raxYmEwHr7A/T3
	 WEJejLYeo1kM4yr9Cwwufrx+7J3X5C7N4EQCiyGXs1G7HRROv3RllRfDFmLDZ3fKQIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
	b=V0kWciSidDXUpBvv7S7cKAXqSnTozqUUY5n35N7aahlQeIlzR3TjSxt8D/uHf/gapZzS
	 nZxMESsJtGTifSm/63D+ZE4cuT45mAMNqJxgsrk+8Ki9HQOXFGYzU2iP3a3nkqp/MZDrV
	 FTjEYpOwbJOTaEeOcUh2Bo9hU1DK3ghgNj94Xm01pLoqKtzfn5hPF/emXp6wPsw9Qwngm
	 qcEVJEzoqgMYqyM2trH/ZApWTGTEjOfTlQZ+Ymu+1F9m68N4F7doN6XMoIDMwo5c7kGgI
	 75QWob2vvoTiQdWA+iyKSVF28i7RS2r/M0L3byKw3kQEXq6uGcDcZcLogeKLRa60gBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyms7BK8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D892A606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 12:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D892A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyms7BK8
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71b0d330acfso6989898eaf.1
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 04:26:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795955216; cv=none;
        d=google.com; s=arc-20260327;
        b=VJe1LhzRmCWk/YEW5k1C9qeQgA4+BdNDY/8pYGNoNnfwav3nkJd2uWY54iCYGuirUs
         e871qeD5UqtcVhrqdWKvMCVtXZiXjTpctkQEFLTJ54eGSZ0+mAmm7BSV1o8ewXbwVPoT
         FbUiLrajVIgQcpd7BVPgbX5v3y/xW9gaYOszbRKQRaZMAmttHVoIgu1Gsl630L719VNO
         zpwTOEiJ8jg2hqOYTS7rFAFx13z+3Tfp5QPHE8pPgCjXf0S7Ze/Qb6gi0/+VgfCaZE9Z
         LEje4s/UIgO0Mb9K6uiSo7XRxzqJzHDHZ4tuHoMvGhaKffVVGCTIjfBSaXctPNnYlhgt
         dWtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
        fh=siEdayVA49bIk6F+v/aNqJl7Jh3w4QrY1raJ2Jx8FGE=;
        b=dPbfp+85DBniUxBYp2j2HaJY//wN6MEtlqg2WRkPluVsnseexFi2r3xRxTJh//GcdL
         t0IzjB2x+R66BFyNKPqAtdbWc2K5X4ebzKEXfhbkzAWIDYgWJ371A7MqhQP9BsbFLeou
         ipjD9FEocdbZkALE3cE3asQi1TWjPAPobxzVRDM2hao/FoqgA1g7VpDcOfIhAT0dswNe
         blLQm0TMVSPE3h33DH4GqmEdbNbMtELDkOgoetK10eGu/XcI3S8FtZMP1umhDQrdD+yZ
         IkmMI5H9lIJtUeZRBrf/Bh3oAVFwKLeLF7M2rqVJYcXSEJTeZLMmDnHq0GgcE7vn8RGd
         1P2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795955216; x=1796560016; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
        b=lyms7BK8/1PgUDIBDBWiREvH7eh7YlmTjfq23ddTFNsJVLkiTWt9Xu7TCAuLHfs445
         0ishITB9SVL3rW7TgpHNOOCQAC8bJv+iF/sFjCDaVk0YKLHT2K+6vykmQO9LIvSkoHh/
         8N3Q8p/YfWr2mbrADUtN/6lbPBhZGK+fMG9N4OEhcAJnsaVqUDxiRfZMRvKdXmvIibrT
         2BHsENwXP52TTLY49JRBVuyHLD41g74vxMmV/27kdexXxH6/M6Zid5juyfEipWxwdLZ2
         TWFMjCaS/fTuHALKlmy3Sox7DMbmrUJMEuwrmhd8dDesuLc2koYS2DiMgtjhV/BYq4dq
         6Kvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795955216; x=1796560016;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i50v+stC71udLglXFZSkQavJjLYCMb/XXe8xvzFpvbg=;
        b=LCu3+Xs6y4blkmHNtbc2/jArlKPC8ATGY7cRZDeco/y+AbqGJHqCUGmW+8TJ1I2XoZ
         5hfwfXZuDDeb3uIuwwsISCAkqClKn67zmbHyjdpqZNwtebayy0jqTDm7tyoFR8zJu5Qx
         cRTZlENNIFkIAjG6Kntj80oZerxUAgMfG0HoADvEAxRncqdYVTLsFgwYQwrzZL4yT/4G
         71T7aVuSSt8is14czqCUpXNaXh78NK52tzfOD/0AAYPfbzKjBOegSmBlXOX8s7C8dT6x
         tDnhJ5nyI2NIJ/NSdQnUUOmSusi02wgbqhMFVB3dGc8E8KL46geimVlKkFjF8E7cm1Kg
         Chgw==
X-Forwarded-Encrypted: i=1; AL+hErG8VEwyoh5J5SL/1FcoV2WOV463zeC7AjvQOFoKoeyUQJMZhyn6QlkIKoOVfvjFrY03EEhVtfAHUg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9IobcqgFSGsLyt3YQKqQTdhie7Rqf7Ld7WRU3Ghz5hFyJHTdp+
	S71/7Z9Zsd1S2oK+qRKwqt+3scQDT6Z/dX64bFL5AzIcrhmcIyCWMjIW6v/EdaOeN3FBhJDdJ1+
	dEDnYhpgLJL+ZMjl+Vz+4xMYSXImFE8Ek6A==
X-Gm-Gg: AZFdTZfsbcjZmB0VoI6ChRyXOBo6jmpAZ3hqyvNm4erY5rtpwz5Jun8qnsEEwHxY9AK
	2AwG24edqV7hatR1TvnE3Pwllaa49c9m5tIJ10g0Bg/C/YRrfbQj1CRq/sc6BibLSRqjmpCO3t3
	CUanddVFOchaG9uETu+sBcWIQlCvMvqK5W+CpqW3+w4smp/0TRVrKHAURODOoUHpwKz7+jdQV7M
	5gJc6+7FXlRFezUcaDlecwc0K/tMtnnQj/IjhTzLn4dvwHPeC7EGnx4+oeukGv+zrvKC0qWgyQP
	Cdt/T02mRBXeIJfk5PvcUPOnITTTEnuKS3zotUKUK1knjICRvA9N29k1nygC0SQjDjsODrnP+8v
	rpWHv9iIOxjqEiV6Vig+JjuY0Sd2kN1wwfgaW+zji8yt06eeQOAheKykgZlhxT9NHUk4=
X-Received: by 2002:a05:6820:a001:b0:71a:f98b:3be7 with SMTP id
 006d021491bc7-71b3956f157mr18784198eaf.26.1795955215734; Sun, 29 Nov 2026
 04:26:55 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 07:26:55 -0500
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: YoungJoon Lee <getfeus@gmail.com>
Date: Sun, 29 Nov 2026 07:26:55 -0500
X-Gm-Features: Aa3M54qDkdOYnr1VMd4ydQF6aeALG9XnxJPgTDAHKtQ3-htJEUlrmRBRBteg5sU
Message-ID: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
Subject: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
To: ulfh@kernel.org
Cc: rafael@kernel.org, daniel.lezcano@linaro.org, christian.loehle@arm.com, 
	krzk@kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On a Huawei MateBook E Go (Gaokun3, GK-W7X, firmware 2.18), s2idle
does not resume successfully when the SC8280XP cluster idle state
with PSCI suspend parameter 0x4100c344 is used.

Match the board compatible and the parsed PSCI idle state parameter.
Let the default system governor select a state first, then reject
power-down if it selects the affected state during s2idle. Keep the
DT state and runtime governor so runtime idle and the RPMh
next-wakeup lookup retain their configuration.

On the same GK-W7X, a power-button test without an RTC alarm
resumed in the same boot after about 122 seconds. The cluster idle
counter advanced from 130 to 1014 across the observation window,
while its s2idle count stayed at zero. This test kernel also
contained the separate RPMh KTIME_MAX guard.

Link: https://lore.kernel.org/r/CA+m4KrB1p2u_y92phm-xpn3up=kebi1OmiVc3X4CCdFzHT9-5Q@mail.gmail.com
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
Changes in v3:
- Replace the DT node-name check with the parsed PSCI suspend parameter.
- Check the selected state after the default governor runs.

--- a/drivers/cpuidle/cpuidle-psci-domain.c
+++ b/drivers/cpuidle/cpuidle-psci-domain.c
@@ -18,6 +18,7 @@
 #include <linux/psci.h>
 #include <linux/slab.h>
 #include <linux/string.h>
+#include <linux/suspend.h>

 #include "cpuidle-psci.h"
 #include "dt_idle_genpd.h"
@@ -44,6 +45,40 @@
 	return 0;
 }

+#define GAOKUN3_CLUSTER_SUSPEND_PARAM	0x4100c344
+
+static bool gaokun3_cluster_idle_state(const struct genpd_power_state *state)
+{
+	const u32 *param = state->data;
+
+	return param && *param == GAOKUN3_CLUSTER_SUSPEND_PARAM;
+}
+
+static bool gaokun3_has_cluster_idle_state(const struct generic_pm_domain *pd)
+{
+	unsigned int i;
+
+	for (i = 0; i < pd->state_count; i++)
+		if (gaokun3_cluster_idle_state(&pd->states[i]))
+			return true;
+
+	return false;
+}
+
+static bool gaokun3_cluster_system_power_down_ok(struct dev_pm_domain *pd)
+{
+	struct generic_pm_domain *genpd = pd_to_genpd(pd);
+
+	if (!pm_domain_cpu_gov.system_power_down_ok(pd))
+		return false;
+
+	/* The firmware fails to resume from this state during s2idle. */
+	return pm_suspend_target_state != PM_SUSPEND_TO_IDLE ||
+	       !gaokun3_cluster_idle_state(&genpd->states[genpd->state_idx]);
+}
+
+static struct dev_power_governor gaokun3_cluster_gov;
+
 static int psci_pd_init(struct device_node *np, bool use_osi)
 {
 	struct generic_pm_domain *pd;
@@ -76,6 +111,13 @@

 	/* Use governor for CPU PM domains if it has some states to manage. */
 	pd_gov = pd->states ? &pm_domain_cpu_gov : NULL;
+	if (pd_gov && use_osi && of_machine_is_compatible("huawei,gaokun3") &&
+	    gaokun3_has_cluster_idle_state(pd)) {
+		gaokun3_cluster_gov = pm_domain_cpu_gov;
+		gaokun3_cluster_gov.system_power_down_ok =
+			gaokun3_cluster_system_power_down_ok;
+		pd_gov = &gaokun3_cluster_gov;
+	}

 	ret = pm_genpd_init(pd, pd_gov, use_osi);
 	if (ret)
