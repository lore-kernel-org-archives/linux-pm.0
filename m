Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824300;
	b=EYpONvd04nBRSs5hgzzESgUkF8VXP/67vEF1ZK9C2Z4HbUdk4Lhv6+tYtYS/SKfcIymF
	 4/Oa1Oze8x3RGR364Oxp7JQDZ+/yOvuHBIks0rBOOIzM9MqjSJchQfSDSE1TXdAWF0a/N
	 Qt8PD7h57WvbH9zOnkW6MiYz9ILxMNzpD1aVKQ2YPelLR5ez2dJ01GySJ9PlmiBSu3mIf
	 2zh4XRNfXR0+60H6Sg8CHqlPXqX45x7KSSTOGRaVI4ocySq6vwIJs/cGYW5Uf5ziA4F23
	 lm1p5f/KVf6RHq9sxgWEyl2swcKcavXKiVnJQcbVJwf0SA3etvWDQey+Gp3rIW1D9XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824300;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=z0rTUQOQEC02lrVEcuEEDhXqsBnFKwNiJpL5cIFVRlI=;
	b=Aci7ygHk+dHeyT9qv4rV6uEOMIs0N9Sr5fm+l+9zxi0lG5Ey1g/ateVGHIVeM7OFn2Xk
	 Juy+GkD/+ZwXOnAnznNw2d98ZHLV1wQMcg0HGVPd02+Xdun9FlcI6wWUXoLe9mqLtVaff
	 FxQWyVDto33DIbd7XJNsFojgvnt4YZ2/h1O7BT0rcxJgjaeHkvxTZ8cUbXp8+CsV3g2Ih
	 j/9Um6MX0C8kROwPTSs9lqqqeHXJ8rghmyR+CG8u2LbaJbOiZ+WnjVWVXJWWxV71puft3
	 mHswElLDsLQpzs4BUCJR0l6Ny+q9WKsJdd5AoXsIYUBH4mhz0Zd9CdssVibnX0JkAjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9B18606A33B;
	Mon, 21 Dec 2026 03:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B18606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMCGbkgnnyhrl2YyAA--.6660S2;
	Mon, 21 Dec 2026 11:38:15 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wDXsVYenyhr8BUUAA--.36542S7;
	Mon, 21 Dec 2026 11:38:14 +0800 (CST)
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
Subject: [PATCH v3 5/6] ASoC: codecs: rtq9124: Avoid dev_get_regmap() in runtime PM callbacks
Date: Mon, 21 Dec 2026 11:38:05 +0800
Message-Id: <20261221033806.102-6-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMCGbkgnnyhrl2YyAA--.6660S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Ar43Zrykury7tF17CFykZrb_yoW8KFy3pw
	45uF4UKr47Wr18Cr4Dtr1qv3WrK34xJr4fC3W8C3sYvwnxtFyUKF95JFW2va4q9rW5WFZr
	J3Wvy348tF4UKa7anT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUH0b7Iv0xC_tr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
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
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r
	4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAI
	cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0pbytUUUUU==
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

On unbind, the I2C core releases the devres group opened for probe.
It detaches the entries before running the release action installed
by devm_pm_runtime_enable(). At that point dev_get_regmap() returns
NULL even though the regmap is still valid.

Turning off autosuspend in that action can trigger runtime suspend.
On boards with an enable GPIO, the callback then passes NULL to
regcache_cache_only().

Save the regmap in the driver data at probe and use it in both runtime
PM callbacks. The managed regmap outlives the runtime PM action since
it was registered first.

Fixes: 1f5cdb6ab45e ("ASoC: codecs: Add support for Richtek RTQ9124")
Cc: stable@vger.kernel.org
Suggested-by: Brian Norris <briannorris@chromium.org>
Link: https://lore.kernel.org/r/aybgBs8rC_Ipd5I4@google.com
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 sound/soc/codecs/rtq9124.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/rtq9124.c b/sound/soc/codecs/rtq9124.c
index 19ccca473..a017492e2 100644
--- a/sound/soc/codecs/rtq9124.c
+++ b/sound/soc/codecs/rtq9124.c
@@ -53,6 +53,7 @@
 
 struct rtq9124_priv {
 	struct gpio_desc *enable;
+	struct regmap *regmap;
 	unsigned int dai_fmt;
 	int tdm_slots;
 	int tdm_slot_width;
@@ -472,6 +473,7 @@ static int rtq9124_probe(struct i2c_client *i2c)
 	regmap = devm_regmap_init(dev, NULL, i2c, &rtq9124_regmap_config);
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "Failed to init regmap\n");
+	rtq9124->regmap = regmap;
 
 	ret = regmap_register_patch(regmap, rtq9124_init_regs, ARRAY_SIZE(rtq9124_init_regs));
 	if (ret)
@@ -493,7 +495,7 @@ static int rtq9124_probe(struct i2c_client *i2c)
 static int rtq9124_runtime_suspend(struct device *dev)
 {
 	struct rtq9124_priv *rtq9124 = dev_get_drvdata(dev);
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct regmap *regmap = rtq9124->regmap;
 
 	if (rtq9124->enable) {
 		regcache_cache_only(regmap, true);
@@ -507,7 +509,7 @@ static int rtq9124_runtime_suspend(struct device *dev)
 static int rtq9124_runtime_resume(struct device *dev)
 {
 	struct rtq9124_priv *rtq9124 = dev_get_drvdata(dev);
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct regmap *regmap = rtq9124->regmap;
 	int ret;
 
 	if (rtq9124->enable) {

