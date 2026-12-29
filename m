Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561200;
	b=40Oz0uFaIsUSS5guHtUoC1R7N1snPHOl9tkrresgBt7/MhiAp8VMvzyJn56RQKDzWcOn
	 xnXr9k3MK1iJn5qRsuVIaqWxxMIpL0JJW8q2YRtbMrSCo4d7lS0QPbb0y6D2NTdRwi0G3
	 WpuLsGxJt5cRVXw8VsgJb/5IFNHzeBpMtcfDlidA8Noc3EEE1z66Pa2N3VTjOpVCIuSly
	 2QS5ZiQDvZCAIsu3jdZKxBPiVT5UJqJAUF0HnbytPq3PNcQqii68D95hDSwMpISXqRsVa
	 WwroEPbi5SyVD1ZtP5HCDiTa9B3+08sE2j/BCdBYOf5cgbPdaDfbm1K8qAbDfU0542A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561200;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ip83utf3mf+0/TIBT1Q0yFw5G5VhDPP09F9G3dmK9rI=;
	b=dHqbo3zcfmx/ebjQqJ3n/Mxr3RemWPOagg5sjYlwr8sVu9xPNA5vZuZehs/KT/LZitzc
	 2otk+NDLaFTsdxBwIMTEnZM7MGbZGEYNgqi/eWsC5CpkYk40n9CQHUeTdbMHEUk8UWOpU
	 gEtIST7tikGAKZ2cJm9GkQifYG2PK4mi7aDErnapYBaFAh05NAxIsjiufkUVe46cUVEdP
	 sdHQ7bfFWaVm+5QuC5nupnVCODOLXfVvuObGuiBYBcl+p7Q4fKy8D6nriL/1PObk5YyZg
	 5hEKd55F5+9te4EzZaOBTl1/+CEDhetfix/EJt0R9pLd5d2FyIqBxgwiveiXpflXPzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuLLFt9Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350D3606B233;
	Tue, 29 Dec 2026 16:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuLLFt9Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561199;
	b=S0Y9HUDM4+ETvSgh2EkfwoGcRBpIukv7G/mPRDMeYZQ4F2sZjRC2ZO1jZbQLcZJLgsO8
	 d/MUZ4ULLM+cmVc7ku6CsYA4MSGWGBIWf7Dq3SIb1zYnJIm33ITTlX3CGH4CKXEDa0p3w
	 AmyuKOo+rk020XOCAXmGyynkFXVQPNCNXPjMyGkq6cgEGzRD/B3yQ2KJ1dc7h76J+idly
	 L4pCillJQTHE0slUQfHdcyIOI8ugsOzBN/aEn1WC0b/Tmuz5uuemAiB3OAvs2P0XXbnqr
	 cVS2R+oVHDwxZAtCL2w4Vd4bZrGRj9I/A7rID+XErL3Buad8ne6AjLWzuJjwCImNd+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561199;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ip83utf3mf+0/TIBT1Q0yFw5G5VhDPP09F9G3dmK9rI=;
	b=HVlc3UJQSbLW4pPcwRG4U+zfTlzTN6gM+0dv/rqy/eBt/c5JAaBd/JNSk0f+k4nbVQpN
	 /oh3c4EB5TSMApbtCaoinzdqsUGT9Glf2aJiHJtosuBj0KFQGhNfFngK5U+SbFKRquujk
	 PAM/f7ayxjKiGHIqu60upGnyz9vtWVF+nIQVRvAsisYoL1/uPULaPIYibHwUdbTIjaGgz
	 sCCfw22ZaD1rN4GwDULdJwTsVx8wslfBTN1rVKBHMbsFMdwh2obHjwd+zPv/20K6ruYKX
	 u3eJgn8cn2M7w3IKiiO8qXO32kt91YSRSDEEfkFBq2R1VtVGIgVSYAboRwLQ9C7XV4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33B361F000E7;
	Tue, 29 Dec 2026 16:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561199;
	bh=Ip83utf3mf+0/TIBT1Q0yFw5G5VhDPP09F9G3dmK9rI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OuLLFt9Qv21PIL/f1R9ytNRbpw0uNJxHAWE777j0xxASr4X2MOpK6PujK7MA68xbk
	 p5x1UKYQ8y9g/Brn7EwNZLkFLJht4CUBjzpqVCMLzj56dR0S7p36tp/E80dsevD1lJ
	 TsLs11GJUItHB8tRCdbrMbVkQ/tA57zOVx9O6UZCLBb7eKmBWAv0/lFgoEAwqDGJs3
	 nJUO6cRPCKiBQecxK7cGp2IjvFmANsD5iBw+Cj4kcAVR73/VPeq588zbOS9k4RrCFx
	 hjGqDoWPJULgQy//De0s+UbMHwp+BC1BGnNIiwSgdt3dlMEsjgw8Q0QHEXA8nL/eNQ
	 46KxipZ92/HMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA03E5881B;
	Tue, 29 Dec 2026 16:19:26 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:48 +0200
