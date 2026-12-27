Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343767;
	b=czQscl3rOrnqdjL7PQflWfYXmH9tE6RF+vIlGOu3xZuAY1FX9tMz5CcLyE+sfCU+qJal
	 5R87ZEDNgn+YAVtzuAksJE62T69weYJZugjL4g2Cn1OTKy+FWxieKB4zMsNUyNaaUb6Ny
	 Y+R7FfMzezskO38O1bJUG9DfEx08gh2fcjaa/Gb9QqSUPOWabHHq11nUEXylU2jaf9cBd
	 M64Vy4060iV3bgXTGQpLj/CavD3W+SbPZiUpPCxXbeKdZygf2NYF/B07BwxCN7Ef1zhNp
	 8+Y8tEjyYV6KbSpZh6XZrlks7PN8Dd4dcXnW1RAIGPZAgEDU3ta20MkmOG+dd+KC7xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343767;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GRANltaB6jg/J8hK8W2xmJKeY/fjm/r8D77PXTkcowU=;
	b=XetBT+vcAdC2/8m8xFKGxJwCL82EJa75eTQO2v+XKFgrkomxbjnxL+4xyy3lpOU+aw9Q
	 YWkJSUkzjzARPbdwmNVKjVpGSHe+DwyMnXdl2p/+MiYeKxZvDZdT6J3UM43+fp1RNHOvc
	 UPIY71xkxT5UbmV4HWX7CS9hG2Lq1XSZUCa6d6yHcM/QBfEWdsJcidBu3SKm7s1uPvDVm
	 AcQivotu8XlNV60sYgBbNwgro9hk02wS1pFm5tMn2k/QDmVPgdAq7possVPNduKZVKdD/
	 9sC6zqx0PKyLV+8mr09buMe+658Aqo9V5ais9bAS5eR/y7IoPwBIyjchpqt9BERlV+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOA6Nn9v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A3360A2636;
	Sun, 27 Dec 2026 03:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOA6Nn9v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343766;
	b=VAELHn8pHwTIqFhHlxm9Bn8Q1NGKko0o11yfsPF1Ev253y4BpTXc2CSxBKyX4JNk4kuO
	 Udx/+mnpxOHgcrB4zfvKhhR2q0YD/fxdz55NdEgveYpEUtIbzJwROpDn0bMaIWFBcpC9C
	 N4mYJWf2otc2+EPNDftVEHiI+aVVMFyW5kQ/yTQyZmN7gZSIWlE6UloEvTBP8dA3OMR4R
	 A/N7wSbLY5SQNXEfvVN2IOeKmI3+c3+DyZxvGES+YP9ca1WNIPTmCQJJM7ryId+Bvu0Q0
	 PV+bbF/PaRtaWgVLWNXpkhPgncIWqKKAB9qFrdCKkOcWmg5xlMyyD33gyDvOj77uoNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343766;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GRANltaB6jg/J8hK8W2xmJKeY/fjm/r8D77PXTkcowU=;
	b=rxzt2YnHDdnIyIlQaU3dZdl/I/RpfPBnMussMCljYimGEejT26wRprnWG5TWLTJlV+Ng
	 9DW3hQGHyzSkN8g9b3/d9kw5gFpsUq1QFYe9/snJRpe04GxNUuXeGvwXSI1TfwyXiG+mg
	 Lb/4/EsvvieWvba/GszZAOD3fRkj+dR1Y64W0w7os34RrLap4TDXLVY3nJXw3oN9lBO4X
	 30/7dVbZ4l70Lm7kTNsE+XAnTW/j/57WSdkW21exUM5/BMGeFN/62XdgvK0L38e9ThVvP
	 hLgBpbpt0GYKIxkr1uTBLE++zZQ2uMnNOpvH7JsTU3ranjbeNq2p8Q/7tg16VjnxciA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E7091F00ACA;
	Sun, 27 Dec 2026 03:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343766;
	bh=GRANltaB6jg/J8hK8W2xmJKeY/fjm/r8D77PXTkcowU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NOA6Nn9v7hAhe8RRH1TcV20nOwOvgARMYrqnPRU/Q/JpHv8RjpDFmLmxJrL1xHoIt
	 JL5vcQmkjoezcir5MrPOS7ulsYz5C0KM+PF/gwhgnUieL4p+0BU4lFkHZZKVYJNoYf
	 sR2vZOljyZ2ubHDySxQXoaJpuWgoE8Xxn5pQlwppiApkvBQMQIO1HKWNH1HUwLUHA+
	 e7b0dPAHWWW8/XWe3pgVTDQ8tDu5R+eJPOvkzJOWA9/juUd2xPeovGk5ZWCqY40poC
	 PGRrHvDxRVjRgx88zTIQChHwP100RiBHSafy7AHDQAaiEX8ie185Bx5NeNYpsRGyG+
	 BLMnUQg945LSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45EB657F16;
	Sun, 27 Dec 2026 03:56:00 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:10 +0200
