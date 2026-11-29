Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961497;
	b=oA5BvRIruJ2N+HmrYafi97av36x1zLZwExWPvrjdmF6isHIExiGR66/E+U5qLDpEe1y4
	 jvKZX+ivK7EeDZ1fje+yM+Q4hoUo+DB6O1Ek4P9agLcuRYRELZjHxh2bra2Fy6wX5Ix4m
	 veoN5JUZVYR2A50B/kPc1KljdbrjT5ytOmbekxy+TMS4UGVAbxQxQYWj6Jbq6/JUKq1JT
	 iJYNmpel9KRbXiDU4WsydvdsH8wMd4j7s8Ezy7mpQRwE0tHDAfotIWdI+27v0LKkZxzBQ
	 Is3tRX3rioIhM7aXTEKI1uBFwzVDJ0QVXr3jTUL8Vlz51i4XzIcRdk0c9dNq6O8rMwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hMQK6hDekOT4eZDPnbMXmd4oC5YLxMnx0UzZ3ZONtCs=;
	b=Kr0W0jOEFLSnWTM7SB4L9eWiCUexPP+a5f3xPXJLGqmY8qSFK2Kkbm2/+07JvEnCo3SA
	 6eR6B/xh8BzAII8cHnnZ6M876Y7ovJaX5D+ERd0I4xZQA/yxXqBD3ZByvjrIk0FWaCQz1
	 koYUDh0g1d5fyGNDgaKgF4D9VgeqMDb3eJGjdYlkolcJ1iDchwRSN1aDyrFkE9qINylbD
	 ZQ93nL+iiNwyMEQZt0bEBVT+j5IfgnDkZgoc7Z7MiW7SHHSK1SGWpk8Tn++dz+n5rH0D9
	 wN2G45TUzH5RwV3z2mxGGjL/N3CbjyhNzz76Eh3eZsttvslZ/J8g/ID8h6bjpQQB4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQdkhgZO;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52F8D606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 14:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52F8D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQdkhgZO
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so1592521a91.0
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 06:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795961496; x=1796566296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hMQK6hDekOT4eZDPnbMXmd4oC5YLxMnx0UzZ3ZONtCs=;
        b=vQdkhgZOGd5PhefeblvTE3V6ZgAdJKft1HV8gvvCLwl0YvCsgtj+x0wv+lvT+pu3E+
         4RtfgMZ0SDbjZaCE3CKSX4DVZ/gUzRsg2mEmTgopEtsoNrC5uGWkDpb+O0BcqZVTnLFf
         Q09pS7a6wkCTqbQ8o8ZnQ9EpyJBL4jbab5VU+P2V2vgtlS8unku7NG1HA0EMxIevEbnN
         A+uzLu1Ne1cGajl7jUIE9mS0znMrLYntjiI3mP2yshX/7du2t/619rANI3im7TrESICO
         vycBHkp92f6iulXAYMjZh1WqWADsOT850WMCCqTY1eSVa/J+oXzfKzjzqMi2nw2oGMm9
         oU3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961496; x=1796566296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMQK6hDekOT4eZDPnbMXmd4oC5YLxMnx0UzZ3ZONtCs=;
        b=c7YdAvz0AEAkN0CQY1sUXyttkIqgOGOgq/SVTXvHOMKMK2SJlww/xci6WQCkFjMS3Q
         o+RM7lnMBjX1EMCtTgZEi4ZY0t/CLIe8pf6vQ5Ywp6Cbz8PE0XkU5eZg9VMm4gjCIhyE
         AuBWPUsvCEF7RSpsWG8v1CV8B1EHDJRXDhNY0hDmahFOnVnO1nf1FObwMlQ5kwYbHKF6
         9HRzcZvfxPOz6otwfmguE4FUdgXtEnP82XwFpYeJESRxGbknWnrqA1hvXZtWk09D0KQR
         k+wjyyFEND4CaOjQb6rCziWlP/r8YXxuVqNjo5l/nXzzVSemwqnbSgz4Jspx3vUhR/Nq
         KiRg==
