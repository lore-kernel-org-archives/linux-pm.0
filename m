Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561201;
	b=CY/jxuHjTRLgARIMyZDsTbj9klYoFF5PUy4McBGKv98SaNQWh43pVXcPfkqxs5feWjzy
	 Y/xnZsk2Ar8QLYUyDdLM0YmWfuoY8TsB24HFlRF70xM/UAmZeu1nKXcGLkt6rqIOEioI1
	 ejraBKWnxsGVjRgbivCVqZZ+botbW4SbiJiuPUe/TafTPnq8NmBd5BI0rB6PJBGLHXeQQ
	 /MWlRoU7t8tgDmYZ3H5O1H6Gn+V9b9pyAjM/hl8lKY7r9Df4pwHnxnETBuY7pE/TwJBzG
	 S28eq6ZtDFGiZqnUtKiVODlo3axRjn/WLNrYIMCaBe0AH9mL9/I39hfAtaB/lhUttBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561201;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CDqk/z6iVAQA/kZ2A6AAgTRuBDwynQwsTPfJmRIkplw=;
	b=UvGRWPwT+/39bg5Jpb4ZJgIjPr0flmdaVXCRzJAZ69bf12+RReEhbuwgZngt3NbMJwQr
	 ortPzdlwEfh2by/PTv/r75FFY8tirdQ9Svd0sCQoFM9qR3jf5BE3B0yi/YtpZSGCCXebs
	 ONAtwNxHFzKs89MCGl5MZL6yp3VUmDEF1jRjVL6AFwWyRkJ4TehnHw7uYDolzdUSs8FDa
	 9jDm+6Gud3Spb2Vagm9jXaK4rhZ6AuT/EIVKvewe7OKLhgwA11AMFGuC0C0/fFsGf/1Wa
	 kE3Mb+Gh6jnA3WRsO7h60OtDqs8VkvYmKt+JeimzeDrmNxgQsqJjXyUUdZMudKwv3ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9sLQFvZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36E5607C3DB;
	Tue, 29 Dec 2026 16:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9sLQFvZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561201;
	b=xDAgTWAjkXrVLBJ0XuRV90sFHYn9KOBV8Rom/3MWUX8FOLVD64mXqp1wkZuacNDnrNOt
	 UixyccxhyFZvWWSoaIT23131gF+68+aTQthb6pNSOYI2Ail8eLkybLQB1FAS+0RBFcmC2
	 zPe9eNZSZKiFlzdezYlt9BnJcyszHSJoIb/dXJxFLW/779cA+6HyjImt8JOZlvGdqqVYY
	 lyGdKHtBrHylHsnVseAmaRCmVRk96RP79SNi3GewguBZKkbE4tXVaiSlmMDDIviDpMJb9
	 LpFA2H+7wFvqH08X4oTZXBpXORO9XeXVZwXo7OKkE9RhwudEA6vQB5GaIB9ggLhWjuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561201;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CDqk/z6iVAQA/kZ2A6AAgTRuBDwynQwsTPfJmRIkplw=;
	b=svzKnupGmBrLX/DbEyL9oisruy5MfSe6FGkpe3xFAQlJI6mXGSTYZ+RSFZIsVnipgX+q
	 UTx9hOd0YKYjh9sL4sBnAKzxaqJblnFOWzheBcOwwAVdLJBnU1+8PeyESwz0wj3xDdwKS
	 EJ8pFHVoTAEbY0NvlKvJAZxx7KRIKhs33mR1aA6j7kfV9PQnYw4slfkdwRCd/s2iWfQie
	 C/HB3RuMBmNt8LIYh6up6NlZWrA2AA3Lbvm381I6Mkl1Xzc6pxlEW6LwplXtFOOMxAl61
	 zZTcYStaz03WAedUddJERVyFUZGEGwpbNBNK6gTWeRnYt8SrVZNi8P0fsvhuX3xLHCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E7281F0154E;
	Tue, 29 Dec 2026 16:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561200;
	bh=CDqk/z6iVAQA/kZ2A6AAgTRuBDwynQwsTPfJmRIkplw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l9sLQFvZYz43YD1mw9vzCLEXXrM5PzPjQNn1Nq1IAmJrrhwCJJhrFLxke2/vrEeev
	 hO3bC4cjAaAgFMOrP0zCxG8wIL9bQlqX8mG6O+2cJ0sCPdkqgQtw2v2ytvKMnyzvE7
	 jQRjE7ZTdOJEJg8UPTZWaH/nLKEqP3ReXEu27Dtt0Eom+DzLz8eIArbp+pLHR+MnTm
	 wuZABmEtXDOwr0HoWvaVtlps95k/nNW4NAciFO7LQFMRw3Pr2u0+hWBxpMATLBL6KJ
	 edq0jicHezEZGd2rTvgWWezjXp+dIgWjzxXZo+VAE0H9s/b51v63ZjSUC8L+VYZ1A6
	 k/bpP8+s+Izow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D41158822;
	Tue, 29 Dec 2026 16:19:27 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:50 +0200
