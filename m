Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484400;
	b=O76wjLW5azvGn2Yx6MfDvzYmguPIozyCxxsE5v2rkiqbB5edvg5r3fTrB78vRx2g05sF
	 p0AIgPeMU1J1/iZ3+Dfjp8/2JkkfUSnTeIBB4xirz92CZK9/FDH78U6C1/20C06caRKpK
	 0ZgL+C0s3uAuEV1F8xR27NU9CpwZE3eg78WZ1ZzSpbhq2KwZe+mqDE8YdUzcwP4+vtJfh
	 Xvk4ovoAmzAgUdpYFLtTUKE18JXFenlLljL2iWVeCMSRjYtf7E4+jyQ622pzov4+TO6yf
	 WrNwVCnVoKH5SnTdKDxeGmXVMKSKxaexq+DO/u3oO3OByHr1hcLJptvHLos2b02Za+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oBrLtiWlZ5hiClWis2RyYDoEr8dKkO9DAt8+s6uaHpI=;
	b=DBPZQOWG9Xv37G0qS3IlErR5lumuta+amB7goaIoTEqjPjLsyLIlBM3c7TmCBxUy8SYe
	 f4wSHaWVxN0WlS6JbxcPiB0n3Z2p5aNjOD3ZJrTb/JvgpNB1U+cqKctQfbkkkW/5QtMMB
	 xqXnk2prrPv8saQRTrejaaOQnc0iLE6QJuGRCuS1/Aqtm1w8ed+HuB7nS+3vZxQVf0CIl
	 eaeZNwLVwOVm2hhfjW3OoRlv1IMd/wKKifQMNd0YmxD1wQ0ZKZTa6o1mWBocQkOuexpks
	 ywK63PUaCAbNxbcm/8EGJygMEyaYwlBK+I6hnktOjevE7Ecto6d3ktsJq1vP3G6h9Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tck4jJnp;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B4B606A32F
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 15:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B4B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tck4jJnp
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so2845414c88.0
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 07:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796484400; x=1797089200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oBrLtiWlZ5hiClWis2RyYDoEr8dKkO9DAt8+s6uaHpI=;
        b=Tck4jJnpy1hG4OhUERLvcR5W8nTjG7psnbGVdz3oI69MJK0deJ3ZoDFcv7pJ5EOln/
         U6aGBPMseEQvaO/wi9Ga2/8lhTYpeGAo93wgOavThgG9U4shRLogVWiC0/8nj8UCvdIK
         UFYpEhCMFylg9wFW8r6TzDk9wJE1v0d6XsaQEdKG1go/5U6neFqVoGt7Y4mC+VUAjMEc
         PuMdSP9QyvZufrDz0lwMuVGC9ua+UmiPvm82qSQs9PE/qRA6xLgDZ0RXeoFqnel4okdX
         aoY11Mi2BXStkF5CUdSwvn9u4oHuga0swbqS8G5nKq/fn+QU7gqO6Rm4b/iLunWF1435
         Zc/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796484400; x=1797089200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBrLtiWlZ5hiClWis2RyYDoEr8dKkO9DAt8+s6uaHpI=;
        b=eevwgGI6syuJBpRB1VOxhFucNqyNZckGJGoL/79Fj59unFPjq3mrhiflvweXSRl6X6
         rh5tPAIKZxHJlQHRWlzMX0BaAzpbkuSIrTAQoWiJAW2MvS+BZo35OtPM63ApTotpYIvO
         XUGMLuB4sSHz2OnLLkV8YyTqd88QcRN+R0lHIRknU8xR6Qbhl24NBgi3XGdLgM6d6DTu
         SAFVdG6aTyI9Czy/9MZlAnywffH5/N6db0nLMI9XE5abjBIXHvGrqK1daBdGn020LxDN
         LvG0yIvxsDHOWK2ZnsFZxu9s0cNPjhM7pzrdPmfkQ1bTeRV3hJXnRjKdKqHJ3LkPc//t
         B9nw==
X-Forwarded-Encrypted: i=1; AL+hErEALCoZNPpEq0PvIVKTfezM8g7Jk8jzIdj7dcX0ugTCNUdRNHieTZHcp85VEjwxbLCrXOjaaQJKOw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/H74mPnTQXAAh3dJnU9xNFjtijYe6AuEXifJDhMkmNTQgzdkUg
	OJXlBXSR+3tCpcdKqIYsS+ccJ+l6ZufgYq77yHEvss8SxeOUsdoy7UYK
