Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839317;
	b=B1RPns4hF5AjOvnaSa8FwW5kk6ec5B8ZLVS6oy9LMkKQaUBR0xVxWeFhcgqkPtOs4AYu
	 nWiamwtW6faX49zVLQ8bLdDnJs6FqgzvRprsDJNxHwioAoTBcMbg0sZaiNvvkBISRzoNV
	 tqOVLStutVcghsP7uG+DZNnzV44xhqUgKBqMgSttYfj0dsKpzS8BmRTKtXleOSy7mCs/9
	 GJiYTmzM/wbKuSnWH+kUFPN22fvt35/46xWsIU9Gq8XCwmtB3NvmrD7Y4MhQvdubZphmh
	 AP2pMAgmF8ZxYmhdW01OG/6J5bVRaAgGnFXNr5hVs/lOCwRgVqLp02mGaRkULNUbrvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G9gnOCVlvDy9+d1ogtF87aMlDicMxKZw3VhtpQ8eSAI=;
	b=mR6+iKsN4ygNSDqjGAhPtjUrYZWwAtcLLMrrmKPKUxM784X2CiyTR28IcLImp34woBSC
	 YP+ttmfrBop8ms7iH0NYMNEntC+/RDFBZFmP1REK9+yWQaW70IAdhODB85uGUVSbnwc85
	 WqfCnXUdu4/58PcmWCVf5OU3pdhLAP4C1x39gH7L1vgQ5eUXDNPTiOSaJHWbzCNZjrKUr
	 KpQd4DJWHkzlJVupK/qcnNVarOKAtsdiK39T3/qocauknzj3eIJBpbxqy/D3eYCxLuuMB
	 bvXIze1JG9O833kZb1bfANG2j5LfJVcdJnAPhf5Ix1rcrZTH+fhQZQnKuoxzGxNUpvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKiyKNv8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3A7606A68B;
	Mon, 21 Dec 2026 07:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oKiyKNv8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839316;
	b=1q5C147z2ieo8GnT64bCPA0njlZp8SJddQ89MkjFzldN2HJ760ZUzkQP8I+zLNynnxER
	 YVFErt/mSbRHCE7ewHqdYgE8ZcQXf9OzfjExACPh18dH5qWxX++IRRzjs5IHXQRDnrV2C
	 UZ6S7x7cyLdTLriDnFOUXPdTXtRr2uPPyP591/p3DHUUer7/T/2qLQWB3TnCdAf8x6bgz
	 DAWN1gkxo7njBWJIbcnHcRAfu3WXEXu6SAKvfK2cKsesq37u/49sAZCgvK6m/OJqa9vOO
	 ShG3EL9Fb8L6K6igPD9rPlq5qS9iR/FmSaieJysHmJ7IYsRIandShXHy/vzLN3/wZDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839316;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G9gnOCVlvDy9+d1ogtF87aMlDicMxKZw3VhtpQ8eSAI=;
	b=E74ApI9XYQgrK3gWfJw7iYpfC8lbVAgYtNfjt0eF8peIHuvfGkCiYd1Sbh3Ldh1IZfbN
	 TdbZGXPisImRYu+Q1bC0c/7p62o44ITJ5NNwhMpAQxeWzysPtQpxVLH4EyDLazWCZO76x
	 8Goyp1kV5/I0Oj/YFCpJP5UbipBmMJhIva6DrAJeg0bWgkVc8Q8FyMRGtqWqo+rPmtXmy
	 kqVMt+1bNZWzL3iiypXVpjvSe50YSAVJK7NxNIuzFlwlByqHlwND1QBdyhOzXN4/a9SeU
	 v08Tx8D2VisIrWk6mNdyWp+N5lmQN96mhRcRHeVdnIFjM9uebKCQceylFY7PRRJrl7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FF5A1F000D9;
	Mon, 21 Dec 2026 07:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839316;
	bh=G9gnOCVlvDy9+d1ogtF87aMlDicMxKZw3VhtpQ8eSAI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oKiyKNv8UCqcviYjfLqr86iUQJ1LKTmjCkkHqaNjy1IZF2/6add43WL/I/y4ZejTs
	 S83/sFEe7t14wtO/XoRFjpcIg5JnyeBQf5g3/Vn3s8/jNw5/SONTJ2Sa4wvROZPkYo
	 I0cofLli9q1Ho/cvFwftkCeWBpKFrquvLwXfC2SVEQN8AVJiaK/O1zS5TXpZwM7OOv
	 6PVO1xeStfKCfS0ynHrCsdnejO7x4meqk/qLzaOfDMfA9MfrnbZXVbKaRZaC5B1mga
	 RNTDoSkHQiMV/xpguYyNBiXnkPoZUoEpWXvj9y2wnkLlS0CCKRNhoC3OuQFySLNnVf
	 sGdD3M6nsEsRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D42895603E;
	Mon, 21 Dec 2026 07:48:35 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:48:27 +0000
