Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839316;
	b=ffOkCGsFP6yK/NTHAB69Chy2wfl3/nBqu+kJRSuOcRhqTCQ+BhxdXEI2YApve5nkhEDx
	 6+j7HA937otnpZjYVVweFIAfFu/fxGge3TRkRUITSEIp+kBk+u22EEGBjdzwh2UmWAo1t
	 R1XjV+z6y7n/N/fw9bspHdHpULD5LMsC5DAExPOmRUzv0WL3yfJEMytxFUYTiOse9Suuk
	 61Eb+o1oyJ3h2KjsTFpU/dY/+L/R5wbcTRwFcxssPrASZb5asVlTZrB0hoPauda83vLWp
	 sHxIStPgpoCEYoJ5EELnyn4DcbYe3VGsmNLV7TrmCO9Y0BCHZIL5jM1vpLGAUz3shSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839316;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fsHvw2NWwof5JntM3MHTteuZ0XoiIdXhGNIORlt+vnQ=;
	b=xxCEbmqggdYGg6kzP1tInd8P8q+KqoQd26IkZslz4h3G6RF7Me3dx9QpLcFWm4Mtwhkg
	 5tKgoZG+Ld8FIFioSb8f9hEpmWxO5jc8sBViWl3A6nt7+B29bgTjm1h6NKkta8gLBv5Cg
	 7/W2Knf7QrvoftWbGTMYLCb8XlS8dilIk1sUPof0BVpDc8rKLaQcqyhDIPQJ7KKKdqMBq
	 8YirqJwPQfSHD4qxeDegI63v/FCow5GPW/RJdXnwdkcMIbpGwbTDDKsbHF8ZkAJ7iUREX
	 xF1M3dqFgVPs9GGfAFwu+j3fWkDMTlRDqR2oYPrsakVlRbEq33rkN/NHJyQl7J+zipQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIt520Ne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB62606A33A;
	Mon, 21 Dec 2026 07:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIt520Ne
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839316;
	b=lSqam04jCafS5CU8t/72Nfn7jy/p1+DWiLIdQnn4q1AEKrzs5pOn2eZbzyXTc24KRkpP
	 EkdV1NEyUbhvQquVt/6tJxnH3czKP3WSTlLpXfo40mE8AdI49CpXMabBVKlkmps5KecSS
	 7z00MSKoLwcwaDB+PFv/CdJpc30s4mE02zqS1nAxRNX0focUwcXHQc285OFHYooqOv7zE
	 usiu979cAyGkL7VC6W2CcGlIGL2whp72sMyLcAWbhbJEQFMnYTyVEGmGEud75xyST8toz
	 HpzO0st81b66m9ErHWp0AXnAO8Tg/mFUS16BrT25ejne9DrflpoQXFHrtYd8+qisBZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839316;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fsHvw2NWwof5JntM3MHTteuZ0XoiIdXhGNIORlt+vnQ=;
	b=jDZrb1vy9fg+3YKZMBLkfT5jO2zGuBFO53W8l0kMBZS03bb937pnhFaI0ICv744HefwX
	 m5fd3EGdDBZ//0O4BFh1dOj17U4iy+62pJly1zydOXY9maV7NVMY5ET5fjfLUpetpBfSI
	 zNbqOVFTKL/xyQ6S+AAMg269hHNTH7BkWDJJb6BSEwiqmQmbmOs3PseGu+dmNfkR7sRkd
	 XPGv7Ep+1f9Uws5gQU8T/lYJ6zLe3gHqleue832OLr0FncglC4k6yYv97S9iyX5JkOiND
	 1cTMHBu7sCZ2qQkPUzof+J674egUxL+fqd/MRC6iySd7qyCWgzwKhPdQE/Rnv3y67IQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 10CB51F000DB;
	Mon, 21 Dec 2026 07:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839316;
	bh=fsHvw2NWwof5JntM3MHTteuZ0XoiIdXhGNIORlt+vnQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aIt520Ne1I+62B8zmKjmRHMpRuyCc6yAL4z3jvmTWp/pdLIz97omS7t/3LhV6Q0CH
	 TFNzpowt2bgc1Vhxba3e862Aq5iaDIEcFOkR9+B6RyI1mePL89RnhxNhNRIiO9lTeU
	 7DeQqKMMEsO9Ugj0bFcJ48DSAlR9Ypcu2vRKPYxudhRN2sHACuCOET4Zt03FClp5S+
	 aEJiN6phZTI2ejqh0W4dqK/yWgami8XbT3I1NlY4D+sBnjChGJx7vqPH4W25DFlzEw
	 wO0aMe0MMOAeu4tN5VD1gnZbQIvyVMHXlS4ywK9gBV775nMqRMHnaVxHqrBiyrhomG
	 UhpGjlZ1NUWUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95D165603A;
	Mon, 21 Dec 2026 07:48:35 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:48:26 +0000
Subject: [PATCH 2/5] power: supply: max17042_battery: Report cycle_count in
 full cycles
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
Message-Id: <20261221-b4-max17042-v1-2-90ae61a26cc5@enser.io>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839314; l=1577;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=CKdKw5E4tctdziWKgoiXqh0paCB7wygD/V8MAL9/e+w=;
 b=Cs8C7OTB5qu4awe6t7NrXXp+TY2iLUcbarI6FlzTECVNE7kQmi1LQXsKj+EHnJxKcDlAW3ZA9
 TqTQCYopaVXBHbuXkF9N1bBtQgGBnTdp8HW4BuGeBpfvCZ8voF/I9RV
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The Cycles register (0x17) counts in percent of a full cycle: one full
charge plus one full discharge adds 100 (1 % per LSB in the MAX17042
and MAX17047 datasheets). The driver reports the raw register, but the
cycle_count ABI is in whole cycles, so userspace reads a count 100
times too high.

On a Samsung Galaxy Tab S7+ (MAX77705 gauge, handled as a MAX17047),
the register rose from 30 to 89 between 2026-11-02 and 2026-11-05, one
LSB for every 2 % the state of charge moved. Over the same time, the
gauge's own current, integrated, came to about 0.65 cycles of the
9385 mAh design capacity.

Report the register divided by 100. A pack with less than one full
cycle reads 0.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/power/supply/max17042_battery.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supply/max17042_battery.c
index 71f2e82833fb..3acf09b3e298 100644
--- a/drivers/power/supply/max17042_battery.c
+++ b/drivers/power/supply/max17042_battery.c
@@ -310,7 +310,8 @@ static int max17042_get_property(struct power_supply *psy,
 		if (ret < 0)
 			return ret;
 
-		val->intval = data;
+		/* Cycles counts in percent of a full cycle. */
+		val->intval = data / 100;
 		break;
 	case POWER_SUPPLY_PROP_VOLTAGE_MAX:
 		ret = regmap_read(map, MAX17042_MinMaxVolt, &data);

-- 
2.56.1


