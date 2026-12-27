Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343800;
	b=QZFpojadVt2G2nRocd4yAfhzwKByykhaPRE+2YFi7etKaTZyAZrwRKztjtxTSMmv+8gA
	 ahgfhIeQXqDjEQFsL5RVeX4RS/PJTfUgbtQmrlDMTUmVK8SkTsGjM4JZb8OwxqgXf+lcH
	 omqQEgf8DSTPnj86MqPesNGVEnfw5L3R9FYCFGtBlk4RDG5+0mzf/UGXcMR0UxX33Amcm
	 M7vrfsfyBqLIfu2IDLI827+n1icyAidvrNcC7QlK95ExardeHciGdnw+btez4Xb/0JaUu
	 5nMj4fHFwRvkjr2rikzlBulsunEqUm4DYyWM88UzvvV3lI8yPS6DujC8Y+kgyj7pyWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343800;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8yuBWdFY+N4CxqvBVg/+Yc+TsaWa4bNKTkAUkKCEvLU=;
	b=mk95GEryxLUaGvU7g5jd6Pabn7TmJeEAZ3jGyXDgQs8eRR1LfJP/A+icQnMdDdq/x5vx
	 G7hFf8mmW+9LdVaXkKcZui+I4wnEM1R7RldcvQn2jfzFCrHjuzImnAI3yV5BcH9hDHluL
	 giBaY4jfDAllRWvHx7lhIA6BQWQjtXGrqGkc8ciSk7prOolH+M11jd9QL/j97ftxxCUl+
	 YaJAWNbp5jhK8teFMRZETgyRDbAbT4vo/AJrhwJseLsnuz9qA0s2dRyUwX588PtDW7kfj
	 eluCkEiJ7ksbP+so1eenq8DCkF3ud3Bp0HoiCtMmpzysGBTVssmxMyFUOD1zXXS5fFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6gDG10O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A76C606D6E8;
	Sun, 27 Dec 2026 03:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6gDG10O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343800;
	b=MsVgxN38ai74swO6UEyuYRiHWfjHvApLX5tXqAY8myqtQJ1GLaR3q9SbbX+ut/FwAIcf
	 9HDHAO42Gxk0L1FMxhFLlNsP+TWkGeymZsT22SpvzkJ8+F6yxg8q1RsHjKs9agbwNGvfH
	 owE0Q6r6Q4PEECYmUZk7085wpm2eFSPvrO8CebiiYpmk4b36FoQ0TUujIbonJyJLIYKId
	 P/lYf/V71Nv4muxp2QLsX08HQxilEXgIcmtDSUyOx0jTiKIZqglEefA36IRqRoqrDbxSi
	 JTNkoVRRTnxEKmYE7iSqbrL8VG31k9bAjZo9uzQ5CSlyAvzhVHYLpZF08mOztjnwypg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343800;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8yuBWdFY+N4CxqvBVg/+Yc+TsaWa4bNKTkAUkKCEvLU=;
	b=GWoqHlkdjSTpwcmxFRGqwCxoIw+u+zSzxZGT3uS4DTSGFNaVL0SHCMgZ/b5U8E8bVNxU
	 yj7Otwl49A8xlp9EQ6FSWmYxoDNk1laURQ1+0vVoWrhyIUZypsYxcBTBtl0Gbb95r6PRM
	 n0i50LqPp796U+sjV30lRLGaYyfYrbhAgAZVWQSJclSUvJBx7MqPDFQVXHCNYDMBhQKnX
	 57XNaGSRQTsmzDvN3RvP9H0bVGD/nuipihXNnw1HR/Dza1U/BVXIOdC+UDBtBlpLri8Jo
	 KBtH1JuY8jsejBB3GBXwPCe7Cf4JHIJD1hrewZlYENYA7mWfUT5XF4U4VIEblwx4t8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 36EC91F00AF3;
	Sun, 27 Dec 2026 03:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343800;
	bh=8yuBWdFY+N4CxqvBVg/+Yc+TsaWa4bNKTkAUkKCEvLU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S6gDG10O7Uq55kRmrndDkY89RWry50Ggv5DTz6/JMs5P2JKykWCGSkOKR70SKALR3
	 iFNuLYWvHn8hTRqrITExmOsmrYSVpU/+q/fKoChNT4v7vMfHVzBDPwRGFxaj6WE5PR
	 tWcBH0kfrqjwsDyTQJvWq98zxSdrg0LD0WbWSk/KkRN4IgMB6wP1RyMH0tnZwSAwhw
	 XdnLAZ+XrZ45QSQpzGE6klcb2aMh+Xldkx+MrLCt6E9EQcqbdVjIrQV3jU/SRSxtnA
	 mhf4tQihqnDosiR/4ZQ3mJCSeLW6qs49VAP9CyyTp1OBsrfe9fga9QARsexUarOAlV
	 EbpVLB2nX80fg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A78357FA3;
	Sun, 27 Dec 2026 03:56:10 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:47 +0200
