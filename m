Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343769;
	b=prvlix1CuyRt//psjVanNFGFfsYDv60FBRo1b7jmKpliXdrj5zaAc6mw+f0WbShKB2/d
	 NVgyn42TZ2QHkDTtb3ub13NWAv4XUEGrnip0b6Dmn+/mi2s4Lo4BuOwBA7OTaq96MmHMh
	 U1ohMhrEoyrdU2YWZ9CT1AdqUHIETzGeQfjvyhglZHrYl9d6sX8dr/gE1ptKBGennpFpP
	 6rBWq8OQJuzNUUCK2iDrg3o9jcjwdq/HjCBPruK5aAbkk+JcDinMxNVR0OGiQppFBeG2d
	 8rY6tEPbRLXGi1EKHu6Yd0DcCxhhHAm1BFyNNTxXkLEPOLnjxBGsqrIvkXpEylQ7fkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9LPofTiCk2U2T9SzZIbQYDOAsVJkCRv2cxZPrdXsERQ=;
	b=gC4kYi5CDrwblH4tkWrJCpJr0Ru1p61dxNEVQY9UVgbVHHFFcdtRgVZ3LHLB129H2pQB
	 tvuS5VQazziv1QwGUN1WlA6pv2m3qG7//g9PU8UG8sNMxs6I0PC+etfKUIogNgtRdnskL
	 c/hnHpaMK3eZZ2WSvrpqHryQo+5XTiufnZhnWbKqu+ACq58OH+m6ctfZEJPwUPyJSIMl7
	 080+ED4xB/zBCOBzBdmn4Q3cO96yJEz8aMinf1Pfkzrhl/tMYI3u10VeFxHX3Zq2zAt6i
	 0RK6TnhwQy2bPw0yelrPnpz70R0kFypRxv7/bxaReFHTdGQEgenkaqWOCkPXxMeM1BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBq5ZTNN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F388860A5BC3;
	Sun, 27 Dec 2026 03:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBq5ZTNN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343768;
	b=BLcWR+V0ZbdsCZQolJXpDKRPnBIkP8rRR7+ewintouBRJkaiB+qZz3NttK3cCeZbREUo
	 heN6jtdB1VxQxPcEq81MQ4WqP6HV8mxntPJPzr/UU2v1EOVNsLUWcacrnMp+nkgph5PlQ
	 axDDSKexmxLB305BMmckhlVkiSoWgURApb+58IXvMt7SG4MPxqozOcv+QdvS56xCEko4X
	 USdq0iUfrMdg8I8H8UmT9LOoSt9WyyGU9n0TN7X4KyJqzr8VhP59pmV+uJ3NC4TMmLW91
	 IqPUyzoELYnEo2CQpcNdYinWLgtJi8xc9n/6gLn0yCCd4+tHq4kJmOj59+6BycNm6cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343768;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9LPofTiCk2U2T9SzZIbQYDOAsVJkCRv2cxZPrdXsERQ=;
	b=huepzDHpKI+waDL7DgFCu7XlBEoOwwdXb5FrnQWqUaKXpz57w6v/Jh4Pm6qj5BD6DOjR
	 9gZiMIYNMsKOt0D/vwMbRzXiFbdq6RgFqch10BY/dp2qU72/aJH/m2CqROiCSa16uFwrV
	 vlmZreyVwGDZnu0yMFMVDp1/Oq+EpEJU+4YGMRkSPgZ3mFnvO3LIH2YcatQAcQPFhcMtd
	 ZmOvSogAgi8UjjZD90RjX9P0FNZ1oHCXUi2xNH4F7ghfJpvON6EhAMNTTbov7SOxp82L5
	 zyHbMC7DMffkpsjmUvEetibuP92u6OhW0aYiJTm8zPobN6RSqo6M47TZweKCPMhbsNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 087151F00AE7;
	Sun, 27 Dec 2026 03:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343768;
	bh=9LPofTiCk2U2T9SzZIbQYDOAsVJkCRv2cxZPrdXsERQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oBq5ZTNN2yDtR1GvDDEGiyydZ4B/3dSOzWB9ud6Lz1rnrJBDNk92V9e5UXg5sNXqp
	 cohcRoIpDff+hAYWPAKGNYfoGZuHYZCGhW0aVHlkLnfmpb8uPnkM1hz5T9W1/+c3hT
	 xj6QUlKipUS8icTUEkv9foSiFD1tBSRE4bFStlawJtYYKwtXmZt1T0TWH1JX0LZZRS
	 qPnwkBJWVUwkOgK0oDm/AQ8EyzEb0hiCqjf89UDfm7s+oBRxexQWIy0HsYIpCgck+w
	 Tu6H3z2QSrozYT3HdfUfmaafn3/8LbftiVl1X4T0Q16hDMyNaQZsESq+radAIPeHe7
	 lfgRwfFiEEVTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B97D57F1A;
	Sun, 27 Dec 2026 03:56:00 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:11 +0200
