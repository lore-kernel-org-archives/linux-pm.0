Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491925;
	b=JrXUXomHz+l4OcMDUSe3yRUCNIBPK0Nm9WnYkaGqBz+xFhpJH47jqnfoqY/Eua5iwXl9
	 H7yX2PesTV/r9kuB8aODHTPwAnCTIJHBAA2Q6BdFqJGkxjeHBsWO5LpMha4nvDxdcdtOq
	 3mqoMtMbl+cXkRfUT9O8M7skYIEwoislfhC86bd8v0u5FVcdA7YbLMJbx1NRVT1kP/ll8
	 DNrId0kRgWa1mPszskJMCOvQoMJyS281In7sGgXx0sHW5XpCu6WepPW0jyS/AJ5gPcSFE
	 hSTD3yIn8w8w0Af4+KpI/ZdFD/DJAnS0SVs36sAvegl2KzLCFXsRIBEHiiEfFukE7DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l9wuWDkUaE4LKjjWvub3MfQzAICz/hAeYJyz1G2fQ3A=;
	b=FMrbMGZMnU17WDY5kNSNz0s4jX3lTZxon483gLJ5wbvTjpPjueDg7f2wJFdN+85kWCjS
	 jiiHshw1jBkS+UuPQa8EF4RHPziUfyxa28XD4lON6yZUSBx0BAna04stNU6dO2Cp02kJG
	 XUgZcUzJAXo0etVOF5bRakgIyQ/NqmHkZ8J0DVdsNA+xjGVeSlLHQ/AVtpQI0reLU5h7/
	 duQwfhsHB3qvEFa0SXuRmcVRZfrVvNoaFDQ0QATun24CjcTZiay287HK08OS696xgfVxR
	 MyhjiuLsN9vlHXth+azzMpuVY60l3l+wto9YB66zuD+Dp9weu9SF/dCkxGOg473whlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tk79gNHm;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C39D606A322
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 17:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C39D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tk79gNHm
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so824761eec.0
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 09:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491925; x=1797096725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l9wuWDkUaE4LKjjWvub3MfQzAICz/hAeYJyz1G2fQ3A=;
        b=tk79gNHmd+bfEiK6czawviLsMky6mH5a0/2YPVajX8s5DVPXafXLHaBCEQtZS3F5Hz
         K9uY+rxyqdkjPTqii143HeMDJRG/8N30/gRFyelfONbLtXSfyAbWfvZMDuQKpG7CNIvk
         S488IBieqS1SFq+aJPNUiSORk2o6v10lsgqaCB4256TYLem72U0ZRV3/ogp83oo3xYrk
         4pYPE6R50kQg848fIte/SkWCdJ5kFlhj1/Vrsl/8lZZa202OCyoA4fXpIwLx2pz6WqTb
         fQFJu0NDv9WmQ7XlMj5LYM++vdWHTrrfuZZDaZiwHjycJ2ASvx2w1++a5ZartOnvcdzF
         2+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491925; x=1797096725;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l9wuWDkUaE4LKjjWvub3MfQzAICz/hAeYJyz1G2fQ3A=;
        b=tOTDD1nxCi0BUAiHLyVngYyWqZNXyASVzvS5K2q5e0t3kTy1PiZbCYbvvNMmQONRfJ
         LfgdLUbS9VETJwf6MI76JYRx7YcGrrzBgySJWmYnBXyZRbOLCGoUnjy/XigbVywrjiN+
         dHf/wDhLAkX1T+1brCyjUDy9/MXnctfb2VJv6thE1pg8lEdVCITJF9px6uRhhkdGyJj2
         1r7w7VLh/hHRLor+ET6/k13osAIZRtwoCncH+dIRTg4LkXHCMPkTGzqIhn1BGW2/ODLj
         WJvGL+2pbJ1K16vBLI57HWhUiYq62PKYKKEiI3vUf/kCQjjf2Nr+h5eOXcZt/vvVBh/Z
         LLtQ==
X-Forwarded-Encrypted: i=1; AL+hErFDH9Mee+EB1GHdhZ/qA6ziS/qRtRvxP0FskO1UK1qLBljM3JqzjHg8wiERa5yrgpcjws/QYK1pXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUqLNy7ViviLdwC8dXVEQG0kHo4i0gul7mp1FEjrgzTGMoLCo7
	pnsZd22jYYGNIOEt6Z5lT1J9dAMKzg35qqF22upyFQo1ZXR6nmUCFGcw
