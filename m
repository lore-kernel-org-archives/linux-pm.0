Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504678;
	b=arv2D5hVaftET4dgclE3e9anXrf3kOXUZdp5q8cWxj2VV8wAPzbHZ7axNj4EYcD04tdS
	 bppbe9EOBGgBFZJjP47zP9xUEfen+dKppNmq3zz/3dO38L/wQm0ppruYT/LKgnywIo26i
	 ceTEhMUN11MJ+IIsE/XKxNCPeBQ/Rfo9sA1m7NqLBZUH5XopP6/eivojzz7t2Q631Snyf
	 yEd2eCis4w1lIoO0P2v2s3DMOuAVsL3rJT9jMb3yF1XAOfkFLpNi1RULsRtzxlA7OEQzQ
	 rLEDE6jGECvuvMULd/Iydcqad2UjvP3+HFW4yvyloO7Pq/Lwa1wNMUSgaoFntcoqMlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=229N9g/gPI4/CBrCpBeybQXCI2y/zl4Dystgn/7BvuU=;
	b=ZXkvejCOPhF4F5EY38Br24DBmbRCefsgqn2AuTHcHeUCsC26RSVzzxQuhyHoDwi86spv
	 xm7Iu4UwyHDRTFDGhxxD64i+YaTMPQuT6RUF3KMBn3KQDTQb8WNWV2shXABuzn8V21c7G
	 31K5xRglmM6VubgGA6xnZ8FqVquatyx9fSCnMkcGGKE1Q0gW81QMQSSmLKUb9STdYghCh
	 VkI0F7QO5fEVunBegMem43NJ6O4oJxlE5RUWL+8KUy5hoIIgHaP9D8WsoG9S0VDYPr3pY
	 mXYyRtBRdH1n1OmdNwmaPGjhOtEdP78lCKP6tAowAfKdMHuYIf/RXY9+0fTOtKkKbAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVPkb9Xg;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1F1606A332
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 10:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D1F1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVPkb9Xg
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso306889c88.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 02:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504677; x=1798109477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=229N9g/gPI4/CBrCpBeybQXCI2y/zl4Dystgn/7BvuU=;
        b=qVPkb9XgFd1X9hWYwKGKgh4G7WzgH4GrdwtQX+4s5zGRJcRiAc1+s90e4ovKyR48Fb
         yIyIJikx8iz26ksVusyP+M8j5HLyNJJ9X5idCxnu1amEy/dheiCIvKzV9F+Nkb71AFkR
         6DUk+XnTjg3eDdq5d2TMtIN/yYyA1COBV7b7sWg//UdUcsQt1pYS6VmsyGp2Im09FHS3
         AsZ6FT5xtuD8j1OJb9T8OJPnl+kqmhsMh1FeRkaTEcedSgm7pkse69RowtF7oCCLB/Dz
         QPIG0wj13rxlV0CFXEQ77awO2Iv8L8b5lEca1sUTiJP3nkD8WwvZEmWglBrYZpAlGfYF
         1f3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504677; x=1798109477;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=229N9g/gPI4/CBrCpBeybQXCI2y/zl4Dystgn/7BvuU=;
        b=UmKOHtbCayQM8HOZQz/E3dUJfLaM3sehGHZAbz8nYmmo2eqq/mZsJTFFejsz0REHVg
         pE7oIcsdWL9ecVolpyDm8PH3WdBBAhU04v0gF9mJIl5xzLC03/xvKHEqsJMlPWP2bVBf
         KfgTk/7PStVekQLiqCkrN3a5DFWmFSVOBzwGpx2LX/ucbkxmv/A4K3K9S5THPoOt/oQq
         OMRij2rE3I/XACfD782luXwlVh+DJU7QwzH7/0QIHlXRLFic9Y24EiylpYwjMLyzU4Ry
         6sUm6cD74QsyYw53kD5vivWy86QkJFdbb9eOMFzYvHbRlCnRCH2TJh1xNQEpcg/9t/zx
         tTpw==
X-Gm-Message-State: AB4q+uHSt/WkruayU0MZUHzNK4HieFc0WqbbBPaySrXJ8jF/WvlYIqAe
	wC62FfdL/ERhkbo7szVYHLYZ78pS7/Q8hPTohJuJpJqm7LXrbqy/MP0YzvyKmyNjgabbUJLwMag
	=
X-Gm-Gg: AZFdTZcd/U/rr/Y9l+ZCNQsgRKulkT+UqhnvcZmzyUW9AaSV+5/BBHMrQS/1hgCnx4E
	EyIZbF9C29GmMKcAWN2DhGFu1Jn6JD0om+smy3fuYa2ijf5DcTK4bsGbEI+iR9ss75HMisPX6R4
	OM9j56s6fdh/yU0Q4EtgMZxnafWXutdzZYksARzJ8D/G7iU1dwDBgXlqs8YQXRXL9fXtX/XGyzo
	tBwl4VdXQLsD7XeJqJ2FrQrfPMcJ2XtwPU1yaHaXjaZVuxQZWD60LHB0q6p0fpL8a2CjJJu7tG+
	PkcKYe2W0SZa46Sx3ozK0djO8cek9nTeG0ZhTDUMwUJZKDGhUVuj+3T9LoZrmGWkWZJthIzN8al
	HEKYYz/CcTVe133bZjWPTMXnmiX5Q0pYkdFMgPeCRd/btvx2aKYp8Y3DBeRLM+M1lmwxo0kVktl
	DGsBptzWGSmsn6NArrozVxcnJoMemPeMMmyuAOlBnM8hGAuNl8/cMSDRUzOJil45U1/abOeOP7q
	4QTIAuWFZsJ1SFRG1gB+dgKLxTpXD7SGSWmykKzMUu/Q5qRKqm0A+KHFyXhRPCOPzOUcfTnuSYl
	WAmOVYf+HnW4tT+l5YtMR1mvuNCbPsu/2ESh23VeURvIhg==
