Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381029;
	b=D49+4yMWfYOyrpQFELGYYC0c/aZn/R8/906ADYW3SL9hcLkNBuZp6oD8+objdNwk9g86
	 am+ypTRlSeQpla3Y9YLcNlk+oO/jdwl4BpgttHhQ1gdeGbxn2cKkvEbOYmbPnyBO8JI3E
	 7Bl2aXcJ+WbDsxBiBRLy+3Ch2BvWHpkVKhJWvVXr0EOtj4GvU4omP/nNeNfv0zdV+8CSj
	 O46BZCElq7LqI/Qw8ZghyCwarg0c4zrBXQSZ7gwoNUQ4fvkSdXl2kEMPh7rWiFo8gh/fw
	 q7qJedS/lPTYuJJ/bumfvhhjzkF+aMlpTUs99ZxQGpRvLhaeu1BKB+0k0SsrmQk6i6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
	b=DvbQl24y/b5WMA7T/rCfYzUoPFlGMzaChaRycpD7Ww7s3o0dx17whrr2q8X7XdNcx3zw
	 nnZFVPv/SRpXDSxXC1uiIYRZswlTjCBYrlQjr+YuhcmP2DT0q1oUNIBZqlsqOxc9awWX/
	 uLRvBW0+DipCAirM6ejUVPkX/Bj5T1DAq3IQJjMuhMReeE6g3iHFDrz5KaKlDtaKMih6r
	 yeJ+kAjoQIKGL1TUCqWwPVUh8o1cVjOpzsJ1Mbhhst1nQWwk60/QW3TV0yvLIIPtH7zhy
	 4XA+aVTv60TrGTFz2QPVTxZcPvixu/YZnjXCs7N1123ThvGnPB62ZV04l+83Tt9bUNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXMWaCj3;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1A2606A336
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 10:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1A2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXMWaCj3
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso372927a12.2
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 02:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381028; x=1796985828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
        b=hXMWaCj3cFT7Yi/uuWP5ot++mhg32YLEwCgc22TPzriUfDqmz45qtfGHVJBmqefTAs
         lh93YyG/SKFmAlywYy3b5rBW/GsiZbRr+Gv1PMzYtHN+4oO5ijd8t5nknQzUou6nL/Sw
         EzApwyEZ88YbZpwZjmg9hVrIxLEVjlw1xWoL8eat/i6p/6w01FhbVezzg2mqpbLG2zsX
         TElmCyhCiHCVwOnzBY7FpgVGJtS8ToJ7H8liSctAuI1L0S9jJlN1H94GU+l6dhd46+NJ
         ucoOfyvPBw2TXCYuUoON3ZJJaiVliKwnfSC36JxtmHtI3/aRfa7GUMvegDdw+SlP0X8c
         nXuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381028; x=1796985828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YnnNGEZiagXMIAM0UNVQZMUbShF2lAVGlVBlzDFfsHg=;
        b=l90L8fYBL2Nwq6GzBccWBmvFvgdTDSxWFs+ukjASAwjwIDaD8gl2sw5uKe6KsjkxxZ
         ONCRJnTepAnTpBAxG+CKgVL/UKhAWBIlkKpxe08k2jdDKOVpoagvMKFVkDvOZgmtyUbs
         bm0Zch8gYSf+JbXQlbfaLKAdq7BL816KaAL3lLXodldsWqul6SZDIXxAIk++bw5XkedD
         DY1wkMAk14zrNLJVYeqMMSMLEU0WwoCxGvlf7u9v/2csSz7AR5JpHTxH3hhKNTmj/FQ3
         Kl1nhpgWpxGQVcnsmNkA4ezHj/981byMfEEXfmhNC6/kOoFsQYGwlZm0YLlAIGZui8cz
         OVSA==
X-Gm-Message-State: APuU4Z84Ep1zF8UbnBEa3XhvPJcFACdK7cdurwzIfgEYHm3rpBw+p0Z/
	KDQgpofJ6uCa87P/x1Ycs1n/u3VSzRoz3szqyzAIk7HX1aZ2kTyhkl55
