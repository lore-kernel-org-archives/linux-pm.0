Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343798;
	b=qCdQbeEb8F0mdogdcwGakAdUVnMty2AN7R087JGbn01T5uRstK/BWA2DQdJJ4PgTVFN+
	 4b1v/n9WaklMSvQPXLW7DUHth+G21X6bGViiXwUNCVTmlFMLMmaUIX40kfcxup8i23BKi
	 woTIN3L/0JXNhcmFwBoI/6z9DYEdlDKLKK4ynOO1Rq4VJflXGpPe9+qiEpeD+GRTMaViY
	 Buhea3Ln0u/kFF3gUBA2O5O+XLj7vg+RI69gXgVyuZsDqtSBB0WREEDNm8mnAQUG/bIm/
	 s0jpPI1972k36PXAl+6wWRmKM9wVY0DqZJD6pCCcR1lasrcexeOOXWdtHIoiO9xxZ8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343798;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZK3YJLPohr2SwWklOgQ72US52x4cVWdxmWbPykpNs8I=;
	b=vj4+E/LW41oAIFvT+efbb2IjV62bs5vsTVIYjvkSGQ3NFikah4JLO+/msoqOKfIXhDqB
	 sCepQScG45vqP1JYKKWDU+K/OYLlNWr6/QZhxBSzSOzAdpLeXTYXIDjIwC2fIGZp6gRvT
	 rLTOzHpN94MS46wdNQVIV2Fkv6pWYrqFT/5+LuSQg5CjdREkq0llWIJbUOYyuNHSIjVDc
	 aY/VJmLYmzvk7Fe/zHIwEZYAvdcqnU84t0LdLDFoqU3A3zgp5/mTHsR78OSHV70qAvxwZ
	 d3DwpnDKex7Cif8kktONBjdmVphAUZwDImkxvaugOzJZbsDajU1tvBYTZXzhRt0pEYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQu8fYUY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF43F6078395;
	Sun, 27 Dec 2026 03:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQu8fYUY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343798;
	b=1xM2gTDww5FO5MAi5gqiOOTWy2u7N+//95euYX1WPXbu5lDP+9hqVbqOn8H8gn4+Dh6b
	 gDpaIyNvpQp5SmyujA3A6tlzcpnU5ACu2xhm+5w11duL6n5C2k9byvzPT6cSyg72mkdJT
	 4huRsGJzt0eu4W79eoZ93ck7aYtKynGed96x6lflU2mPZ9b6s+Gh6hwYixq5k+M7XLC7t
	 MuuRSDPEdCk24dOoLQbc/qJRnrhT/PHFjx/684v/Fu593pOSctJ0BpR+enVBDCpkAFPQh
	 CmHgcvroceXtEsVxj48iPyaFpXP+ztcbfyFiyLviI/wjBmLTynp2M2tCZ/4ar/zBOXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343798;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZK3YJLPohr2SwWklOgQ72US52x4cVWdxmWbPykpNs8I=;
	b=Ac22WtuZkUTPrC3MkZdMYIm+r/jL9RudbWp9uwj9G6KfN5UNIxlEFNpdr5C7ZnpC+MeF
	 kj/HsGWpeMnL3PttARsJ/hjszxLL7pd0mfI9QD8giSgBcrG5HXtVwujpvogrTrLJeU5c8
	 FzGiJdLAvzlRYIcyJ3Wdwd3BO1wW+WXYImRK8i5JtuOVSDBrWNFk1Ts1RjNBQgXwqeYE5
	 q39FSd1mOHG8BToFvhZienugW8I1YrsG50O0jScIJiGnBcZLjO5TFO7Cxzuv82Zc9HAE3
	 lhrnX3MOXH4SK3VFksGWDtwR+6fcJkX3+nVuqh2r3D0ZlZhJIyu3b6J/Bwy8IP7Atkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F34041F01555;
	Sun, 27 Dec 2026 03:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343798;
	bh=ZK3YJLPohr2SwWklOgQ72US52x4cVWdxmWbPykpNs8I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kQu8fYUYg4gHo5SeL2xsiW5op9IFqagl38QxbPXEPEM4ej0E8t+sFDiFfPJ5mmZsO
	 C8kr3KYkRlKGJKDqi5ImOaL+UgCz1M1KGtMy+aJM327XS49ulgWCkmxVdohmqXVLSA
	 tFnBoHIdXK2hbqZt4wdTaoDcIUguvJ+mL1kdbocM5h8eLRHp6hLOXoWOngoTnXBxdn
	 zJgGEXo2lv7vTMsxEbngp0WM/1P7Pqdus8KPemnp1OalFy+PjGOQuptM40h0sT1pDQ
	 sccGRsUm1AvAuwM8O2uu0mM8a70BOmc4ATg4i327J74iS4zqrbboR853cFkbndAmKU
	 xr5ANWVu85UoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A049E57FB6;
	Sun, 27 Dec 2026 03:56:11 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:52 +0200