Subject: [PATCH RFC v2 54/55] arm64: dts: qcom: msm8916: Describe PM8916
 with a single node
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-54-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3158;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=eZB2btFYP078V4z7mAz3mAyNafzOw9e3+VH1thVGF9E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM916V7fTdk4CFtpNtxIErrqs8ECUQygaFs8G1
 NVDHm70lu+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdegAKCRCLPIo+Aiko
 1U+nB/9c4Bog+DnwcaXo0QScYKtE8RnwbY3jZ+4aQQyKuEbVtkNsm76oVioVop/ssdErsiehKpR
 WUUP7WkXJynSsB4n+Z6V6T8ztYCTYFXp5O9Yb8JJcLw6VW3O4zk4y8D0DDKOzV8o/mQgOt7PJn/
 W6C3lED3B52Fr0GmQnCKqFHABdI/fEpUymA7d7G/9HarbP6bbM3oW96yXTRer8DxJLKum3snP2x
 yhW71bnEfog1/igIeENPp6GxQq2xPTarVxKGp0aJhywZFhobMpP9BstM4TjamikT1mF8poyDSbX
 GfSPOAmxYbeybYkO4LXctXyzRPJ24Eaka/tk0wa31SPOvHo3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The devices using PM8916 have to use pm8916.dtsi, which describes the
PMIC with two device nodes and a subnode for each function, repeating the
register offsets and interrupts, which are fixed by the PMIC type.

Add the PMIC described using the new bindings together with the regulators
common to most of the MSM8916 devices. The audio codec and the reset key
are disabled by default, as they depend on the board.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi | 122 +++++++++++++++++++++++++++
 1 file changed, 122 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi b/arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi
new file mode 100644
index 000000000000..aab16b13c5ad
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi
@@ -0,0 +1,122 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <dt-bindings/iio/qcom,spmi-vadc.h>
+#include <dt-bindings/input/linux-event-codes.h>
+#include <dt-bindings/spmi/spmi.h>
+
+#include "msm8916.dtsi"
+#include "msm8916-pm8916-regulators.dtsi"
+
+/ {
+	thermal-zones {
+		pm8916-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm8916>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "hot";
+				};
+
+				trip2 {
+					temperature = <145000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+	};
+};
+
+&spmi_bus {
+	pm8916: pmic@0 {
+		compatible = "qcom,pm8916", "qcom,spmi-pmic";
+		reg = <0x0 SPMI_USID>, <0x1 SPMI_USID>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pm8916 0 0 8>;
+
+		interrupt-controller;
+		#interrupt-cells = <2>;
+
+		#thermal-sensor-cells = <0>;
+		io-channels = <&pm8916_vadc VADC_DIE_TEMP>;
+		io-channel-names = "thermal";
+
+		mode-bootloader = <0x2>;
+		mode-recovery = <0x1>;
+
+		pm8916_vadc: adc {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+
+			channel@0 {
+				reg = <VADC_USBIN>;
+				qcom,pre-scaling = <1 10>;
+			};
+
+			channel@7 {
+				reg = <VADC_VSYS>;
+				qcom,pre-scaling = <1 3>;
+			};
+
+			channel@8 {
+				reg = <VADC_DIE_TEMP>;
+			};
+
+			channel@9 {
+				reg = <VADC_REF_625MV>;
+			};
+
+			channel@a {
+				reg = <VADC_REF_1250MV>;
+			};
+
+			channel@e {
+				reg = <VADC_GND_REF>;
+			};
+
+			channel@f {
+				reg = <VADC_VDD_VADC>;
+			};
+		};
+
+		pm8916_codec: audio-codec {
+			vdd-cdc-io-supply = <&pm8916_l5>;
+			vdd-cdc-tx-rx-cx-supply = <&pm8916_l5>;
+			vdd-micbias-supply = <&pm8916_l13>;
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
+		pm8916_pinctrl: pinctrl {
+		};
+
+		pwrkey {
+			debounce = <15625>;
+			bias-pull-up;
+			linux,code = <KEY_POWER>;
+		};
+
+		pm8916_resin: resin {
+			debounce = <15625>;
+			bias-pull-up;
+			status = "disabled";
+		};
+
+		watchdog {
+			timeout-sec = <60>;
+		};
+	};
+};

-- 
2.47.3


