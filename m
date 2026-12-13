Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150840;
	b=GLX61bMlX55lTJGP4mAYkrrD0262zyYKhMxgDMfEn70ARcCtLnAksAyZEMaY3pFxrEA+
	 M75h2rf1l09v+tXtzBkLkq2IRhKAFaxhsFLXeW1QnHZ/rWXIYrXjEkfyhkeMrH9PHvJrT
	 LEBRlcsst3fwB+KMJC9GyMQSgs8aQI4vV8dAdt76mSHDp6eRQ4HfPmPeINSOtXux9mSGP
	 YJBE+L5VwkvfByJEFf7I6cADKDVwoL738s0TL8VuBujWwznRuYmKayKS5uGevqaKzUTfT
	 ne0OQkjU7Sm76HyrJeEs+/buO68ObXSvvga9ZJzFRzh2Um4sEenMwVDtMRXLe+nvSSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qr9Rn/Qa+yfg/m935fajdtFiGFpX9S/TOO1ExpHfFjc=;
	b=jaFfWj8Hp+ioBGiT9KZsptGoKyRcih2Hb0STBW/O9LPSrmjxf9IH0DxEFIautkm1gV0+
	 A9xjEjvkh++hM6Q/1sUFDOr1sDOLRnLEWe/RqMT7MMtkBn29WFMO831INMwoLKliytjUZ
	 Qq518N6EUl00PsCbaDr3QjzOJScFgK6FirQ+ZPOZpWFA3OOQE5m7dMK4GyOQCOl052DpD
	 ncknSlrSKxP1QQoBSUtVFddytabzFN+v6YlmUg2Utdq5uy2uQSkr8bgBvuJXsA9HR/0qz
	 fs+gFLI5ts3HgAANGtbL/x3/ZV7oYbtEQN2welIGlil4a8ukg7pvbkRIFVbZGzBmUXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfJxW6fT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E5160722CE;
	Sun, 13 Dec 2026 08:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfJxW6fT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150840;
	b=uvwSRaIyvHzyT000FBJ/QFXCHdyOLuomoLVfwazDwDvw086nkCI16ThZnA+RkHrumoyz
	 7uL1NYVaygt71BicBVeHcSLw6gsa6TKHgtqDOtT0I/Fy8QyROTiTu34dNy0U/BW9TSbQZ
	 cF1EauiX0YiTK1jWh8IPKVkZRkyPtzghsTzluf3lKUg0VLGSYzxfc7b9I5PARPjh2nNwp
	 PwhRpETzcb1RsHr7RFiQoh3ye5pAxFUPoza9aaYOmPo/IELyD6PkBZ09MyQzIF18v6b2b
	 zbuCjL65696QCevj2tS2FbDU7aFFIgo845tXYuKHfYw0espIttFmlqjJw06YZxQLvEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150840;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qr9Rn/Qa+yfg/m935fajdtFiGFpX9S/TOO1ExpHfFjc=;
	b=T6O+/RMhNx4hER3teDXXg9QRSXwBFhSupJFFDjPTqSbnW/BUbUXG4HhJBnx3qZn6yxL+
	 3XvC33MGoEw2Abv+t9nzdgVxBWyWY9O2oBB5DGKlAy3LC/zx4deHxgC64Uo/d0j0LTVie
	 TWwXlGzaVVC9kZlDaIcN+BDVtwJUCvVpwFh02yejAqy47cSnhxfIkk5JyHv8LtHCjXZEK
	 K39n22g/y7TnUyI7PWlf7YnezO6UBHGgjfNvgVHKEvSTvM99KiSQXB9EsQzuoYv/qxsh+
	 vKxoIGMmLGecpdwscUOHxZseMRDQuMmzNJa/5GdgfeZKIH4z+CK1PUFiNQ9p3ayaVFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4D0C1F01567;
	Sun, 13 Dec 2026 08:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150840;
	bh=qr9Rn/Qa+yfg/m935fajdtFiGFpX9S/TOO1ExpHfFjc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NfJxW6fTqCgdU8iw+VBOrZ8CUKIwiX+Ygo8xWxtgN3ev3Q9mJfr590z0p7xlOPqVf
	 uBMKxgXIAIRAoleQKwec8V3XABJ1Zk0Rx+jjtgXwhq68RX2JXhlLu3skqxVHGPV5VP
	 jDark3hQiL0tV3CjDd6JVVq5Sqkf+9yiRYcQDH9l/rG2A5H+1nC4cuzG3Z/jWI105g
	 rHblG5JtmocBDSqpWytJNYWgQrUKpB3XhwDlYBb63VylVSJHsH9+seSC0segkIF+i0
	 CwvvGOzpsbOuI7HhJU/zvX9HM0US1nH6HUjPl8kh3Z3yt5VkBQnmjGCEbqGPNK2Cks
	 piGeucZvZ6XnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3248053313;
	Sun, 13 Dec 2026 08:33:59 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:00 +0530
