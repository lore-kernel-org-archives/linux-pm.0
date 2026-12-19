Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656178;
	b=hBRf78CimqgTNA/FBtvVNt0q7b6/DsKejTw/QIk49k6hs1dG9J1yzVjpwzaO7LR3Sszm
	 Md5gOdVOGtmUaqNbgWC/EYRkhBwqpx59T8Ssg1EBfyQ7aopOfy6fJ0ZlHk0/+zyTBljqz
	 AXfSF9mHDYqEqq+xbEVb3wXKJeHO9H3braghJQ3RdKM/Yb3ZTuUI+m0WFUYJWRQ9X8Vv9
	 iqjOWLH1+l+qTRoK89Nhlrr77CNKhnnsashT+PzrKRQXiLqewexEyVBgLJS9wlOY+t2d5
	 GDXIxkKUVlzUTjUguh9N/Jvg02AZaDv2DPPM9mdoO1vkyzHF0E8yE7lp36vWqNpxyUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656178;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LkbslrcuimXUZu58kr/nwdDAhYy/vaujALT+ReeO6tk=;
	b=azJ7jcdTE/iRNIlWDJq5ZEw3imfkIlC9f8rFSOj6oosJo1M3upAi5tw+aff5d2Psg4NN
	 T9nBuOK5SL04FWLf3LLlHd5XNojBPq2wGAYXQ8W8Mq07Gu/SSiYEGs+5kJ8QRNwjrFv08
	 19vZHB9OPm3pblxg8omSQUp2PvshBIzt2LgA5fYif+Q1k+kkpif2uP6MeGrtFmYbHHm/Z
	 fcvFM5XPGI6zBQlkOr3TUlvzqd9URfNyhWpVVgPk5OLWoftMqYUUGqgDk76KQG+Fd19/k
	 VC+qbCDtyiJ/usNWDHOxMquYwiNxE7VxCqlaKMdvOTyU8uF6OC0JVXq9NdU964Rxv2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49CA2606A32D;
	Sat, 19 Dec 2026 04:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49CA2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMBmTkhmDiZrDsglAA--.40172S2;
	Sat, 19 Dec 2026 12:56:06 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wAXEZljDiZrYUwOAA--.31934S2;
	Sat, 19 Dec 2026 12:56:05 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: briannorris@chromium.org,
	srini@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Cc: linux-pm@vger.kernel.org,
	rafael@kernel.org,
	ulfh@kernel.org,
	dianders@chromium.org,
	Quan Sun <m202672221@hust.edu.cn>,
	stable@vger.kernel.org,
	Lei Guo <M202572300@hust.edu.cn>
Subject: [PATCH v2] ASoC: codecs: wsa884x: Avoid dev_get_regmap() in runtime PM callbacks
Date: Sat, 19 Dec 2026 12:56:02 +0800
Message-ID: <20261219045602.2833991-1-m202672221@hust.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:IAEQrMBmTkhmDiZrDsglAA--.40172S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF1fWFWUAw45AryxtF1xuFg_yoW5JFWxpr
	WkWFWktrZ7Xry8Ar4Dtw1DZF1Yk393KF43Aw1vka10vwn0yw10vFy5ZFyFvFsY9rW5WFnF
	v3Wjqa4rCF15tw7anT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQEb7Iv0xC_tr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2kKe7AKxVWUAV
	WUtwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AI
	YIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VACjcxG62k0Y48FwI0_Gr
	1j6F4UJwAv7VCjz48v1sIEY20_GFW3Jr1UJwAv7VCY1x0262k0Y48FwI0_Gr1j6F4UJwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2
	xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GFW3Jr1UJwCFx2Iq
	xVCFs4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r
	18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vI
	r41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr
	1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jTJPiUUUUU=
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
Changes in v2:
- Fix the WSA884x driver using Brian Norris's patch. Reordering the
  PM core calls in v1 left a window for a pending autosuspend.
- Update the Fixes tag to identify the managed PM conversion.

v1: https://lore.kernel.org/r/20261217144228.3203975-1-m202672221@hust.edu.cn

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

base-commit: b53684baf32aca21a7c67149cace1ce00fdf6933
-- 
2.34.1

