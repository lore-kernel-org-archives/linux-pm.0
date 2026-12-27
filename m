Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343778;
	b=BT0WoAByqzvQ8hlpme+EOxHpxosczEr4KYpBke8c7G6uP/drsUjWrNB3tQXYwZl8uPvr
	 IS8MWfCyozgQ+yL7aKTgOJPG8MX0v0mQq79U82ZFUz5Og2DTYhPFcVhZ/sqIaCizrbQN8
	 93EJAXsH/yk+ZhISNprGLuYiY+Gu87iXEdhL2K7E7ZZWkRA4uznS0eSSbvx9XisTsTjwG
	 PSxndus4HMGi8ygYsuTt9E43ca63uLbmRoSbiwDKZuIBqXOjGexjnIuC4rYsRzXqRmsiN
	 ncmNlTcOIngW0hwdL+PHwXbvoY3mWCUgUd2avTfuJLefOEPgr28umFlzeugTIS272Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343778;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUof6VHcvaE78SlBypUXF7I9/SL+v2FYC0g7TJ1iimM=;
	b=HW2NDwbKJuy+2QDfITOUj62eBwbsLiru/ifx6YkbQBkauVqQltxh5iD+X48MtIf1Trhg
	 9YKfnegz+n/y/EOvJXSYAnW3ctXAA/HOLjcWODeEFer7MEgL7mRkt/XR/DNqMQ8hlVKva
	 9+r5x63zBvw1kCC0LeLcDZLue1rNugUnWi0lXmLycpkCu7z87PZlXJ8t1kCR6Vy5OXIji
	 xEZXIzW5axvzN+NangtHlVWjk147umQGXjUjlHd2l0a/eJ1DFVecnmyLm/7mu6lPzRYto
	 xMVNpwTAsY6IEEb+JbW4PyzSalsOEUvLUkmwEcs8cezSafe+ZXNYlpd3JU8FQjJ60YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMrRezBX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D064606B683;
	Sun, 27 Dec 2026 03:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMrRezBX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343778;
	b=ezvVRrIONrs25T4Ad5hfJnC0hsmo1YyPB/IYL/LuZVvG8mv3tK9rNLdJOVdvT0t2mmn8
	 GNGGiLrUBnyzFW1+TfAEqPm//FwtCAqqr1na56H2ODsm9XuCaPq9Dfyqo9t/IguRiJ5Uu
	 sMszpiu4aAgWOuL2JSzance2ipKVwcyukoctZXpsdn/daOGFTzMmg9Byy+mOmQb5uGv5T
	 bOpwvkSI2LnKUE5Uu70d1PerJkO6xQloyQKbQ+foVckgS/jVOt3XdwEtfJTrkgpg8otb0
	 IsslyTeX00X8N+69EJwNEGF6FD33fTVTdfQ69UXbtwJMDPUJholHk6132q4Gac8Vhnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUof6VHcvaE78SlBypUXF7I9/SL+v2FYC0g7TJ1iimM=;
	b=az2YomI4dOF2dQ5Odcd4YKnbAB5kQp1eGPOp0lNo/EbeR3em9MB7Oo6JFFbHSFESguck
	 qiTr9Or5wkzhyEJeE+QY9Bb00jz8YLJSvXVWZJHrGablVdBgh3tusHwM9vD8EnCdl56dF
	 8m8U9uHLCRqiijDAzKee8dbRYlIeTPBcqi/c30njyYLmg0wZ2h8d9G4EcC7ywYMsjvwGE
	 wEQYxLPt+aHQvdfNBFOWFhh5adU6dzya6nEuSoxG2QJgCU8bdficj4137UICmqvcVXx1/
	 96DqpujbQXNXdRnA9piFLnddkdNYgtAbpxkmzbjWMApAJVPjIGaZQ1h3qCHeq4+psXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E82B1F00AEF;
	Sun, 27 Dec 2026 03:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343778;
	bh=QUof6VHcvaE78SlBypUXF7I9/SL+v2FYC0g7TJ1iimM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dMrRezBXbR2JZgqPEWeUGDISjdn2vvwftXmHyXG4CUZE69pL9n2D0iW3bF24HJbLr
	 q67/q/mDAU2YnGNO93QstRJh/88TajeiH+tNWZN3Bb6gxSGE13D89lsYAFEJgxMEXg
	 ksFRMaM1LgovRKwiQcvH1ZCTsUfCRkTRqg19J7mOx/pJPY8FtrmgfP1/ZSsrJjIu5q
	 bwjagMuS8Q6pC+D3kr9xHVQDtcHiicht0DOOg6FrfQWnetInOaFSMq5yYSVdLzjavb
	 EyBVOxCcRtN/32j1XXYSdZ1BfBFFs+kcFyqjUubTro49vstxam1qsIpoWbWFxaD7Oz
	 +TkKtO2/g6bVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 98CBF57F52;
	Sun, 27 Dec 2026 03:56:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:26 +0200
