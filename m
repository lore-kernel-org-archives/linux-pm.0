Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343986;
	b=jvNfB9KdKoijWro4K86PeT88ZmT8yQAPKrsPfyTtG70oRMahVm8UUDrUQ319THSNhKcX
	 KK8Z1xlgPhY+uwIwwbzYtYXBQjhsH0A0O5HrX5L7g+bu0wdqP6CKn1WzJZmWoomLVwX3a
	 /kvZf7IO1ZW1c5LfYsb5LNYvwVJfFe3SuT6kG8Hea+GRwl3pKYBXk1UssLhiTAMbJgQSI
	 +quo5DgEr39cCgE9GHiM4QNbStvSBgOeJahdsr2dJPGTTv6S4qMeacmVXKfJvGYU3PlR3
	 ENyRvAtrUljIHGaQvQ/VXaovZh3PXeF4I04ujH7xXmMCdchrNilGwjJOgoumxMV9SpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
	b=23kKKTkHKS+6YV+HbxsfBxMBFsunsEZU4mbgXgKt6JlIey7oPHMMP/zuzhpGYCmSZ8DL
	 1Cj0RJXETliE/dO0sX6fJwirCF0rNEmx1AwHXxtAxgjadJPPXVWM+IhVjTmQhEtXkgMuW
	 17Hu4y+IzgsJBEIUFOfME8rdW3QZcftPxK9K2CisnZEKbaEz9XYZXXZ2LFk/5GLQ8aHjG
	 Xi+Y3eQG+0WGd4fkb7WfSrfWT6uftbSSFBpIlpPhlSrEyKGPupVRywKFkkyN2X5w7npvi
	 YP18w/8kubZB71UcDGaGLJTL3N56UuYplFVUg+HIFuUsJOpzMwvK36KXEuIpiValgxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3XvW+1+;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83A9606A68D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83A9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3XvW+1+
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so818396a91.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343985; x=1797948785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
        b=a3XvW+1+Vzv1QVRPrTZD9mM1xdsU5b9YOAqT4BO4smsellAFYWqOogcctgZbGQKDP3
         pIYDv69YGn3WlndWEfcTpiobg4mp0cA0pFw6hqGkU5A6748iXPXiZUGDQy0ByO03MRDS
         N15jpH4BDu+23SJsTZU8UR/ElAo5vDoilLGniBWSsrAgo0oBiUQxk21++ZspzPk9Xz/B
         AANQ5guC+TFbBOIx3ZMKrmFFx98++0Ipg706NLQDvT76eQAyaWagXyoqy2aQF1/NLPJg
         ZzDV4E7N4ZUkkfeu8IWlcbOOHg/hrpXvNt8mrMxE+OytIQZ11YVmOPY836S2fqDeM2ZC
         4rJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343985; x=1797948785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycdgk9turqo2dk2xhUpCAiLsZsFcrWWYBt2FE/noNZ4=;
        b=QY5bM3d6AIeG7WdpIWckIJJut5ZSpuWx/RS4Zf5JTsMLsmI4/ICAwTqcZySTJ9drlF
         qyvwRB1FUxTjt5u3Dui1lsobJo+4c4+1V8gvkFnqm+MpLcXxKeWdb+5iFqUY9fjwMZ+K
         b+tVoBqYhWM9azWuPpQ8Zgt4EBGQkckU+xFI0bYG8DlbWlSMzeGW/6GGWp5ocWUiUVaD
         apTaaWh4bsCHeS5D4ChQID60Tdd9s+eLuqpWlHckOn/dGNY+mqoWg6/fTHsdTTB7jyvt
         RPJxXh5fbfY9cU0A2B+F8f1/ykn45UL227CuZoZ0WbMtkGYDufybLtuvyjIptinTuI3a
         Gp3w==
X-Forwarded-Encrypted: i=1; AL+hErFPJj7CIPjn9bDkF0CKSH/4n9ZQfDro2cFK2DXDhFo6BDZvmcm8Q7F44+Wlaedu5cPVOggSMVtItA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeTtYGcir5z459ZsXsFrkJDGtlFc51u/ACuzlJNQj9+LNB6VW6
	9vBbyx4PBrXsU8uUOLYZaxl2BQMGHbfAQG5w7ek+KZX6E+YAVejhv79i
X-Gm-Gg: AZFdTZfrEMb03PZQ90mFuGjsVA8OXPBJPPNA7kDW5Mmlybn9jz4A4hWA2pU2+2hP1gx
	kmuRPEl/m9wfoZKgf/5UpnVpWxJX6hqJhNRcmRiartqttSN6s+xlFeqooARpERDCf5TUDGrD1l5
	qJ5qTCIV2nPwz9aCVdr9pDZx5RDDNirIlJ3r2+xdZWBtb1Jc2IT1paJzw/JAwpGmSduWaxtnReE
	mbyvwPyQNc9PWaX8UKk0Rq1oy70gMJt7NSkevsCCgUITMZOJnZU9mWMmMofKRHZq+uk1WIvqg35
	UfOHG7p2yVvzKWA7DOxAdi76+n6gBWHXlBpFwH7nGMKdbSbV0KvwWpUbm5F0nD8S5DiYlR+fChQ
	yhzbSb+OqIHXUr8pjjQRZFnAyO+tQfpjT1Q+rO1a8J/DY4/kYXU9IaTWXNS+hIjvGFAAt/9DhF4
	y/55Ab1yJMkwNcL4ophfILerFajL99BjnRKaEZ38Qf47YlInhnB0uDUHHXnTRYxzt43YTcrcfHn
	3xsUyu2aaCAuTLZy3iBKOZEWnk9DNGfOnGe6k31HFyU4C2Op93aL5BzY6E3NbPuSp/K
X-Received: by 2002:a17:90b:570b:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b931cfdff5mr1367490a91.26.1797343985226;
        Tue, 15 Dec 2026 06:13:05 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:04 -0800 (PST)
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
Subject: [PATCH v3 7/8] power: supply: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 22:12:08 +0800
Message-ID: <20261215141210.617139-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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
Tested-by: Weihong Guan <weihong.guan@gmail.com>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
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
 
