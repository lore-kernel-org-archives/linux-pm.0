Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082934;
	b=0kPfZondglzl16ZMzCx9ER6etY0nR9loSv6YbBMcecE181SmL8xJ1XnzDlh/GPomYtMX
	 w5l3V0ucewU6UTh8gbGCyYm2c+8Rcm+q7T7RKeq8Cq3sm4YC+CECFqseQ1aQP72jCmHwo
	 Xexgo98yXM0v5CvD4Sshhkng60sBUZ0zTnH+nrbr3XQqm5K+aInGHuuIb6aCOzo0murL9
	 QHyR6EZ2Y4VKkM6AsoiHOTVQwfH+dg7SIp4aVMy95wT5033lVmLGjPn2lEoJ3+2yrDZ6t
	 W5/7UQzUwtrDRULYoDu2ua9a4VHc9dDnimR02MmWY0ViL+SsxNhHMwydvNtV/iLQRlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082934;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KeGRAEDgjMJgR0Bz1uxycBZsAYDk28hSlSulW3BlVm0=;
	b=tjmUQrCNKQC1xrcr5phYei8Jg399YYZcKc3BmhgPSSEdN8QmWOfvzcrBzlKwMKvsrJkJ
	 O6eHMVot/MBnoa6bM2t/di4gFRM43voKzLt+zVEuX+V2kXnAvt0P/xz5zbvjUrxiAIevY
	 zPHr9LJu6iITncn8L39ZO2pwxJIbLPlJZvcn2ZekLSZk68OlknN3fp9XlHuvUbFAIdQ6t
	 qQLr2TEsdwDJWom878ZwaYH76AQCH+44+mC3LzcWVN+jaunDXuMSF9w+BO8qZqbmko6mL
	 5rT9EegL8DvykkcrlsQUnCjwuI/TPGUR9mbipw2r/czTkkR5ksjontAHaBgYapfOJTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZvAh2V/h";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D61606A6A7;
	Thu, 24 Dec 2026 03:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvAh2V/h
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082934;
	b=mkrtOFXVxdKoVQraDHmCKfZcPbYuhXMlYCqLYEy0sYqecPNdXRN4o8+Ibjd0rDmkCLrW
	 d2NWJ1HqocIScLNYkj/69lvg1A0bqA47EoHEKQhDAzD+2aEAxkupgQ/rJ0vX4yKTjd4+w
	 +CAirT3M4wUOfBOdpJkI45ER8FnSBWAW/kB23n/hR4obv4RIKPMOBvfjYTK0TysCXmhrV
	 kclpObCjvX7xMAXbAGrYQxKU6gr883jJHP2VWx3gvtutA67Uf+RpO3HxC0eR3ccZghEWg
	 Zzwxc1iZbtG8OSMM0sw8DgYkVvWn9ejJ4aV7cOgNusP8HMLLYR61LispO8RZtxvKq7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082934;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KeGRAEDgjMJgR0Bz1uxycBZsAYDk28hSlSulW3BlVm0=;
	b=FDm55D7w5Tq4Pkcsei5x0cuBblsPGd1cfs/FJvQeXO7+A7jBVprLW2smJP5K4qiaocj8
	 aUm+7/5wnRoibbnHD+SiVPIxQS95xyGDD9ubL4JU0GPOJ12QsmuhSU0AUFvktD3JkbB+N
	 ruAUQGrAke2cN0zR3b9wuC5i7vEchVkDDZitigaMyZyXcFDuGX6NuVzTrbwmOt6vx0P+q
	 EbM93rs4JeuA+92QoRZy0z04odtTPnG9SiqylOEFl/qryIrLeRYKuV6K27jSgUsREQeh3
	 3Fs+8+/AhKXQONBbxW5rrhgKUK4jcpziBfeiNwtpy+JNotRQ1pkceKYc01BKa9MEQvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FB6D1F00AC4;
	Thu, 24 Dec 2026 03:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082934;
	bh=KeGRAEDgjMJgR0Bz1uxycBZsAYDk28hSlSulW3BlVm0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZvAh2V/hkQVew22nWPpgWl16ml8AdHyps18VQD7piAbcagLVptqILQF9WWjwAW+0e
	 eO5Yuz8sWYQzzuO/9GNfbyTknLE4d6BEt2f4kLLMrUrTSmuo3GPyhI0KGoGaHOv4vU
	 fIGOmR1WwR+z5TkLdNKXcN49ly/YZRctQMiwcM8GjlL9tkE3SYfXYe1b9fSOr1l/pu
	 nn+A6U78vnBHpgdjfuL/2BVzXvaq2AuSYcXMyb77KWRv18LgZfZt9xH9SfL8Jaj38v
	 OZv8Df2ZYsdjy7aWoVisqoXxKt1iFbKzbVKQnw7svNWWcpoxcyDKuiCWk3gg5/hWbg
	 Ke/bK+c/zY38g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0F8C57313;
	Thu, 24 Dec 2026 03:28:52 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:28:54 +0000
