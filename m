Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381041;
	b=MwFQ9+GTFdwN6+85WgWCvp7hFbzGHUvsrPXSO0TMC825PGv8iLKAfVPbPM9ArOsA2xG8
	 ZAjWxW43s4swLG1Q96uY9QBlUjVh3p0MPxZ9qCCGKSPs8bkc03Yni3z/frMKr5h5//pk6
	 Wo00qtiunNPo3j1EtGmI9a6WJoA9xzHH1Je8AVWGVTslwk6+mInctAiqYEiNmgy8ctNE/
	 0pRRT/Gu2KfO53oberLBWRKdIXwWkQTbcp0UFfHheVXYmHRDg+uBq1ySfMBOijQed1IZt
	 r22nzcIzIYy88gc1ORYgNnQMeG0wgH9v0IySGFmJMiBW88gMIBPjJSQID1SqZ+fMq0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fwu2MOiG9gLc2jw4AzyD4Xb2/eYe2sZcjzrFZOXVefs=;
	b=DMhfoCyqInhlxXeiZVxFnw/pMokuQm7Vg6ugCafDPNvNpclTu+3eethYPEoBT16vzuXF
	 kEdZ7uXPBtKLroyZdMxsguvDrOjgZmfGzvarKf3P71SEj+0x27HbDBHDmgpi5ejpbDUnT
	 IWF/sVV88aWPzSB7kZaKRa//J+dIq95e+T5QO2pny/PjgcDPC8QP8qhTT41aSLfbX4W8R
	 hPtB7OP2hXcw2w3NanOiE2XxDzXzdPs43jd+iIkgjQrz/qxF1Gs4vG0R+AyIjEps3SGHP
	 EKfuQaox1zy32SE5JEuSIBdvtkS+XQoQp9vVIHB1imsNjjcX0VEyK+lXx6HxHGwSVAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WUkw/QPu";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14536606A33A
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 10:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14536606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUkw/QPu
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso417273a12.3
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 02:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381040; x=1796985840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fwu2MOiG9gLc2jw4AzyD4Xb2/eYe2sZcjzrFZOXVefs=;
        b=WUkw/QPucjZcPgG8s3BUQbjcxOJBxXJoorTs85WbZzZjcbAqumRPbxF2yB/nsaLR0D
         vB068KU6hW6nXxBGxdmpSR6vZa20jJyFoSaBKeFxwZEiIFrvNqcgRR59xDaAAWRFFB79
         Ujy1EaBxAxpptkktAcFZa3DaIcGjcNEyhqxMfuz6bWvFn/bk4DS2LwYWJTiz7VkLMs1x
         v9WeX97WVHu/0Up1tFxzEUBm/xsInaje9uAX9Y0TbkUJknS3xWoV/Zm2SYx6PoGbmGOz
         a5zYr5pUrhvOmkMUn84/glb2NDhLAD7QJ1YIv+AIzgEyBUtIv4QdtoLH2An6WdVdpJic
         MWYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381040; x=1796985840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fwu2MOiG9gLc2jw4AzyD4Xb2/eYe2sZcjzrFZOXVefs=;
        b=hGlGRMSa9uQ3Tie8PlMftI/0GADnPLPC/et9C6P1gd3S0v7/fDUSSsJ8QXimDGgLs/
         xcjmW628z1Utti3B4DLlbhe7NQLQimZwv/5nhhJ5b3ScDpVM3uNZDpu6OigFGNp7foy8
         iddd23UktcbXfOVBPEcgepca9+HJyrXI4ZaldS5Iq4ZWwzg8SC3j02AjjN6ZNXr4Jyx5
         UFB6bbpBuJlbuMRwzUB/bDl6uKmXuNOdPF/hy8WikiuYecSxKEF1Hlj/RcKAFdqPZZTT
         aXhihrAiN9ufHiCG8sn2g3CAMv8NHtTxlNtJwNKglNd5sefEh/xxujiDeX/xsf1P23dI
         sA/w==
X-Gm-Message-State: APuU4Z8uEgIBMxAXSeIuxM8ZK+NBA1pQURB9KeNZbw5RmiJ47tNiX6R5
	THoOdo6yFLxi+Iscmo0uifjFRTSsw7FJzXHCblrrNsEH3+LL56K+QEw9
X-Gm-Gg: AZFdTZec59Iat0wNzvBB70xmJk+7vDK3X2wdedNtqkj9f8Z3vAQB6KktkkqXrsCN8NP
	vUgbCDEwOIK4GOYMsiERGKCXwAr3vZTeKsSIQMD3XngsWZuW7h8RyY8TxaGZwfIPU2r/03NjdRo
	ZoBBwXG67PEPUH/r4ap5yypoYdxjkke5g/ayH7ZZPe58MHNRQzc6RLuoT3HVdi8Rs5DJvM+0AG5
	Vsu+4E3VEMZ7gEvaA2EwcPrQ9EgvihnnZLrs2WGoCZXDas9PHnT4n45O4O0wFdc6eSFp25cmTpb
	paqk85q/7ySP8hyIXWH1dXBbZK/vlJdu9reIbIIkMhDfJwjliVx7DPmpggFHIr6Qt4GJ0NjG5YX
	b9V53TV1MdCA+BCH3h4gKDC5cAm181XCcfZNwxp6tBXLtUI+uBYbVq4v07BMdBwrGSZGt1XiGkJ
	7YuWm52s27fw+cHaTXn8iGS/P3JaIOhklV3XqdKh6yfTYWn7FQBRTS1A9J/+q7GZ/s7yxX7xzHe
	kMcX/ZsU8CNjunTZthHjp5J3WjpomadS+zM39JGK7Z1K4xquFdbn7xZA+8/8goYm1i46yEV