X-Gm-Gg: AZFdTZen3vs6aRWJaZC5iSKXqcxynOvG8bn4ooUkgkGr+22BGEzuDs9arjrhlR2do84
	3ej6QB1BM9zjSmdXu/jP8BtVcXhCbVS/hINKsJIdjnW9/nuWxHqeDS2KGRAdxMrswd9Eubk3iNs
	W4ioN2xsn0kqGYAY0GeDHkIp7dRD43O3b6Zqck+JnNNn9IVcAy72eM9FpgcfA+O9ubCsVB4kTzI
	me/MHcttaXvkvVqE4GJncqIhPBaZaX5SIryYVRHin7Ji4fveM8OpTPZfDEm3qzBCwa3x7QDB+SE
	F1hTD/HMstx9Qv1NH2V5vhYFESFExC1jIhrDMwl3x5tLoHp24rWKCO7qy86SGYKRGVdIDTeB8JP
	9fozgS0pZUN4bakN3c3nyYTkvQjJca0TQr/AtSYMCi4Y37pv5Zm/LJXibX/c8tgzG/+Yn+m8DHa
	hDEm2QS/FUofeyspiHOAlgtJojsucMVFN+KSpp3Ryt7pdEuQquidV0NyU54Jsx4ZUTTV72Cm1kI
	4Su3AumO2hL5t9lmJ4u044eB1YdYfrJEuXpTl5Wgc8ESDBQ78fvFxdEeQGhwwmudqwSdH/ff/80
	CsS+zqbfqllRK6uyXAaGf9fks7z7tkoAkT9e//on+kTL7ggqeK3q3M6E2r/OQbcassycI71PVjg
	n6e/ge9LFZye2VxTnim0gzDEHnM4Drtg=
X-Received: by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b with SMTP id a92af1059eb24-1b5d71035b9mr4776856c88.10.1796484399354;
        Sat, 05 Dec 2026 07:26:39 -0800 (PST)
Received: from sumeet-VirtualBox ([58.84.60.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm17824949c88.9.2026.12.05.07.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:26:38 -0800 (PST)
From: Sumeet Pawnikar <sumeet4linux@gmail.com>
To: sre@kernel.org,
	wens@kernel.org,
	t.schramm@manjaro.org,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	sumeet4linux@gmail.com
Subject: [PATCH] power: supply: Use dev_err_probe() for probe errors
Date: Sat,  5 Dec 2026 20:56:26 +0530
Message-ID: <20261205152626.720455-1-sumeet4linux@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Use dev_err_probe() when registering the power supply in the
AXP20x battery driver and when initializing the CW2015 regmap.

This preserves the returned error while avoiding printing a raw
error pointer with %ld and handles deferred probing consistently.

Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
---
 drivers/power/supply/axp20x_battery.c | 8 +++-----
 drivers/power/supply/cw2015_battery.c | 8 +++-----
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply/axp20x_battery.c
index 4af1a209c9cf..4b5e41564a80 100644
--- a/drivers/power/supply/axp20x_battery.c
+++ b/drivers/power/supply/axp20x_battery.c
@@ -1118,11 +1118,9 @@ static int axp20x_power_probe(struct platform_device *pdev)
 	axp20x_batt->batt = devm_power_supply_register(&pdev->dev,
 						       axp20x_batt->data->bat_ps_desc,
 						       &psy_cfg);
-	if (IS_ERR(axp20x_batt->batt)) {
-		dev_err(&pdev->dev, "failed to register power supply: %ld\n",
-			PTR_ERR(axp20x_batt->batt));
-		return PTR_ERR(axp20x_batt->batt);
-	}
+	if (IS_ERR(axp20x_batt->batt))
+		return dev_err_probe(&pdev->dev, PTR_ERR(axp20x_batt->batt),
+				     "failed to register power supply\n");
 
 	if (!power_supply_get_battery_info(axp20x_batt->batt, &info)) {
 		axp20x_batt->data->set_bat_info(pdev, axp20x_batt, info);
diff --git a/drivers/power/supply/cw2015_battery.c b/drivers/power/supply/cw2015_battery.c
index 9fab56756dcf..f618c76cc55c 100644
--- a/drivers/power/supply/cw2015_battery.c
+++ b/drivers/power/supply/cw2015_battery.c
@@ -657,11 +657,9 @@ static int cw_bat_probe(struct i2c_client *client)
 	}
 
 	cw_bat->regmap = devm_regmap_init_i2c(client, &cw2015_regmap_config);
-	if (IS_ERR(cw_bat->regmap)) {
-		dev_err(cw_bat->dev, "Failed to allocate regmap: %ld\n",
-			PTR_ERR(cw_bat->regmap));
-		return PTR_ERR(cw_bat->regmap);
-	}
+	if (IS_ERR(cw_bat->regmap))
+		return dev_err_probe(cw_bat->dev, PTR_ERR(cw_bat->regmap),
+				     "Failed to allocate regmap\n");
 
 	ret = cw_init(cw_bat);
 	if (ret) {
-- 
2.53.0