Subject: [PATCH v2 6/6] power: supply: max17042_battery: Write the
 io-channel temperature to the gauge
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
Message-Id: <20261224-b4-max17042-v2-6-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
In-Reply-To: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, 
 Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082930; l=4167;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=7TlHNLcHH4+b8LC0NDcof/HyMsr7zCAKACwnrLiHQac=;
 b=u6VvuYADXXgY6uejfLet46JukK5F/k+3b/skUvcPt6aYc9L0W1zOgOs2HHlXtzRdAdU7DwzFx
 bXtMu21/eiUB5HX/j5UZg61vV3A9+kSfW1hXdKMfH10O8moc38kdC+9
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 8bit

From: Erik Peterson <emcp@enser.io>

When CONFIG.TEX is set, the gauge does not measure temperature. It uses
whatever the host wrote to its Temp register for the TALRT_Th alerts,
which temp_alert_min and temp_alert_max program, and for ModelGauge's
temperature compensation. With the previous patch the driver reports
the battery temperature from an io-channel, but nothing writes it to
the gauge, so the alerts and the compensation still work from a stale
value.

When the temperature comes from an io-channel and TEX is set, write
each reading to Temp: on every temperature read, at probe, on resume,
and every 20 s from a deferrable work item in between. TEX is checked
on each write, as a power-on reset of the gauge restores CONFIG's
default.

Suggested-by: André Draszik <andre.draszik@linaro.org>
Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/power/supply/max17042_battery.c | 45 +++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supply/max17042_battery.c
index 339f2b32f3cf..5fb313c36293 100644
--- a/drivers/power/supply/max17042_battery.c
+++ b/drivers/power/supply/max17042_battery.c
@@ -73,6 +73,10 @@
 #define MAX17055_DNR_POLL_US		10000
 #define MAX17055_DNR_TIMEOUT_US		2000000
 #define MAX17055_INIT_RETRY_DELAY_MS	10000
+/* CONFIG.TEX: the gauge takes its temperature from the host */
+#define MAX17042_CONFIG_TEX		BIT(8)
+/* How often the io-channel temperature is written to the gauge */
+#define MAX17042_TEMP_WRITE_MS		20000
 #define MAX17055_REFRESH_POLL_US		10000
 #define MAX17055_REFRESH_TIMEOUT_US	1000000
 
@@ -97,6 +101,7 @@ struct max17042_chip {
 	int    temp_min;	/* in tenths of degree Celsius */
 	int    temp_max;	/* in tenths of degree Celsius */
 	struct iio_channel *temp_chan;	/* battery thermistor on an external ADC */
+	struct delayed_work temp_work;	/* writes temp_chan's reading to the gauge */
 };
 
 static enum power_supply_property max17042_battery_props[] = {
@@ -144,6 +149,15 @@ static int max17042_get_temperature(struct max17042_chip *chip, int *temp)
 
 		/* millidegree Celsius to tenths of a degree */
 		*temp /= 100;
+
+		/*
+		 * With CONFIG.TEX set, the gauge uses its Temp register, which
+		 * only the host writes, for the TALRT_Th alerts and for its
+		 * temperature compensation. 1/256 degree Celsius per LSB.
+		 */
+		if (regmap_test_bits(map, MAX17042_CONFIG, MAX17042_CONFIG_TEX) > 0)
+			regmap_write(map, MAX17042_TEMP,
+				     (u16)DIV_ROUND_CLOSEST(*temp * 256, 10));
 		return 0;
 	}
 
@@ -157,6 +171,25 @@ static int max17042_get_temperature(struct max17042_chip *chip, int *temp)
 	return 0;
 }
 
+static void max17042_temp_worker(struct work_struct *work)
+{
+	struct max17042_chip *chip = container_of(to_delayed_work(work),
+						  struct max17042_chip, temp_work);
+	int temp;
+
+	/* The read writes the temperature to the gauge */
+	max17042_get_temperature(chip, &temp);
+	queue_delayed_work(system_freezable_wq, &chip->temp_work,
+			   msecs_to_jiffies(MAX17042_TEMP_WRITE_MS));
+}
+
+static void max17042_cancel_temp_work(void *data)
+{
+	struct max17042_chip *chip = data;
+
+	cancel_delayed_work_sync(&chip->temp_work);
+}
+
 static int max17042_get_status(struct max17042_chip *chip, int *status)
 {
 	int ret, charge_full, charge_now;
@@ -1591,6 +1624,15 @@ static int max17042_probe(struct i2c_client *client, struct device *dev, int irq
 
 	chip->irq = irq;
 
+	if (chip->temp_chan) {
+		INIT_DEFERRABLE_WORK(&chip->temp_work, max17042_temp_worker);
+		ret = devm_add_action_or_reset(dev, max17042_cancel_temp_work,
+					       chip);
+		if (ret)
+			return ret;
+		queue_delayed_work(system_freezable_wq, &chip->temp_work, 0);
+	}
+
 	ret = regmap_read(chip->regmap, MAX17042_STATUS, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
@@ -1679,6 +1721,9 @@ static int max17042_resume(struct device *dev)
 		max17042_enable_soc_alerts(chip);
 	}
 
+	if (chip->temp_chan)
+		mod_delayed_work(system_freezable_wq, &chip->temp_work, 0);
+
 	return 0;
 }
 

-- 
2.56.1


