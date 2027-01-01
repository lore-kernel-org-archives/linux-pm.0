Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790458;
	b=XqKmZ2rzh393iwiWC81hnBbA6z+yT7l63xHmPW3lUuVeroC/i/HhhbvhQvPOH0/CaTJM
	 S2Vspix5mwOilZktN+aXHCIJG0fDwO4UePpebHRAi3bYVX2IVGXnwX21qKWZnjOq2tiKl
	 TXbAPrwWUGp6jUwQ/m79mD2plyiP2d7SHEhfVMA9YrLVvRL9DRjHG3c/uiK/Ma3ywZ3pj
	 pLR6/Nnc3kLRwsTHmgCK84HYJDFI8KRqP7VgLsTnVr5Em41exi0QRC/6ZTHKppmoXzka8
	 WzagCipvJjc9Nj85wytwEgojdv994NOlwpfHR4N1GdHfmKlAbcipvN1BzibbAaTmgvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=reqN6OvKab3suQTRVx2J87Zf2F8BTdmVY8kWH6EpVY0=;
	b=KrDalA6rywun2QDnsZIr+1aIoF4og7LECvpJM+LE2CNST8ESzbVx++vpdm32+dAmIzzT
	 10dlcM15q+7ztgakwR1oCzmxbCLCPtIZG1UwnKN7IwpV5zTYBrqEw+hGkca29tnFyK4Qk
	 RqXGzcu/qklKC8QEA7X5J/VZ7rxBo3gPnxM+lzxNZ881NSXGyrpaZnoXP3DfRn2apostq
	 Z8kjx8GjTeU5BHAXMceA8X/nVKOnDv2OlmBl0vS2Y4KIRbytSFaQJljIDppbbNIvy9LVF
	 rAT405q0oKD84g6eGIs7jTfLIJZQu4PSs0dbeJb1r7cK1JRNSx0wbT50Sc7TbjmmoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtAy6n3Z;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5AE606A31F
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 08:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtAy6n3Z
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c5ed6aeaso6205670e87.2
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 00:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790455; x=1799395255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=reqN6OvKab3suQTRVx2J87Zf2F8BTdmVY8kWH6EpVY0=;
        b=QtAy6n3ZJefki+ZD5x52s0ZL1N3yOzO+B/nn9xz/vfBlfIxmUYG+JP6XbKJ6cqPfMy
         GSRX2cr5nVDHBDqN43qvQ5u1r29y0w1p2d68m5o0MGO4DWZqhjcG4H4+cB1dyfUEMLY+
         gHncs00XlR7kGxwWFxYmpophP0bu9Wye33OMl3snWncFFZoQbODFMqyidgLqhAAbtUhn
         Q5TybrRZDM3Uy2P1QGCmtIHYhaOis+tG3lCSqc5k4VHsktcKKFcB6mtMcocCGaqSslPa
         Yg4b/d2kl9qbGDn1vV+epYwqoWqUfcVIteCRXEtJukR8yvCAzCCdbq7j9gSPeJks3/yU
         MbHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790455; x=1799395255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reqN6OvKab3suQTRVx2J87Zf2F8BTdmVY8kWH6EpVY0=;
        b=I0WxVHOnPyQjvLWB8SecLrgGoDkTxhEwdoKyTGjZGTEWGlef/dBbg/0e/TVbCym4UQ
         xj372ZsOseU5dyRvxxXfkoldXvWtVakopQv1rcVVmD2RBG/Km9oM6agidx/ZKY8Hurei
         /D8b6zh2NfUdct4Qyo4IjhXM/4YnP8+QP2mzntQqN2FralAUrTNGvVZurQ9w+vgSS877
         KyxysE8c6skoWbe67kaJ0D9X5pZkaYZSyCaPKLqW+RRGeE2w20n9ckteyrG80x9jiT9z
         6cQEDCbFv2JRXJR5lJ6YBcGSndFsQHrYiEvKDfRGkJ7cWJQ99AlhEFxajGz9v/SiF/va
         sWFQ==
