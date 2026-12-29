Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561195;
	b=wzb6CBNMYANaxVtkf2idSErUIUXs6c+X2sCER5zv5FocA6mz82dVEHDj7YKI+m8VCShw
	 yCQeFqJNsCsW3SfsXByQoLDKEVjgswRLd00R+pw826XwDQZdDjoc7OBvKmk+RLXdni4bc
	 sCMNTUBKateuJM5vIp3hl7mn8ebG89QEt/j3wH4bl2jUtkR0hggjWOj5jYMGSfbA+JiAz
	 zQFxgd+i7TKzsOo8ZOLTqjHLH4tN9HzBKGQQM736hY5YhX8vVZuZLL9tfmlrkd0JBmTXu
	 qq40o2UDIb+hRRhZaU36jtAruRvKi2d+SNMUbyMWCFvixnFw/6heAW653NkGi+gIXNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561195;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VfsDbdajSvwwL9WzffPXgPs4kx2CGqLLIs+t8bJvqCU=;
	b=a0uBJAiVYVeNsIpILjdQRXaOd9f7xLE/d7HV/xbavV6DTlFCqy6vP8Ixo23/IjE87+FV
	 Fl5UGpA9PGW/zA0dbMHwiAJiowN8ZASr6hVytt6VC0WCJNeiWC/zseoB2sV4wbuvsybiY
	 A7vG4mE9qXfYgSAQTzpXsp6IOI65d+Ydv3wW/sboZzU94K+XyLlo7SFimc4wElPwKdpu6
	 T22IKIQ9/ifoV/q0TBMz8wEcgwCGMlx7mawiwk2C2Rr2qBmTw/EpOnaJE2rCH+OfNdEGy
	 KlGGjdWkSPA8DY3yx2MQYdBi1cZYMVruDJekObRuKeJCMAcb51rRWMm4nL1uACITxjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpyzfDCi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEC26076A76;
	Tue, 29 Dec 2026 16:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpyzfDCi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561195;
	b=gnAYpEN84fUHcRnpaGKBQBJ6YST6ePv8FAalzDuW4zx/mpUhV00h/aZV4UrBT9QAcAJz
	 6sv2LLyTDmJt+a9Jr/P2n37mlq/RziYc9s79qSnToEh8EAejMJfB/5bsNZ65pI5OTWWAD
	 EXT0cVdD5tCqQhgK9FZMxnko4uhVl6KZEE/33CGFgLzdDTkdrtyqrBpEYbT1g9gaNobr4
	 rsMgJ3mDV+SmQ3JsLd+WelaK8LzkLPTJQz0pLOLydqJp9ofWm8nvssdvhlN5ug01ScGHP
	 ALyaVMyvPEILc5KpymTGGKg4GRIAG5mq0rrs4OeFndxSY7sCM+WYrCU33NBMVL3NV7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561195;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VfsDbdajSvwwL9WzffPXgPs4kx2CGqLLIs+t8bJvqCU=;
	b=MsSGaZa4861tf6hawjpBBzkLk3GILAYdsEYPhoqKqVc0GlounkAdrUeRFbtgq8fHOllB
	 LMUeS3W0FgcWXrh7+jcm+enBqAJInuRt0kNPoxrOp4tZkUuErgopFOdfVHCpV2xL2YN5s
	 Izyd3/OPaHQCAyh8gbn0YldwNmF8qBSnvTBKiRzRInz014hCD4w4YTwoRB/dS5AYF2M1m
	 C7vmhy7x4qzIeFnd6rxOvBzlZhZOr9h0Ra1UW3mrx4vHJvurFzdRedMoGdIpyFYyQS6HY
	 KxXOraCin/AzOJz8S1t31gZmZwlRBmF1T0ydoFQqaMWwQH0Ugky62WsvffD7/wyBKxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF0F01F0154E;
	Tue, 29 Dec 2026 16:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561195;
	bh=VfsDbdajSvwwL9WzffPXgPs4kx2CGqLLIs+t8bJvqCU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IpyzfDCi3BQiaRp6mXjHA/2rUzlka4Kedzz7gFJe+6IWkcpvQNAf/wqjYC6HkjBf2
	 dSalRrFcwLoppiexxaTgNjwxvQbxUG9r1292pLe7E4J9lFNdYpp3Ah4xozziWEUjfV
	 9sEKmdHX7vTeW18txE1+PLjNbrNlYayLEm0HGpMadoYMzkhEsUPW/tCAi/1X7PTtgb
	 kIXLRmUfT2pUE2icwlVQsU6UlmKW6U9xMeV8UyKWxyVfTUFhXyOn82hUo2nfmMM04q
	 M8sMTJ/KAfiVnj6FNvlOf13K+zxMgoDD7EFO8ev5QvCQ1fBAfoPlNXoDDvDQq4Sl9G
	 C4xmZxWv8qkSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 82E77587FB;
	Tue, 29 Dec 2026 16:19:24 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:40 +0200
