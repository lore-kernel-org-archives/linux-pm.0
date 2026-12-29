Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561187;
	b=4T9101ENV4N/YQLRjE23p0J1SGSmbYe4z61n5YtS4Y5I0hg5OodWnIyLHM28vB/hVk0S
	 g1vqrVRsWZBJYXwTphOLtdmk7ZZk5o61JrqLvz97LI1m1JxXV9jHJVyqzai5Z5ayW01eJ
	 o6V659iokSD+Os3+iDxqONqjJmNYtT5AebKSkiPN7EcP7HAymQy6G8Z4IVGI/6N+Yu5mG
	 KgSi901sNtz1V/nG2IGfzlQ3oj+4enkDxAwGlQtsHJpN1Or7bJSCLjmUP049VrHYA5fNT
	 2d386+MRi8c/hdLsDg/ebV6CD4cW8M5SNiTPUcC51ULrPCvIZ6lZbziSQp0Aea0M0fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561187;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G0EMMxAdlwsz7ejnorzJ2omIJX0b7DRzGxSRzRiSql8=;
	b=1BB/jAh0LL6CJ73qCrENuSXKixBpaegvaztigHlOOaEoTD+hHdVLo43TPmszlUJb7leg
	 QTT71NfGY/0iW+BPZtb479kIR1YQOq90MiG+9faB0HMxx8K09HUrrLe+xtgG69bg53OqJ
	 4qMl+NkA5ExsMRplH75NnSQn6AguQmV/pQgajt9nZy/+iC5+DvHmfXU2JOKowXjW7adpl
	 JFhfEUazhTzDJvTvA0POgvK3RQUCYY+dmmCJZLtI+w8poZUPZdZkc/avQsOE1OH0vZxDs
	 CuIa+jLAnwnBrDEXguhzHTcQQpagWSgvQ/2KAcfcRG4eUObXbPVhY4sxJXj6lIyP5ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ibr/ziYn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C149760A380B;
	Tue, 29 Dec 2026 16:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibr/ziYn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561187;
	b=i0dKXiPI/TBLhPoJdx/ynBILKE7AvqwXC7XJIJJb6NXfx42aL3GzBP0le8M4Mg4+oMHW
	 U+RMvkH+5I6Qvp/1BuvIee30iboDmAhQ2xaFEXOP7cmfqJU2Adlhglr30egSlM8C79n8C
	 RRZUfwFgb+RKU5y4Ev5DP8+9V/AI22fKtc/0cfdgGPp48TE1UespeCIJLABhSqNibLtsU
	 1am6TJ1ff+mer1y+R+1CAlGQtJyl5Gt1GTLuYuK3DPa0Z6FGLWLDWAnDRygPDXSz+9fso
	 7F/b1UQYa8aa2Jb234elgufyhWwEIrnWWpe+JQ9Qt8l13giJMzwXm4mHFVb2GiVDCGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561187;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G0EMMxAdlwsz7ejnorzJ2omIJX0b7DRzGxSRzRiSql8=;
	b=1TPWjPtYwXMbi9scuVF84cy8Zq+kFRqQuxZmqjXPywqcJoTao2Lfn2+Y8jusWCWw2pyj
	 D06N1u0dBJcoiI9bqxmimD9/OMXhIkFpdSjXXmkmh5MD7HhmPWV3CnJdhdM++iDnztjBS
	 Lb7PHRHnn6rlY32KlKDSC0vcPW1iy7adDFaqwKhHWc7e6OmPoi+YAkhnAxndOCvudJdDu
	 XySM9iSUYICW+XS22ggI2lJYokCKO415TCXq9/BsQx1B3GTp7V8mmYbXLC6qV9z8s3YjY
	 6sRhD/Fzc1mv5QXHoBWGidVaklh7ydJCPF1R63cys9QC7uBcRf69wp2YTIABc6WY13g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A2E21F00AF2;
	Tue, 29 Dec 2026 16:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561187;
	bh=G0EMMxAdlwsz7ejnorzJ2omIJX0b7DRzGxSRzRiSql8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ibr/ziYnP/NrOVtExBBaUIj/2D7Aj58yNJ/tzDLAGiYmz6v95vaPwJMLESjVAClTa
	 e6AaMxnNxLKa3j2BvU41OQecM7j3udKBj8iFoaTcB49UxYlnm98hoHjCW3Zzumv2sN
	 i3ZC2UpioQjQB5YnWH42SYUjEi52Ow1KvXupha2ylGsxgIp2OOMc6BfCnQugNxqWJA
	 LBzeD0claDh4sWAc39zm1rIOfIrBuorHJqBtRVkfXBfiJCG2aaYcsx8KJgbo7gdo6t
	 cIE/Ur00vFgLNNyoCMqgeCJSMPv1dncbwLXID7g+hB8bdxhw3YO6RmGva5cZAUuxpW
	 L81ZR+SnSljyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DA0A587DF;
	Tue, 29 Dec 2026 16:19:22 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:33 +0200