X-Gm-Message-State: AB4q+uEA+r5Y68tZydrxdu083WjIZKg+EMKHqfZx3EqHrdgdPbf1QI9D
	cHGzFY9u/c0MvxiGTR4NUazF+gsIZL5NS62CxgU50QNu4NVfu938EhhFsg6EnlUOirCQmQ==
X-Gm-Gg: AZFdTZdcI/pGmmR4fxPM3UxzWgfbS8nzJdeyus6aCWJpOYzzdbDO7xOjrSACSQE4Pwx
	XT4N2RiZpWN55hgvi0r5xT0GEeQxk5B3EMxYcJpTY3gNUI1Kn981VR5ZM/jzk8NLvZkWCFrc1NQ
	QZUfC0JgWdKxP5aIjc9Ap9y1UXDaf/coHyswGRRrdGVH5LJeqjcOtRvsGO8JNDZHW+ZGp6RF9eN
	0RCr3v28Wafr0Kbj0eqGxL7WoMOAkrDdepX0wefeTnGCyH6Ga6A4IHF5FfdpWo+y37ikUlR/mk+
	FXgoevwynMYj57sRghfGYuBxFzH8pT0DhuKR+ZrE7joMRm8eTUDTCxXS9x4qNuwqwgO4qKZHZL+
	CXqwErM0qasFmDvlz/RjanJg/pgLU35Trkm7dkDhPgCUlzQqLUbQv+FJvG9oI09CL0r53IUpFDW
	0pBk1U2zR8iIIIXNWD3Svc2/r6YLUeX6ZA003cDvehrheCOBkOx9U/Zv74vYuvDjTuM7ScDDTtf
	ClU+Zwvo+Hovr6WkxD3b/dpjc1tXvobLyb3/g86B9o3M2cTbZqLkak+6aYU+QKng5ZW2uYkPEMt
	8qfPE0rzUP2p0HlkUs3FTd3Db2y1wA8qhJv+IrvfQ7iLqkoWexZl7j4QswxnxtZFLG+TZojW
X-Received: by 2002:a05:6512:2527:b0:5c3:7faf:fb14 with SMTP id 2adb3069b0e04-5c5a3d2c33amr6856574e87.40.1798790455056;
        Fri, 01 Jan 2027 00:00:55 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:00:54 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: rn5t618: Propagate fuel gauge enable failure
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.422-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

RC5T619 probe ignores an error when it tries to enable a disabled fuel
gauge. It then registers the battery supply even though the gauge may
remain off, leaving fuel-gauge-dependent battery readings unreliable.

Return the register update error before registering any supplies. Probe
already stops before registration if the initial control-register read
fails, and stops before the adapter and USB supplies if battery
registration fails.

AI helped review and draft the changes. QEMU/KUnit injected a regmap
write error; no RC5T619 hardware was used.

Fixes: 1426dffad0dd ("power: supply: Add support for RN5T618/RC5T619 charger and fuel gauge")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/power/supply/rn5t618_power.c b/drivers/power/supply/rn5t618_power.c
index 92243a2f6a44..5009270767d7 100644
--- a/drivers/power/supply/rn5t618_power.c
+++ b/drivers/power/supply/rn5t618_power.c
@@ -755,8 +755,11 @@ static int rn5t618_power_probe(struct platform_device *pdev)
 		 */
 		dev_info(&pdev->dev, "Fuel gauge not enabled, enabling now\n");
 		dev_info(&pdev->dev, "Expect imprecise results\n");
-		regmap_update_bits(info->rn5t618->regmap, RN5T618_CONTROL,
-				   FG_ENABLE, FG_ENABLE);
+		ret = regmap_update_bits(info->rn5t618->regmap, RN5T618_CONTROL,
+				 FG_ENABLE, FG_ENABLE);
+		if (ret)
+			return dev_err_probe(&pdev->dev, ret,
+					     "Failed to enable fuel gauge\n");
 	}
 
 	psy_cfg.drv_data = info;