Subject: [PATCH RFC v2 44/55] mfd: qcom-spmi-pmic: Describe PM7325
 functions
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-44-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2419;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/D4kQ//o02dnpMLZX4GfOJ4mp0SAWOyyy+eOPnNnUj4=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bx3RQlhbr1dx1qxBWCXNaHNMfLcsU+29PfozZrGXe4R
 uuvSOFORmMWBkYuBlkxRRafgpapMZuSwz7smFoPM4iVCWQKAxenAEyk5S0HQ/9lDxPvdTHskxiW
 C/sEPjrHdChxqu7duVofK9vOZmeuae4R7WL8ECapaqS5VaKPPXI7q9zShcJpi7i1f8zudq//v/L
 +0lcXi7YLSh37whryNfegVdu/sg8/Pfm7DQ5N0XvKWCAhLTAl4PnkI3aP59ZoRMefFPZQZYo4b5
 lgnv6idN+73ev/no87sPliyrEKndAluvN3A83qXbpP7Imjj3GrpUnWBZOo5uf3drW8vMC2QbB8M
 XOPdkX+Emb+m89Mti62rGLR0ZG5M3nXwe2+G353ya+4ZTl1/YpzFgVtOWunHl7/vtD8hfptjoS0
 epWNi1ufCOhs4H/2L069fVOgZvLetLc1F5YY32K/2tgCAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB3 Gen 2 can't use the new bindings for PM7325, since the driver has no
description of its functions.

Add one, covering the GPIOs and the temperature alarm. They are located at
different addresses compared to the older PMICs. The PMIC uses just one
user ID, so its node is told apart from the existing bindings only by the
lack of the #address-cells property. All existing nodes have it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 977bfc0140da..ead1801c92e4 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -105,11 +105,21 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
 #define PMIC_IRQ_NAMED(_name, _periph, _irq, _type)			\
 	{ .name = (_name), .periph = (_periph), .irq = (_irq), .type = (_type) }
 
-#define PMIC_CELL_GPIO(_name)						\
+#define PMIC_CELL_GPIO_BASE(_name, _base)				\
 	{								\
 		.name = (_name),					\
 		.prop = "gpio-controller",				\
-		.reg = { 0xc000 },					\
+		.reg = { (_base) },					\
+	}
+
+#define PMIC_CELL_GPIO(_name)	PMIC_CELL_GPIO_BASE(_name, 0xc000)
+
+#define PMIC_CELL_TEMP_ALARM_A00					\
+	{								\
+		.name = "spmi-temp-alarm",				\
+		.prop = "#thermal-sensor-cells",			\
+		.reg = { 0xa00 },					\
+		PMIC_IRQS(PMIC_IRQ(0xa, 0, IRQ_TYPE_EDGE_BOTH)),	\
 	}
 
 #define PMIC_CELL_TEMP_ALARM						\
@@ -228,6 +238,11 @@ static const struct pmic_spmi_cell pm7250b_cells[] = {
 	PMIC_CELL_TYPEC_PM8150B,
 };
 
+static const struct pmic_spmi_cell pm7325_cells[] = {
+	PMIC_CELL_GPIO_BASE("pm7325-gpio", 0x8800),
+	PMIC_CELL_TEMP_ALARM_A00,
+};
+
 static const struct pmic_spmi_cell pm8150_cells[] = {
 	PMIC_CELL_GPIO("pm8150-gpio"),
 	PMIC_CELL_ADC5,
@@ -318,6 +333,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm660", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm660l", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm7250b", .data = PMIC_CELLS(2, pm7250b_cells) },
+	{ .compatible = "qcom,pm7325", .data = PMIC_CELLS(1, pm7325_cells) },
 	{ .compatible = "qcom,pm8004", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8005", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8019", .data = N_USIDS(2) },

-- 
2.47.3


