Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561188;
	b=qtgKtvrCoE0t9BtcLwz3S4X7C842H77mDolvcFnx2SQyB5OIXSIbsVMB/oTnfsZMPqYH
	 oVrNJD6PcKD30QdGZMVF8oBzni93B3tTgN2Q2l646le+SXYkbJi5b2ug2iqE64T5bSK0p
	 J+9MdXk1tfpQbru40MoqUqfbeO2EtF5jxOZq1hBjHOYFaQtuK0lVhEUFgKaVQE4y9BvEE
	 qrM+G0ggRgOq5OWB4FtmfuDBC8vADTNwDY4h0wVtFHjXBChgMM3OvvTCe6AGt33yW2Pw5
	 6hZK84xcf4FeQFIEuzg6J/eEQt9O8CyNbvPy8z8kbcP+fxdRrXUBw1ljgAt3cgwXWPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561188;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+eV8TkD4TIDU82Q8yf4o9g9a3w83dhf+hBgegt7S2wA=;
	b=1RZp0vqpJx+PCoziojYZiWEzTluEtQDQFN2k8M8CqVqPpT0BuXfGFonX5kphZITRvbI0
	 LGyOX1fql2DjYeMyhrkCV/O901rSKOR7dNUQMgY/rqcuiVvrdIdkbfQSrxKF/3kca0+Au
	 YvzNzRMPfZuUdBnsRUIpeKoZCBIY6ZG2l42plaY8cN/+zlUzOMTdlR+m6VatKjeaATVO+
	 pYXtIWXZOfMihnZMVIMb+mhqijC+1s1jNCCt5Wjs9CZco1I8GObw3FqoQrLX+/esf4+w7
	 U54MXAJQ13G4EeLwH7OQZm92f8o2S5M1RROFi6E1Fr+kZ2e3oxElN8xLDebLVyQRp0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFAUErbn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90873606A510;
	Tue, 29 Dec 2026 16:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFAUErbn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561188;
	b=Zdscaj8yeWh1dd3DtITKnPzbsmMZKXbI9xgO3Y8gy5wQBHWfwGN3XoRXzFI9AW8r3Zll
	 Ji2HvcJ/nJYSsJ7aYXm/zG6xYY9/WaTbY4plzDZzF169MWzJymO7mNsqBvEI0PcUfOWXc
	 nc1oREbJyPxb2MESbsACE7HwymA8NWin/Zf4LfuOvY9MXbDSdx/oY8QneQfiD2NfN/RRu
	 3kGAc2WkptAoAFUj85QTBxHAp8rR3xICsR1RebLbBgWNBfuriHQBqEeUS8eSdA1ZmFXxR
	 9eMbxljRirfHxlT1i1CegvP82G98sunOsHBOfGVlYi5remCciylkM95FGc3v0uzLcOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561188;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+eV8TkD4TIDU82Q8yf4o9g9a3w83dhf+hBgegt7S2wA=;
	b=XzgXQyWzdQqPc17G9AzN7PknrvBRqxkGXqDD6VBEgIWNtgMPaIAQYQx0gPc7xGBvZIYo
	 r9U+xCEjM6AICLAF+minJsmtHIu7u7tMeYAErT/m6V/Ty+sjzbzrRvhUYl9VTiUzu/j8q
	 RcTEhyV4lG+eDbEwxB7E7XB6r4neY6EGcpFSQAdUJdKOIpIi2mO7DMVN3lBLp08fpqgqF
	 0Eaa4FAdUd5K2f5/NQlmytipNC61bGx/F37+5O9RlT2bBR1rtbd1uurGdp4kUwrEHzLlA
	 i4k7f6X7cByzTeDLy/dyrJOvkX6pgu+CJ+qdhL3gfh1fkj4Sq+Xs1YrTFCjlXqXWEdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C6461F01543;
	Tue, 29 Dec 2026 16:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561188;
	bh=+eV8TkD4TIDU82Q8yf4o9g9a3w83dhf+hBgegt7S2wA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SFAUErbnVx0B/JHTPyzCPwD80NP5TWGJyTwBrxpekOoeyELw0f8F3xlrFP0n724PP
	 301v6QLFRVLfUvaHhyGD37eLBTVDa12fqCafPvnehknLAcAqopLzPTeY5FqsfhAwoz
	 2+44UleZkQHfSyaFfdZ4qcXV29jxy/fbs/krulPz6SOXoHN/84QWhRB7Qsy9ktuDPd
	 UZviNEZ7aW1AGG6s8gDQrVqrTogjPiGCVfpp/79P92DS0L0QtVBZPNwz5HVwIwbNvP
	 iwSayTkKSJpnjAKqOUDTnwcF9NJxZ2iWVVKSp2tWpNnxUeotC4ecsCjgOGhlShdN/Q
	 GnNv/R31nJZwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE3C1587EF;
	Tue, 29 Dec 2026 16:19:23 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:37 +0200
Subject: [PATCH RFC v2 41/55] mfd: qcom-spmi-pmic: Describe PM8150L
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-41-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1570;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/7bJWU7aDcN0AdT8h8+9Q80sEQ7VfA8IZ5mDOKd6rQg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91eLU4k7q21uWr33fJPRQSAgpTfSTVrvYoai
 jRwPS5nc/uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdXgAKCRCLPIo+Aiko
 1TrECACWgsN1QfHYAQLZ65laALlaOWCjAY3uTmPPg+IF6Pi8bECpQUZIbqG/P3gigbnzPU8ukCS
 H0M+gfCwRgtncbJmlHh4rga0b0SIuycRo3EYFALt4ADOTz7GIznIsJAKjryWd5iYO5LEb+y0Xfa
 LflnE4UzxZ5wpuaHrVSuvQ7125Zyum0XO4lDtaD6GtmrErTZxY73NY5Y008ui1iO0Z/jChRaX+m
 iukxe+2TN9b8LWV2HQJ/+okYfcqD/tW9Ef/3tFdT8m14+smmIvsWPA1vbz7QhBvkIMv6TRM0H6n
 cFEGXndnyitUqiqJVi66aFkGbQXE+VYCPw4LhOgQXbDzdjGV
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
index 36ab36ed0a66..d18ebd0b9c51 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -250,6 +250,14 @@ static const struct pmic_spmi_cell pm8150c_cells[] = {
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
 
@@ -271,7 +279,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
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


