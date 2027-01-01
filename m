Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790445;
	b=riYCZCU9EAOQUR2kGqWjxWsLu4Y9o0cxq7XSGJiq9h28fwzK7s37O/FWkclEtkaUR1Il
	 YFJ+0gu8rEDInOrknqtHrrZz12Z3aiM2NMsllh5zu1R5PehbqDp84Ifxjiyoe4WgEr4Bw
	 313W6lLH6mLVQ7s3eOCwMX1O5tYNapJnuU6LXVVI4/a6jEj2I1ACt2qPuGDodSoxl5kGN
	 9MgED+tAOp6oqSex4uuL4Hc7Y0yDgxnQbksndkcyOEdyGdm3+BwvLqNTQYDGEd59eLu3p
	 J+/SN8LHbUPvLMfNZpraueJWpbteNaRz/6p8Yaa6FPAwd6kiAYAQJgYXAK6/GvXHs7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cI1x7cA7JYrRnQb4H1EeWqDJdK9qmMNnBWkechs64FA=;
	b=gK2G6UgRyWqZKEg+g03M4l8DlVfm1ckeuR7y9hxHVoE6VA/ko/XMd/nTa7/Wkw1TJAqK
	 E2dnuBNRXJXf+Dt4aqcj6c4edYjp7ZLavUWrQsm4O8BOJU6iK/gtwKRORxaTG5TG2IthH
	 tF8/K6XQKmWiyJN3ZTCzbhckqFRnUxrpw1CWKPtKf549EoUzYKJu4sKJ5RoqSNwRV2VUo
	 2Wae8gayWYws5vZvG0dtX0sMokvq7o0O3NYt2KHVG1kSzO4wuY70DlM2S6efh+sCD1nsL
	 M3Pcsexq6DKIdAnnnvtHlzEy83F6QadX6XMUk4pkrQ5GuntVBZczJpIvNqhcBfWU5gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2MvXkt4;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775EB606A684
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 08:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775EB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2MvXkt4
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5aefeaecbso6184755e87.1
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 00:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790443; x=1799395243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cI1x7cA7JYrRnQb4H1EeWqDJdK9qmMNnBWkechs64FA=;
        b=Y2MvXkt4di5qR5abeieSr97kWkHxzgAYAiqK7RKwwIc8votEOQ7op31GfoFyH2urMK
         otA/i/RstHzAZHCn9NRlkykrk2+lb6YdRDuo2fPa9xgw0BH3HlhWkSTIby9Roy9SIMNi
         X5gjPGWLjB1AxSrJp1wx92ABSq0hNdZlRVKAG4l/PYZWarkhI9NLEPbEvAGhcoxCPC6i
         1acsfH2VGLOgh+qJvDh2TS6rpZbqSDL/NXWh5gpxOpk5zVSvpyHWAg0aemNj9jTlLWlv
         zgrRdvhNqjtOoDHQ6SNTf4YYywexjyg3y2gAkYJ8q5ZlSZKIda+/pgQzDXPPN76XKxp/
         QwVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790443; x=1799395243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cI1x7cA7JYrRnQb4H1EeWqDJdK9qmMNnBWkechs64FA=;
        b=v+mEn6k+y3XNaD15I8JJMZegh4TiyK5B/c0uyML2KVGcW/P0AK/Tw/DsUWDvBtoilb
         L/5wERPM14gfd5F6P6gTUNLiEBp7pgPIwtLRjhXxmadULS8vf/Uxv4T61tRZZTBaGmpg
         r63dBrWJ8gMJpHmao36tnLkpxCzPWFMq45WlXNMcnFADitA1qyneON3lbMxGJWfYVIQU
         ybVpY78qCUf3caRVfh9eYaRy6Q/87+3iIoxESUSO/0wqKbzoLv8xT7SQsTHFu2gudDoc
         bH5zciFbdf501ddrOaqHXJVYi/ipK4DLKeYIyq5HreuewpM09KDmfei3s9CMI5yaorNU
         njiw==
X-Forwarded-Encrypted: i=1; AL+hErH40Rp6hCKkvsG9bSFrImotzGiH24T7DukADgVIiErbLSvgvGgx/LX810zrC1ayBPbiqIkaq4bFwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHySIc4HzVoWaBx+hykd4UT2H8xJ+ajafkZZhMWaEaHtKy61AWc
	47GKGk4NcDOTDs7PUZgMJ4AAJVpcFs7PdnQpK2jnBQI8sD0JSjC3+6JG
X-Gm-Gg: AZFdTZeI1vC8Ji3puRoDpBtIyYErXrK5MZC8abfx5hXxyyEG1olkdZkfnDphmB0TfVD
	pn36MDNP2zxdXWaZpDbwZ5CMEyf8W0JQ1V5NBhaydwLg4n1cMGAhtiOMP6oDwRiUfUa/p1PcCbn
	peUHuX2+Gk3VZudj1/uAOgfV/e0xaZklM7bf/Zzg9OTNu/8hKPPUoL8px1B5ghj8+HXgL2QG1YR
	wlK0ZtVEF1yW44J0XS03iUQSjEpHthn6PV2e6AHVx/yVeo9OKpTfg3dy2sZR3fEPyH4t80k1Otf
	Ly5F3hHsx51fUaSVFsvEeJ4ppNircdIwY9NjGf3E/SZ07Sf4xAyoKdiHSOM5pe2H0GwNcfXs0nr
	tv5RmVvBOHcz47RFaiJk7FxbZ704s9tZOTaBrO4aPe7OwMxnZO0aWpbPeo14p3fFlH8BjD1IOp/
	sBKMstUg3/VGD1CqRqitwl/3EuX+h8oHnVQIUqsD9LmiJZvWMQI/DDWTAlfuHYo64RJoCisjoxK
	3/P3Eco+8vSEwbw15jUE2qp/w2bLuP57J7LOkOynnZsSFaafx0oBSSDm+dZ0OhI5ndQJTLz4OKy
	03WsLfPQsDAd7h2puNQN//pVRyKUMBhL2/UKGyfo7LJxUOAMvpM=
X-Received: by 2002:a05:6512:12cb:b0:5c7:54dc:17b3 with SMTP id 2adb3069b0e04-5c754dc1c09mr2210980e87.52.1798790443413;
        Fri, 01 Jan 2027 00:00:43 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.00.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:00:42 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Andreas Kemnade <andreas@kemnade.info>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: bd71828: Propagate CONF read errors during probe
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.394-1-liu1298662399@gmail.com>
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

A failed BD71828/BD72720 CONF read makes bd71828_bat_inserted()
return zero. Initialization takes that as a cleared startup condition
and skips watchdog auto mode and the low battery voltage threshold,
although the register state is unknown.

Return the read error through hardware initialization and probe.

AI helped review and draft the changes. QEMU failed that read during
initialization, without PMIC hardware.

Fixes: 5bff79dad20a ("power: supply: Add bd718(15/28/78) charger driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/power/supply/bd71828-power.c b/drivers/power/supply/bd71828-power.c
index cb8e3f5a74ad..27cf01f9d838 100644
--- a/drivers/power/supply/bd71828-power.c
+++ b/drivers/power/supply/bd71828-power.c
@@ -362,7 +362,7 @@ static int bd71828_bat_inserted(struct bd71828_power *pwr)
 	ret = regmap_read(pwr->regmap, pwr->regs->conf, &val);
 	if (ret) {
 		dev_err(pwr->dev, "Failed to read CONF register\n");
-		return 0;
+		return ret;
 	}
 	ret = val & BD7182x_MASK_CONF_PON;
 