Subject: [PATCH RFC v2 37/55] mfd: qcom-pm8008: Fix temperature alarm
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-37-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2650;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=d5xM2PJ7lyg5bxIw8UdgA0jRE/cOM2ottF+IXVrkCGA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91VhOQNFnGq78kgi79WXnbVicjbzGfgeBXAO
 U/EfpEvN0GJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdVQAKCRCLPIo+Aiko
 1ctXB/4lB5GjFLRDYiMwvbTlXMiljNvvDputqWEkyhQeEVJYiCpVHqDxs6GQLGZctWgo4kalFIY
 3J3O+J1XFpyWzxkZ0Dah18b+/hN68mywVmF+lcva0NIwbg6SjXCBnVgFtZw+T8bPqyboyilh4qx
 7t+FCUyCzJcQPKLUZmcAW2VtNCry/Jc5pfxoniO4odXKnlvxytIWBqzjmtYtJmYc0BAKeHoa4EL
 Nuzm5uqyC6sC7yenPBAT/Zjf20R+CLeOG39tJWKsVnaOXuM3cSFbXkglzwd618Ir65sUpfStj8N
 hPZiGFRZMPPc+ZFmn3jk7Caenj7Xa7t0clbe+fMJYkbFMbh0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Boards using PM8008 describe a thermal zone for it, but it is never
registered. The PM8008 driver creates the qpnp-temp-alarm device, while
there is no driver with such a name. As a result, there is no
overheating protection for the PMIC.

Use the name of the existing driver, spmi-temp-alarm, and share the
device node of the PMIC with it, as thermal zones refer to that node.
Specify the trigger type of the interrupt, both edges, as the cell has no
device node of its own to do that.

DMA is configured for the devices which have a device node, while I2C
clients have no DMA mask to pass to the cells. Set it to zero to prevent
the "DMA mask not set" warning, as neither the PMIC nor its functions
perform DMA.

Also describe the base address as IORESOURCE_REG rather than
IORESOURCE_MEM: it is an offset within the PMIC, accessed through the
regmap, while the latter claims a range in the physical address space of
the CPU.

The alarm has been broken since commit 288b550463cf ("mfd: pm8008: Rework
to match new DT binding"). There is no Fixes tag, as this change can not
be backported on its own: it depends on the preceding driver core, MFD
core and temp-alarm driver changes.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index 8cdf4fa5423a..d55873470fc7 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -161,13 +161,14 @@ static const struct regmap_config pm8008_regmap_cfg_2 = {
 };
 
 static const struct resource pm8008_temp_res[] = {
-	DEFINE_RES_MEM(PM8008_TEMP_ALARM_ADDR, 0x100),
-	DEFINE_RES_IRQ(PM8008_IRQ_TEMP_ALARM),
+	DEFINE_RES_REG(PM8008_TEMP_ALARM_ADDR, 0x100),
+	DEFINE_RES_NAMED(PM8008_IRQ_TEMP_ALARM, 1, NULL, IORESOURCE_IRQ |
+			 IORESOURCE_IRQ_HIGHEDGE | IORESOURCE_IRQ_LOWEDGE),
 };
 
 static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_NAME("pm8008-regulator"),
-	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
+	MFD_CELL_WITH_PARENT_OF_NODE("spmi-temp-alarm", pm8008_temp_res),
 };
 
 static void devm_irq_domain_fwnode_release(void *data)
@@ -239,6 +240,10 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 	}
 
+	/* The cells do not perform DMA, but inherit the mask */
+	dev->coherent_dma_mask = 0;
+	dev->dma_mask = &dev->coherent_dma_mask;
+
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
 				ARRAY_SIZE(pm8008_cells), NULL, 0,
 				regmap_irq_get_domain(irq_data));

-- 
2.47.3