X-Received: by 2002:a05:7023:e55:10b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1bc0c20407cmr1379176c88.27.1797504676849;
        Thu, 17 Dec 2026 02:51:16 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm16468456c88.0.2026.12.17.02.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:51:16 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH] power: supply: core: Fix VBAT-to-Ri interpolation
Date: Thu, 17 Dec 2026 18:50:50 +0800
Message-ID: <20261217105111.1325580-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The AB8500 fuel gauge uses power_supply_vbat2ri() to compensate for
the voltage drop across the battery. The lookup stops one row early
and returns the last resistance throughout the final interval. At
3.65 V the Samsung EB585157LU charging table gives 565000 uOhm where
interpolation between 3.6 V and 3.7 V should give 534500 uOhm.

In other intervals, the product of the differences in microohms and
microvolts can overflow int. At 3.775 V on the EB535151VU discharge
curve, 100000 * 25000 overflows and the helper returns 169101 uOhm.
That is below both endpoints of 205000 and 305000 uOhm.

Search through the last row and clamp to it at or below the lowest
voltage. Compute the product in s64 and use div_s64() to preserve
truncation towards the low-voltage endpoint for either slope.

OpenAI Codex found these errors while checking battery conversions
and wrote the fix, tests and commit message.

Fixes: e9e7d165b4b0 ("power: supply: Support VBAT-to-Ri lookup tables")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on next-20261216 with a temporary built-in KUnit suite.
Enable POWER_SUPPLY, BATTERY_SAMSUNG_SDI and KUNIT. Fetch each of the
six profiles with samsung_sdi_battery_get_info() and call
power_supply_vbat2ri() for both values of charging at every microvolt
between the first and last rows. Check against the line through the
two surrounding points, allowing truncation toward the lower voltage.

On both x86_64 and i386 under QEMU TCG, 1738262 of 9959012 results
differed before the fix and none differed afterwards. Also checked
one- and two-row tables, missing data and factory resistance fallbacks.
No physical battery or fuel gauge was involved.

 drivers/power/supply/power_supply_core.c | 30 +++++++++++-------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06bd0..2677c6fc7ccf 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -22,6 +22,7 @@
 #include <linux/property.h>
 #include <linux/thermal.h>
 #include <linux/fixp-arith.h>
+#include <linux/math64.h>
 #include "power_supply.h"
 #include "samsung-sdi-battery.h"
 
@@ -1186,9 +1187,10 @@ EXPORT_SYMBOL_GPL(power_supply_temp2resist_simple);
 int power_supply_vbat2ri(struct power_supply_battery_info *info,
 			 int vbat_uv, bool charging)
 {
-	const struct power_supply_vbat_ri_table *vbat2ri;
+	const struct power_supply_vbat_ri_table *vbat2ri, *low, *high;
 	int table_len;
-	int i, high, low;
+	s64 delta;
+	int i;
 
 	/*
 	 * If we are charging, and the battery supplies a separate table
@@ -1214,23 +1216,19 @@ int power_supply_vbat2ri(struct power_supply_battery_info *info,
 			return info->factory_internal_resistance_uohm;
 	}
 
-	/* Break loop at table_len - 1 because that is the highest index */
-	for (i = 0; i < table_len - 1; i++)
+	for (i = 1; i < table_len; i++)
 		if (vbat_uv > vbat2ri[i].vbat_uv)
 			break;
 
-	/* The library function will deal with high == low */
-	if ((i == 0) || (i == (table_len - 1)))
-		high = i;
-	else
-		high = i - 1;
-	low = i;
-
-	return fixp_linear_interpolate(vbat2ri[low].vbat_uv,
-				       vbat2ri[low].ri_uohm,
-				       vbat2ri[high].vbat_uv,
-				       vbat2ri[high].ri_uohm,
-				       vbat_uv);
+	if (i == table_len)
+		return vbat2ri[i - 1].ri_uohm;
+
+	low = &vbat2ri[i];
+	high = &vbat2ri[i - 1];
+
+	/* The product of microvolts and microohms can exceed S32_MAX. */
+	delta = (s64)(high->ri_uohm - low->ri_uohm) * (vbat_uv - low->vbat_uv);
+	return low->ri_uohm + div_s64(delta, high->vbat_uv - low->vbat_uv);
 }
 EXPORT_SYMBOL_GPL(power_supply_vbat2ri);
 

base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
