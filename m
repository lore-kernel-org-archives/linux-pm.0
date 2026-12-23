Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030836;
	b=Flw5X/TkFmUUoMX5abvTTiLEoNBdChbv159CLaFPypiXg3NApS/yk5VZtBlvGqtGQ2B4
	 us503Y3qA2bxhbAq5g5bxAGM1GNISmzVBrBLpXi0ivVL4F0ZQPu2BAEoVnBDpsHSMCilG
	 Wa8pfyqzptlfsT9e5rc7qiBpe2nNj8NIOLBXL127yxxPxLapmt4vHaKQm+y29U4W8c8/x
	 kFAXQpt0fbhSXO1z04iAGXtyv7NX55+bcoR9hkuGAet+Y2pdGtqC4zke/MoHCnwoJYHOY
	 McDQoU+dYoFeXk0L9Ehli62cepsC8FZuU0st+iSfLEHqd64OM5UqWC0yA5q7hBJT4lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CTutHBLAQ6mPJvJW2W+ii1wUANB6ClSbwx7HUaf1g2U=;
	b=v7NEst4qPPWL+9UiAxPeY6rCnKHirL+OYnnt1T4kY4MNGWBx2qnrU2XSEB5LhNzuKNRJ
	 h10SLssC7o6OHk5cZVY6/I4IELTaDOGBM04KHXKBdVG47bfMhhPKjIGEDgPs6JQ/wdTcM
	 LC+fSQSxvsiBAVSO7JXsFUL3UccLk7Idqxo4vsy8ksbXet91nSA6SUc7dETHNve6HwJj2
	 hy7mz3/I4xwEID+uiq3mtcZefiD4he+osqGWw1DOPHsfcmkx0RJN9a8Onphci6dens/Y4
	 3RQXYyORCX0bCQTJyFiyYzkQqakzRWTibuaaP33kky3wAameQXl1HF6T/taQwoPZwrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCj1qc3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17FC606A333;
	Wed, 23 Dec 2026 13:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCj1qc3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01E981F000E8;
	Wed, 23 Dec 2026 13:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030836;
	bh=CTutHBLAQ6mPJvJW2W+ii1wUANB6ClSbwx7HUaf1g2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YCj1qc3eT548ggQseIeETdkbMxi2lJFQoLa7Z2xwvjEC0dZVJijCDQ39ayIMJnPJf
	 YEH7DUuyH8h1y+o6BvFhWkxN3XFGLCzXhitkzDDqxNktel+F5QU6v8Z8iI88kw+PL2
	 qeP1s+aML2FLrkOfkevCy4qUqNqXozkrD76LF5hMnANln5wRq3havqJ5zHfdWFt1IY
	 btpt63ppFDVBNE1eQ2c2iIYZvxV7OQzRk9pakUhrPOCrjWVrUFrg4bDVoggoNyOtkE
	 xv+0tyz6s9tIRtcVht1vI+5kAX+n0KsFeIty+P0WmjuLV/CrUJbvYd9sk18admqm5O
	 c4SBHZjrjQllg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Pengfei Li <pengfei.li_1@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 5/5] thermal/drivers/imx91: Return -EAGAIN when disabled in imx91_tmu_get_temp()
Date: Wed, 23 Dec 2026 12:58:30 +0000
Message-ID: <20261223125922.157209-6-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223125922.157209-1-lee@kernel.org>
References: <20261223125922.157209-1-lee@kernel.org>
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

When the thermal zone is disabled via imx91_tmu_change_mode(), the TMU
is stopped and its runtime PM reference is dropped, allowing
imx91_tmu_runtime_suspend() to gate tmu->clk.  Subsequent temperature
reads via thermal_zone_get_temp() (which does not check tz->mode) then
access IMX91_TMU_DATA0 while clocks are gated, risking an imprecise
external abort or stale data.  The same stale read can occur during the
brief registration window before thermal_of_zone_register() enables the
zone.

Track the current thermal device mode in struct imx91_tmu (initialised
to THERMAL_DEVICE_DISABLED in imx91_tmu_probe() and updated in
imx91_tmu_change_mode()) and return -EAGAIN from imx91_tmu_get_temp()
whenever the zone is not enabled.  Because change_mode() and get_temp()
are serialised under the thermal zone lock and imx91_tmu_change_mode()
already holds a runtime PM reference while enabled, no additional
runtime PM calls are needed in imx91_tmu_get_temp().

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Closes: https://sashiko.dev/#/bug/linux-366503cb-0dfd-43b0-9c97-f75af5382e66
Cc: stable@vger.kernel.org
Suggested-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Collect Reviewed-by tag from Frank Li
 - Rebase onto latest linux-next

v2 => v3:
 - Drop redundant runtime PM calls from imx91_tmu_get_temp() per Frank
   Li, add Suggested-by, and describe disabled-zone clock gating
   accurately in the commit message
 - Rebase onto latest linux-next

v1 => v2:
 - Track tmu->mode and return -EAGAIN from imx91_tmu_get_temp() when the
   thermal zone is disabled

 drivers/thermal/imx91_thermal.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 081e9f812886..b5d3d5850a1d 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -78,6 +78,7 @@ struct imx91_tmu {
 	struct clk *clk;
 	struct device *dev;
 	struct thermal_zone_device *tzd;
+	enum thermal_device_mode mode;
 };
 
 static void imx91_tmu_start(struct imx91_tmu *tmu, bool start)
@@ -111,6 +112,9 @@ static int imx91_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 	struct imx91_tmu *tmu = thermal_zone_device_priv(tz);
 	s16 data;
 
+	if (tmu->mode != THERMAL_DEVICE_ENABLED)
+		return -EAGAIN;
+
 	/* DATA0 is 16bit signed number */
 	data = readw_relaxed(tmu->base + IMX91_TMU_DATA0);
 	*temp = imx91_tmu_to_mcelsius(data);
@@ -222,6 +226,8 @@ static int imx91_tmu_change_mode(struct thermal_zone_device *tz, enum thermal_de
 		pm_runtime_put(tmu->dev);
 	}
 
+	tmu->mode = mode;
+
 	return 0;
 }
 
@@ -244,6 +250,7 @@ static int imx91_tmu_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	tmu->dev = dev;
+	tmu->mode = THERMAL_DEVICE_DISABLED;
 
 	tmu->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(tmu->base))
-- 
2.98.0.rc2.307.g244b56dba8-goog

