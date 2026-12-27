Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343791;
	b=H183Zpt7Q5ZoSfugyWWRGjhGMEJs4nhBA/AtmcrYVTy8kwc4sy2CHDZybO/SfTMiKvcZ
	 Qw5xmmDWnAnJOcEAEe9ht/xJGE6c+aTpaZsdyxAMlHcLFJ8F+++MN+dIc3QnKbahIN0l6
	 Xyq5nAQuWQaoInjoH9dqZRz3HUaTARRoSGUmNJaZQp+5uVXiHSFAg9/EGDj1j01H7Lt4K
	 cRg3xTxsxJaWv8bttdtb0qD2zm9/7dh4n30yn6Eg5DG+G7NIzUaBgKk6Xj+/dBkjH9dPb
	 MLrbMLPgDJHWkUV1ydVsLNFUos9O+Xz4aAEOCF8nEBUbMbUu13E7VtOYRKkBRjzyQ+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343791;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OTBPUNAruDrx/rBexf/pd0JhZKvQ7l+dJitX9VOYAmA=;
	b=cUlCjn4bYrcESYg0/e+gm1xK9f8oF4NmkPaVtQj7aw70CREOoEWIfS/PJzxeTN82DRwt
	 eyKJ9TB30OnusPloM2Gz1OGkamCADNyaW+JNZ5sLsd/YTqvF78IDpiBlzhdHVm6228vFz
	 ZQF4iyxB4I0LngIYIqTZ4Xz+qu4DvAhqgaYL9CseFjjy90pfd9+CI9pGqsHFCkoL6GplQ
	 PtM9oyRu3inXsQR9CK/O/Wx7FgKViUSHHywoT0b+4A3bdBYaLwqROKJdq83gc/RQhhsT0
	 DiE/bZmujs0Fc8CMn5FwzqqxAqHjVRNBA5NO/SdmqSUIGWmqizUwn9G2ejcEl5eDJbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noA2xGa9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6489606F88C;
	Sun, 27 Dec 2026 03:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noA2xGa9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343791;
	b=b3P3hoQK+5MT2hObdzE6PhEofwcEOSBhqSKfeuqTrQXtN52bUN3cMlhf3h/9zrgBteWq
	 DzQDsx+hRR3d3P0D1HKSrXm6ddix3Ya4jHCr6FpW+jETuzjZ91L5Pgo/o7YnboZInux8c
	 JxKEE96qNHbaEvyj8MpQiJsc1xufFeIE6i3GYl9S8nOIzq3B1Yw89TswbwW6qZ1cfKziZ
	 7F0VjDy5sFgJdIwN0uRNrDqQqsQxmtE2mDAEH/Lb/FVOGwKSpJXekpvyM/Pin3KwHzl2D
	 jDm9spmXtF393kiwCrovrCy/R67o0sMmVud9xCTUdnXwC142fVFnPaENQJ2mUaSMVMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343791;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OTBPUNAruDrx/rBexf/pd0JhZKvQ7l+dJitX9VOYAmA=;
	b=xrmIPWrcxCokXyOE2ipDRyqwWabdEbAaeP7ea/7LXMZfcZWciUd/3JJn+P2NFkYhZOSw
	 pvklaIFhqp8QPuNvo3EscFb0Vcm0Qw5FgQxaJBiPZxMGy+DBgceBjnx2llp6j8visw5jG
	 d/EBKvnIdGx1T180XdFgl7k3K/7NjUdFHMrqy/8Gy+U2onSCgtDXq3aOidW001jiK+Set
	 yIVDDmLF8YX9c89BHuJQk12iJACVGxqPaIRVsI4GZ4QSUZhXoeMSuVlCh+oWk23LIOVAW
	 aRhtSPK7eTGiMM2iepkRQEol1Sw2Frhnl6GEFe4wS/q8MthSBW56riFI++8Clv/NGlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7092F1F00AEA;
	Sun, 27 Dec 2026 03:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343791;
	bh=OTBPUNAruDrx/rBexf/pd0JhZKvQ7l+dJitX9VOYAmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=noA2xGa9dG0lREfHBlN4m5Fk18BNqYz+tUivfpIYNJxktWcbo/B/AqarsH/y/QAFD
	 pNJOPqNL8onirnMsLao5aEMjPtC0k5Tv/fXZNv/cMOFFFj3N7L9X3uuuqQX5UjYEFc
	 pAFdHkkPe0VJhrTITVfm9uSCfaJshrlvIuNakXN1TZ3kitAkPzz905BjAXE+oqIWc0
	 sCRXgDScyGSoOVOkTaMH1xzb0fsh4d77MDYR5yfIrqTP4kcgL9idYCQeGkPY2vXo2W
	 k86711Lnnx04a9RqgdwLCjilOSZzFGBAE7VjowHiu2hCrcEreeXWkjfez8Pn/jOkvY
	 cNGSnv75wLXOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A34E57F94;
	Sun, 27 Dec 2026 03:56:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:43 +0200