Subject: [PATCH RFC v2 52/55] arm64: dts: qcom: qrb4210-rb2: Describe PMICs
 in the board file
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-52-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8164;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=XM4vagdBebjEw1eBUUdUFSw9xB4J1X13adCVy1xv8/8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM912w1EUztGebV/4QquAGg226nHEYjkSKvVdd
 Vq+6GUj/0iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPddgAKCRCLPIo+Aiko
 1aSxB/9s6WKEkam7VxbBAjTslJP4Ex44XeTKr0dJBb4aCmKgfVupd4Qz6fgey4/rEtfrPXF7aZS
 AuuNAvEAvtKh7vhw+6o2eauzrZaTfeErZ2Nc0c3ZswYET637EqzBnWVNl5sjNskJYxhA3CJXhLz
 IYOffegfxvZ0jhRToMQo1sd9j/rmBgXnW9gkBv4+cCXqfokRA2PtieQm8iXXWsJQPEhjHNmZ3pa
 VQrUbrolmHNRonFD5GHUzyDBw3CZdGu7gDQ4MEs1ZmcI11eeTVuWXW5Shh03GQYrFd3LrefU7Ny
 pw/YApWaEqPjiZmCzlz0jv+6h5sSWGr0V9uX03RN/Ep8ifXc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Description of the PMICs is split between the board file and two PMIC DTSI
files, with the latter describing the internals of the PMICs and the former
overriding parts of them. It is hard to see which functions of the PMIC are
used by the board.

Switch to the new bindings, which leave only the board-specific data in the
device tree, and describe the PMICs in the board file. Thermal zones and
the ADC channels come from the PMIC DTSI files without changes. The SDAM of
PMI632 is used only by the LPG, which is not enabled on this board, so do
not describe it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qrb4210-rb2.dts | 324 +++++++++++++++++++++++++------
 1 file changed, 260 insertions(+), 64 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qrb4210-rb2.dts b/arch/arm64/boot/dts/qcom/qrb4210-rb2.dts
index 9b05f6d843cf..b5a36b8c5756 100644
--- a/arch/arm64/boot/dts/qcom/qrb4210-rb2.dts
+++ b/arch/arm64/boot/dts/qcom/qrb4210-rb2.dts
@@ -6,13 +6,14 @@
 /dts-v1/;
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/iio/qcom,spmi-vadc.h>
+#include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/sound/qcom,q6asm.h>
+#include <dt-bindings/spmi/spmi.h>
 #include <dt-bindings/usb/pd.h>
 #include "sm4250.dtsi"