X-Received: by 2002:a05:6a21:3301:b0:400:9acd:e3eb with SMTP id adf61e73a8af0-41561642613mr1814951637.37.1796381040201;
        Fri, 04 Dec 2026 02:44:00 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:59 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 3/5] thermal/drivers/sun8i: get calibration data from two nvmem cells
Date: Fri,  4 Dec 2026 18:43:04 +0800
Message-ID: <883618c8962e1457a9dbefe500ac9ceefc4cc67b.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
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

The A523 processor has calibration data in two nvmem cells. To be able to
add support, the ability to add data from two cells into one array must be
added.

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
---
 drivers/thermal/sun8i_thermal.c | 81 +++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 28 deletions(-)

diff --git a/drivers/thermal/sun8i_thermal.c b/drivers/thermal/sun8i_thermal.c
index b11aab0ff..72ede1bb2 100644
--- a/drivers/thermal/sun8i_thermal.c
+++ b/drivers/thermal/sun8i_thermal.c
@@ -300,43 +300,68 @@ static int sun50i_h6_ths_calibrate(struct ths_device *tmdev,
 
 static int sun8i_ths_calibrate(struct ths_device *tmdev)
 {
-	struct nvmem_cell *calcell;
+	struct nvmem_cell *calcell = NULL;
 	struct device *dev = tmdev->dev;
-	u16 *caldata;
-	size_t callen;
+	struct device_node *np = dev_of_node(dev);
+	struct property *prop;
+	const char *cellname;
+	u8 *caldata = NULL;
+	size_t callen = 0;
 	int ret = 0;
 
-	calcell = nvmem_cell_get(dev, "calibration");
-	if (IS_ERR(calcell)) {
-		if (PTR_ERR(calcell) == -EPROBE_DEFER)
-			return -EPROBE_DEFER;
-		/*
-		 * Even if the external calibration data stored in sid is
-		 * not accessible, the THS hardware can still work, although
-		 * the data won't be so accurate.
-		 *
-		 * The default value of calibration register is 0x800 for
-		 * every sensor, and the calibration value is usually 0x7xx
-		 * or 0x8xx, so they won't be away from the default value
-		 * for a lot.
-		 *
-		 * So here we do not return error if the calibration data is
-		 * not available, except the probe needs deferring.
-		 */
-		goto out;
+	of_property_for_each_string(np, "nvmem-cell-names", prop, cellname) {
+		size_t len;
+		u8 *caldatapart;
+
+		calcell = of_nvmem_cell_get(np, cellname);
+		if (IS_ERR(calcell)) {
+			if (PTR_ERR(calcell) == -EPROBE_DEFER)
+				return -EPROBE_DEFER;
+			/*
+			 * Even if the external calibration data stored in sid is
+			 * not accessible, the THS hardware can still work, although
+			 * the data won't be so accurate.
+			 *
+			 * The default value of calibration register is 0x800 for
+			 * every sensor, and the calibration value is usually 0x7xx
+			 * or 0x8xx, so they won't be away from the default value
+			 * for a lot.
+			 *
+			 * So here we do not return error if the calibration data is
+			 * not available, except the probe needs deferring.
+			 */
+			goto out;
+		}
+
+		caldatapart = nvmem_cell_read(calcell, &len);
+		nvmem_cell_put(calcell);
+		calcell = NULL;
+		if (IS_ERR(caldatapart)) {
+			ret = PTR_ERR(caldatapart);
+			goto out;
+		}
+
+		caldata = devm_krealloc(dev, caldata, callen + len, GFP_KERNEL);
+		if (!caldata) {
+			kfree(caldatapart);
+			ret = -ENOMEM;
+			goto out;
+		}
+
+		memcpy(caldata + callen, caldatapart, len);
+		callen += len;
+		kfree(caldatapart);
 	}
 
-	caldata = nvmem_cell_read(calcell, &callen);
-	if (IS_ERR(caldata)) {
-		ret = PTR_ERR(caldata);
+	if (!caldata)
 		goto out;
-	}
 
-	tmdev->chip->calibrate(tmdev, caldata, callen);
+	tmdev->chip->calibrate(tmdev, (u16 *)caldata, callen);
 
-	kfree(caldata);
+	devm_kfree(dev, caldata);
+	caldata = NULL;
 out:
-	if (!IS_ERR(calcell))
+	if (!IS_ERR_OR_NULL(calcell))
 		nvmem_cell_put(calcell);
 	return ret;
 }
-- 
2.56.1

