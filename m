Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790255;
	b=FPWzybb9ETAA3zcjiJfiA6xYNLI9E7nAPLTPiU6uDZqWRd0DXIewIIQBul6a7rr5pQN9
	 bMgbD5nnZnD83INFekWGHwy42qqrC2axyxLtG6CXAuD37Uknsw8TJYg+fJu/iJSXT1+9R
	 2b+hMeX0RzxccFnqARL7gnIcyoSjd8oGkE8cenxkn3h3BMpjLB0xhDXYhY2HR7iZurceG
	 2jciNufiwHMt/n/4o+OXbi3neRkT6rO1mtQyAbHma9df+IniHm3LrL1/XMPAgTrpu/INl
	 QQ+YlRGtPO3Gpzsv6HQqJoWzlGu/kzlrbbdM/6BmgDUpd9Sl8xXkt6ve0wwypi0kcMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=27gKDm/mwgip3zR5dw1FLEplVzxhHmA0U6OaEgRvHb4=;
	b=X0yiWUlL3VXbvbCN/yKDvndXEQ34w4eBeslEGfuSl1e9W10xj9kORrG1oghGn+w5OH3g
	 /b82BLKwU7ieJ5nmrFKB03j3izsFsJYgX5o8YNAYWr3873Awo0AMeXHMQx2hwRAofbdyC
	 xkhuNraaW/4koMF9uCS9uq5857oSvSKBlOyWhE6yZedkUuMIoEp1TRINBRNfhWLyIKBS1
	 E+fE/k+viNjrnKeMbVzXl5TByGr9heU2dm5GBRESkEvAwQ6XpAMJOjmehV+iYHMd7MIcE
	 8w/CjL9Qe/pr3MF20PthKxe/GcEMvsl2iPcOGlvIIpW4+YIE/MIZdfFiAs7dJvpYi1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Yn4m/y7y";
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35038606A31F
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 07:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35038606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yn4m/y7y
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c334d36a4bso67692791fa.1
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 23:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790253; x=1799395053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=27gKDm/mwgip3zR5dw1FLEplVzxhHmA0U6OaEgRvHb4=;
        b=Yn4m/y7ybn2hTbxYaYDj6t7tXdIVogSabRemCoL5BO7jhrdEXAG/r68RLH7ynAFOnI
         SRDebf+6RFMHIK+OCGTuu3tYaVZE/lkCtd6WbsTnrUmzxYESFIWIOU5NAiMOHZ5oBZRc
         3O2ShrHARZxU9di6k89he6lx32jMdz14S2y7jhnPyJuklcO69pA+R+0fgYMTw2rEB+27
         QTC9LcUxjlI0Qwd6YUJ7IQIklNA+OKnBdy2sOjPUZy3yvDcvEVDeFsCOnEbCp9lBBf+c
         1pSd48fnf8A6AVu9iGuW7HtF+9JfkFh+xjBp+Q+CefIJTEr4g+eLcYkdtq7Cbg8Yi4fr
         RHxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790253; x=1799395053;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=27gKDm/mwgip3zR5dw1FLEplVzxhHmA0U6OaEgRvHb4=;
        b=QoKEEvYbLoizk3JZINAdcUJdR6wMioTI+RZ1UuEt/+V+GjXRM05c5lcRPO//rjLYEh
         sq/ZJljXl4DnW/gc7y7atSOkxvCYEzpJEhEyVQejiZ5uAI/tH1y4f/DuHcNVgTA7wwD8
         3KKhTDyjbip1jh7/4GSzx2qFxDY0EqEJg/3zT3gSE1m/7zhTQxWZJzhXDCE2ibg/I+zW
         4RIBu92sG+MSnestxnZ689ISXdyv6ejA8MwoMi5ROPfWJR3IoUqo9bDtxJeZnB/4PTyJ
         f69N7aO8g9V7+TH4Jh+b+wU65Dls5MeiGLYJTjMECdECGkJ7K/bavcqt8gJ+Qv3EWflb
         fAjg==
X-Forwarded-Encrypted: i=1; AL+hErE8hVXtBYPd8YCl2wqHnX0oCe2xx6IYRxU96WfwSg7xK70QnUG4HuaoSIj5mmg/HflwHIwA4qg58g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAhfV4GyvJLfdHxXc5UGoJAxuMBIIFvxyQ58CRFyT13+rb3XVN
	9N08xBy4eb0L0vL6V+4bdwHDbffoAbXAktxCUUImPYYKX3BLkX7aS89G