X-Gm-Gg: AZFdTZfAEa0GFBN4ydQwuZhN7qbd7hoIw1qJJ56edD5Q2CczEqmMF7lM4eYoLhQOtFj
	E1A1nVUp09rfGii56n+P8uiXOx6wbiO54dsEYn4ArELJhkF4eSgIiDlwooIDQRpHZ/2zOohCEPa
	aGL0R6PdvLeI5n2/w5CbKLo1qajhM8Gpzh/F1XSMLvwlKP/oOZoT0GzNI2RaWP272loEt865Lnk
	eb4dpjEH5Y5/RLlXmf6ZjHHJpdbv4UjDrnueVMLBzdvN9XmFHs7P/BVTIfqrPWVnDlOX27pS3Le
	Yqd6t5oBUbwzW3Ql+OZi7Eu2LDXqB+wK0DEmL18zpmD8qYx2/jjZq6uIa2C9mqsmX7pnAascLXD
	x1aaNPqA/kEhR0oYy08TLzOp1dMKqWoIuw99NCsn4UVCjI0EsgpY+0LtZbFW6HEAFR6W2pfwbhU
	fM63LObsGJ0Ura4nDWAmfUIs3aUy2AC8CPQTrOUR7ytB7Fx6IkQxiQwSg9mwNVVCoXpdC+CaNW1
	CNm2tnfSyFsjibXyE5KHGAwWQuu/6yyofeDJEa+xO3LhRDca5iZ++DLESL+HU3hGNoArZXp
X-Received: by 2002:a05:6a20:9f47:b0:3fa:c1f3:5406 with SMTP id adf61e73a8af0-4156124503bmr1702094637.12.1796381028029;
        Fri, 04 Dec 2026 02:43:48 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:47 -0800 (PST)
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
Subject: [PATCH v7 2/5] thermal/drivers/sun8i: replace devm_reset_control_get to devm_reset_control_get_shared_deasserted
Date: Fri,  4 Dec 2026 18:43:03 +0800
Message-ID: <6316a1dcfe32a07fc7e1ef982f65af69d1742dc0.1796378254.git.iuncuim@gmail.com>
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

The A523 processor has two temperature controllers, but they share a
common reset line. Make it shared with the shared variant of
devm_reset_control_get(), and also simplify the driver by switching to
devm_reset_control_get_shared_deasserted().

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
---
 drivers/thermal/sun8i_thermal.c | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/drivers/thermal/sun8i_thermal.c b/drivers/thermal/sun8i_thermal.c
index b3f551e02..b11aab0ff 100644
--- a/drivers/thermal/sun8i_thermal.c
+++ b/drivers/thermal/sun8i_thermal.c
@@ -341,11 +341,6 @@ static int sun8i_ths_calibrate(struct ths_device *tmdev)
 	return ret;
 }
 
-static void sun8i_ths_reset_control_assert(void *data)
-{
-	reset_control_assert(data);
-}
-
 static struct regmap *sun8i_ths_get_sram_regmap(struct device_node *node)
 {
 	struct platform_device *sram_pdev;
@@ -388,19 +383,10 @@ static int sun8i_ths_resource_init(struct ths_device *tmdev)
 		return PTR_ERR(tmdev->regmap);
 
 	if (tmdev->chip->has_bus_clk_reset) {
-		tmdev->reset = devm_reset_control_get(dev, NULL);
+		tmdev->reset = devm_reset_control_get_shared_deasserted(dev, NULL);
 		if (IS_ERR(tmdev->reset))
 			return PTR_ERR(tmdev->reset);
 
-		ret = reset_control_deassert(tmdev->reset);
-		if (ret)
-			return ret;
-
-		ret = devm_add_action_or_reset(dev, sun8i_ths_reset_control_assert,
-					       tmdev->reset);
-		if (ret)
-			return ret;
-
 		tmdev->bus_clk = devm_clk_get_enabled(&pdev->dev, "bus");
 		if (IS_ERR(tmdev->bus_clk))
 			return PTR_ERR(tmdev->bus_clk);
-- 
2.56.1

