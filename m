Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.114.0.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824305;
	b=VgwKFcDbEmtzApB2hKJWdPKjekvB0jEGoWMOa7MPxgSLYi3ROCwhZ6U+na6NVOOnHWHk
	 8OwgE4bXCqhouBiuo8QpEFJNiR7t2OsL2ihG1eFdVDqYTiA4L9U52bDjdIH0hE4nAxi/v
	 gzcD2iKuAOSZBa+CvOMu8qNB/n1cplycKMMbpmS0/gj1LK06xJKj2IIHv6ejlooxWytzy
	 f6TtMoZPbhsj/tY7YKDh+OVE8rY5iXYJ5+gfQPabPHddf+hb9Zq/roth0x2/sPcOMphql
	 UPDLGH6YvzJiT6/vtYyFsEO+OCpiFKUJDbeyn5V8aLjQ/48nKZwUKWzWvb5B8hEQyIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824305;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=q9dIyjnINav5iBSYFhrfy+ghvi2r/hd5zkgU0NkxqlE=;
	b=qPOCmvXNRyOpZlBBQUbzFcf0ffkOwl7I7n+BvdxPXRuLpotOu1LiZVId6iSfrJZx6MHT
	 LAbwmmYTTxDw9njzhNLQDnvBkRC6963qTpTdE30TlnqaAMSKtqH5HpS4+NtAHGhO6iVoL
	 yL/ibtpv1e01RIz0igF/DD4xeb/SPCutSNJ9hmfL4mvl9/XIJadgy7ssjdoh2giSUMJ60
	 8AmhNzUIWSi+YhcME7bjcMr4l+rQx7rz0mJetB5FRvf+h2HQNJRI/G2JsqpDZ6G1nJ879
	 vnQCFOlL9y9eigbnM5XXlBhDR8kvl/iJ70euA4XIm88nbHL7RlQQy8EHH7ix4tWTPrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=202.114.0.240
Received: from hust.edu.cn (unknown [202.114.0.240])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E28E606A333;
	Mon, 21 Dec 2026 03:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E28E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMAW_UYnnyhrnWYyAA--.37550S2;
	Mon, 21 Dec 2026 11:38:15 +0800 (CST)
Received: from LAPTOP-JT1HMN2S.localdomain (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wDXsVYenyhr8BUUAA--.36542S8;
	Mon, 21 Dec 2026 11:38:15 +0800 (CST)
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
Subject: [PATCH v3 6/6] ASoC: codecs: rtq9128: Avoid dev_get_regmap() in runtime PM callbacks
Date: Mon, 21 Dec 2026 11:38:06 +0800
Message-Id: <20261221033806.102-7-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IAEQrMAW_UYnnyhrnWYyAA--.37550S2
Authentication-Results: app1; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxAF18Cr1kGw1DKFy3WFy8Zrb_yoW5Gw45pF
	W5WF4rKrWxGr18Cr4Dtr1293WrKryxGr43C3WkC3yF9wn8tFy8tF95JFW2vas0y3yDCF17
	Ja1jy348Aw4jk37anT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUH2b7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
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
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4UJV
	WxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI
	42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IU0GFAJUUUU
	U==
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

On unbind, the I2C core releases the devres group opened for probe.
It detaches the entries before running the release action installed
by devm_pm_runtime_enable(). At that point dev_get_regmap() returns
NULL even though the regmap is still valid.

If the device is still active and idle when the action runs,
pm_runtime_dont_use_autosuspend() can trigger runtime suspend even
though the driver never enabled autosuspend. The callback needs the
regmap both to enter cache-only mode with an enable GPIO and to
program the channel state directly without one.

Save the regmap in the driver data at probe and use it in both runtime
PM callbacks. The managed regmap outlives the runtime PM action since
it was registered first.

Fixes: 736064c64cf3 ("ASoC: codecs: Add Richtek rtq9128 audio amplifier support")
Cc: stable@vger.kernel.org
Suggested-by: Brian Norris <briannorris@chromium.org>
Link: https://lore.kernel.org/r/aybgBs8rC_Ipd5I4@google.com
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 sound/soc/codecs/rtq9128.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/rtq9128.c b/sound/soc/codecs/rtq9128.c
index 8635ccba3..73cfafabf 100644
--- a/sound/soc/codecs/rtq9128.c
+++ b/sound/soc/codecs/rtq9128.c
@@ -74,6 +74,7 @@ enum rtq9128_chip_model {
 
 struct rtq9128_data {
 	struct gpio_desc *enable;
+	struct regmap *regmap;
 	unsigned int daifmt;
 	int tdm_slots;
 	int tdm_slot_width;
@@ -808,6 +809,7 @@ static int rtq9128_probe(struct i2c_client *i2c)
 	regmap = devm_regmap_init(dev, &rtq9128_regmap_bus, dev, &rtq9128_regmap_config);
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "Failed to init regmap\n");
+	data->regmap = regmap;
 
 	ret = regmap_read(regmap, RTQ9128_REG_VENDOR_ID, &veninfo);
 	if (ret)
@@ -841,7 +843,7 @@ static int rtq9128_probe(struct i2c_client *i2c)
 static int rtq9128_pm_runtime_suspend(struct device *dev)
 {
 	struct rtq9128_data *data = dev_get_drvdata(dev);
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct regmap *regmap = data->regmap;
 
 	/* If 'enable' gpio not specified, change all channels to ultra low quiescent */
 	if (!data->enable)
@@ -858,7 +860,7 @@ static int rtq9128_pm_runtime_suspend(struct device *dev)
 static int rtq9128_pm_runtime_resume(struct device *dev)
 {
 	struct rtq9128_data *data = dev_get_drvdata(dev);
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct regmap *regmap = data->regmap;
 
 	/* If 'enable' gpio not specified, change all channels to default Hi-Z */
 	if (!data->enable)

