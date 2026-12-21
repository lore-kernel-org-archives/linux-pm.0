Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824301;
	b=jOraS5UDMdBhip664Y3uChdYdbl+kDA0ANOLWNmN1AByHe74la+6YKyfjBXk2ziHQGPM
	 NnmYGQmUyLhadOg8YjzL+DWxcSH9LynGYfyD0X3y7UtJW1cYpkcywX+mFqB+0+JyrC246
	 K0j2/82dDkfbo2+Qu53fN0QgP8PWPDMvqEUBvLV4MUCKYUY08XxEL93fjCYt9mS7Hax05
	 Qv+F6mnF9P+Eom6DohSw5B5PnShok63d9xco7St81EsK5lHY8B6NX3ArXDFAwNhr31tfo
	 wArQ9F9+Jd1DGjh/muPHZCd/QCIpVjGjpeCK80sKaecf7NKsCMWlRnEnUN9nvzbusaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824301;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=bYO2y2htklVHfQTU//waNer3Jtv2h6aDPCWg1S+lPMo=;
	b=KJRftlzjgAsJd8d+Ui7wusOY7BfN6VJ2HBr+lZyx0ZGtGr2PZ96r27tIADpeBgrnKbNZ
	 VOyVUMVc8lCTWAxg2FAdB4ZCzDEbZuPgCvOqaO7x33A7xV/8j4kzBTTZvDjA7S5RWL24h
	 jWibeiWyQtWGn0TsKO9uTEyqnTQKaSp7wSUyJWlj6M4r/akd4QmrWFQX0uldJgn/5kBUL
	 fl2GBHe3fEaVdYUGyA2aNJMPT38OsFj7vWlPmnwfvdfB2R73JAIB8UHM5cYD2gn1f8vRK
	 9i+sHa9XyUB+YJT83DhkLg5QbwD/ReNPJBPsIE/OuxEx7XZo8gewAfA3Wn6cZrOiYqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB78D606A334;
	Mon, 21 Dec 2026 03:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB78D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app2 (Coremail) with UTF8SMTP id IQEQrMDWncclnyhr46IMAA--.30072S2;
	Mon, 21 Dec 2026 11:38:13 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wDXsVYenyhr8BUUAA--.36542S4;
	Mon, 21 Dec 2026 11:38:12 +0800 (CST)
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
Subject: [PATCH v3 2/6] ASoC: codecs: wsa883x: Avoid dev_get_regmap() in runtime PM callbacks
Date: Mon, 21 Dec 2026 11:38:02 +0800
Message-Id: <20261221033806.102-3-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMDWncclnyhr46IMAA--.30072S2
Authentication-Results: app2; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7WFW5Jw15Wry5Cr47Jw1rtFb_yoW8AFy8pF
	4kWF4kKw4Iqry8Ars8t34kZF1YkrWSkF43Zw18C3yF9wn8t3W8WF1rJFy0vFZYvry5GF17
	X3W7ta4UAF15tw7anT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHjb7Iv0xC_Zr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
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
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUVDGYDUUUU
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

The release action installed by devm_pm_runtime_enable() can trigger
runtime suspend when it turns off autosuspend. By then
devres_release_all() has detached the regmap entry, so dev_get_regmap()
returns NULL and regcache_cache_only() dereferences it.

Use the regmap already stored in wsa883x_priv in both runtime PM
callbacks. Probe registers the runtime PM action after creating the
regmap, so runtime PM is disabled before the regmap is freed.

Fixes: ea63182d7195 ("ASoC: codecs: wsa883x: disable runtime PM on unbind")
Cc: stable@vger.kernel.org
Suggested-by: Brian Norris <briannorris@chromium.org>
Link: https://lore.kernel.org/r/aybgBs8rC_Ipd5I4@google.com
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 sound/soc/codecs/wsa883x.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/wsa883x.c b/sound/soc/codecs/wsa883x.c
index 64391d654..5e3ac3199 100644
--- a/sound/soc/codecs/wsa883x.c
+++ b/sound/soc/codecs/wsa883x.c
@@ -1687,7 +1687,8 @@ static int wsa883x_probe(struct sdw_slave *pdev,
 
 static int wsa883x_runtime_suspend(struct device *dev)
 {
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct wsa883x_priv *wsa883x = dev_get_drvdata(dev);
+	struct regmap *regmap = wsa883x->regmap;
 
 	regcache_cache_only(regmap, true);
 	regcache_mark_dirty(regmap);
@@ -1697,7 +1698,8 @@ static int wsa883x_runtime_suspend(struct device *dev)
 
 static int wsa883x_runtime_resume(struct device *dev)
 {
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct wsa883x_priv *wsa883x = dev_get_drvdata(dev);
+	struct regmap *regmap = wsa883x->regmap;
 	int ret;
 
 	regcache_cache_only(regmap, false);

