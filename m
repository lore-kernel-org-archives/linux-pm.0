Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343787;
	b=wRCxYgcZ7huJ/r+eBaoTqT+iwWMbeZantrKH+44wxoYbwiLRvhNBrkIIyQ4K/kiYhTz5
	 sD5XYnz+QLEbOxCF0hA259LTphYbIa95Y/HkZFZgEgm87/ZkHEVWWE6cLGjUY80/lvbdI
	 /IapYYnzEeiJmdkaF0uDhGs1OiKQBCFuXXalB9Cb+zbZKVTDR2x7+/HGeUMMl0PTPegoC
	 88hi70TjQH9I8akqCCPXUv18o+U7WKPdcd2HkcBJwd8l/tJHcDhjHDn1EHori/YMUFWqM
	 RTR8fLMOTrRbG8VFvHWj7cF2BEaInnKUm2F0aOdTUn7ktghPjnidQeBQVMH7o0l3TPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343787;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Ec3orASlzQ3z/sGot+xo55DgDXiQaElx+CyhGvn45c=;
	b=4eiWLp/asZklwHACQhdwhr7/CxfoMD5/iQ1k9Uy9vZOPpsNf+PRwP19wFoyeHOqhCYHy
	 NgaIaxEVK9Hd7ivgu6zTdowcfcOkrnRN1M98Z7nfG1oCNGofFLtOgDohXQcvqS6PGr5l8
	 Qe53I45vyfIyVzL+MLGQuFUjVZyMq73SQ3fL46AkhdoDF/cocvr6AjBkwnmu6cEJx40Qd
	 cR4FKuDltW/RkwGLwFLbJXGYkBwpmgfGnMx2WS+vsdSv6Ld0oHtcDuCbcARSvsGLppESC
	 MAFzo8USvzQaIgqOozHi0XBER+rI5emvLUxJjPSFel+zxk5JzKOyu67loh+kAr4ATfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGixCOZD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45169606F8BC;
	Sun, 27 Dec 2026 03:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGixCOZD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343786;
	b=RON2Z9Ka4ZjaCrwZ8rYom8BvdVbhq8xrLdMrYXa3wdotCkQfegP2Rh0aA1P3v3W/a6ww
	 RG9/faNImWyxP6WXR9iCqsApKpsK+btCnI8nEXI9d8Squdl0gLeQNEuEj4i/Kgp6Xu+hv
	 ICmj3RHE3qxYMGbnuhwyW+EhohNMp8wtVxRO8Io3ey0su6XlAkppt60vpPqP4qUOUZ/0D
	 2bVT3JtjzIMNHdnwXU4x4FACCTl82WK26Bps2JUAvBbkQV9i65IWPPyVvyVK57kZ9Tcvg
	 9Wx11nWKzwR7xgLkRsMhyAMI0rI3D1MSWQ1oWCYg/fOWHUv3FTkTrVFMs1BKwXp3dqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343786;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Ec3orASlzQ3z/sGot+xo55DgDXiQaElx+CyhGvn45c=;
	b=OIn2mz6VEEGN6aJGLtzcqkSeEDfyXOzr3UmvkAMAiHYJW5lpI9PvEd13xt9AAtHgQwyw
	 SfF1YmDkZtQGixdynm0moByOAnu4NFlIy9j0MUcpvfj7qrHDB6h/K0ZmJY5SNCM1tD69q
	 NBntSbbXD9B+owxkO4UXE2JMIyrnGUKKo0iMK74RzgEyqxqEfg/QB5PkSY/YssawojzhU
	 GbO82zVZQK6xtBlIWvXObL9qRqS0XE0/eKMWFzwgmD8dFfYpuypOaKjyflfj07R67thB2
	 bn8oWQRTQHyP/d/GK3SdWgiiLOa4vTxFJTdgyE22olOauUDrMiJWDDB70uKGMXmMxxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88B271F00AEE;
	Sun, 27 Dec 2026 03:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343786;
	bh=6Ec3orASlzQ3z/sGot+xo55DgDXiQaElx+CyhGvn45c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OGixCOZD+LxqgYoHgxWpwS3f9KN9CNCCFPyZr8vKIXw8sI/ItlNZ9YhmZgJV+5MDX
	 K9T8Og/sRfBkMEUmcS9gaMolwwHyROClWnch8zyRrpJyojVbSA6PWKHBEf7OpEeMIl
	 cya3LNxI63pDBa+EnRtI/2aGFGcxHM8kLFvpJmo+jKkuaPy6LqG2YjcajR8UxjCGQf
	 YpR0pyURgDv+JY7APlNJJ5M/JwFjNIb655Vy1T0P/w391r+R1k2Y5yoHNQ728u14pZ
	 hc4CW3ub0qF1WOWtryfjYGBwN7tSA2QdFUqWQJMUwrLuEetGqC1DSrn6erSkWmqGoy
	 YwMHaYWQ9l91g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E40257F7C;
	Sun, 27 Dec 2026 03:56:07 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:37 +0200
Subject: [PATCH RFC 33/48] mfd: qcom-spmi-pmic: Describe PM8150C functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-33-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1614;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+ay0HUuPKvNPurlJ/PuJrEk9G2M/fZF5yisq47/elr4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw7dML7ogRSmxPVL352Op/EP/OyRJsdT1zUw
 hrAdMXIaG2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMOwAKCRCLPIo+Aiko
 1Wm0B/4ru8DtM/+53kijCC0W44mNO/4SJzl5jLH38zicBQB8u6P0JxS2llucLgyVNe/iZhDrAhv
 KxPwq7TUBLOl5i3E/GSWLuzxty3cPoQjywiYR9yT9ex7DMkdaGfOkHODYHHCJf3+O29hlTx7+2K
 PBEb2IEljATa13eUUXOkvNKGKfKp22iQUYvJXuRLwnffYRw41o3PdcGy7+h8XiUa7yeNCJ7xgKi
 atzSKF90JEwa2C6UuOtPtj27793fBKprgnSnCV+AX3+FqqB4/vRPdFAPB4VMH/PYIMAH5fkaPS/
 u+WyfWyj/d89tZCLyRFMlgIZ8qZpFA0w3nIbGj7rMaBMnO19
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver can only handle PM8150C if all its functions are described in
the device tree. List them in the driver to support the bindings which
use a single device node for the PMIC. This also covers PMC8180C, which
uses PM8150C as a fallback.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 1e3438bc30d2..05bf0dcc22d3 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -235,6 +235,14 @@ static const struct pmic_spmi_cell pm8150b_cells[] = {
 	PMIC_CELL_LPG("pm8150b-lpg"),
 };
 
+static const struct pmic_spmi_cell pm8150c_cells[] = {
+	PMIC_CELL_GPIO("pm8150c-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_LPG("pm8150c-lpg"),
+};
+
 #define N_USIDS(n)							\
 	(&(const struct pmic_spmi_data) { .num_usids = (n) })
 
@@ -255,7 +263,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8110", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8150", .data = PMIC_CELLS(2, pm8150_cells) },
 	{ .compatible = "qcom,pm8150b", .data = PMIC_CELLS(2, pm8150b_cells) },
-	{ .compatible = "qcom,pm8150c", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm8150c", .data = PMIC_CELLS(2, pm8150c_cells) },
 	{ .compatible = "qcom,pm8150l", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8226", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8841", .data = N_USIDS(2) },

-- 
2.47.3


