Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561188;
	b=U2c+j5UsuviZAvJcPt7EDFPnJ5kUl/4G9P/PxNJmPhWp3760iUW3QBV5cyI5bM2t/OEo
	 JVChN/YYsCwGgCKPkTir73GlauP5F+J5wag4VPb6iTZqpYfsNuRK4ON9iq2L4VWjqzbPj
	 vAZN0lNaZEvfSrEWS4rc94dVKycUEZ2058doqla3SxEdUemyXFOf3gbJ3PTZYjG/HCWXz
	 qumlxGN8SWkzpBvpgItS/ytU8kOviM9SFpGFwsFPxl56aV/PfBt2/AnIbaY0IKmiQZbfw
	 sKfSqXDyPGIcq9T3BX2qsY1scNav6ET20BJngB9/kko5cQEUNq9rt4lZPJACOwVEaCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561188;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	b=EzDofzCA5v4PgjLy+npowSupYus9C3HToWPwIrXMTbCTL8Zz6kjR8DJAB+HGu6mc22OE
	 c+x+XnGdVYMyNxeGH1vjqjPunxy0scTQ9tBUa+zrP7Plr/J9uARrDG5k1Qr/0uerK2UHF
	 QWcNfhAsPwhkDRyhLz/mOmcfi4AqdF+8C56VdvfPMD5WmxW1zSUy32yuWObnjJOETG8J4
	 Yl6IRc8+HjSrDcjq+LTrwuUyxzdq02juBtSTrEBdSE77Xsg+YX/jwc8EVgYZSemeEU7NQ
	 KvLyjieBf0QdgxlPvQ6dFkqDmdD/xhaAwfqgvluIE1+P+9ncG6+KebJO262tl3LVRHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGt9MToa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A97606A508;
	Tue, 29 Dec 2026 16:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGt9MToa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561187;
	b=urukvI3DD9MJM9woZ7HnHnVdd6WCHZUx/GVjYu/GgCDAe1LNwFAGW9g4TaQvpZKP2wka
	 CyVPsLv1jDdX/UzOUBcju68TsWa7R7qfxB4NoY2tvl1EC6A7oMEajWPYloW7RaailEIMX
	 UvtJv8bTnfEsM7OUWlxplrRF/lyQp2hzWP5M3hrUaU5nv3ME9iC4xyjhsh2UfvKn2yuHU
	 9QygZz9nDNbLzqGOoGVWLwFXgX2zEVXbTGbZYUMT+pDJeADQiqzYb1b3kmA7MqcsXpxjq
	 LJ/nXpD0FSJPmCzIGxi/VrOQfmMO5MstenlPAhiSlPgPuI+MzcyFLE7NFCw9O2hNznw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561187;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	b=vfsBlLSzYuA6YdlwnRL+43Rrr5n1aRqvS2Oe4f1oqRJC0f5JLsl8MJswM5ffZ2kK0HY9
	 jaQAU8LUK7Up0Rk0UPgC8GOectlqM5bXKdaQIueh569NxWV7bHrvugZiCiMvyLT+vB1Bz
	 mkel0pSh80fvqBsCLMEf1oQ6mh4OaOZD7mP9TNOW9MWOWTfX4Y0MWLnDg4e1+F23yzYUZ
	 /1B9vG8GBGlqU5PmwhduKLkd15iubdN1Fj4V73EyLtIcycNhL2yofnMchP5XzYw8ow0uo
	 W1hLIksLcgcU+wcFeMQCyrxStK2c/Muf6xWilnUtV/FFTRN9gD6Op9TIUlioVzg5xWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5BD141F00AF0;
	Tue, 29 Dec 2026 16:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561187;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mGt9MToakhHD442ehMQsxxePBUiCN7dQ6/9J18pyAGdd49zz+nezFQSwpYznprRVT
	 RYQ/kR/fuWYsPcRNZcM8vAaG2fCIcBkTq1Z1eqMdaxfQo3pyrzgA1XcMbXV3+H12jw
	 GUFfH8imoDt9p7Dd693IcPLMPIrVkDLuR6aevLI8qKelIMdVaOClV9YR+RG8VcJLsA
	 kOghwr1bR9nBOJG7Ig35XuCj2TtivD5r5roR6TuUPrMF+jIzPSLHiU621pAasVl6Db
	 tG+9BkrZgONgVEoNSHxhvn3ap6NcAhGSSmuwETvsqLPLdeAILvmoCmVgr99yR4Qb59
	 Veqi6F69sqpOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF6AF587C7;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:27 +0200
Subject: [PATCH RFC v2 31/55] leds: rgb: leds-qcom-lpg: Support devices
 created by the PMIC driver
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-31-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1873;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IrD70q61yN2AbJhoaWeIrQQ2a0HAwfHwaFO5cfwMC+g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91LD/8C8fu9DvPSi2fv37FJpzl+G2ff2Si8Q
 Jo26JA7UIeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdSwAKCRCLPIo+Aiko
 1d6fB/0eNM1bmTsXEtUG8GldJLYihD7oA1TyinA+wEYAebs8CdfVyNrVew1Bh3uv8dHS8FDWqzx
 99dXfCVIY0skqZ2AbTGj/HB1vAk/vCnDNzwp7rE45PKBHB54fGiCzzb15yEc4Ymvs2vNeImioXk
 apz3E3CRXqW6B718WrG+7akqnOwQUPUGsCQedWAoByyerUzj7nQ0/+64PCX4jjkTXBwaLk2Wia8
 fehozBuUODlNNMuTsoDY17WUlpDf8vslva8PQcRJOPyqOxrwTpGhlMR9WOfxTIrHs3wou+66bMg
 NV9FcQz/Rbreoj1fPj/ozbNcHGe2/YDNnR44l37CgOuqjm++
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the match
data. This prevents it from being used if the function is instantiated
by the PMIC driver, as such a function has no reg or compatible
properties.

Use platform_get_match_data(), which supports both cases, and add a
platform device ID table, so that the driver can be matched and loaded
for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 98e39e03b9a1..ee49418f97c3 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1605,7 +1605,7 @@ static int lpg_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	data = of_device_get_match_data(&pdev->dev);
+	data = platform_get_match_data(pdev);
 	if (!data)
 		return -EINVAL;
 
@@ -1841,7 +1841,19 @@ static const struct of_device_id lpg_of_table[] = {
 };
 MODULE_DEVICE_TABLE(of, lpg_of_table);
 
+static const struct platform_device_id lpg_id_table[] = {
+	{ .name = "pm8150b-lpg", .driver_data = (kernel_ulong_t)&pm8150b_lpg_data },
+	{ .name = "pm8150c-lpg", .driver_data = (kernel_ulong_t)&pm8150l_lpg_data },
+	{ .name = "pm8150l-lpg", .driver_data = (kernel_ulong_t)&pm8150l_lpg_data },
+	{ .name = "pm8350c-pwm", .driver_data = (kernel_ulong_t)&pm8350c_pwm_data },
+	{ .name = "pm8916-pwm", .driver_data = (kernel_ulong_t)&pm8916_pwm_data },
+	{ .name = "pmi632-lpg", .driver_data = (kernel_ulong_t)&pmi632_lpg_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, lpg_id_table);
+
 static struct platform_driver lpg_driver = {
+	.id_table = lpg_id_table,
 	.probe = lpg_probe,
 	.driver = {
 		.name = "qcom-spmi-lpg",

-- 
2.47.3