Subject: [PATCH RFC 48/48] arm64: dts: qcom: apq8016-sbc: Switch to the new
 PM8916 bindings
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-48-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2412;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ycz8spqCHmjm47LNsT0OcRZlf7w5fuWHlhLStCxUo6Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIxLALJvhlWnQHZpaiNVJ3YDxuiswIxgLj4Z7
 s0PEi7hDMiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMSwAKCRCLPIo+Aiko
 1ZeFCACJ109roc57vlcPuBIWBGEY98HrRlSxxv4sOg8YCpRcNcbnRADnUm/F4e6x+eUFP2ouW2+
 yvKogG6UfnYNwMFB0aClPP7esP7px/7BbTdGmz6YtmX0AiZRh/pNSXQ4B2kRRAo+8j3JlkGJnZz
 zbfTCxgmWC34SixrWUqJAraWRY+ihj/SiwhBx7IIH31OK+A/STkOqO+N4trquqv2WEqUZVALCPB
 29TROM7NwsV7b7f457NYOJjz8mMUU/JBxafdAUySfFZDiK9ixzX0vzLofDCtQpzn2Tt1VT6oCG+
 4dvDYwUst3TrUxqr66Z+oa+ZxkawJRd8/C2skLSM5wWRq6Qw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

DB410c uses the deprecated PM8916 bindings, which describe the PMIC with
two device nodes and a subnode for each function.

Use the PM8916 described with a single node. The GPIOs are now provided
by the PMIC node, while the MPPs still have a subnode.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/apq8016-sbc.dts | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/apq8016-sbc.dts b/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
index d3520696168f..f442ce6a08ae 100644
--- a/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
+++ b/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916-legacy.dtsi"
+#include "msm8916-pm8916.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
@@ -46,7 +46,7 @@ ramoops@bff00000 {
 
 	usb2513 {
 		compatible = "smsc,usb3503";
-		reset-gpios = <&pm8916_gpios 3 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&pm8916 3 GPIO_ACTIVE_LOW>;
 		initial-mode = <1>;
 	};
 
@@ -112,7 +112,7 @@ led-3 {
 			label = "apq8016-sbc:green:user3";
 			function = LED_FUNCTION_DISK_ACTIVITY;
 			color = <LED_COLOR_ID_GREEN>;
-			gpios = <&pm8916_gpios 1 GPIO_ACTIVE_HIGH>;
+			gpios = <&pm8916 1 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "mmc1";
 			default-state = "off";
 		};
@@ -120,7 +120,7 @@ led-3 {
 		led-4 {
 			label = "apq8016-sbc:green:user4";
 			color = <LED_COLOR_ID_GREEN>;
-			gpios = <&pm8916_gpios 2 GPIO_ACTIVE_HIGH>;
+			gpios = <&pm8916 2 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "none";
 			panic-indicator;
 			default-state = "off";
@@ -280,6 +280,14 @@ &mpss_mem {
 	reg = <0x0 0x86800000 0x0 0x2b00000>;
 };
 
+&pm8916 {
+	gpio-line-names =
+		"USR_LED_3_CTRL",
+		"USR_LED_4_CTRL",
+		"USB_HUB_RESET_N_PM",
+		"USB_SW_SEL_PM";
+};
+
 &pm8916_codec {
 	status = "okay";
 	qcom,mbhc-vthreshold-low = <75 150 237 450 500>;
@@ -680,13 +688,7 @@ msm_key_volp_n_default: msm-key-volp-n-default-state {
 	};
 };
 
-&pm8916_gpios {
-	gpio-line-names =
-		"USR_LED_3_CTRL",
-		"USR_LED_4_CTRL",
-		"USB_HUB_RESET_N_PM",
-		"USB_SW_SEL_PM";
-
+&pm8916_pinctrl {
 	usb_hub_reset_pm: usb-hub-reset-pm-state {
 		pins = "gpio3";
 		function = PMIC_GPIO_FUNC_NORMAL;

-- 
2.47.3


