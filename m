Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824305;
	b=ARMrdY4uyowMeuVTLT3zoC7q44jF5aMFkhoI55deAi4XoHpuojUefwAwrCBzzJg5x5Wg
	 pJkipNy17lRYjW39Gy87ZPCBQOy5KcsUTEmNb3WTs2bM+mdXm/ACOKIiTTvzUoRectxWx
	 /MLmCXrcQYkeg/YcVDIQ4X69N1g2lPiq/d/tJbr+bUagWXb1+icrkHJ1LF9D4TlViBYmc
	 jw5KOJ7dq4s/kgVtoO5LS2zM/BNWWypUWPyQavNPLEWzK/qXMpnSQu+ijKcAgFXuiQu8Z
	 v5YQC5dxsY0dKspKoDLk3ILcmVZzw5BfVxugj4jr770Tq2p/yefSVofBIVyLplAn/mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824305;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0wYkdFanUb47OZ3cPsggVCL548an+p4KRPDakgE0DI0=;
	b=AFVI4YqdlJS4t6auhk2SCFWLg1P0QKw9eu2NuKtVZ4E29qzFuV1vfAj4T31hIWoQGI3R
	 Jy2KiMP2mr6CQOLjtIaw1fBNK8UDp+IWDKCnaaI0ChnVID+xHsHG6PWMR09m6W7ws4LNz
	 GpvxzQpF2/TNWGORsICFx0orl+6nldB+I3THHMi1jgGwevcaRd0a8noBnOfkqVRGTP4Dr
	 wzJPCGuMxhXonnTXLtr62TE7xw1wsxVoR5Qn+XMkCO2hXquyP4xQl7z7xsmzlZtlLJ9/4
	 /c9VNgNTG3tZTzGTM4tuDm0o9bD+/WHoRc4ExJlzpa3y4E/W1yZuOoueZTPuhe83o5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9E32606A68E;
	Mon, 21 Dec 2026 03:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E32606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app2 (Coremail) with UTF8SMTP id IQEQrMCmbccmnyhr6KIMAA--.23860S2;
	Mon, 21 Dec 2026 11:38:14 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wDXsVYenyhr8BUUAA--.36542S5;
	Mon, 21 Dec 2026 11:38:13 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: briannorris@chromium.org,
	linux-pm@vger.kernel.org,
	srini@kernel.org,
	linux-arm-msm@vger.kernel.org,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cy_huang@richtek.com,
	rafael@kernel.org,
	ulfh@kernel.org,
	dianders@chromium.org,
	M202572300@hust.edu.cn,
	stable@vger.kernel.org
Subject: [PATCH v3 3/6] ASoC: codecs: wsa881x: Avoid dev_get_regmap() in runtime PM callbacks
Date: Mon, 21 Dec 2026 11:38:03 +0800
Message-Id: <20261221033806.102-4-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221033806.102-1-m202672221@hust.edu.cn>
References: <20261221033806.102-1-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMCmbccmnyhr6KIMAA--.23860S2
Authentication-Results: app2; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7WFW5Jw15Wry5Cr47Jw1rtFb_yoW8Aw1Dpa
	1kuayrtr4xXry0vr4Dtw1kZ3WFkrWfCF43Aw1xWw1F93s8Jw1kKFyrJFy0va1vyry5GF17
	XF1xta48AF1ayw7anT9S1TB71UUUUbUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUH0b7Iv0xC_Cr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4UJVW0owA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_JF
	0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26r
	4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r1q6r43Mx
	kIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I8I
	3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r
	4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAI
	cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0P73PUUUUU==
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

The release action installed by devm_pm_runtime_enable() can trigger
runtime suspend when it turns off autosuspend. By then
devres_release_all() has detached the regmap entry, so dev_get_regmap()
returns NULL and regcache_cache_only() dereferences it.

Use the regmap already stored in wsa881x_priv in both runtime PM
callbacks. Probe registers the runtime PM action after creating the
regmap, so runtime PM is disabled before the regmap is freed.

Fixes: ed43c917eaae ("ASoC: codecs: wsa881x: Disable runtime PM on unbind")
Cc: stable@vger.kernel.org
Suggested-by: Brian Norris <briannorris@chromium.org>
Link: https://lore.kernel.org/r/aybgBs8rC_Ipd5I4@google.com
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 sound/soc/codecs/wsa881x.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/wsa881x.c b/sound/soc/codecs/wsa881x.c
index d2599b142..b1ae67f36 100644
--- a/sound/soc/codecs/wsa881x.c
+++ b/sound/soc/codecs/wsa881x.c
@@ -1162,8 +1162,8 @@ static int wsa881x_probe(struct sdw_slave *pdev,
 
 static int wsa881x_runtime_suspend(struct device *dev)
 {
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
 	struct wsa881x_priv *wsa881x = dev_get_drvdata(dev);
+	struct regmap *regmap = wsa881x->regmap;
 
 	gpiod_set_value_cansleep(wsa881x->sd_n, 1);
 
@@ -1176,8 +1176,8 @@ static int wsa881x_runtime_suspend(struct device *dev)
 static int wsa881x_runtime_resume(struct device *dev)
 {
 	struct sdw_slave *slave = dev_to_sdw_dev(dev);
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
 	struct wsa881x_priv *wsa881x = dev_get_drvdata(dev);
+	struct regmap *regmap = wsa881x->regmap;
 	int ret;
 
 	gpiod_set_value_cansleep(wsa881x->sd_n, 0);

