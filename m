Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585180;
	b=VtlA3oSOx+9cUV0SdU3j7Lqo66JOMbFHFE+YmWsCecFnY25KUBO11a9N74DVr7w47bi8
	 ruc1/WnSDaxC6Gcm8BqZxIOsRxCCptDudynQTMcUHskpIdZZTfVoj2NGgfkcOcT82bKlv
	 vGkkbVU4Mfl83Ti8zrHCzhhlKxB589PgoDf4FNNrF02Py8dA3V4S861MzxjtKL1USjTe0
	 srrOYrVSq5cXnDBZNu5s2fYvivTJ9AETq3qbfaM3xppLaqhzfzPR+eIP5lshfgCWSjbqV
	 nBaUZk9vORzESRlmMP832r54Nu/MpZj2nvvKCJe21/BSuSGBS4typRqVYSohbd5N7GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585180;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nMW0RVVxn3cGsGkFz/lchAcd+nHZEu4xrmjgcGFSceQ=;
	b=EfSCPbm6QwW2ZUsADpG5qkvsJzenXTcDpp9B7tFmlO2xZgY8SkcfMeDUWPY7ejb1Yb1e
	 FNd5/0sZpj9tixmG9FDTE1O4EmtY66/NGqkXFViPrZzL8QU1qEEe89pWa9AO9EuijMjZE
	 g5j84A0uY56AAx3N9R6yCTaMebXD6eeh/mTT0Blu6eJpHzxA/w5Y4nf2YOoHRlseEIo4H
	 shbWdTcUA3AtgKENN93iIcfOhgJYSFGEO0yWTP7a1RqcirACpVb1E5Q2WUTZaUUngt++v
	 p63z7KBULZabOwuCkGxNNbOFUW5HJzu9cdipsQhxATBg2iPGreKi0uyqv4TlM4ZIYfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h7/Vx2sR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEE8606A32D;
	Fri, 18 Dec 2026 09:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7/Vx2sR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797585180;
	b=b/JkP7nvo/D2+DOgHKpd2erFMEzG3xW9l2EZqMsKWLa/g6m98IV3T6YSCjHA8F5DqudB
	 Mlq06ehK8AnDZY27DQBAOSJg2OYTQYxM4Y4bxahx70BCNf3l3rOC3tP328lwDOF2lNhL8
	 zbp77oQW3AKF2sMQQGhPoDggurs/I/kdSW5o69a8Fb7YNObRAUBlhLfxkEDNvHFqGWakc
	 PegXLKgYxfRqEI2/FO9SM+usV/vmycCXZrebX0e36FNrEIY2yMcZAcCNuapFUT691G/RX
	 W/EbckB7Fpn+A4RyT88qXmwD+O8JO6v7EETrm2HYWgCHsBTdvg3BML89a161TEhwFZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797585180;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nMW0RVVxn3cGsGkFz/lchAcd+nHZEu4xrmjgcGFSceQ=;
	b=Nmv+y8DhtgJPPpOJEDcmYImq1aqFU/lzobK2yRpH6/bqthZyUKbhTXpbpT4g8wngkXWV
	 9sQejJHMASilslKewUScNIf30pKgIbnYiTajEWASNZM7tBd/ZC9o0xuxQgfvmi7amDw3G
	 f1rQDJOjthz2f5jYMJcPJHXMfd4+MwBRr04VVR5+35QoxIoPIlyZsChP1Eiw5V9g4edsR
	 ZPjjeBd8mufDhbe+gCpsJEIklHUM14ETaYl27NM/gj3uYzthTgZD81f14LVfo0rIFKEMT
	 4awpA245ZWk17UXQ6iJIWnoppzHsSmUGhB8PuNIZoyjB8giCRoOJ1Bq6DKE81f5zAyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E96F31F000DC;
	Fri, 18 Dec 2026 09:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585180;
	bh=nMW0RVVxn3cGsGkFz/lchAcd+nHZEu4xrmjgcGFSceQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h7/Vx2sR/r82CdNzUqLpXj/4GJT73BZ34lpf28u6MDLFMjQ1S+jBGA0/DafCPO2Vm
	 g529lkX0M4U/hvDV6RtB4ymq1d6VhODkiMX6ZM5V2Co2cK82W3zQsrlQj1appreH/b
	 zv5aXdqnD4aTnrTuAmDETwS9S/QKNdSKp5hrYivu8kfH/PFK9ewtBuRfhXHVFjt9TO
	 FjgVRFM335qFszvZvI91spAlJVzWbp84NrTtM/ZKFc/+aMIysmeoWQxVdsB0KN+u19
	 15lTIpFUlQDQYI3bYYVMUVVdwhVd0XSAWKBSPfvUiq/PQWHsK33cUfrCqkQPndVE9c
	 wATUadmfDTNZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77DD6528CC;
	Fri, 18 Dec 2026 09:12:58 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 17:12:24 +0800
