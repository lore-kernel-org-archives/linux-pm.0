Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676795;
	b=4fyh3nFuyaClbqFzO1G0vDoS4mdpYXZXg0UcH7OM9k/HU0bwqKNV+/PPS+BnLwZ1fNUs
	 Thw1dF8qjzL55Mh7mSaSGahsKUa+3EBszrf6DnBnLl1sIp83Mf2ZD12OGckxIrsiSd9PP
	 Kljhxnweg9t/4le/KBU+zkdlsPutrECkuarQOjUQpoJalIPt9F4pXb0MfiwNlbkRjkWDG
	 e6PZH2LrYlaIb1jHkwhScJrYL8YeBPlV+euepcOYmvfAD9SWpFD8OktlUP2TYiLEaJ433
	 XOdJfnCsOJN0yhR4GXdhYOQoe7Ia245ZSCZzILZy/gVFkW0znjVh2awYe9ZKMfQel9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676795;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qIqFyLYaJFoxT31Y8SuBZAGpjXW0MNRQk/lVH5/RiKU=;
	b=2PGfgnCLVNEcOCkqGwnyknpEYr4boqFGYf5UXTAmToNAgMqzwkRopkbGmjiIEEkMlvw1
	 hCSvCPk+QmAj5gbqA4FhFA1hYXnyMst/lEVVCsJMRU7SRxCNA1KFs+xxIVDxrkkzpy6JA
	 I9yWAQvEt0bqhFFqNfX4pEbLHfGOBHdTnfTaE6xAWG4S5oxvMJOuSWB9wCcqTPZ9j7eHf
	 HWyZLt1k1xqckV+mSCHToJRXIgphlS6cYw31tJleIv77Fw5smeq3ZNb5hZlBevWQDUV6a
	 addj7DxKG46nb9qd8eWZtymqxdCAKVEnwiBsyiBtFPf7XZJ1Qfu9Um5O5Ser+RTD/fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Q1JO6xQP;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABA3606A337;
	Sat, 19 Dec 2026 10:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ABA3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=Q1JO6xQP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797676790; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=qIqFyLYaJFoxT31Y8SuBZAGpjXW0MNRQk/lVH5/RiKU=;
	b=Q1JO6xQP6TZByNsOWYrAtizFQTm8ybPt6x6Whks9GhtEYLC4RAtodsT2G474SLzvjMBxIOKE+QBtpBYoSzypOxzJZrE/xfAKf9wRXrr4YeyWC0oQjzejVzHkl56k7x+POxCoq7cLmLrD/zcZU6B+bZ+Owr900c0+FbcWVmoGRCM=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07506163|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.114464-0.000851376-0.884684;FP=8669815473242263026|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kRaZeor_1797676788;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRaZeor_1797676788 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 18:39:49 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] power: supply: bq256xx: do not use battery info that was never read
Date: Sat, 19 Dec 2026 18:39:48 +0800
Message-ID: <20261219103948.2786878-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

bq256xx_hw_init() falls back to the default currents when the battery
description is not available:

    ret = power_supply_get_battery_info(bq->charger, &bat_info);
    if (ret == -ENOMEM)
            return ret;

    if (ret) {
    dev_warn(bq->dev,
             "battery info missing, default values will be applied\n");

            bat_info->precharge_current_ua =
                    bq->chip_info->bq256xx_def_iprechg;
            ...

power_supply_get_battery_info() only assigns the output pointer on
success, so after any other error bat_info holds whatever was on the
stack of the caller. The fallback path writes through that pointer, and
the precharge and termination currents are read from it further down.

Keep the currents in local variables, initialised with the defaults, and
only release the description when one was actually obtained.

An earlier fix for this was posted by Yang Zi but could not be applied
because the mail client corrupted the patch whitespace, and no revised
version followed. Unlike that version, which made any error fail the
initialisation, this one keeps the driver's existing fallback to the
chip default values when the battery description is unavailable.

Link: https://lore.kernel.org/all/tencent_FEA132DE8F67C73343A948D94E5ED262F608@qq.com/
Fixes: 25fd330370ac ("power: supply_core: Pass pointer to battery info")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/power/supply/bq256xx_charger.c | 29 +++++++++++---------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/drivers/power/supply/bq256xx_charger.c b/drivers/power/supply/bq256xx_charger.c
index 4b1f81b1ed86..8331ee6a106d 100644
--- a/drivers/power/supply/bq256xx_charger.c
+++ b/drivers/power/supply/bq256xx_charger.c
@@ -1558,6 +1558,9 @@ static int bq256xx_hw_init(struct bq256xx_device *bq)
 {
 	struct power_supply_battery_info *bat_info;
 	int wd_reg_val = BQ256XX_WATCHDOG_DIS;
+	int prechg_ua = bq->chip_info->bq256xx_def_iprechg;
+	int iterm_ua = bq->chip_info->bq256xx_def_iterm;
+	bool have_bat_info = false;
 	int ret = 0;
 	int i;
 
@@ -1584,24 +1587,17 @@ static int bq256xx_hw_init(struct bq256xx_device *bq)
 	if (ret) {
 		dev_warn(bq->dev, "battery info missing, default values will be applied\n");
 
-		bat_info->constant_charge_current_max_ua =
-				bq->chip_info->bq256xx_def_ichg;
-
-		bat_info->constant_charge_voltage_max_uv =
-				bq->chip_info->bq256xx_def_vbatreg;
-
-		bat_info->precharge_current_ua =
-				bq->chip_info->bq256xx_def_iprechg;
-
-		bat_info->charge_term_current_ua =
-				bq->chip_info->bq256xx_def_iterm;
-
 		bq->init_data.ichg_max =
 				bq->chip_info->bq256xx_max_ichg;
 
 		bq->init_data.vbatreg_max =
 				bq->chip_info->bq256xx_max_vbatreg;
 	} else {
+		have_bat_info = true;
+
+		prechg_ua = bat_info->precharge_current_ua;
+		iterm_ua = bat_info->charge_term_current_ua;
+
 		bq->init_data.ichg_max =
 			bat_info->constant_charge_current_max_ua;
 
@@ -1622,8 +1618,7 @@ static int bq256xx_hw_init(struct bq256xx_device *bq)
 	if (ret)
 		return ret;
 
-	ret = bq->chip_info->bq256xx_set_iprechg(bq,
-				bat_info->precharge_current_ua);
+	ret = bq->chip_info->bq256xx_set_iprechg(bq, prechg_ua);
 	if (ret)
 		return ret;
 
@@ -1632,8 +1627,7 @@ static int bq256xx_hw_init(struct bq256xx_device *bq)
 	if (ret)
 		return ret;
 
-	ret = bq->chip_info->bq256xx_set_iterm(bq,
-				bat_info->charge_term_current_ua);
+	ret = bq->chip_info->bq256xx_set_iterm(bq, iterm_ua);
 	if (ret)
 		return ret;
 
@@ -1643,7 +1637,8 @@ static int bq256xx_hw_init(struct bq256xx_device *bq)
 			return ret;
 	}
 
-	power_supply_put_battery_info(bq->charger, bat_info);
+	if (have_bat_info)
+		power_supply_put_battery_info(bq->charger, bat_info);
 
 	return 0;
 }
-- 
2.50.1

