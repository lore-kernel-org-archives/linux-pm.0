Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698610;
	b=vxWuvxTdMIJ5FeDnt7I+XopUvTro7gEYcD1NEE1Um8A80Ym6tbGdBrR/vT4whple5l39
	 7OfwYMYDnRoGtXJn0s3kAOl7ih00/w8Ie0nBfdQaSgB3ZBZr38CaLo4hZ+VhFKTMTZ/PZ
	 mve+9vK+LkWiS+/aLrNLbkCT/zl+MaqyWjbtwZYC4bTQmp2ou5KE2QeW37GlqqifUtOkJ
	 qlsXBw2KDaa7UmzORA6lyWOePKorsoN0Y6Xa1WCUE52/i4H5+sAk0OXbIipDac/273WH1
	 qe42nJALMSsPiWT0qwuiy4JrnvNgEq84sOqQgajj1oZnst3ecFPUlq8NeL01eOebbiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4zOIIkVMIVZBs13HwTlByobtKueYuCeFBzr70CpHxa8=;
	b=vdrfyDfVZCrJ4VULZmUsOw5T+YE2VANcDT5Rkq0Fbc2IQktpPbX7FDI5/6uOoO6s6XMU
	 mHEs/VJo1Z3wy89d25Qsbtbno1Kp1x5jGyjSXNgByrWP+yFUyxsgicpBelAgjpOCPgL9u
	 0vGi5uhjWu5oG3w9hGeT5UI06WXydGURcZczqaAk7GFMH7CiGNnSAw7GNTCSEk6U0MEos
	 KqOGjzGyi18p0nv6zLBWblbs4ULkIDrnr3YCZuZKPr+OkpSXvc10j9Q7TGmIJYAjnk2Hd
	 kO7/Hk5lvQ/pjvvXApVikucrkb2wS3Ub1qV61hze8//coOWYrWYkVBwmIbeuhsouyRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjGaD4vu;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6B6606A688
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 06:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6B6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjGaD4vu
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f717c96531so47133055ad.3
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 22:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798698609; x=1799303409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zOIIkVMIVZBs13HwTlByobtKueYuCeFBzr70CpHxa8=;
        b=pjGaD4vuMzVVyawTM3nVcx0WKOSZDNbVGITEgePDy2hn3mDPq4VvIEp/ccFKBs8YEf
         ySXriMyRFAwNMRO24SyJsxsShB1V7niUgtK1wzpu7TR4fwr+ErwnG0ynvvKomv+JswAP
         vAOMcWK4D/IdpAZJPyIV3VZerTLmVfsCy+IYgqTVhhYK2XhN0rSFMq7trT+inDiUN5oi
         HPXJN23h1OhJVis0WXxZJ1SvGOmkyjGVc0Q59g/jlNsubTpMqAERhQCyMgSRpxo9WgKl
         xyb404MbhMmKX8SHggeMyzctIkpsuEMZGjPRUtlnE55WQ1O3qj1GNMD/1ZO9eSHirYWN
         p9FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698609; x=1799303409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4zOIIkVMIVZBs13HwTlByobtKueYuCeFBzr70CpHxa8=;
        b=Oo+23TVmcuUoN8/KEDyNe27lazic7qlLo+Ilv7YaLJzdLfgjcfQGH8a9nS/m5gWCxm
         Swfi/pBLUox6E7e0mnMVE9QLMjeONv0SS1JlwrBAgYne2xF20UNPrGA7q5tqiawNrH5D
         10crWVOMJqt8sARMKoeXlPee3zzfIOqJTBCf+98qwwPtR5v9y9HW03IrOxZpW27DYKL2
         VNDTtVDh2s0wg2mYMIg215ws8vWMrxsVavoWFaCMQV0dYzszkUZAh+gOyTJAvkpsg3i4
         WJjzo4MjV73sX35jDToyxQ3IPVLDos8B0hgMLHjUs12aQzHlF0caMsBdOyHuuPNayW/+
         zjSg==
X-Forwarded-Encrypted: i=1; AL+hErFiHjT8S+70hMUqL2JXHs4A9hgOtU+Q3eBG2k9jTNQmqYd1x6vhsnCik8upmqdmKAiNdsy1MVDBRQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHY26ZDb+ZtlFjYucj5MUKbl/TtlXcfji0VohiW8vHs7rFKhyaf
	L8/CX2HJXQE9l6AQ7Kc0chOXZNRUVRCzoFrw/4HV6byQmWe1yKjaVTTs