Subject: [PATCH v3 3/4] opp: Use indexed lookup for multi-clock OPP
 consumers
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
Message-Id: <20261218-opp_core-v3-3-5ec89ca51b4a@amlogic.com>
References: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
In-Reply-To: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585176; l=2249;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=zuxMR3KUbETyPEijq+0OGgeEd0TGRY23ipXovOaWm7U=;
 b=pUyGVhGgSGrP70aOHc2+GjKaf5qjcwaT2kDFksAnQx+2VJL+FhllkA1GWsaxtcrsEgzEPdJRr
 n24pfukbrbkADbU9qfM920J/jyZ4VU1Eh+xZoFQ6tP7pGtIfBm8QK3k
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Chuan Liu <chuan.liu@amlogic.com>

The CPUFreq frequency table and Energy Model helpers use
dev_pm_opp_find_freq_ceil() to look up OPPs. That API intentionally
retains its single-clock semantics.

Use dev_pm_opp_find_freq_ceil_indexed() with clock index 0 when the
OPP table contains multiple clocks. Keep the existing lookup for
single-clock tables.

This allows CPUFreq table initialization and Energy Model registration
to work with multi-clock OPP tables without changing the semantics of
the non-indexed OPP lookup API.

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
 drivers/opp/cpu.c | 2 +-
 drivers/opp/of.c  | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/opp/cpu.c b/drivers/opp/cpu.c
index 0ea69c5c5001..875b7933819e 100644
--- a/drivers/opp/cpu.c
+++ b/drivers/opp/cpu.c
@@ -58,7 +58,7 @@ int dev_pm_opp_init_cpufreq_table(struct device *dev,
 	for (i = 0, rate = 0; i < max_opps; i++, rate++) {
 		/* find next rate */
 		struct dev_pm_opp *opp __free(put_opp) =
-			dev_pm_opp_find_freq_ceil(dev, &rate);
+			dev_pm_opp_find_freq_ceil_indexed(dev, &rate, 0);
 
 		if (IS_ERR(opp)) {
 			ret = PTR_ERR(opp);
diff --git a/drivers/opp/of.c b/drivers/opp/of.c
index ea9380079578..84de80be87c4 100644
--- a/drivers/opp/of.c
+++ b/drivers/opp/of.c
@@ -1442,7 +1442,7 @@ _get_dt_power(struct device *dev, unsigned long *uW, unsigned long *kHz)
 	opp_freq = *kHz * 1000;
 
 	struct dev_pm_opp *opp __free(put_opp) =
-		dev_pm_opp_find_freq_ceil(dev, &opp_freq);
+		dev_pm_opp_find_freq_ceil_indexed(dev, &opp_freq, 0);
 
 	if (IS_ERR(opp))
 		return -EINVAL;
@@ -1495,7 +1495,7 @@ int dev_pm_opp_calc_power(struct device *dev, unsigned long *uW,
 	Hz = *kHz * 1000;
 
 	struct dev_pm_opp *opp __free(put_opp) =
-		dev_pm_opp_find_freq_ceil(dev, &Hz);
+		dev_pm_opp_find_freq_ceil_indexed(dev, &Hz, 0);
 
 	if (IS_ERR(opp))
 		return -EINVAL;
@@ -1521,7 +1521,7 @@ static bool _of_has_opp_microwatt_property(struct device *dev)
 
 	/* Check if at least one OPP has needed property */
 	struct dev_pm_opp *opp __free(put_opp) =
-		dev_pm_opp_find_freq_ceil(dev, &freq);
+		dev_pm_opp_find_freq_ceil_indexed(dev, &freq, 0);
 
 	if (IS_ERR(opp))
 		return false;

-- 
2.42.0