Subject: [PATCH RFC 43/48] arm64: dts: qcom: sc8180x-primus: Describe PMICs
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-43-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8836;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=KGODEv1POLnHpVW7YzJt0PPm+dddlSh8qmRQ3VA/7II=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIxFBAHKfiT/rvO2Yg8kjKO/UeYLAZU6XY+9f
 GUg9w4oPByJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMRQAKCRCLPIo+Aiko
 1dhrB/4+jDd3ox7RnE1EN/HKUoEVWrNjGg+nA8W2yLvB2WzXMBQB4xkICCjOSR9j+gtk5/3DpmM
 CQNzsIxPgpMloezaIRGMXeAmD/5wDNRRI7hzMMPq2yvykJ32D25UasR2U9Sq2sDSKot5Vi3yK6d
 KalObZtHtoTlaT7Ax8LP7JhtsieZXA/Bq3+77YRxPMI3ifp5ZX7HvsPtFoh57ks+7bPuSGcvbWc
 hj1sVygyBGjAoLDHk0w+aEKTHTO/7BJ9nkvrr9DgXa85iSrLhoGdeRWr1VAGH1qVmWcDHzj4pq7
 oYEMV/UPeG4PBf2yDgJ2Qac652qISQWikgYzjbFeJn4voJwO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

SC8180X has two PMC8180 PMICs, which need two copies of the same nodes
in the DTSI file, with a different user ID in the interrupts. On top of
that, two user IDs of the same PMIC are described as different PMICs:
PM8150 and PMC8180, PM8150C and PMC8180C.

Describe the PMICs in the board file. Use the new bindings for both
PMC8180 and for PMC8180C, using PM8150 and PM8150C as fallbacks. The
second PMC8180 is only used for its GPIOs, so disable its RTC. SMB2351
and PMK8002 keep using the existing bindings. The PMIC at the user ID 6
is PMK8002 (subtype 0x21), while the DTSI file has PM8150C there.

The DTSI file is left as is, it is now used only by Lenovo Flex 5G.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 295 ++++++++++++++++++++++++----
 1 file changed, 260 insertions(+), 35 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
index 2311c5fb44e4..b0f59ddce92b 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
+++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
@@ -8,11 +8,13 @@
 
 #include <dt-bindings/firmware/qcom,scm.h>
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/iio/qcom,spmi-vadc.h>
 #include <dt-bindings/input/gpio-keys.h>
 #include <dt-bindings/input/input.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
+#include <dt-bindings/spmi/spmi.h>
 #include "sc8180x.dtsi"
-#include "sc8180x-pmics.dtsi"
 
 /delete-node/ &gpu_mem;
 
