Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798343787;
	b=m2xveExhHjCD1lPWG2yS2k5SZWF067e4SYa7FIdLCpGVu2SOSGh7CLnTt3DrSXTh31Xm
	 Cy/FkX7ubICyCCG/4KMmhgD7IITzy2w+3ulDDWnk42lUPQ96zEiGXtIuknrP4LEdYoA/F
	 rgf3nFjnBJFg7KnXgbvncOrLg7mS8EbFbs2eAiZUj1B3gUfSa0f/k+i72vJw7e+FZ55GD
	 DsD0+6CMVCFvk/xj3CqJ9UElyaxYvfaulD39EccsHyvdDq1sr4oKd/UWiK0xtgX+hiT64
	 L3w8eQht79nmdc3MW6SR05zjGv56kibGqbRVWUI76bFAw5/3BUSNSqFDZcVpg+r/HWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343787;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X0GdC1sQbYcRUXtYWvqE8Kh2pYsmBnNFqgrRMkc15E4=;
	b=3Q6xjYukf+sygjWkQrYzp/ghgSUZ5hdRzdHJvmY9QwLL6JGK9VHlPcd+aZSh60twxnnq
	 +3SI3entYJJJH2rdD9cf0ztDWWkIhDkuMDr8DssS7PDHPJuKz9uDdn+Ia5XveAQBx+os7
	 jAgWMCFv3BpPfA5dj5no7DI12Jp/AUGNO+4usFfO6kHJxI52ies6erarIs3xlHnzJ0GWj
	 iz2EJN6v5rdkJVzH/U06zuEoe1PUCkrnx3i1/6BjQMS3FZ/fpx3zD2jruDl0xDAE+CR6U
	 Q2MFWhbPznv6nlxgrWYL/oAZbpfhB+mNwZk2aGZKqow/kPf6AzQt3ELiYSGE9lJabpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JewA3I3m;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6AF6071153;
	Sun, 27 Dec 2026 03:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JewA3I3m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343787;
	b=2sU7scHxcyfa/nEkGaGbOy9/qAfPXEuxA73OpLNjrNGWNK0HgqOBJzoVwMPqztDRs8I9
	 X7vRTZ/RbHfP1/9Z4WRLVGkOxP4lDJLtD9MAcEDNjSR1eqwc0cQXjdZ9MuS0BN610UG8z
	 gSrbFd569IRXwzbem7DRxh0tOmo+f9UCkdPI35Pwo7VKL1nfqcyEFHTLqGZUYEyfbTGbl
	 bzm1fn+9OlccDEAcZjP7hkzDS/i+BNpeJqExCAPSbqLyay0qVqDEtIp6RmqKmDk6+tsUh
	 052oBxMUPTFl26bEZ7Q9JDR3QlbX11ewJJzArgUn8xUkDMRyA/5BXC6An3llRvpVRBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343787;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X0GdC1sQbYcRUXtYWvqE8Kh2pYsmBnNFqgrRMkc15E4=;
	b=ePjxfFRQzCkymcyplWQAEx/JR2pIFH7apIshUmBPWvuDCZoxZXL2vFYbon32mTOubXBQ
	 UFDvvsNv3ICUSgjl8A1tkczft55zROuSWFhMVlzB0MppdNSeuEukx71iYm6D5AxK3W1NC
	 AS9av7D17nSwO1fITy8uIDf7uwBnPQq7Q9XB7xlOvin63BBxBVza/YBn031OjGTYjI1Xj
	 Ubj9dhJNzlAv+IlK6YYfWwBeT66nNzmTi+1VNXhOUfrP5gJtI2vVzT//7ssn++euJkonB
	 R8TynSD8447uRMNB1sH4XzBF8xXcEmb0qCrwpHzv0ntYND32vSO0sbOl21Q/DxX68vg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C3361F00AC4;
	Sun, 27 Dec 2026 03:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343787;
	bh=X0GdC1sQbYcRUXtYWvqE8Kh2pYsmBnNFqgrRMkc15E4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JewA3I3muOxWqg1CzYqD0rNC+5tiwqcZrOuuppBULpzC2HQJHwlcob59Z3RQvjzWP
	 9f8Yf3GrR/+PXqXKJLJTXZ7tUjUlP1mAZVRjUowKsBjC5Kii9aJ/VYqp3smFvPqOXA
	 1KN6SI3eUTEY7PXmoSqpFES+T8r9ZYa9Mv/ZbdrswprIoWuYvBUdFY1qBt2ZZSLP1H
	 UiNiZDxsmod9zhQlI4S6FLYIjqusFEYLs7odbPb8z/uTQJ3s4srzknysm1NxoDLKlW
	 m9VWMCa/sbxIWdcykXVDMUeeeuBayCpStAG6V8iASaQd9Q0l5+GYsvYzSbwBdrJjUT
	 pb6Qx45fGDv8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D582657F80;
	Sun, 27 Dec 2026 03:56:07 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:38 +0200
Subject: [PATCH RFC 34/48] mfd: qcom-spmi-pmic: Describe PM8150L functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-34-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1570;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=var5vXFx1yv2W0o+1V05gAF79jUkhUDBP7R+e0EEHMc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZBj01EkJBl7C27n7FZaqtcz/xLeLVX8n2D1PVL8s/+6
 egJJ+h0MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAiX/XY/7uEM/EUxKv+tdoi
 HS9wvrhXQGVr4Za9ke4fz96+U/HG8PmrCTOdHQub5seYrpU28mFd7nUnzMEpMSijJaqg4Ue/t9p
 hsfcX3yu/OtS/SkrQUyvipnZ6XV9mjcpJHUsVpa06Cf+Epy4xr5npYdH188figlqvxM2PzBk+zW
 CreehjrrZugUqZPvvyBRNCWKcl3rzmW7jyfNLHfuM/fmc/fzDbcqhY5317fOW0418jLllNlW+cu
 P77pKd1c23krkQ7lvZmbeyWtCop3vLtyZ1nFb/9y30TUrUrXM1kFy+5NXuhiNKJS5misUZydVfD
 5zL/cBBx1pNbILfa8P25xqrgu62rGsqXTnFQOLXjko4PAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver can only handle PM8150L if all its functions are described in
the device tree. List them in the driver to support the bindings which
use a single device node for the PMIC.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 05bf0dcc22d3..0093eb9434c6 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -243,6 +243,14 @@ static const struct pmic_spmi_cell pm8150c_cells[] = {
 	PMIC_CELL_LPG("pm8150c-lpg"),
 };
 
+static const struct pmic_spmi_cell pm8150l_cells[] = {
+	PMIC_CELL_GPIO("pm8150l-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_LPG("pm8150l-lpg"),
+};
+
 #define N_USIDS(n)							\
 	(&(const struct pmic_spmi_data) { .num_usids = (n) })
 
@@ -264,7 +272,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8150", .data = PMIC_CELLS(2, pm8150_cells) },
 	{ .compatible = "qcom,pm8150b", .data = PMIC_CELLS(2, pm8150b_cells) },
 	{ .compatible = "qcom,pm8150c", .data = PMIC_CELLS(2, pm8150c_cells) },
-	{ .compatible = "qcom,pm8150l", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm8150l", .data = PMIC_CELLS(2, pm8150l_cells) },
 	{ .compatible = "qcom,pm8226", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8841", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8901", .data = N_USIDS(2) },

-- 
2.47.3


