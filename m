Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281920;
	b=tx34z5AIA3CMrW5TW/THlFxcb3SPRpkoL2R9rg7d8dKpECZOqO9K6Y+BW1xSMeDDJ2yj
	 4lG1Bbo/h5fJA7pKzG0awnhw35WEVSEOPXgkgizOa8RAk6iLn8zHtw9un58+uo3tU1E9Q
	 V7Va64G+pnqZwDdDmiDfSF7e2IJEmk8g6E/sQHwEu9k5bqm7HwVkHbDhhT3jhrexwTT3+
	 6Ce2naF9cdsVFBPSz/mqaY/9AJzVu4AJXHG8LiInIu9CYxnHsy1/t9sMCvOnL2cm0eesc
	 z+JxcjKzISJv6ZC2dX326pqEgr7l183/EF7WmIK3ZUUy5n5F8UsPO5XZ2sAcRLNlDmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281920;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8jsMNPe7l4JudeH7dvRHD5i4EeFen2SZFVGdd224m5g=;
	b=CY9q9eSQIqjWlNtHJKVY49pfYi0AVmHW35qxAqRYptxHU50SKCfcGuplCDqSNIpW6bsF
	 yZUzN+dVWdG7X6Lc+OldDNpAT+EYrCvttVI8Rjclvs21mSqkSxKHwgidMW2ygqoecZRe2
	 FIs4ijgbAYaQMO9utnR1utVEEfx1LaFfNMbFMNTkInap2m5Iqk2R8yKt1qfltPghQrm6L
	 Msx/xzOHxHpJisTg2q8moVYfhP7qNLP6aBthiojiHV563M6Mazdi7eGRE/1sOlL2oPvRU
	 eDim77fO6TBNys54uyl0n7CUg1o+wtalrm3t9gneZOww/2ZRYL1yAtN4OoF5tfX41gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwIxf8oA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E6D606A334;
	Thu,  3 Dec 2026 07:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwIxf8oA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796281920;
	b=VCZwFLzbafjQgRQHR5luWzF5aEfwpm665wyG4SOhQzqy7/CwYghaDvJ3zytgXRlluEH6
	 nqGnkWiDjym0poKwwfrAKFwBHwdb3Gqs+gig2CpUAG8dQ66DgYpP1eZ7L7NyT0QPVgvj1
	 M50WRqH6zSkUidmOGzm1E5KinUIeITa/F01S3N8yWhGsKeNTB4ufKdkQ1Dij2csuuPeFY
	 mU1VBjJF2MCGlcvCcOSzJjLY23Uw9LrCD2WTEkzmPe4GFnBf/29vg1tLNrAsvrqy2BwIY
	 wYouPdvlIj9gaP2xl/jiOOl6DW2dCObp4+sOlwZFCGW/q5r6dtuRrPdZ1UPCoRKus9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796281920;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8jsMNPe7l4JudeH7dvRHD5i4EeFen2SZFVGdd224m5g=;
	b=jFLFpB1zGxKtRHSwvL+PUgnigD0vWA9b/dlUdZS2VEu12YnQ/m4XCgoBLp33qDNwGHhj
	 AFNImHVht8JhMnI3lNsCfDrm/QmamHpP89DxZhxTdxJzSosMAD2rWLAt3cf+nQwldG9Ga
	 FtFZwXIUfQ49oyiXML833KsKm5UikZTxfB4LXIF+e+l4X66wZvgTvI31xjFYUolE0aJYd
	 PRnGwOCZTTI92MTzt/g/cA5maBs22tt+VwU4pxUihWCvmqka60CbVE7fgpKlJCXnvbaTu
	 B6s989joKX1c/p2HQFI/qqlqwoa7+ghaWWvNQgVajtxbWCs0YrINq2CYGlNHLMuhEgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF2791F00898;
	Thu,  3 Dec 2026 07:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796281920;
	bh=8jsMNPe7l4JudeH7dvRHD5i4EeFen2SZFVGdd224m5g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FwIxf8oA809mOG0Sjv03WkInW+VzMtaczuUCNPgtDaMRtIAeFRvl0qJe8W2I3yvB9
	 Hq8fdtZhfv7L78hNHgN3cbZ7lxULiWCnZQuJAXyu1sOXLnFlkeAVvic4bvZjVEV+br
	 La02XXFEPA5CGfEwuWmbfsMnWHy9jSjYEV3HFs1pzUI87ReY2bkbJdeF0+sY12MktO
	 10CADFKJuLoGscM1Q6ptch7/YvRKzqZuGCCClwuqiodgu7UUkITNajvflGQnM3nm3p
	 gGpMfUogEi7PZ2xV02KFkhmKHqlimCSabwkbsUcnzuZF6vyZXHK6eYf7YSItoSL2NH
	 y3gwqcWgfwrJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B5224F839;
	Thu,  3 Dec 2026 07:11:59 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Thu, 03 Dec 2026 15:10:27 +0800