-#include "pm6125.dtsi"
-#include "pmi632.dtsi"
 
 / {
 	model = "Qualcomm Technologies, Inc. QRB4210 RB2";
@@ -45,7 +46,7 @@ gpio-keys {
 		key-volume-up {
 			label = "Volume Up";
 			linux,code = <KEY_VOLUMEUP>;
-			gpios = <&pm6125_gpios 5 GPIO_ACTIVE_LOW>;
+			gpios = <&pm6125 5 GPIO_ACTIVE_LOW>;
 			debounce-interval = <15>;
 			linux,can-disable;
 			wakeup-source;
@@ -193,6 +194,60 @@ vph_pwr: regulator-vph-pwr {
 		regulator-boot-on;
 	};
 
+	thermal-zones {
+		pm6125-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm6125>;
+
+			trips {
+				trip0 {
+					temperature = <95000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <115000>;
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
+
+		pmi632-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pmi632>;
+
+			trips {
+				trip0 {
+					temperature = <95000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <115000>;
+					hysteresis = <0>;
+					type = "hot";
+				};
+
+				trip2 {
+					temperature = <125000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+	};
+
 	wcn3988-pmu {
 		compatible = "qcom,wcn3988-pmu";
 
@@ -300,67 +355,6 @@ &mdss_dsi0_phy {
 	status = "okay";
 };
 
-&pm6125_gpios {
-	kypd_vol_up_n: kypd-vol-up-n-state {
-		pins = "gpio5";
-		function = "normal";
-		power-source = <0>;
-		bias-pull-up;
-		input-enable;
-	};
-};
-
-&pmi632_typec {
-	status = "okay";
-
-	connector {
-		compatible = "usb-c-connector";
-
-		power-role = "dual";
-		data-role = "dual";
-		self-powered;
-
-		typec-power-opmode = "default";
-		pd-disable;
-
-		vbus-supply = <&pmi632_vbus>;
-
-		ports {
-			#address-cells = <1>;
-			#size-cells = <0>;
-
-			port@0 {
-				reg = <0>;
-				pmi632_hs_in: endpoint {
-					remote-endpoint = <&usb_dwc3_hs>;
-				};
-			};
-
-			port@1 {
-				reg = <1>;
-				pmi632_ss_in: endpoint {
-					remote-endpoint = <&usb_qmpphy_out>;
-				};
-			};
-		};
-	};
-};
-
-&pmi632_vbus {
-	regulator-min-microamp = <500000>;
-	regulator-max-microamp = <1000000>;
-	status = "okay";
-};
-
-&pon_pwrkey {
-	status = "okay";
-};
-
-&pon_resin {
-	linux,code = <KEY_VOLUMEDOWN>;
-	status = "okay";
-};
-
 /* SECONDARY I2S uses 1 I2S SD Line for audio on LT9611UXC HDMI Bridge */
 &q6afedai {
 	dai@20 {
@@ -599,6 +593,208 @@ &sleep_clk {
 	clock-frequency = <32764>;
 };
 
+&spmi_bus {
+	pm6125: pmic@0 {
+		compatible = "qcom,pm6125", "qcom,spmi-pmic";
+		reg = <0x0 SPMI_USID>, <0x1 SPMI_USID>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pm6125 0 0 9>;
+
+		interrupt-controller;
+		#interrupt-cells = <2>;
+
+		#thermal-sensor-cells = <0>;
+		io-channels = <&pm6125_adc ADC5_DIE_TEMP>;
+		io-channel-names = "thermal";
+
+		mode-bootloader = <0x2>;
+		mode-recovery = <0x1>;
+
+		pm6125_adc: adc {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+
+			channel@0 {
+				reg = <ADC5_REF_GND>;
+				qcom,pre-scaling = <1 1>;
+				label = "ref_gnd";
+			};
+
+			channel@1 {
+				reg = <ADC5_1P25VREF>;
+				qcom,pre-scaling = <1 1>;
+				label = "vref_1p25";
+			};
+
+			channel@6 {
+				reg = <ADC5_DIE_TEMP>;
+				qcom,pre-scaling = <1 1>;
+				label = "die_temp";
+			};
+
+			channel@4c {
+				reg = <ADC5_XO_THERM_100K_PU>;
+				qcom,pre-scaling = <1 1>;
+				qcom,hw-settle-time = <200>;
+				qcom,ratiometric;
+				label = "xo_therm";
+			};
+
+			channel@83 {
+				reg = <ADC5_VPH_PWR>;
+				qcom,pre-scaling = <1 3>;
+				label = "vph_pwr";
+			};
+
+			channel@85 {
+				reg = <ADC5_VCOIN>;
+				qcom,pre-scaling = <1 3>;
+				label = "vcoin";
+			};
+		};
+
+		pinctrl {
+			kypd_vol_up_n: kypd-vol-up-n-state {
+				pins = "gpio5";
+				function = "normal";
+				power-source = <0>;
+				bias-pull-up;
+				input-enable;
+			};
+		};
+
+		pwrkey {
+			debounce = <15625>;
+			bias-pull-up;
+			linux,code = <KEY_POWER>;
+		};
+
+		resin {
+			debounce = <15625>;
+			bias-pull-up;
+			linux,code = <KEY_VOLUMEDOWN>;
+		};
+	};
+
+	pmi632: pmic@2 {
+		compatible = "qcom,pmi632", "qcom,spmi-pmic";
+		reg = <0x2 SPMI_USID>, <0x3 SPMI_USID>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pmi632 0 0 8>;
+
+		interrupt-controller;
+		#interrupt-cells = <2>;
+
+		#thermal-sensor-cells = <0>;
+
+		adc {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+
+			channel@0 {
+				reg = <ADC5_REF_GND>;
+				qcom,pre-scaling = <1 1>;
+				label = "ref_gnd";
+			};
+
+			channel@1 {
+				reg = <ADC5_1P25VREF>;
+				qcom,pre-scaling = <1 1>;
+				label = "vref_1p25";
+			};
+
+			channel@6 {
+				reg = <ADC5_DIE_TEMP>;
+				qcom,pre-scaling = <1 1>;
+				label = "die_temp";
+			};
+
+			channel@7 {
+				reg = <ADC5_USB_IN_I>;
+				qcom,pre-scaling = <1 1>;
+				label = "usb_in_i_uv";
+			};
+
+			channel@8 {
+				reg = <ADC5_USB_IN_V_16>;
+				qcom,pre-scaling = <1 16>;
+				label = "usb_in_v_div_16";
+			};
+
+			channel@9 {
+				reg = <ADC5_CHG_TEMP>;
+				qcom,pre-scaling = <1 1>;
+				label = "chg_temp";
+			};
+
+			channel@4b {
+				reg = <ADC5_BAT_ID_100K_PU>;
+				qcom,hw-settle-time = <200>;
+				qcom,pre-scaling = <1 1>;
+				qcom,ratiometric;
+				label = "bat_id";
+			};
+
+			channel@83 {
+				reg = <ADC5_VPH_PWR>;
+				qcom,pre-scaling = <1 3>;
+				label = "vph_pwr";
+			};
+
+			channel@84 {
+				reg = <ADC5_VBAT_SNS>;
+				qcom,pre-scaling = <1 3>;
+				label = "vbat_sns";
+			};
+		};
+
+		pmi632_vbus: regulator-usb-vbus {
+			regulator-min-microamp = <500000>;
+			regulator-max-microamp = <1000000>;
+		};
+
+		typec {
+			connector {
+				compatible = "usb-c-connector";
+
+				power-role = "dual";
+				data-role = "dual";
+				self-powered;
+
+				typec-power-opmode = "default";
+				pd-disable;
+
+				vbus-supply = <&pmi632_vbus>;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+						pmi632_hs_in: endpoint {
+							remote-endpoint = <&usb_dwc3_hs>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+						pmi632_ss_in: endpoint {
+							remote-endpoint = <&usb_qmpphy_out>;
+						};
+					};
+				};
+			};
+		};
+	};
+};
+
 &tlmm {
 	gpio-reserved-ranges = <43 2>, <49 1>, <54 1>,
 			       <56 3>, <61 2>, <64 1>,

-- 
2.47.3