Subject: [PATCH RFC 06/48] of: device: Do not report a modalias for nodes
 without a compatible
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-6-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2391;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KxdwmPhs4QcSIs2fl+bIhYCznXnrT610v5VteUkd0y4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwitpkiBKxBvVujNes6bD148ZJPhS1g304Nt
 5M00JPD6ZSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMIgAKCRCLPIo+Aiko
 1dY2B/9Q8M4/FZrD4qb6nsnD4woYGxNRkQliGBFRccPnMV/PpuhVzbtFR0AcWQ/uWvVs/5QiAtQ
 pgNk1zVOWsMzOltRtD0vnoCWUupjjQgGOLNd3RvYr0XwsWXwmvZLJbwvQ7vCu7o8OrO2PVg6zoD
 wQbo5EXz1WFqHa3NPvUwjVWXVJKFgeSe0XVOixA0VFofczTvkeKBcPxGjZ5+7fhaYRlbblkkAu3
 taY36YCIErkOmEETjo5fZGpATTdtXHD2CTI9OYi7l8gMwmYaVJ0UhZzM4fMQW/ipKLw73+j9A8Z
 KSh6VlvLJRDQ7KbUUS8dHl7UQ9URFDB0nT+FlX1zkzWuuKpA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Modules are not loaded automatically for platform devices which are
created by the parent driver, but use a device tree subnode without a
compatible for their configuration. For example, the Qualcomm SPMI PMIC
driver is going to create the ADC, RTC, PWM and Type-C devices in this
way. If their drivers are built as modules, udev never loads them and the
devices stay unbound.

Such devices are matched by the platform device ID, so they need the
"platform:<name>" modalias. However, platform_uevent() and modalias_show()
report it only if the OF code returns -ENODEV, which it doesn't do for a
device with its own of_node. Without a compatible the resulting modalias
consists only of the node name and an empty type, "of:NadcT(null)", which
no module can match.

Return -ENODEV for the nodes which have neither compatible nor
device_type, so that the bus code falls back to its own modalias.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/of/device.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/of/device.c b/drivers/of/device.c
index b3dc78f2fa3a..a2f5d19b0307 100644
--- a/drivers/of/device.c
+++ b/drivers/of/device.c
@@ -181,6 +181,12 @@ const void *of_device_get_match_data(const struct device *dev)
 }
 EXPORT_SYMBOL(of_device_get_match_data);
 
+/* Nodes holding only the configuration of a device can't be used to match it */
+static bool of_node_has_modalias(const struct device_node *np)
+{
+	return of_property_present(np, "compatible") || of_node_get_device_type(np);
+}
+
 /**
  * of_device_modalias - Fill buffer with newline terminated modalias string
  * @dev:	Calling device
@@ -191,7 +197,7 @@ ssize_t of_device_modalias(struct device *dev, char *str, ssize_t len)
 {
 	ssize_t sl;
 
-	if (!dev || !dev->of_node || dev_of_node_reused(dev))
+	if (!dev || !of_node_has_modalias(dev->of_node) || dev_of_node_reused(dev))
 		return -ENODEV;
 
 	sl = of_modalias(dev->of_node, str, len - 2);
@@ -253,7 +259,7 @@ int of_device_uevent_modalias(const struct device *dev, struct kobj_uevent_env *
 {
 	int sl;
 
-	if ((!dev) || (!dev->of_node) || dev_of_node_reused(dev))
+	if (!dev || !of_node_has_modalias(dev->of_node) || dev_of_node_reused(dev))
 		return -ENODEV;
 
 	/* Devicetree modalias is tricky, we add it in 2 steps */

-- 
2.47.3