Subject: [PATCH RFC 22/48] Input: pm8941-pwrkey - support devices created
 by the PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3333;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qZFS82hoZDjoThBv9GKikPjlioVQW/BPfWbppExmtwI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwx95PGlG7cGrtjKNqnZbMthuWFHUTvya360
 jPCQwOISleJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMMQAKCRCLPIo+Aiko
 1VopB/4gxpKe6kJN41IRHcYgh932cHsNWdBQIt9DG7evVWD7lfkpcxPVbxy9simb/ov4xtRjY0r
 sGJw2CExyKlSMPXl73qurMLYckiP4i0pd/beuAUS9DAvY8rX6u83aepUgNyvVu/fQc1AvIr4HoB
 f/k69U82uGucFqd9MJf4lWm3aD4Pzzxjs0hofFXtR/tfK6h2C0ErDLwRAAz/OnWjqkruJMByxMK
 XifoTaSWZ9ZPtuXJ57ldQ5m+hpPcMvcCQ43jBh9tAuQzh1baNVgYXAg1st0Q+eO2ZUclFiLoAB9
 RJy4iuEYp+el5eQigFB5vV+SLDoGtrvoCfmJyPeIEijwsCO2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register
base and the match data. This prevents it from being used if the
function is instantiated by the PMIC driver, as such a function has no
reg or compatible properties.

Use the helpers which support both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/input/misc/pm8941-pwrkey.c | 44 ++++++++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/input/misc/pm8941-pwrkey.c b/drivers/input/misc/pm8941-pwrkey.c
index 034db0ccc9b3..666760a42450 100644
--- a/drivers/input/misc/pm8941-pwrkey.c
+++ b/drivers/input/misc/pm8941-pwrkey.c
@@ -18,6 +18,8 @@
 #include <linux/reboot.h>
 #include <linux/regmap.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #define PON_REV2			0x01
 
 #define PON_SUBTYPE			0x05
@@ -271,7 +273,7 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	pwrkey->dev = &pdev->dev;
-	pwrkey->data = of_device_get_match_data(&pdev->dev);
+	pwrkey->data = platform_get_match_data(pdev);
 
 	parent = pdev->dev.parent;
 	regmap_node = pdev->dev.of_node;
@@ -290,18 +292,28 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
 		}
 	}
 
-	addr = of_get_address(regmap_node, 0, NULL, NULL);
-	if (!addr) {
-		dev_err(&pdev->dev, "reg property missing\n");
-		return -EINVAL;
-	}
-	pwrkey->baseaddr = be32_to_cpup(addr);
+	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
+		error = qcom_pmic_get_base(pdev, 0, &pwrkey->baseaddr);
+		if (error)
+			return error;
 
-	if (pwrkey->data->has_pon_pbs) {
 		/* PON_PBS base address is optional */
-		addr = of_get_address(regmap_node, 1, NULL, NULL);
-		if (addr)
-			pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
+		if (pwrkey->data->has_pon_pbs)
+			qcom_pmic_get_base(pdev, 1, &pwrkey->pon_pbs_baseaddr);
+	} else {
+		addr = of_get_address(regmap_node, 0, NULL, NULL);
+		if (!addr) {
+			dev_err(&pdev->dev, "reg property missing\n");
+			return -EINVAL;
+		}
+		pwrkey->baseaddr = be32_to_cpup(addr);
+
+		if (pwrkey->data->has_pon_pbs) {
+			/* PON_PBS base address is optional */
+			addr = of_get_address(regmap_node, 1, NULL, NULL);
+			if (addr)
+				pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
+		}
 	}
 
 	pwrkey->irq = platform_get_irq(pdev, 0);
@@ -474,7 +486,17 @@ static const struct of_device_id pm8941_pwr_key_id_table[] = {
 };
 MODULE_DEVICE_TABLE(of, pm8941_pwr_key_id_table);
 
+static const struct platform_device_id pm8941_pwrkey_platform_id_table[] = {
+	{ .name = "pm8941-pwrkey", .driver_data = (kernel_ulong_t)&pwrkey_data },
+	{ .name = "pm8941-resin", .driver_data = (kernel_ulong_t)&resin_data },
+	{ .name = "pmk8350-pwrkey", .driver_data = (kernel_ulong_t)&pon_gen3_pwrkey_data },
+	{ .name = "pmk8350-resin", .driver_data = (kernel_ulong_t)&pon_gen3_resin_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pm8941_pwrkey_platform_id_table);
+
 static struct platform_driver pm8941_pwrkey_driver = {
+	.id_table = pm8941_pwrkey_platform_id_table,
 	.probe = pm8941_pwrkey_probe,
 	.remove = pm8941_pwrkey_remove,
 	.driver = {

-- 
2.47.3


