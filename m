Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824298;
	b=QnVGXmWK1YMcfJ1FKNR0XhNnr3T6PBFc/o24zw8e/VPUlK+D1FF00CR7JeXuWnVDFN5Q
	 rKYUOXpfUs/k93jo9CsEj6A3JT4ATUDrPlvRbYnofYzzzMFxEdN1NaBJKXoarVAIrXnj5
	 mGPIBa9EPuI9YqeY4RChXae5LFaWAMcpM73J0e+Nk4GY0hjaCrGIru+Pr9ln7ZAuVS27Y
	 sbsS8glbLN8jcqzoaiZo8Q4dVrKRYa086942pv3CR933LvUfPniK0rTuFry2LHcaESXcY
	 GT4vpbGVMRDCjkQDCijMt3KlFp++Wh47OLh5zE4Uity6lO1QWNODM8Ln20HF3fP4dZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824298;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=d2BQCd7pQ0YNcNxMyepGrRnCM6eBNG0OLR7sk52cFKA=;
	b=Fct5x4p9mYtXV9MCUN4p+jfy7yrxtYzSS06y0K6kAP1VZABtYdb32os6dF2JvKGMIeYd
	 InlX1IeMHaBZh8kUGup+g+qj6SrMAOkU/b4NKIqGXoHudKqxS98uE2tiqUOOkwcyuo2/W
	 oEnyzhFlorH/ShMiNvfAsgyKlme0BZbIVpnFQknoUlDfkrZq+ie90MxfqoL92JM0vZkvC
	 IuXltWZTuDSn8kr3lODv3GeAO2C8uoNeW1ClzYc+y2V2eSTX4QT7VUMuCbM5jbMHeO+Fy
	 V6iDEBbwD3gaDuzVPRn76z9CwHHgJHWoXziBOvZISD5IzaDjIYuLmKIKHY17cxTZ/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8B68606A33C;
	Mon, 21 Dec 2026 03:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B68606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMAW_kcmnyhrkGYyAA--.5712S2;
	Mon, 21 Dec 2026 11:38:14 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wDXsVYenyhr8BUUAA--.36542S6;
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
Subject: [PATCH v3 4/6] ASoC: codecs: rt9123: Avoid dev_get_regmap() in runtime PM callbacks
Date: Mon, 21 Dec 2026 11:38:04 +0800
Message-Id: <20261221033806.102-5-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMAW_kcmnyhrkGYyAA--.5712S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Ar43ZrykuF47WrWxKFW8tFb_yoW8tw1kpr
	s5ZF4UKrWxJry8Cr4Dtw1qv3WSkr97AFW3Aw4kGwnYvwn8tr10gFyrKFWFvFWDKrWUuFnr
	J3WDta48Jw4jvwUanT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r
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

Fixes: 8bffd24e4561 ("ASoC: codecs: Add support for Richtek rt9123")
Cc: stable@vger.kernel.org
Suggested-by: Brian Norris <briannorris@chromium.org>
Link: https://lore.kernel.org/r/aybgBs8rC_Ipd5I4@google.com
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 sound/soc/codecs/rt9123.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/rt9123.c b/sound/soc/codecs/rt9123.c
index f71742f8e..6f0070eee 100644
--- a/sound/soc/codecs/rt9123.c
+++ b/sound/soc/codecs/rt9123.c
@@ -45,6 +45,7 @@
 
 struct rt9123_priv {
 	struct gpio_desc *enable;
+	struct regmap *regmap;
 	unsigned int dai_fmt;
 	int tdm_slots;
 	int tdm_slot_width;
@@ -428,6 +429,7 @@ static int rt9123_i2c_probe(struct i2c_client *i2c)
 	regmap = devm_regmap_init_i2c(i2c, &rt9123_regmap_config);
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "Failed to init regmap\n");
+	rt9123->regmap = regmap;
 
 	i2c_set_clientdata(i2c, rt9123);
 
@@ -445,7 +447,7 @@ static int rt9123_i2c_probe(struct i2c_client *i2c)
 static int rt9123_runtime_suspend(struct device *dev)
 {
 	struct rt9123_priv *rt9123 = dev_get_drvdata(dev);
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct regmap *regmap = rt9123->regmap;
 
 	if (rt9123->enable) {
 		regcache_cache_only(regmap, true);
@@ -459,7 +461,7 @@ static int rt9123_runtime_suspend(struct device *dev)
 static int rt9123_runtime_resume(struct device *dev)
 {
 	struct rt9123_priv *rt9123 = dev_get_drvdata(dev);
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct regmap *regmap = rt9123->regmap;
 	int ret;
 
 	if (rt9123->enable) {