@@ -28,7 +30,7 @@ aliases {
 	backlight: backlight {
 		compatible = "pwm-backlight";
 		pwms = <&pmc8180c_lpg 4 1000000>;
-		enable-gpios = <&pmc8180c_gpios 8 GPIO_ACTIVE_HIGH>;
+		enable-gpios = <&pmc8180c 8 GPIO_ACTIVE_HIGH>;
 		power-supply = <&vled_bl_pw>;
 
 		pinctrl-0 = <&bl_pwm_default>;
@@ -175,7 +177,7 @@ vled_bl_pw: regulator-vled-bl-pw {
 		regulator-min-microvolt = <3300000>;
 		regulator-max-microvolt = <3300000>;
 
-		gpio = <&pmc8180_2_gpios 1 GPIO_ACTIVE_HIGH>;
+		gpio = <&pmc8180_2 1 GPIO_ACTIVE_HIGH>;
 		enable-active-high;
 
 		pinctrl-0 = <&bl_pwr_en>;
@@ -217,7 +219,7 @@ vreg_nvme_3p3: regulator-nvme-3p3 {
 		regulator-min-microvolt = <3300000>;
 		regulator-max-microvolt = <3300000>;
 
-		gpio = <&pmc8180c_gpios 11 0>;
+		gpio = <&pmc8180c 11 0>;
 		enable-active-high;
 
 		regulator-always-on;
@@ -265,7 +267,7 @@ vreg_usb2_host_en: regulator-usb2-host-en {
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
 
-		gpio = <&pmc8180_1_gpios 9 GPIO_ACTIVE_HIGH>;
+		gpio = <&pmc8180_1 9 GPIO_ACTIVE_HIGH>;
 		enable-active-high;
 
 		regulator-always-on;
@@ -278,12 +280,66 @@ vreg_usb3_host_en: regulator-usb3-host-en {
 		regulator-min-microvolt = <5000000>;
 		regulator-max-microvolt = <5000000>;
 
-		gpio = <&pmc8180_2_gpios 9 GPIO_ACTIVE_HIGH>;
+		gpio = <&pmc8180_2 9 GPIO_ACTIVE_HIGH>;
 		enable-active-high;
 
 		regulator-always-on;
 	};
 
+	thermal-zones {
+		pmc8180-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pmc8180_1>;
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
+		pmc8180c-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pmc8180c>;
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
+	};
+
 	usbprim-sbu-mux {
 		compatible = "pericom,pi3usb102", "gpio-sbu-mux";
 
@@ -610,14 +666,6 @@ &pcie1_port0 {
 	wake-gpios = <&tlmm 177 GPIO_ACTIVE_LOW>;
 };
 
-&pmc8180_pwrkey {
-	status = "okay";
-};
-
-&pmc8180c_lpg {
-	status = "okay";
-};
-
 &qupv3_id_0 {
 	status = "okay";
 };
@@ -644,6 +692,204 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&spmi_bus {
+	pmc8180_1: pmic@0 {
+		compatible = "qcom,pmc8180", "qcom,pm8150", "qcom,spmi-pmic";
+		reg = <0x0 SPMI_USID>, <0x1 SPMI_USID>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pmc8180_1 0 0 10>;
+
+		interrupt-controller;
+		#interrupt-cells = <2>;
+
+		#thermal-sensor-cells = <0>;
+		io-channels = <&pmc8180_1_adc ADC5_DIE_TEMP>;
+		io-channel-names = "thermal";
+
+		pmc8180_1_adc: adc {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+
+			channel@0 {
+				reg = <ADC5_REF_GND>;
+				label = "ref_gnd";
+			};
+
+			channel@1 {
+				reg = <ADC5_1P25VREF>;
+				label = "vref_1p25";
+			};
+
+			channel@6 {
+				reg = <ADC5_DIE_TEMP>;
+				label = "die_temp";
+			};
+		};
+
+		pwrkey {
+			debounce = <15625>;
+			bias-pull-up;
+			linux,code = <KEY_POWER>;
+		};
+	};
+
+	pmic@2 {
+		compatible = "qcom,smb2351", "qcom,spmi-pmic";
+		reg = <0x2 SPMI_USID>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		adc@3100 {
+			compatible = "qcom,spmi-adc-rev2";
+			reg = <0x3100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+			interrupts = <0x2 0x31 0x0 IRQ_TYPE_EDGE_RISING>;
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
+			channel@85 {
+				reg = <0x85>;
+				qcom,pre-scaling = <1 1>;
+				label = "vcoin2";
+			};
+		};
+	};
+
+	pmc8180c: pmic@4 {
+		compatible = "qcom,pmc8180c", "qcom,pm8150c", "qcom,spmi-pmic";
+		reg = <0x4 SPMI_USID>, <0x5 SPMI_USID>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pmc8180c 0 0 12>;
+
+		interrupt-controller;
+		#interrupt-cells = <2>;
+
+		#thermal-sensor-cells = <0>;
+		io-channels = <&pmc8180c_adc ADC5_DIE_TEMP>;
+		io-channel-names = "thermal";
+
+		pmc8180c_adc: adc {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+
+			channel@0 {
+				reg = <ADC5_REF_GND>;
+				label = "ref_gnd";
+			};
+
+			channel@1 {
+				reg = <ADC5_1P25VREF>;
+				label = "vref_1p25";
+			};
+
+			channel@6 {
+				reg = <ADC5_DIE_TEMP>;
+				label = "die_temp";
+			};
+		};
+
+		pinctrl {
+			bl_pwm_default: bl-pwm-default-state {
+				en-pins {
+					pins = "gpio8";
+					function = "normal";
+				};
+
+				pwm-pins {
+					pins = "gpio10";
+					function = "func1";
+				};
+			};
+		};
+
+		pmc8180c_lpg: pwm {
+			#pwm-cells = <2>;
+		};
+	};
+
+	pmic@6 {
+		compatible = "qcom,pmk8002", "qcom,spmi-pmic";
+		reg = <0x6 SPMI_USID>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+	};
+
+	pmc8180_2: pmic@8 {
+		compatible = "qcom,pmc8180", "qcom,pm8150", "qcom,spmi-pmic";
+		reg = <0x8 SPMI_USID>, <0x9 SPMI_USID>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pmc8180_2 0 0 10>;
+
+		interrupt-controller;
+		#interrupt-cells = <2>;
+
+		pinctrl {
+			bl_pwr_en: bl-pwr-en-state {
+				pins = "gpio1";
+				function = "normal";
+			};
+		};
+
+		rtc {
+			status = "disabled";
+		};
+	};
+
+	pmic@a {
+		compatible = "qcom,smb2351", "qcom,spmi-pmic";
+		reg = <0xa SPMI_USID>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		adc@3100 {
+			compatible = "qcom,spmi-adc-rev2";
+			reg = <0x3100>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+			interrupts = <0xa 0x31 0x0 IRQ_TYPE_EDGE_RISING>;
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
+			channel@85 {
+				reg = <0x85>;
+				qcom,pre-scaling = <1 1>;
+				label = "vcoin";
+			};
+		};
+	};
+};
+
 &uart12 {
 	compatible = "qcom,geni-debug-uart";
 	status = "okay";
@@ -806,27 +1052,6 @@ &wifi {
 };
 
 /* PINCTRL */
-&pmc8180_2_gpios {
-	bl_pwr_en: bl-pwr-en-state {
-		pins = "gpio1";
-		function = "normal";
-	};
-};
-
-&pmc8180c_gpios {
-	bl_pwm_default: bl-pwm-default-state {
-		en-pins {
-			pins = "gpio8";
-			function = "normal";
-		};
-
-		pwm-pins {
-			pins = "gpio10";
-			function = "func1";
-		};
-	};
-};
-
 &tlmm {
 	gpio-reserved-ranges = <0 4>, <47 4>, <126 4>;
 

-- 
2.47.3