Subject: [PATCH RFC 07/48] mfd: core: Allow cells to share the OF node of
 the parent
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-7-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2268;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=0NGFfO74JoetS0bcvI8A4fPh6lTov99O2iOlTwoi+m0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwjPNfCRlQhYcBFnBT4K7YXV5daWUAS6fmeu
 FRurWqPhrCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMIwAKCRCLPIo+Aiko
 1asVB/9K7Q0P3sVdnju/j8XxZjeCmtrSXT15/7G1Izmo4gqPKe8sIZWBzIXDEC6qIUSwE6JAoAH
 59sH0AKLpERcG1twHjt/88kOWgDLfTXXKyzoCz6Td3719nwzvzKPabhuOGTOlVnQz26IkjvsY4K
 5KptD1G44EczP8rNXh+O4z+ts11/fLYzKDUF2EuhcyYGqD2jI5mDLpFzxugV91DDNm+rgN6hpwt
 sh+YEI/w0gA+g0XwTSqLicZgArRpK9zJhPj6TsCz/N6nwPhf/juuDFAagHtH8ATZjWKOtQuUtK3
 /iCmNY/IB6NA9K1mDxiPunb8F+Qf1LopwT6oHHlnXNnsTgKu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

If the functions of an MFD device have no OF nodes of their own, the cells
are created without a node. However, a function still needs one if it is a
provider, like a thermal sensor or a PWM controller, as its consumers
refer to the node of the parent. The function drivers have to replace the
node of the device while probing it.

Add a flag to share the OF node of the parent with the cell and a macro to
define such cells.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/mfd-core.c   |  3 +++
 include/linux/mfd/core.h | 14 ++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
index 16ad4fd26357..7f5dae618568 100644
--- a/drivers/mfd/mfd-core.c
+++ b/drivers/mfd/mfd-core.c
@@ -191,6 +191,9 @@ static int mfd_add_device(struct device *parent, int id,
 	if (ret < 0)
 		goto fail_res;
 
+	if (cell->use_parent_of_node)
+		platform_device_set_of_node_from_dev(pdev, parent);
+
 	if (IS_ENABLED(CONFIG_OF) && parent->of_node && cell->of_compatible) {
 		for_each_child_of_node_scoped(parent->of_node, np) {
 			if (of_device_is_compatible(np, cell->of_compatible)) {
diff --git a/include/linux/mfd/core.h b/include/linux/mfd/core.h
index faeea7abd688..12bb550413f8 100644
--- a/include/linux/mfd/core.h
+++ b/include/linux/mfd/core.h
@@ -43,6 +43,14 @@
 #define MFD_CELL_RES(_name, _res) \
 	MFD_CELL_ALL(_name, _res, NULL, 0, 0, NULL, 0, false, NULL)
 
+#define MFD_CELL_PARENT_OF(_name, _res)					\
+	{								\
+		.name = (_name),					\
+		.resources = (_res),					\
+		.num_resources = MFD_RES_SIZE((_res)),			\
+		.use_parent_of_node = true,				\
+	}
+
 #define MFD_CELL_NAME(_name) \
 	MFD_CELL_ALL(_name, NULL, NULL, 0, 0, NULL, 0, false, NULL)
 
@@ -97,6 +105,12 @@ struct mfd_cell {
 	/* Set to 'true' to use 'of_reg' (above) - allows for of_reg=0 */
 	bool use_of_reg;
 
+	/*
+	 * Set to 'true' to share the OF node of the parent, if the cell is
+	 * described by it rather than by a node of its own
+	 */
+	bool use_parent_of_node;
+
 	/*
 	 * These resources can be specified relative to the parent device.
 	 * For accessing hardware you should use resources from the platform dev

-- 
2.47.3