X-Gm-Gg: AZFdTZcd9WV50A3W0cVZ7vhmyBTxi8gndQyyc9W4JZWwioIMRoJIAKUICHhnluAvvGg
	PXqSciVeX0oy05wQzuuLKfIqpN4v82IGzIUkkZ8FaapGjbffBtE4wh3KMJbeQ1jBI2rDQY29lA7
	xPJOsrVycdUC5rVzkUFQnIMplJvKdivZYTL8izJpFZJzpNAVBM+gjZXTfHR9WCyXPwQonrl/77U
	6M6mrfqed5YiDUFiG/MlgvunKx7QncHNIq9uWFvv/FKk/EruOaBdx/Pt9fGKnRae1moqv5i9znR
	AjG5yeZfD622x2Vjsv/iHlM8mwW7XsTYxxxs9IbmVUoD/QcEojmE3ttmKjrdbn9gU7eOaGHds6z
	F2QBi+XY16QELzBGseohPWHOfgISdCUcIuoaPQXsarv1xbYxNRymz6YjlOeNqtROgVSI67IvXvZ
	8/vJMYaC53R5NqS3QmpuiFKs8n9VkjVOjNVTFF9da3c7EUek2WTGKfLL/iXUSZx0Mh41a+UwKFf
	86ujqzezavpyF+zqkns0rRwogHAztbpRfyGtOzQIN2qGBEJlUcA6Wj3r14T99INDfoqUaaxOMkq
	aJRDSIVHmws+FV9yD0UT+mT56s9wvjVDYhIaaJWM3Ir1gUui/F0=
X-Received: by 2002:a2e:be9e:0:b0:3b0:24f1:3eff with SMTP id 38308e7fff4ca-3c254b207bdmr69010261fa.25.1798790253262;
        Thu, 31 Dec 2026 23:57:33 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:57:32 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-leds@vger.kernel.org
Subject: [PATCH 1/2] power: supply: chagall-battery: use blocking LED callbacks
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074556.176-2-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074556.176-1-liu1298662399@gmail.com>
References: <20270101074556.176-1-liu1298662399@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both Chagall brightness callbacks write LED registers over I2C. The
LED core may invoke brightness_set() where sleeping is forbidden, while
those register writes can sleep.

Use brightness_set_blocking() for both LEDs. The LED core can then
defer updates from atomic context, and synchronous callers receive
I2C write errors.

AI helped review and draft the changes. QEMU/KUnit checked context and
injected regmap write errors.

Fixes: fbc1d056d3f3 ("power: supply: Add driver for Pegatron Chagall battery")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 object and Tegra30 Chagall DTB; QEMU/KUnit LED core
callback context and synthetic regmap failure. No Chagall board test.

diff --git a/drivers/power/supply/chagall-battery.c b/drivers/power/supply/chagall-battery.c
index 23836ae96108..a7bdc6eab972 100644
--- a/drivers/power/supply/chagall-battery.c
+++ b/drivers/power/supply/chagall-battery.c
@@ -46,22 +46,22 @@ struct chagall_battery_data {
 	u16 last_state;
 };
 
-static void chagall_led_set_brightness_amber(struct led_classdev *led,
-					     enum led_brightness brightness)
+static int chagall_led_set_brightness_amber(struct led_classdev *led,
+					    enum led_brightness brightness)
 {
 	struct chagall_battery_data *cg =
 		container_of(led, struct chagall_battery_data, amber_led);
 
-	regmap_write(cg->regmap, CHAGALL_REG_LED_AMBER, brightness);
+	return regmap_write(cg->regmap, CHAGALL_REG_LED_AMBER, brightness);
 }
 
-static void chagall_led_set_brightness_white(struct led_classdev *led,
-					     enum led_brightness brightness)
+static int chagall_led_set_brightness_white(struct led_classdev *led,
+					    enum led_brightness brightness)
 {
 	struct chagall_battery_data *cg =
 		container_of(led, struct chagall_battery_data, white_led);
 
-	regmap_write(cg->regmap, CHAGALL_REG_LED_WHITE, brightness);
+	return regmap_write(cg->regmap, CHAGALL_REG_LED_WHITE, brightness);
 }
 
 static const enum power_supply_property chagall_battery_properties[] = {
@@ -217,7 +217,7 @@ static int chagall_battery_probe(struct i2c_client *client)
 	cg->amber_led.name = "power::amber";
 	cg->amber_led.max_brightness = 1;
 	cg->amber_led.flags = LED_CORE_SUSPENDRESUME;
-	cg->amber_led.brightness_set = chagall_led_set_brightness_amber;
+	cg->amber_led.brightness_set_blocking = chagall_led_set_brightness_amber;
 	cg->amber_led.default_trigger = "chagall-battery-charging";
 
 	ret = devm_led_classdev_register(dev, &cg->amber_led);
@@ -227,7 +227,7 @@ static int chagall_battery_probe(struct i2c_client *client)
 	cg->white_led.name = "power::white";
 	cg->white_led.max_brightness = 1;
 	cg->white_led.flags = LED_CORE_SUSPENDRESUME;
-	cg->white_led.brightness_set = chagall_led_set_brightness_white;
+	cg->white_led.brightness_set_blocking = chagall_led_set_brightness_white;
 	cg->white_led.default_trigger = "chagall-battery-full";
 
 	ret = devm_led_classdev_register(dev, &cg->white_led);

