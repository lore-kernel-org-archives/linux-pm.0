Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751567;
	b=QXnQhHhHwV5RhviWDPAmELVdWhtQu8i/RMBVVN+Q0TZ2JyUT5NivWHhl5AUmPZv2nWOn
	 0YYHIRecmOw3aQza2pripFMhtA0SU93Er0mQyUh4ayS6Toi0Aq1WxtIrLtbbIQJHTe0s+
	 hwFdXrvjcCr22ML7BVT+fRMti16fx4NjE4J51frKsl/RutumILgRtJXGV7+2g/WtHN/Ky
	 mfvSSoGoTDOkpBZjdF26b2ZGk4H10WiN6VzVoO7q9Cw9+DyduppgEDpQYhPE958FI3Xqb
	 u/Dci8rZ1d7USWlRhEBLQlGJN6gHBsNatHZ0JA/7/99drj4h+NCYEYmQHQtJfIXVbVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ys1FhB8b8dI5sOODwTlgeetaweUZXm1oVJ26rVbdN1U=;
	b=GAYMYL6cyLSBqOpwvgYMY1aACyIL82IEW3Vb/Bty59HqMhoDIzNLIfjZkPotkHvxkSEN
	 mewvowkLbd0rTc9UlpLm5++qKIKeY0O8Ti3CIfLbb72xncK0ANlkR7gOK52ADVpDa/rXN
	 lSW8Ap3TtOTGT6+cZERcuKyGs/PbfOEds4p+MQ/51UwBR9sQQAzJhJliH5T0JShD662ke
	 fWA0b1AN9YsxZrvTLVJ6stU1FF39i2Jq8QNnXngQ1XXsXynsJFYPd5+IzWCefs2yFULht
	 ob5d4upTETsAptMipl5LViiE83GC75/N8KNx9LAdXXjghnhfB2ID7UD2Kt9FPbijiUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dq53kYmD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB51606A683;
	Thu, 31 Dec 2026 21:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dq53kYmD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64D1F1F000E1;
	Thu, 31 Dec 2026 21:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798751567;
	bh=ys1FhB8b8dI5sOODwTlgeetaweUZXm1oVJ26rVbdN1U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dq53kYmDnuiXFRVDQTVnTDd5qhWMBbkYBi02JXNeowdJcPz+X+K/Vr8oU4ec24xHi
	 6ZHsWzmUZ2YL5yb5yHT3SlhWGZ3gJycVKe5d/dJkAHPNVAJHNxgV8H8Y1kzKiZzJpQ
	 +CFpt04BVVFpaagZCpszWmK3g4dVY8G6lev7bYVIG3M8RjWL0xFlfXiVRxo46ZW2Lx
	 Urzb8PDFBYouQTmCAbynTrMEV6T/A+siyz0RPA196yFLIzLAN8QgM78zG68sd196Fj
	 Oyp+rU3HG41/8cR7yc4sMfvBsvso9/ald2wu9lOZSOXrbr5XhRAYHRfLYkVBkIkj8D
	 7vifbWHdWkqWg==
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 4/4] power: supply: lenovo_yoga_c630_battery: accept an absent battery
Date: Thu, 31 Dec 2026 16:12:40 -0500
Message-ID: <20261231211241.900903-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231211241.900903-1-sashal@kernel.org>
References: <20261231211241.900903-1-sashal@kernel.org>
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

When no battery is present, yoga_c630_psy_update_bat_info() returns the
value that it read from the EC's battery presence register. The probe
takes every return value but 0 as an error. If the EC sets any other
bit of that register, the probe fails, and neither the battery nor the
adapter supply is registered. The driver can handle an absent battery:
the supply then reports PRESENT as 0 and -ENODEV for everything else.

Return 0. Whether the EC of a C630 sets other bits in that register
when it has no battery is not known.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: db9cc848128e ("power: supply: lenovo_yoga_c630_battery: add Lenovo C630 driver")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/power/supply/lenovo_yoga_c630_battery.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/lenovo_yoga_c630_battery.c b/drivers/power/supply/lenovo_yoga_c630_battery.c
index c03fd259ed348..9d199a5f97504 100644
--- a/drivers/power/supply/lenovo_yoga_c630_battery.c
+++ b/drivers/power/supply/lenovo_yoga_c630_battery.c
@@ -81,7 +81,7 @@ static int yoga_c630_psy_update_bat_info(struct yoga_c630_psy *ecbat)
 		return val;
 	ecbat->bat_present = !!(val & LENOVO_EC_BAT_PRESENT_IS_PRESENT);
 	if (!ecbat->bat_present)
-		return val;
+		return 0;
 
 	val = yoga_c630_ec_read8(ec, LENOVO_EC_BAT_ATTRIBUTES);
 	if (val < 0)
-- 
2.53.0