X-Gm-Gg: AZFdTZckmJrJr/RmYr1I4QhCJPH8ctFmh3Z8+I2itWcqZxS8Nx5sT4eAmNLahOGN+rd
	yZTZ9VsAGfYzNDKbtaatqqJiM0x/tWdA9cJJpwuWQ7udvEue1NrKJx1MFxc5Zyy2PyK94nM5M+d
	hHCdktv9kthQzkcOAJxH/m8UYhYXy0UhCXaibO0vvx6Pm81u8AZAbT+iIYu0RRCkah8WIkJiAO9
	Mf8kJSVRHyOHC87hljqHeYp7lg+T8VBgjRrJmXKL2NOH6+mpvNXBzvbiIa6PqQ4Yqd/eVq0tlol
	sL8y88l3b364A/al9Mt7zj5STcCPCPJ6iDf7DE0Pig6naJZ545Rbnx8dQTsXI/lEj9uNiG8S3It
	RLM0LePXNYa5ccX1Xb6h7lHPpWzypvNo4s6wPpUmuSc+63NG7SMNFYWYiGIGhDQHkXOi4JBOr+v
	avKwp8as+qfd8NyYGrwm/bcrgJvMd8n/8DSlhGDTQd/h/hbgGhIc9gYNHgbJJOJG+rGT83p3lab
	fHBH6SPxhu3+DaPZeADQxK5hVFqM6xvtwqTA4BxqY8W2iauQGO8aYD1OJznX0kuAzrUbkP+FSyL
	m3o3q2kppDUmk2pqBztAY/dUt3iQFNNyIHbKvGRKP+J5JpzWGfMfSAQV0HroFiScOs/ASbzdemK
	hE4YSHzEFL13RZ3E4b1nTKs5nuPZbMcddjvkmaA9l5ORlQ51lZfhfwu4nnrXiRQakhZ98BkShBg
	7qFeNHZAmVxnGhmS8is9i7OA==
X-Received: by 2002:a17:902:ecca:b0:2f7:77e7:aaed with SMTP id d9443c01a7336-2f777e7ab7amr212702655ad.53.1798698608924;
        Wed, 30 Dec 2026 22:30:08 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm243924195ad.2.2026.12.30.22.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:30:08 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: sre@kernel.org
Cc: wens@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] power: supply: core: Report battery temperature limits in tenths of a degree
Date: Thu, 31 Dec 2026 15:29:50 +0900
Message-ID: <20261231062950.815-3-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231062950.815-1-carsonwhite060@gmail.com>
References: <20261231062950.815-1-carsonwhite060@gmail.com>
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

The battery info fields hold whole degrees Celsius, but temperature
properties are expressed in tenths of a degree Celsius. A supply
that relies on the battery info fallback exports a 45 degree
operating limit as 45 instead of 450. The Pegatron Chagall DT has
an operating range of 0 to 45 degrees and its battery driver does
not provide its own TEMP_MAX property.

Convert the six temperature limits at the property boundary. Keep
the stored values in degrees for users of the battery info structure
and check for overflow when converting to the property type.

Fixes: 27a2195efa8d ("power: supply: core: auto-exposure of simple-battery data")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
Exercised the battery info getter with positive, zero and negative
temperatures, the missing-property sentinels and a voltage property.

Found by code inspection with Coevon. Codex assisted with the fix,
regression tests and write-up. Tested in QEMU on x86_64 and i386
with local KUnit tests. No hardware test.

 drivers/power/supply/power_supply_core.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06..fcd11833b 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -10,6 +10,7 @@
  */
 
 #include <linux/cleanup.h>
+#include <linux/overflow.h>
 #include <linux/module.h>
 #include <linux/types.h>
 #include <linux/init.h>
@@ -1109,25 +1110,30 @@ int power_supply_battery_info_get_prop(struct power_supply_battery_info *info,
 		return 0;
 	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MIN:
 		val->intval = info->temp_ambient_alert_min;
-		return 0;
+		break;
 	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MAX:
 		val->intval = info->temp_ambient_alert_max;
-		return 0;
+		break;
 	case POWER_SUPPLY_PROP_TEMP_ALERT_MIN:
 		val->intval = info->temp_alert_min;
-		return 0;
+		break;
 	case POWER_SUPPLY_PROP_TEMP_ALERT_MAX:
 		val->intval = info->temp_alert_max;
-		return 0;
+		break;
 	case POWER_SUPPLY_PROP_TEMP_MIN:
 		val->intval = info->temp_min;
-		return 0;
+		break;
 	case POWER_SUPPLY_PROP_TEMP_MAX:
 		val->intval = info->temp_max;
-		return 0;
+		break;
 	default:
 		return -EINVAL;
 	}
+
+	if (check_mul_overflow(val->intval, 10, &val->intval))
+		return -ERANGE;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(power_supply_battery_info_get_prop);
 
