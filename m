Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742151;
	b=5f5vukZQl7zdNUtOd9PrwFd+88EGrtDxTVe6PmyoVLDZzP2J9Px7AYG22tbQNKPM5qSp
	 rQi/zZTGuGxm1UaNpRl/6RlJ449L3gJle6SmO/nhVUapM/s6LBEsS5aOFOKcfF31Rk1CR
	 pNoP9iJ9aR7gdNr4xImDxuiNcP2GebHxnPJZ5sQo54TnCHP0vqqVd8kU5qpJlRO0JboCz
	 4FK28w9NeyO1QDA6lEJTL6EhgE8Q24jXzvmMxgqbXbmccTQXQOsxpWteJzmFmFPDHQNB4
	 Ou8IwWRXS8hD6WPTgj4Jr28JO61R95tsw1NgBIQSVR+iGwP/PYhXaVqATR9FS2+TW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
	b=fA3cfAI05cOThB94AnXMQHZF42PEcQOXDw9ROiu3F867goU5bG0pa7ybRrrGo0jBsyuS
	 xWKY/FcCoxQ3oLFm4/InJzmpwQo8uCBu/AnARFnBXhrCe9FxmWjPuDf7r8ZPAg04oBVIN
	 oWcLnB7MTTHD/LnlxlB+IrphojQ/WGdxZyXL+BGG+IP44kRkJh/vJU7sEywTZ6WAHBG3k
	 PTYIkuPqVfhElZ9QZXzv2vfQMwo3k5ZkFcBt0CZPvs+MW3CCzVG6Jwnurt6NH0ZgA3iat
	 JTd4tVigwJ2ji5IUbofiP1G0Qn7hZdr8MFzujDfYrr9KgluCp4Kj14A7eUof//GSxMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXfPhXMv;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE66606A693
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 15:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE66606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXfPhXMv
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-89d6bd67045so641636b3a.0
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 07:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742151; x=1797346951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
        b=tXfPhXMvZCw9/xiPMjMdt6us7MLY/xONrxG3hwLG5POF4ZeEkX6AmNY4MLKchUqpxC
         EY7iX/Lr9NYx5ObYw2bmf3ebGwE++203qviQlo5maRwkzBfc9ZwTfu47q/7jeSaKSXYr
         7H95tQPATqH3+nMsH3o8LldJl4Dl6PKooxsWNUa/ZZifwLkhGRoRtyd0UFxSAUUU1Qi+
         bBLFMwYdS1CFHKJ5IU3Nig9czHqKoRtOO9wF1uLiSpaAlZDcZdCACOeFzZ2nESuuR18I
         6Js+u5sLEHc+KDK1YO7/QvjojQxtqFSmSTPH5MGdmdMoJnilStLpWl23bYuhM9MeiZFa
         Gsuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742151; x=1797346951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
        b=HF6enAUe0PvxvVJNKpgt2GEZvbwPuZB0i1Biel8VVo33D/Y1E8MjpO0Y7J+NXenDn/
         Tw+FdlFrUxR8GmAyBX+Vx7kVrwtbxIep5xeYHJGVKTnPlQy6AU9ICfOizzZlesGfTrks
         q9kct+BPWxDwDqAlPlnZv8oOy98rXmR7g2T+1YiH2Egw4ztkUBuSMCUsVBTmhicZ2NpH
         7frZCqYJH8cHa7nIYyivE/dx6cpykD6WIOdcWYFnqA4WUBB812MG2n4dPJsLm9ZLARJn
         dtk3hyTCu9nekN1C7N6bGQXslqt37ayDylW4wmUkpuk6gFzW7PzcEd8dTR0k3jkYej5h
         SSMw==
X-Forwarded-Encrypted: i=1; AL+hErEX/0jjvWXQW9z12fOhOlWur9Mbg8assLgrUHWrfrDCMEj1zeR2AG7vSmEIeeP+8lOBrGE8kZmj6Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9UxZq5UbRqjXipcdvFWe1YWDiES5cH2/GWmZ4TvntyiJx2Bxlt
	Vc2iLNRvcAlWMTHvvx1LV9Qvzv+bFgDFS6wdOIhKqDS3eznF/nry3kTj
X-Gm-Gg: AZFdTZcE2FINvc0Opr79cEb37r5wKtdNnDvekpo+p9CVJtl+AYzHRJgeZ6Vf4rB9eYh
	3P65tSKFKfAjhs3IxsB028IXcMZnXASk+mI4zbQOctMvRUn1F2r10JNOxrsoWsWKKdYFEa4ZH/S
	5qS8kocOSX4u7YUUAO4dtDM0xhqfrF9+n1Bhqe4O+gUJ4zAS7pIA9Hm8o+8HTQsCz0Dj5ASzf7T
	miAtBwS+1GlqUTEiYQY0JfICTI68Jn803X1I7HdQYFZyjTIx+IQgJ0QDma6TsqyAfa+mj4tWwvG
	C+iW/Jq3QViru9+8XkHhe/BVCCIRXiRccAN4iKM/fAfilka2RKsMcbSNvwBFYlMyXYpudHbNt21
	dCeAnDMcA1sctc0Y1EvMHHc44OsYTov51pQFJ+GByxNCOXXSF308tzFHGW6SbyFza7B2IHSETOY
	D1UHXRzPVEU0U7VQ5vOcaXxqg/w7xuzJ0xJLIw5zYTpqAQjjAI7t5PCZGU9xqIO/JjJ6QOTBEOe
	zRUvQOTaN+XGvbZA6+PxvO7ok9R9kt/pa+7ZtBwY0mzIE+DlQCstSpatZXoEH5C4yXBPyvg1IqQ
	jX4CFVWpGc0or2T9ZlLs2GLvHL7APvw/+EahsWm72QyO3GVUfnCUyRFlu2I2/kQuTjE+/ZaiDd/
	Xq+HRAKXfpStBVxuy5Q==
X-Received: by 2002:a05:6a00:2355:b0:8e2:6a6:74b8 with SMTP id d2e1a72fcca58-8e39b6cff08mr2363878b3a.6.1796742150660;
        Tue, 08 Dec 2026 07:02:30 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:30 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue,  8 Dec 2026 23:01:46 +0800
Message-ID: <20261208150146.591931-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 2c3ffd3024f9..92471332526e 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -276,11 +276,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