Subject: [PATCH 4/5] thermal: mediatek: lvts: Support per controller RC
 calibration data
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
Message-Id: <20261213-aries-thermal-v1-4-0629a8ab2e4b@yahoo.com>
References: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
In-Reply-To: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Balsam CHIHI <bchihi@baylibre.com>, Laxman Dewangan <ldewangan@nvidia.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150837; l=3060;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=P+SKTPoEwFQrA6mE2z2UyUjYBtX0MI7AG9rjWzvIYU8=;
 b=tyNrbPvkOZymirrGEdP3MDdtd2rzSJZamMcb9LQMgPdT3bAzndFQenPiWp2KFFiHk+uRHNYnS
 VPWj3J6b95EDzt0IwbypXLeAbPwk6ArwG54YpHeKFBV6eDJum3hGxdM
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Besides the per sensor calibration values, the efuse of the MT6983 holds
a resistor-capacitor count for each controller, from which the
calibration of each of its sensors is derived along with the per sensor
resistor count.

Add optional efuse offsets for such a per controller value, and an
optional platform operation computing the calibration of a sensor from
both, which can also set its temperature factor.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/thermal/mediatek/lvts_thermal.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediatek/lvts_thermal.c
index 00ad9dc6159f..c3e41a7f58f6 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -126,6 +126,7 @@ struct lvts_sensor_data {
 
 struct lvts_ctrl_data {
 	struct lvts_sensor_data lvts_sensor[LVTS_SENSOR_MAX];
+	u8 rc_cal_offsets[LVTS_MAX_CAL_OFFSETS];
 	u8 valid_sensor_mask;
 	int offset;
 	enum lvts_msr_mode mode;
@@ -143,9 +144,13 @@ struct lvts_ctrl_data {
 			continue; \
 		else
 
+struct lvts_sensor;
+
 struct lvts_platform_ops {
 	int (*lvts_raw_to_temp)(u32 raw_temp, int temp_factor);
 	u32 (*lvts_temp_to_raw)(int temperature, int temp_factor);
+	u32 (*lvts_sensor_calibrate)(struct lvts_sensor *lvts_sensor,
+				     u32 calib, u32 rc_calib);
 };
 
 struct lvts_data {
@@ -154,6 +159,7 @@ struct lvts_data {
 	const u32 *conn_cmd;
 	const u32 *init_cmd;
 	int num_cal_offsets;
+	int num_rc_cal_offsets;
 	int num_lvts_ctrl;
 	int num_conn_cmd;
 	int num_init_cmd;
@@ -915,12 +921,28 @@ static int lvts_calibration_init(struct device *dev, struct lvts_ctrl *lvts_ctrl
 					size_t calib_len)
 {
 	const struct lvts_data *lvts_data = lvts_ctrl->lvts_data;
+	u32 rc_calib = 0;
 	int i, ret;
 	u32 gt;
 
 	/* A zero value for gt means that device has invalid efuse data */
 	gt = (((u32 *)efuse_calibration)[0] >> lvts_data->gt_calib_bit_offset) & 0xff;
 
+	/* Some controllers also have a resistor-capacitor count in the efuse */
+	if (lvts_data->num_rc_cal_offsets) {
+		struct lvts_sensor_data rc = { 0 };
+
+		memcpy(rc.cal_offsets, lvts_ctrl_data->rc_cal_offsets,
+		       sizeof(rc.cal_offsets));
+
+		ret = lvts_decode_sensor_calibration(&rc, efuse_calibration,
+						     calib_len,
+						     lvts_data->num_rc_cal_offsets,
+						     &rc_calib);
+		if (ret)
+			return ret;
+	}
+
 	lvts_for_each_valid_sensor(i, lvts_ctrl_data) {
 		const struct lvts_sensor_data *sensor =
 					&lvts_ctrl_data->lvts_sensor[i];
@@ -933,6 +955,10 @@ static int lvts_calibration_init(struct device *dev, struct lvts_ctrl *lvts_ctrl
 		if (ret)
 			return ret;
 
+		if (gt && lvts_data->ops->lvts_sensor_calibrate)
+			calib = lvts_data->ops->lvts_sensor_calibrate(&lvts_ctrl->sensors[i],
+								      calib, rc_calib);
+
 		if (gt) {
 			lvts_ctrl->calibration[i] = calib;
 			if (lvts_ctrl->lvts_data->msr_offset)

-- 
2.56.1