Subject: [PATCH 3/5] power: supply: max17042_battery: Report the Age
 register as state_of_health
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
Message-Id: <20261221-b4-max17042-v1-3-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
In-Reply-To: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, 
 Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839314; l=2083;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=EIq5UQvzaPKsv3HgjEpOAqTWbkMO9YLFevva1Pct6Z4=;
 b=Y5/nvvI9KHqIEoXTeQFIeyQ1uCwlHfvBPgADBVH5k50/XEKk5XWAAR9hsPQAp05hGRzdmcUsy
 SJVnDjavUFnAldtDDnbfdo1xwbWAlPBUrwcqK5KeVH8oX03wakC4EDB
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The Age register (0x07) holds the gauge's estimate of cell health:
FullCapNom as a percentage of DesignCap, 1/256 % per LSB. The driver
does not expose it, and userspace cannot derive it: charge_full is
FullCAP, which is compensated for temperature and load and can exceed
the design capacity.

On a Samsung Galaxy Tab S7+ (MAX77705 gauge, handled as a MAX17047), Age
read 0x5eba (94.73 %) and FullCapNom/DesignCap was 8892/9385 mAh
(94.75 %). The vendor firmware reported 94 % health. charge_full /
charge_full_design was 101.7 %.

Report Age in whole percent as POWER_SUPPLY_PROP_STATE_OF_HEALTH. List
it before the current properties, which must stay last in the array for
gauges without current sensing.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/power/supply/max17042_battery.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supply/max17042_battery.c
index 3acf09b3e298..fd67fcd2b6e2 100644
--- a/drivers/power/supply/max17042_battery.c
+++ b/drivers/power/supply/max17042_battery.c
@@ -111,6 +111,7 @@ static enum power_supply_property max17042_battery_props[] = {
 	POWER_SUPPLY_PROP_CAPACITY,
 	POWER_SUPPLY_PROP_CHARGE_FULL_DESIGN,
 	POWER_SUPPLY_PROP_CHARGE_FULL,
+	POWER_SUPPLY_PROP_STATE_OF_HEALTH,
 	POWER_SUPPLY_PROP_CHARGE_NOW,
 	POWER_SUPPLY_PROP_CHARGE_COUNTER,
 	POWER_SUPPLY_PROP_CHARGE_TERM_CURRENT,
@@ -392,6 +393,14 @@ static int max17042_get_property(struct power_supply *psy,
 		do_div(data64, chip->r_sns);
 		val->intval = data64;
 		break;
+	case POWER_SUPPLY_PROP_STATE_OF_HEALTH:
+		/* Age is a percentage, 1/256 % per LSB. */
+		ret = regmap_read(map, MAX17042_Age, &data);
+		if (ret < 0)
+			return ret;
+
+		val->intval = data >> 8;
+		break;
 	case POWER_SUPPLY_PROP_CHARGE_NOW:
 		ret = regmap_read(map, MAX17042_RepCap, &data);
 		if (ret < 0)

-- 
2.56.1