Subject: [PATCH RFC 39/48] mfd: qcom-spmi-pmic: Describe PMK8350 functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-39-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2223;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bPiRDpGdM3rxKmtYj+5dcs/jcjaYWACIeQYGo9+3e9k=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrMIxBtLhwRMPjokG/WEL69rtBBaHEHNACXyMmo
 kTIlzIBP0qJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMQQAKCRCLPIo+Aiko
 1fEAB/ik9pqgEWBDisRvCr2PJmPyPsRYu/ELv77AuUtJTXHvqieOMDfeVYD/X/xPTJyiI5jNSsS
 ULMZ/acBc0t0SNMy6r+C+SSlcJFV1sxcvK6q/DbIPif7TCfj734H2/zJAm/5NvqVjSD9d99yOZW
 2FcJf5rwuRyTOs1du2gqyTxKzBRq9YO8Y5f+VUWOuhNyqW9DHGy4Bv1Rr2zKB86S3ktrAGeEMp0
 E2p6q43sqmqjAfO0Qx69bOdPOoq5OYufoF5jm4dkvm2RBymU6MAWaIK2pg6vez24qhrx85JLq82
 ac0xmpPNvMAH6tNj2KIeqXconAwfgqE1QmKcmxvOvIN7LAk=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB3 Gen 2 can't use the new bindings for PMK8350, since the driver has no
description of its functions.

Add one, covering the GPIOs, SDAM, ADC, thermal monitoring, the keys and
the RTC. The reboot mode is stored in SDAM, so it doesn't need a function
of its own.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index f75af16bd746..50295a64b1f0 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -321,6 +321,38 @@ static const struct pmic_spmi_cell pm8916_cells[] = {
 	},
 };
 
+static const struct pmic_spmi_cell pmk8350_cells[] = {
+	PMIC_CELL_GPIO_BASE("pmk8350-gpio", 0xb000),
+	PMIC_CELL_SDAM("pmk8350-sdam", 0x7000),
+	{
+		.name = "qcom-spmi-adc7",
+		.node = "adc",
+		.reg = { 0x3100 },
+		PMIC_IRQS(PMIC_IRQ(0x31, 0, IRQ_TYPE_EDGE_RISING)),
+	}, {
+		.name = "qcom-spmi-adc-tm5-gen2",
+		.node = "adc-tm",
+		.reg = { 0x3400 },
+		PMIC_IRQS(PMIC_IRQ(0x34, 0, IRQ_TYPE_EDGE_RISING)),
+	}, {
+		.name = "pmk8350-pwrkey",
+		.node = "pwrkey",
+		.reg = { 0x1300, 0x800 },
+		PMIC_IRQS(PMIC_IRQ(0x13, 7, IRQ_TYPE_EDGE_BOTH)),
+	}, {
+		.name = "pmk8350-resin",
+		.node = "resin",
+		.reg = { 0x1300, 0x800 },
+		PMIC_IRQS(PMIC_IRQ(0x13, 6, IRQ_TYPE_EDGE_BOTH)),
+	}, {
+		.name = "pmk8350-rtc",
+		.node = "rtc",
+		.optional = true,
+		.reg = { 0x6100, 0x6200 },
+		PMIC_IRQS(PMIC_IRQ(0x62, 1, IRQ_TYPE_EDGE_RISING)),
+	},
+};
+
 #define N_USIDS(n)							\
 	(&(const struct pmic_spmi_data) { .num_usids = (n) })
 
@@ -363,6 +395,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pmi8994", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmi8998", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmk8002", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pmk8350", .data = PMIC_CELLS(1, pmk8350_cells) },
 	{ .compatible = "qcom,pmp8074", .data = N_USIDS(2) },
 	{ .compatible = "qcom,smb2351", .data = N_USIDS(2) },
 	{ .compatible = "qcom,spmi-pmic", .data = N_USIDS(1) },

-- 
2.47.3


