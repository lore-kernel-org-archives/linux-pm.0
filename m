Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798269943;
	b=mx4Yldks5lggnIZRtyZumRtwfKGqfJOsN8TnLDt2vO/lE82OuDawanJwsGXaBaGgibjF
	 Bw/Z9y2XoCrwF+fTqV9znLWnhcW8hvsbklLusm1T0IrQ4yQuUFTPbe9NudrPdYL2Tb7cT
	 vFo1l6nyJZsUgOFFQk7jj8OMUYdmO8ZBdFE+1hGYrkwRTPAUQXFgJbirRV2b+VeYd6/qb
	 hmnuy7LV0aURcb6rXDojgv+GnhXS/NGU2lakOlEd+8IhvObV+p47zKcmJR2KW7+p7DLZb
	 uw7G8Rh+KdZq5e6W/T/sJiIxPou3cYw7jSfIQXjOjmDtpRcT7VnepBP3w+ApsE62ngQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269943;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MAlG3+7UY19nBjNKaV2kIAIDWvsSi5a2ZlVbvMeHbiE=;
	b=UKN/PHVNYhaWDD+B8vuPDW6Iiwt/GbRuoi8eMP8trDsCOahKWByrHo80iYx2Vzxxb7RL
	 d8nmy/ukTdLt2X+n68yOQ5kdxsspRHXdFBKB3YUEqRF8VWxOkE60xxQGuQ7cJyPGR9OCE
	 a6tkXNll9B7aWxaFwIgkvLrzoo8trJ5kNFGvWT6XXReoBwhJ5oaL0KaaacVhlVxDet4Cd
	 sl7olAvELdvcL1OVVxAsnMaXixf6VUvAW7wmV8KmdcoDk8hbykRTMWrSJE3E+3lzn5uJN
	 kFmuXJT5sPSliudtR9J/iYMbA4UBNpFSn9sf8qE23ZMyWdOesCHHWxnJmCU41nAi1FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NrZA5mtw;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04064606A31A;
	Sat, 26 Dec 2026 07:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04064606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NrZA5mtw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=MA
	lG3+7UY19nBjNKaV2kIAIDWvsSi5a2ZlVbvMeHbiE=; b=NrZA5mtw7BJohkvaxI
	5787XkPGV4bFml0uA2aSM+sZKZ54cF64U93VkIWhHl2YNxTL7rtpAuNUSCwnjvrH
	uOocB1VOEKfHQxFqwTDrqSlUueOHH3T1Xp2n2k9VsQzz1/34T7tf2mdfQ9tcmC4r
	LiSN5fL4odC5sjjKB/TMxQoI4=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC3xC3jay9r78nNOA--.25182S2;
	Sat, 26 Dec 2026 15:25:24 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Andreas Kemnade <andreas@kemnade.info>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] power: supply: bd71828: fix uninitialized voltage value
Date: Sat, 26 Dec 2026 15:25:23 +0800
Message-ID: <20261226072524.35-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PigvCgC3xC3jay9r78nNOA--.25182S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtw1kZryrGrW3XFWkCFyfWFg_yoWkWFcEk3
	yxGa48KFs8Zw47CFs8Grn7Xr10g3Z3urZ2qFs2gwnxAF15Cw1kXr18Zas5Xr4DW3yfCrZ5
	AFs8tF1FkF1IgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8ebytUUUUU==
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gS6+Gsva+RwmQAA3K

bd71828_battery_get_property() assigns tmp to val->intval in the
POWER_SUPPLY_PROP_VOLTAGE_NOW case even when bd71828_get_vbat() returns an
error without writing the output parameter.  Store the value only when
the battery voltage read succeeds, matching the PRESENT case above.

Fixes: 5bff79dad20a ("power: supply: Add bd718(15/28/78) charger driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/power/supply/bd71828-power.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bd71828-power.c b/drivers/power/supply/bd71828-power.c
index cb8e3f5..41eda3b 100644
--- a/drivers/power/supply/bd71828-power.c
+++ b/drivers/power/supply/bd71828-power.c
@@ -562,7 +562,8 @@ static int bd71828_battery_get_property(struct power_supply *psy,
 		break;
 	case POWER_SUPPLY_PROP_VOLTAGE_NOW:
 		ret = bd71828_get_vbat(pwr, &tmp);
-		val->intval = tmp;
+		if (!ret)
+			val->intval = tmp;
 		break;
 	case POWER_SUPPLY_PROP_TECHNOLOGY:
 		val->intval = POWER_SUPPLY_TECHNOLOGY_LION;
-- 
2.53.0

