Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251528;
	b=1002Yz+SwEpqXyoqOPDO2eiZ/ne3YV+qEDxh0DAujor2FAITkfLRE/kM5VWtehfQnvRl
	 NDAEm/CAixzRDkzjbjJqLhZn+2AyYL2Cyz4TD8JSZjueVA6HTT3ce3qkhhYRSX7znAQbb
	 J3bYtIy9r0Z+uEqkKmyE9oGIEPhjhiHsMCxRTsSfQ8K9hAaY5G/feE7I3NIr/AkJp3Q1D
	 /CkMD+/ARKcbj41uoiAegXCM9J3HPRyFNdXc4H5J3PGFi5EPYp2KQAySFMk12S0rWcEa0
	 YQW0THvLwwdLaxUdnx61XC/DBceikwuvyk9OilRiYL6+4g2J3aC2zjeH5t8zcoSLagg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251528;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=KTkPrGL8mStzGFZ4PWNKajnTX5Dl0xLVzxYXBT6khSk=;
	b=YacVxJyJiCFpfjRGmWJdqI6bSQjxWWTmzyjn71+7YrQGFezWEH01GBx2gv2KWr9b0uHa
	 crMJnvarkykYsPcIdDsAwbYha3ingYkXF3yihnWdCbTcb9FC0GnHtWguxNogFGxgHtCb5
	 OoPu+qOQ0Wd8kbWOpBRf0qEZmABV420FXkBVJzApt/gOE7hlYt2dSyVLemYVevc6Mg/OY
	 7s+G6yU8ggNmyD/uSUMcTOIzETCACPwrpq1ehEn790XZCb/OGJ+hwnFF1ld13MP8iVXVu
	 /zFidizMQddQGb+EwLtkzZoQNtpDjB58ctX5lRhpmkd+Fk9FQK75J+UvSpoDCeNpXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=YVEhEmKP;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFA9606A31A;
	Sat, 26 Dec 2026 02:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BFA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=YVEhEmKP
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DDFDB17803E;
	Sat, 26 Dec 2026 03:18:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798251526; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=KTkPrGL8mStzGFZ4PWNKajnTX5Dl0xLVzxYXBT6khSk=;
	b=YVEhEmKPnB8TPcyxHw2ClotwqMUd3w7iHvahroFGuJO8mviytWMkgZ2B1YjbGCFj9qRMGJ
	zJTNQ8X5bP7MlfLBh/Ng8+ctff/wIDe3xEou8pg/TNnllE88cZkxMF2lnV52GtT8eHwTB+
	KDZI8ypm7CSuGpZ2kVpY6HioRFOtIFPUXKblmq4MenwjHihS95bvDY/LbV1LUJoW1tiQK4
	5fVk1qtYXDn54K27AGx25uaznk+THSe14sQqUbEBZA/U02B98O2UpOi3VHZAcTAdug86IQ
	pwyLydPo6nCUjyV4yq6LWg9kA4XQbMYohUrYRJBnXv2XJmvboPcdRtogMgkGRQ==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Sebastian Reichel <sre@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Chris Morgan <macromorgan@hotmail.com>,
	linux-pm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] power: supply: axp20x_battery: Read the AXP717 charge current from its own register
Date: Sat, 26 Dec 2026 03:18:41 +0100
Message-ID: <20261226021841.451303-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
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
X-Last-TLS-Session-Version: TLSv1.3

At the end of probe, max_ccc is refreshed from the hardware with
axp20x_get_constant_charge_current(), which reads AXP20X_CHRG_CTRL1
(0x33) for every variant. On the AXP717 the charge current lives in
ICC_CHG_SET (0x62) and 0x33 reads 0, so max_ccc ends up 0.

From then on, constant_charge_current_max accepts only 0 and rejects every
other value with -EINVAL. Writing 0 to pause charging therefore leaves the
battery unable to charge until the driver probes again.

Add a per-variant get_ccc callback and use it in probe.

Tested on the TrimUI Smart Pro (DT limit 1 A, register 960 mA): 0,
960000 and 512000 are accepted and land in 0x62 (0x00/0x0f/0x08),
1024000 is rejected as above the limit, and an inline USB meter shows the
input current go from ~60 mA back to ~1.1 A when charging is resumed.

The code and this description were written with Claude Opus 5.5, an AI
coding assistant.

Fixes: 6625767049c2 ("power: supply: axp20x_battery: add support for AXP717")
Cc: stable@vger.kernel.org
Signed-off-by: Leonard Widler <leow149@lucidmail.xyz>
---
 drivers/power/supply/axp20x_battery.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply/axp20x_battery.c
index 4af1a209c..463ad3e23 100644
--- a/drivers/power/supply/axp20x_battery.c
+++ b/drivers/power/supply/axp20x_battery.c
@@ -100,6 +100,7 @@ struct axp_data {
 	unsigned int	ccc_mask;
 	bool		has_fg_valid;
 	const struct	power_supply_desc *bat_ps_desc;
+	int	(*get_ccc)(struct axp20x_batt_ps *batt, int *val);
 	int	(*get_max_voltage)(struct axp20x_batt_ps *batt, int *val);
 	int	(*set_max_voltage)(struct axp20x_batt_ps *batt, int val);
 	int	(*cfg_iio_chan)(struct platform_device *pdev,
@@ -1032,6 +1033,7 @@ static const struct axp_data axp209_data = {
 	.set_max_voltage = axp20x_battery_set_max_voltage,
 	.cfg_iio_chan = axp209_bat_cfg_iio_channels,
 	.set_bat_info = axp209_set_battery_info,
+	.get_ccc = axp20x_get_constant_charge_current,
 };
 
 static const struct axp_data axp221_data = {
@@ -1045,6 +1047,7 @@ static const struct axp_data axp221_data = {
 	.set_max_voltage = axp22x_battery_set_max_voltage,
 	.cfg_iio_chan = axp209_bat_cfg_iio_channels,
 	.set_bat_info = axp209_set_battery_info,
+	.get_ccc = axp20x_get_constant_charge_current,
 };
 
 static const struct axp_data axp717_data = {
@@ -1057,6 +1060,7 @@ static const struct axp_data axp717_data = {
 	.set_max_voltage = axp717_battery_set_max_voltage,
 	.cfg_iio_chan = axp717_bat_cfg_iio_channels,
 	.set_bat_info = axp717_set_battery_info,
+	.get_ccc = axp717_get_constant_charge_current,
 };
 
 static const struct axp_data axp813_data = {
@@ -1070,6 +1074,7 @@ static const struct axp_data axp813_data = {
 	.set_max_voltage = axp20x_battery_set_max_voltage,
 	.cfg_iio_chan = axp209_bat_cfg_iio_channels,
 	.set_bat_info = axp209_set_battery_info,
+	.get_ccc = axp20x_get_constant_charge_current,
 };
 
 static const struct of_device_id axp20x_battery_ps_id[] = {
@@ -1133,7 +1138,7 @@ static int axp20x_power_probe(struct platform_device *pdev)
 	 * Update max CCC to a valid value if battery info is present or set it
 	 * to current register value by default.
 	 */
-	axp20x_get_constant_charge_current(axp20x_batt, &axp20x_batt->max_ccc);
+	axp20x_batt->data->get_ccc(axp20x_batt, &axp20x_batt->max_ccc);
 
 	return 0;
 }

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

