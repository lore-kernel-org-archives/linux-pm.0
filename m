Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824304;
	b=2bMAn7rPnszwHI9g261y8hfVlfXm6dM1VF93tGmmpdK35rSCipFGiCkbIcPYQAEbchJh
	 XLJxAEk4OU/aVQHPJuLfAg9SL0N7tOlmUr2aeKsVbqpVzmI1p4bARbOEPR4wvRF6iJFnU
	 p8Ga+ffLG+pfA8xa3PirUolcx07dx/DaeafosQ9xpt+g9ZrTkvgp/LvJvS/DsusvCKNQl
	 ifwOQiYm7XMVBqE2AUOZ1gu1hDXC5gTej2Un1RCbJ/0R786fQjMF5E0EZzp3Nr614vstS
	 HtO6BCV/P9JAGg2IOZmAs94Tqk2/RGTr8xm9tW+JUQuJiXHzbh1ZvgLBaM3w5/0CwgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824304;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ojVB0b7G8xkfHbgoFWRtqc/TTTg+q35F3y8dNGfNLtk=;
	b=0hdHY2fgfbBEMwQOTZZFJa+X0JEArLpXqPGbZmeVtL5KNb4ARAVkk+TrVfLHKQVQJiyL
	 gYoYAgb9vw75R4DvLtXq7THQXQaSpCV/C82pz60jmBrHWVyJIJ/wUm15Fp9Noxfl/mVuf
	 CPD0aBt7H4IldA4NUFETsluiJbgHhxdxSzvBhSxr7MBv3qfsOKM6bD7zlL2yVDmGObkwn
	 +aPfHStLcNSLgJ1d96D+8JdXtId3e2omqg5u5mT74H43Uq0UxRwcybgV0BQ7DWhH8w94Z
	 Oa/GmBTr12iNSVGtROTOFCnropjaAH8Ctvhxk3jv1amxI2rvES5qni6/3F8CYpsyolQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D1CF606A692;
	Mon, 21 Dec 2026 03:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D1CF606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app2 (Coremail) with UTF8SMTP id IQEQrMBGDsglnyhr36IMAA--.30077S2;
	Mon, 21 Dec 2026 11:38:13 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wDXsVYenyhr8BUUAA--.36542S3;
	Mon, 21 Dec 2026 11:38:10 +0800 (CST)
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
Subject: [PATCH v3 1/6] ASoC: codecs: wsa884x: Avoid dev_get_regmap() in runtime PM callbacks
Date: Mon, 21 Dec 2026 11:38:01 +0800
Message-Id: <20261221033806.102-2-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMBGDsglnyhr36IMAA--.30077S2
Authentication-Results: app2; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF1fWFWUAw45AryxtF1xuFg_yoW8uFWUpr
	s5WFWktrWxXry8Ar4Dtw1DXF1FkrZakF43Aw1vka10v3Z8tw1qvFy5JFy0vF4v9rWUWFnF
	q3WDta45CF15tw7anT9S1TB71UUUUbUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUH0b7Iv0xC_Zr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	W8Jr0_Cr1UMcIj6x8ErcxFaVAv8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8Zw
	CY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8uFyUJr1UMxC2
	0s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JV
	WxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAI
	cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0trc3UUUUU==
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

From: Brian Norris <briannorris@chromium.org>

Unbinding an idle WSA884x can cause a NULL pointer dereference in
regcache_cache_only(). The devm action registered by
devm_pm_runtime_enable() can trigger runtime suspend when it turns
off autosuspend. By then devres_release_all() has detached the devres
entries, so dev_get_regmap() returns NULL even though the regmap is
still alive.

A pending autosuspend can also run after the entries are detached
but before the action disables runtime PM.

Use the regmap saved in the driver data in both runtime PM callbacks.
Probe creates the managed regmap before enabling runtime PM, so devres
disables runtime PM before freeing the regmap. The driver core clears
the driver data only after devres_release_all() returns.

Fixes: 54c121eaeed8 ("ASoC: codecs: wsa884x: disable runtime PM on unbind")
Cc: stable@vger.kernel.org
Reported-by: Lei Guo <M202572300@hust.edu.cn>
Link: https://lore.kernel.org/r/ayQuizILj9b0Az7j@google.com
Signed-off-by: Brian Norris <briannorris@chromium.org>
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 sound/soc/codecs/wsa884x.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index f58ce92c4..903ddd064 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -2137,7 +2137,8 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 
 static int wsa884x_runtime_suspend(struct device *dev)
 {
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dev);
+	struct regmap *regmap = wsa884x->regmap;
 
 	regcache_cache_only(regmap, true);
 	regcache_mark_dirty(regmap);
@@ -2147,7 +2148,8 @@ static int wsa884x_runtime_suspend(struct device *dev)
 
 static int wsa884x_runtime_resume(struct device *dev)
 {
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dev);
+	struct regmap *regmap = wsa884x->regmap;
 	int ret;
 
 	regcache_cache_only(regmap, false);

