Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607284;
	b=JWBj1NhQ4PiyrZ9qhGIiVh5KIM/HOSR7NqlrCRVgJoos+LRbALuR2WjkAWRrsnCjS+mT
	 hYdCAHGj/tO190l1aBgeMOLmHWdI10mnmfS9LuyMIpCpGGDrtM5ytPKmkXi3qkEFgrTep
	 1saClccsAy1jPSOXLvJ9VcImwqw1YBZp0Eal7Iu1uPWDoI5UMivbNs+XQuKSHtxaVsRYK
	 mp35h3Ly1/k+aiU0IMIJpQolJtBF4Vctm4kN1/xLbLeGDS14BdkhZGptTdv1eUrMtlbZD
	 kdthV41y5Kz5fpy9SGxKqCqGTwNuz8j+wWGDPDUmBzToC9nEwnGHvjJZZuhr/PsGUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
	b=JqI6MaDinRFyqbP1yyNhSk2kp8P7W/2/1u3epQATZIt+XdZFR9S3pkOSNaqRV2J4Bjih
	 NQp3JwDwrYMG0YB5JknlfL3wQeEaERkzbGnRAflzv2gd07pysi9EqWcDoJJniT9gqwhhy
	 F1/hBh81oPlrbdSlkSx3m7Sj/n9zebJ1dLJm6fPrEuO3tmnC+ksVEjSIkF64L0hmLZRY1
	 rkjapfExQy3t/3Ck8xSi09FLRCHXEnYqUfIuswlMLlvszbNfOFSaQNaezTM3Yo3nImgXK
	 VsvtQT2SqKK3xkciFVEIQA28fKhnjF+N2Cj8WnVOeSRhwU1uudKUbprbMNQx4kDLQ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnoBFlND;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBE9606A6A6
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBE9606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnoBFlND
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f4f5bf835dso15653115ad.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607274; x=1798212074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
        b=WnoBFlNDOm4/sJv6FC7j9HL6KY5qo8znf7hRddrvAtaIhvmcGXSNDxR10r8NqDeHrM
         6lmZNCSMcAFfgxK5sGQAZ2avgvC/coCCvXiGIWG8CoqfQwKW0AjKNcdvu7vC6XumkAt3
         o2CANKLpTqhZDxpZCaQ4kixFl0UbFmRj823m4IvqL5TGhTtZMjG4i92X2veViRdE51m6
         6l8rF6fbhEp19Dlx1JOLsLx8AA3q8ZOoH95wmq/JnltydiNLmjeFbARo3apArnH3wtn0
         LLQXKMhmvDQsD0vs8AuHi5JN+3IwTVWDpUG+4cKwr0lWqav9BPuv00sNXJAZ5A573DB2
         rymA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607274; x=1798212074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
        b=lDUD2hNNu/yh1gj0CUD4utU4EdkzhlOyJusk0EXraC5+kt96LpNAqLh2VHKMQ5A8r2
         KQC96CJB9NC1Uxh2PQSz5q0/xNdd48JA+xFHa3c7+AHsg3BRrTk4X9XLS4XeYxrpefYm
         B+i6sIM6yU12aU4X6D9NWLgzGNOhWXAjXx0HvvonQSwVn1qBStVXBe3oGKVKr8GthT7y
         O88qeJPtINGH3be/0rrb+LZCZ5xKBrDHuI9iqbrsAM+PLcCwF0r+xChJTcnKumUA5Cfo
         gzMN833q4+YqaOpnrOFaG/HR0xdjwndwP3csk9L2QpVe1bCU9QlD9yRmK5FXtb/sIXBh
         a6PA==
X-Forwarded-Encrypted: i=1; AL+hErHeGOgs9aHjmHrBhwk6HrcrBo4NOUBrRIgPGHFd3FRngWXEpFHGn9zudnXroqH4NsHQmj1qcER7zw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGuyo17pr54xpGjnZ1Kiy7ENbQzyuq5rb8nR/RQp8xeAHiXepT3
	pY6c7/bvR8YM5W5ZXl29yLh98HM9HLLtMNStZI55yklM2XdGavUokSJI
X-Gm-Gg: AZFdTZdNWn7YvmQBisnITdsRHQayKM+MTDekCxt3FJ73x6ouS7d0JCMRPJ2zx7Dx30R
	3drG9G1SDdod0rilfMI0qGhp3/9+xAhHe7B5pZgy5WTpAMzRNsButmXrhbQrpmtdqRTnNzWdDkL
	Rdxy6Y2eBd5yUocW9GmnWHuDF3TWgslsTifwqITyeqXN112HUXoQ7QKeo8W/JiuakI+ZkBYU2bN
	X/6k24QYOOdkUM9RCdf8Bgpee+3IWSCN4Wh1GcVF1dpUmmhilks015KYO11tmLOEClEsm6xqlzf
	Q3tpJhFboDhI906vcqmSrRl0DKtKR6JtTTIx7AzKqW64JfhSPwbzghZwNxxarFdZxB82ylmXGsq
	dapMY9OeXL9i0EZx3LAoFp1NzghXYUHcKYpUgZh3QyeNL9s06QX3yuKr5cfxsQwTCfXfLmJH0B8
	89EO9Qml9Q4dRF0cVYitWDfu8lHHNqAahJC5pcEHXspbishw6QSThIJJsAdO5X7dCK08YvTTlU0
	kWNQbyNQRBTsokNJb7QqcRCxk5UouR7g81p0be2CBtczvuUhS28/hHfcT4E+4JbeURQMTBGPV41
	2jRPh6tJ8gM+DILgubeYfsynay2NgwtXbktV+vRzYc4iavDRbhEUV8Er9UTL1lHcbKJhaYIbcuK
	rt4D+yiu7fF/zAk+rzUFBMUsdqWMtPvBCUxUqUL598W1sbez9SalD/WR72RhlgZ/esL2fW9drBx
	4=
X-Received: by 2002:a17:903:1a0c:b0:2f5:6772:bd8b with SMTP id d9443c01a7336-2f56b683e07mr23473225ad.43.1797607274165;
        Fri, 18 Dec 2026 07:21:14 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:13 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 7/8] power: supply: bq257xx: Add platform device ID table
Date: Fri, 18 Dec 2026 23:20:21 +0800
Message-ID: <20261218152022.13561-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the charger sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 1cc017b7f9c7 ("power: supply: bq257xx: Add support for BQ257XX charger")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 0876886a0b10..1fc44802b488 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1352,12 +1352,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
 	pdata->chip->bq257xx_hw_shutdown(pdata);
 }
 
+static const struct platform_device_id bq257xx_chg_id[] = {
+	{ .name = "bq257xx-charger" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_chg_id);
+
 static struct platform_driver bq257xx_chg_driver = {
 	.driver = {
 		.name = "bq257xx-charger",
 	},
 	.probe = bq257xx_charger_probe,
 	.shutdown = bq257xx_charger_shutdown,
+	.id_table = bq257xx_chg_id,
 };
 module_platform_driver(bq257xx_chg_driver);
 