Subject: [PATCH v2 2/2] thermal: rockchip: Add RK3572 support
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-add-board-ok3572-c-thermal-v2-2-2f1032e09890@qq.com>
References: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281917; l=1934;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=iGIzGI7b+wEvgWwJrE06Zkvy7VrAVyyARyGw+7dLmdo=;
 b=MTrBFv1cl7C8elGuuEGNC7Me8k5DOqRBEMKqnGPHD79l6IUbeXvO7tfnYoXHzUhHY4F+y3ASO
 xr9uReh0+3XAJrAk+HzX5uzTBW4t+cErA0/4JEhuQ8Z5+Wu8wacTF6N
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

Add support for the five TSADC channels on the RK3572: center, GPU/NPU,
DDR, little CPU cores and big CPU cores.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/thermal/rockchip_thermal.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/thermal/rockchip_thermal.c b/drivers/thermal/rockchip_thermal.c
index 5e32703960ba..e762daab5b01 100644
--- a/drivers/thermal/rockchip_thermal.c
+++ b/drivers/thermal/rockchip_thermal.c
@@ -1303,6 +1303,31 @@ static const struct rockchip_tsadc_chip rk3568_tsadc_data = {
 	},
 };
 
+static const struct rockchip_tsadc_chip rk3572_tsadc_data = {
+	/* center, gpu_npu, ddr, little_core, big_core */
+	.chn_offset = 0,
+	.chn_num = 5, /* five channels for tsadc */
+	.grf_required = false,
+	.tshut_mode = TSHUT_MODE_GPIO, /* default TSHUT via GPIO give PMIC */
+	.tshut_polarity = TSHUT_LOW_ACTIVE, /* default TSHUT LOW ACTIVE */
+	.tshut_temp = 95000,
+	.initialize = rk_tsadcv8_initialize,
+	.irq_ack = rk_tsadcv4_irq_ack,
+	.control = rk_tsadcv4_control,
+	.get_temp = rk_tsadcv4_get_temp,
+	.set_alarm_temp = rk_tsadcv3_alarm_temp,
+	.set_tshut_temp = rk_tsadcv3_tshut_temp,
+	.set_tshut_mode = rk_tsadcv4_tshut_mode,
+	.get_trim_code = rk_tsadcv2_get_trim_code,
+	.trim_slope = 923,
+	.table = {
+		.id = rk3588_code_table,
+		.length = ARRAY_SIZE(rk3588_code_table),
+		.data_mask = TSADCV4_DATA_MASK,
+		.mode = ADC_INCREMENT,
+	},
+};
+
 static const struct rockchip_tsadc_chip rk3576_tsadc_data = {
 	/* top, big_core, little_core, ddr, npu, gpu */
 	.chn_offset = 0,
@@ -1388,6 +1413,9 @@ static const struct of_device_id of_rockchip_thermal_match[] = {
 		.data = (void *)&rk3568_tsadc_data,
 	},
 	{
+		.compatible = "rockchip,rk3572-tsadc",
+		.data = &rk3572_tsadc_data,
+	}, {
 		.compatible = "rockchip,rk3576-tsadc",
 		.data = (void *)&rk3576_tsadc_data,
 	},

-- 
2.34.1


