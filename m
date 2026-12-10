Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914855;
	b=jt046IxwNMPU2xHhzJIHa3iX6tOCFB0k91BR8dZZv7yNioQPN/m1qmJQmqxxJSbbgY7Y
	 AFKffhLR5r92Hase2baRyxAqgAIMpHfD+kvGq3UGh51RSUeZT9nSlmAd5usztzmwWKWe4
	 +6/1nVLjzMGJ+yCZ1+8UTBiI52fhVIxsl7OjuczFFqFTNg7VM2YDZTZVpdon1H9i44QWL
	 Nxd9e32BiMuzkeXsR0dyCf91R5Gu6iPaA59HJw1HgyPQXPzgfRJ48m/X319mEy2mJdwLU
	 JdXvHeFXyyr3H5a8PwcIXRY1ofHVLHz8moRa5A9nEg0Mzi2m1T7Iw9C1Of6ZcIwmUQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
	b=keQlpF/z8nkyoIyDDTUvWMpc48EBw6mR1lS6bH74guEcEXNZgSYzQzmWLmuQLbDxL90w
	 yO3v+HRVPpAYd1n3aLLMfg/HWVlF/MczCCXwzT05qnhkXytcZRFX32pcmSNYFQFndJoG5
	 lVYf0Ql5LanIJOB02LjdpC6znbYq16Y1tI2Xhhnj1sk0DV6gimIxJ4O8z2j0Mtnc+IeO+
	 MldXn/zRLjBSjSZodG+cN+NL5A2g9SPsxnf3mRx6RW2P1bctwBXRr6xNos29kDr7vKCj2
	 PpIaFrbWvIUk9yeh577oudCKj8MZJiVdA6Aefb/mczajtuNy5mG/6cQOxcDTZgYvs4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHIE8kSe;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039E3606A6B1
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039E3606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHIE8kSe
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so843691a12.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 07:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914854; x=1797519654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
        b=mHIE8kSe7y45lIp0hauFSxaPz2joqp4yJ+rsHWV9Nm3dKQDD/1k7p+Vd6Jelcc6dMo
         N18l5hDN4eHtyjLeR0fWcmO4hiTT6IpKFeb0Ur202B1GPPSeuIYbcF+KLgDpcybomJ9z
         SHCAZmFxffkDqy27o0UhRWpZnH04NZ/83zhDoRl6VAicP09ID1o7rBhIsHmOtJ6+eSpT
         1ohCv2QO/WA1JthAYghTEfGXsCD9bG7muaA65BYH3W2ZaA9SnUUoa3afCSLrB7ClH5OP
         1N73J0b4XgmBuNK+OF1e0lrdnLlLJeOEDLhDmNd+jdpY1RmKpyQ7vsBLjJ5H/kuU4y3K
         JJnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914854; x=1797519654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
        b=D9Faf4m+7ENwuL/LceX0j3ov/LOwrEBQ/zi6ldCNkalkD+zyCpZ8j1lR+7ArSOuzNx
         +/de1BCDKQjUjaWLJU7j9aL42MPPJbxz68It068eX+W2ZWBdc5WIFTDsDnmSTSxl1Ld2
         qA7oCi1EWq659AK+shBvglHsQhUSFHbzkIFre53jqC0yPGz4NiWx0e0eXPoiBqX4NF0C
         DcpIEA4SHZHFtCl9eWlI6758kpVofIcpRmYO6dpjzxmfPDO4qSrKK1+X8iRkY7S+zVVT
         iHwAZ8pyxVEd2fJ8moS3HxmkbETiYwOiMUeTdfJX2CPtE4jVbnIR9GEBjYn3JLypzo2p
         1E+A==
X-Forwarded-Encrypted: i=1; AL+hErE9Vl+/s3m2P8LflzsSdPf8z7Pl++0Id2H2oCb7TXBrkTDg270MiieS24cJRa83pMljzOi7e0dYpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGG/L6qIb8grp2xyKRwc+kBxZQzyOUURrEPWicqNjWTRrbFPk1T
	1Sh1FpNLwZRJOae26n6wGQv6coXe3D1kETSVmaOasvs6FQ7Y+eqfxGrvmlfNsA==
X-Gm-Gg: AZFdTZfDVCj2e9OLEYAsi8jfB75Y4OzVuNXjlCngLH5Gy5SnngIHo36oMf9v+OfLDGG
	UhXRTaYoSVgMeVQskPUo1tm4E5XghQL4am/G7J3Fzkydtj0VtxMsxVqQxOQ+K7bd9YLCixfonL6
	Z28T2o8OaId+rPx+kX4BS3/54ePyPgGy6i9AsgVrSYolDRR9taLGA6mAh9SiXpNDkKOB3EXL85V
	JoY4/O9MIkDi/okxkjN4+yhRRZ8AsO23C1s+jRaLzOZsoOLueTjc6FvZC6ycoGcNF7YV612wd12
	NfWxJKT4QD7oLWjqidMYio0kDwDXrGJaQ1/4YDXF8lowzYSzJW7A8kyZYuGyWIG36jajX8jszao
	0iK59cGu6XYD2MKbilCvL2S9azjCmHbn8QjyS6Ad6gZO+livVd7NNQ+o9E+cGlqSa0hHiaB0HGp
	r8hUGp1OqFeieQTDCOgHgxUyTe4ZlcjlTbSwhjCsHj3ss1lyDuyVH0ixqKWsMf5Uf+rZ0xnwkAM
	NUNOgXHYZH+KojlYjxDdVS7GHlOed0kLx85F6iQuV8ThIvbGecWvQj+5iYuY2NDLAhwrhPmFdv4
	1mnqsX+ngVsyZu9Ukm5DCmziwARzBWLZUwLbiZ+7gX544XE0pNwnrl/Oo3JY5/o2hjZyrf5PxMR
	pGbpGcpSC/iWMPjY9U/f8pyyRmIJhrrpLJdT/JzHU
X-Received: by 2002:a17:90b:2b4b:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b86f7331d9mr6587815a91.50.1796914854118;
        Thu, 10 Dec 2026 07:00:54 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:53 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 7/8] power: supply: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 23:00:02 +0800
Message-ID: <20261210150003.853955-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 373e1c8dccb1..81448b565a1b 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1351,12 +1351,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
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
 