X-Gm-Gg: AZFdTZdB5RlvZrtpsTg2bplNqoXpXyymR/TahFgUAb39QrO+UaQ+hg3dNk/3Mwh7C71
	Y23Kjcvpj6VnYTqz8VDXnqaneu80788oXdU8gbt2JMnw05fuE2T53fkk/daM2BkfuTxffTxzMWC
	E/1yt8Yiain7jBbhTeqKQADDG1jwUJvEBXoRpRo1U2J9wM46Ki9lLNgsjMa2tNfQgzPLybNA6Xm
	YxgK4f7hnjGbJoU22i085sJLcKLNKescZmHkixmRWbi2Q1HK/6OcHMKSTBnB2kuIADV/ZHHQ5In
	brvrQZdtMivCPdtKwUMAHXDGaD6Tz/o55ZvA5myaG0TVqcQ4oxPIduRsuUiP6f54YDnasd5Vsxo
	+R2aBaFgdTM9Q4v74xSPWXGV/Y/pnBj+fRD3ZDeHqgmBW92pJvnNxl1tMbQyJtZPC5e8trMP+cY
	+1ygIcoqag6sXt3UAg+XvcOn8i+8gVDjs7K3KwNxhupq8CMzoHdc6k6PVI9smXS3pcJTgDOQorr
	QPqdflVBT6pyE9YEYfvoahDY+6li8m/VtNGaxIWgzUhvC+5ffXg0f+cU88Jj6sYXhsBt44sjqYq
	l4uOCgmITphu1sr0bSGCQOHmFfjOqRphfBT5lSDsB8QZtJJTZj7woW1zNSGP60/OhzWvFFOYzCa
	3vKUvrYUs+Q==
X-Received: by 2002:a05:693c:63cf:b0:387:4b50:f0e7 with SMTP id 5a478bee46e88-3875217d870mr5637799eec.32.1796491924372;
        Sat, 05 Dec 2026 09:32:04 -0800 (PST)
Received: from sumeet-VirtualBox ([58.84.60.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm23879211eec.2.2026.12.05.09.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:32:03 -0800 (PST)
From: Sumeet Pawnikar <sumeet4linux@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org,
	linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	sumeet4linux@gmail.com
Subject: [PATCH] thermal: Use dev_err_probe() for direct probe errors
Date: Sat,  5 Dec 2026 23:01:50 +0530
Message-ID: <20261205173151.725935-1-sumeet4linux@gmail.com>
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

Replace the open-coded dev_err() and PTR_ERR() return sequences in
the thermal MMIO and UniPhier probe paths with dev_err_probe().
This preserves the original probe error while providing standardized
symbolic error logging and deferred-probe handling.

No functional change intended.

Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
---
 drivers/thermal/thermal_mmio.c     | 9 +++------
 drivers/thermal/uniphier_thermal.c | 8 +++-----
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/thermal_mmio.c b/drivers/thermal/thermal_mmio.c
index 201b70b6be58..dcecdd27ded8 100644
--- a/drivers/thermal/thermal_mmio.c
+++ b/drivers/thermal/thermal_mmio.c
@@ -69,12 +69,9 @@ static int thermal_mmio_probe(struct platform_device *pdev)
 						     0,
 						     sensor,
 						     &thermal_mmio_ops);
-	if (IS_ERR(thermal_zone)) {
-		dev_err(&pdev->dev,
-			"failed to register sensor (%ld)\n",
-			PTR_ERR(thermal_zone));
-		return PTR_ERR(thermal_zone);
-	}
+	if (IS_ERR(thermal_zone))
+		return dev_err_probe(&pdev->dev, PTR_ERR(thermal_zone),
+				     "failed to register sensor\n");
 
 	thermal_mmio_get_temperature(thermal_zone, &temperature);
 	dev_info(&pdev->dev,
diff --git a/drivers/thermal/uniphier_thermal.c b/drivers/thermal/uniphier_thermal.c
index be4474729b59..43b5ba5606de 100644
--- a/drivers/thermal/uniphier_thermal.c
+++ b/drivers/thermal/uniphier_thermal.c
@@ -285,11 +285,9 @@ static int uniphier_tm_probe(struct platform_device *pdev)
 	parent = of_get_parent(dev->of_node); /* parent should be syscon node */
 	regmap = syscon_node_to_regmap(parent);
 	of_node_put(parent);
-	if (IS_ERR(regmap)) {
-		dev_err(dev, "failed to get regmap (error %ld)\n",
-			PTR_ERR(regmap));
-		return PTR_ERR(regmap);
-	}
+	if (IS_ERR(regmap))
+		return dev_err_probe(dev, PTR_ERR(regmap),
+				     "failed to get regmap\n");
 	tdev->regmap = regmap;
 
 	ret = uniphier_tm_initialize_sensor(tdev);
-- 
2.53.0