X-Forwarded-Encrypted: i=1; AL+hErG5Jz0wlrGhQY1nKE21dzyyE+w4toZ5V/Lv59+QBzYLFItBFLmFFX2d5gzidGoFwPgBylq1NQAH4A==@vger.kernel.org
X-Gm-Message-State: APuU4Z96ieCc5f20DyP7Jtby/lDM25xGxhrcicH1fFT+sQ/UNmcWTI/h
	RGAvs0BhpusL7beEJPkZnB0vyodoJO15HmPh5dgsF7CQioenWDLLUdmz
X-Gm-Gg: AZFdTZcEBODhSV002mQliyjz793LG4Rrm1ai1c5RSYrmQfXrN3u4iKKleTH5fqUOxJu
	itb938R0lWf+scdzgUQOfqt1z7GVd4gwqZSDkFzCeyLV8P9x7/V8A05Bz2XwqxeSbL6s5k5+PYK
	jgLgD1gmxPLyrOJNbAv39fBkxr6sjVaJ8ZTNjH08cMfGGKJ112FJST4KI63ZhdwoyzPitWm4Qpj
	vUPhVIj90VLwhdKpmCGYpgbTPHPpv6CH2+VT70k3tQy24lVaU2Rvh7J3iVAHjii1ya62l+UTOAS
	0pX67eDF6B3STSxYMo0sCv7DcSpow9BYr+6sdXduwP/9yjn7GHO3KGKppEfFrrzLwhLf5IhC+nW
	EcCLKe5wK2dMyZ70uzTWj5GRjPK+bSyRsEY5Tvs7hXbRwelBwgM49VAfontZmDoyThR295mtgoM
	3v10uj5MECNJ+Hrx84249mcLLJxpQgk2ajhWU9kNBq5lCE0eiGXIH6G+hwWO46Ja9e+MdPSWaOg
	P2fe+4xe00ADXHc5wlngi4+e8OsbDMNkw+mIXwk64UogrWAbmAWJYbJ0E7l1OE9pcOKpT6FG1mo
	4f4CnAUMU5C0HtTy6L2OXeWYneeA
X-Received: by 2002:a17:90b:4d11:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b4d00bd2cemr20308476a91.51.1795961496535;
        Sun, 29 Nov 2026 06:11:36 -0800 (PST)
Received: from AERO17 ([64.118.149.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d135e9sm50536755a91.4.2026.11.29.06.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:11:35 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Zhang Rui <rui.zhang@intel.com>,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: [PATCH] thermal: tegra-bpmp: add hwmon sysfs support
Date: Sun, 29 Nov 2026 22:11:29 +0800
Message-ID: <20261129141129.365139-1-cyan2254650260@gmail.com>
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

The tegra-bpmp-thermal driver registers thermal zones using the
devm_thermal_of_zone_register() helper. However, the core of-thermal
framework sets tzp->no_hwmon = true, which prevents the automatic creation
of hwmon sysfs attributes for device tree defined thermal zones.

As a result, standard user-space hardware monitoring tools (such as
lm-sensors) are unable to detect or display the BPMP thermal zones
(e.g., CPU, GPU, AUX, PLL, and AO temperatures on Tegra186 / Jetson TX2).

Add a call to devm_thermal_add_hwmon_sysfs() for each successfully
registered thermal zone device, matching the pattern used by other thermal
sensor drivers (e.g., tegra30-tsensor.c).

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/thermal/tegra/tegra-bpmp-thermal.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/thermal/tegra/tegra-bpmp-thermal.c b/drivers/thermal/tegra/tegra-bpmp-thermal.c
index 5ac1f63e16..c4051329e8 100644
--- a/drivers/thermal/tegra/tegra-bpmp-thermal.c
+++ b/drivers/thermal/tegra/tegra-bpmp-thermal.c
@@ -16,6 +16,8 @@
 #include <soc/tegra/bpmp.h>
 #include <soc/tegra/bpmp-abi.h>
 
+#include "../thermal_hwmon.h"
+
 struct tegra_bpmp_thermal_zone {
 	struct tegra_bpmp_thermal *tegra;
 	struct thermal_zone_device *tzd;
@@ -281,6 +283,7 @@ static int tegra_bpmp_thermal_probe(struct platform_device *pdev)
 		}
 
 		zone->tzd = tzd;
+		devm_thermal_add_hwmon_sysfs(&pdev->dev, tzd);
 		INIT_WORK(&zone->tz_device_update_work,
 			  tz_device_update_work_fn);
 
-- 
2.56.1

