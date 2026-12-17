Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512668;
	b=Uuok+QvNnY7lTOPn71KKz/TFDx43oiBjK0MTGFGelCakJJs1m+VJ2Xta4hyZXiABPxHP
	 l1Jyi3UHQK7TUaR4nQUxoKEOa13BxmSGcsh90kf3bIGhXB7h+kMOgS4fRWzjQ467kzaWn
	 Hmm+DKlB4sdUGJ65851/sE4biIKlSyIMwDXl13n4J4tNvcKPVcB76mqI3OyTefTfYd94T
	 1qeCcDvGcNIkmcDXrQ7MYqrzg4hv3HYFLz1blIwDNL9oO2oiFvWW6tL9b4fJ4oJ+jzHGN
	 R/kxHqYaBQx8rngsvOlspHM4T7gdbtA9bLG6YhBHnziPTmC4orZXFfHiPTz6ujfIBVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wol7hVLGw4p7K63jnn9Sk2MLT+gF5fjbWS20nlHS3Tg=;
	b=AJOM66p82V4q4Viut5wpYaejwfJReA9Vl8MwPIPzBcSseRySaXwv1iD5RSYg5FXh3Yff
	 Vzu+HV53BsChByqckm5hXI7Av1ujjTsA22xiPnN6zqn05lYAXoXTNoxPsrqfsPQ9SElDb
	 34zwTp6PjEEg23nQBTrraoKFippRHiRiCymORhZ6gxAh2koC4yQoA6t6QaDaPV4zoOX5E
	 lHEu+VafqPhEqI40k2lzpyd7Q6PbXiGZuTPEybyHfX1Nv32o/MMuXwSEPa4JMpT4z+wC3
	 azeoC6ReiJmSzBj9UvK9gYu/36mReR9YPkStHOI4my3weW9CHbKPbB+kd5rLepAievw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idOAJRv7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C5C606A33F
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 13:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idOAJRv7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EC191F01568;
	Thu, 17 Dec 2026 13:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512667;
	bh=wol7hVLGw4p7K63jnn9Sk2MLT+gF5fjbWS20nlHS3Tg=;
	h=From:To:Cc:Subject:Date;
	b=idOAJRv7iskZIE4JCQVipGOBT0zLbM8gjwXactKgSBFUeAt5PeBfMCVYUv/HYegVU
	 5grGjcqA4oZnVgDQw7Z/HQKxR2nbzVHuAU3drazHCbMysZSmJnCWLS46ydgIv/d41v
	 9loz/ZBoKTWbGtgt+4BT3r6YBgW7ZmKr7Df5qG9tw3/jjFbbPeEwsc9MKHYBwXlhtg
	 xIbnVOKEVeF4vwJOX4PlbZORncysdkuU+CnlsQKtAHl+9gVAR5ZUja1nAXvKiXEm3w
	 B9cgMvKGbRdI4yJGhY+cJuoHHxFYvUgR0AxJ3jNSTwvJqYg4arH6DN6eioukEqgeNa
	 8zodB09UGfqgw==
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Hang Nan <2122295973@qq.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 1/2] power: supply: cpcap-battery: read the battery status without epc_sem
Date: Thu, 17 Dec 2026 08:04:24 -0500
Message-ID: <20261217130425.2741745-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

On Droid 4 and other Mapphone devices, a charger event that races with
an unbind or module unload of cpcap-battery hangs both the charger work
and the task doing the unbind or unload.

cpcap-charger lists the battery as its supplicant, so each
power_supply_changed() on the charger runs
cpcap_battery_external_power_changed() with the battery's epc_sem held
for read. The callback then reads the battery status through
power_supply_get_property(), which takes the same epc_sem for read
again. If power_supply_unregister() has queued for the write side in
between, the second down_read() waits behind the writer, and the
writer waits for the first reader: both tasks hang. With lockdep
enabled, the first charger event prints "possible recursive locking
detected".

Read the status with power_supply_get_property_direct(), which is meant
for a supply reading its own properties from a callback.

Found with slockdep.

Fixes: 9f7f7a859451 ("power_supply: serialize property access with unregister")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/power/supply/cpcap-battery.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/cpcap-battery.c b/drivers/power/supply/cpcap-battery.c
index da214b37aa543..2d9b30cf5285a 100644
--- a/drivers/power/supply/cpcap-battery.c
+++ b/drivers/power/supply/cpcap-battery.c
@@ -637,7 +637,7 @@ static void cpcap_battery_external_power_changed(struct power_supply *psy)
 {
 	union power_supply_propval prop;
 
-	power_supply_get_property(psy, POWER_SUPPLY_PROP_STATUS, &prop);
+	power_supply_get_property_direct(psy, POWER_SUPPLY_PROP_STATUS, &prop);
 }
 
 static enum power_supply_property cpcap_battery_props[] = {
-- 
2.53.0

