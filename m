Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343762;
	b=z7GCvdpJuBiisKSe/ew44/DBzfWRS5BhxD84gqYMSKgqdDQyg5nPgoovp3UVukp7JbnP
	 flbXrn7H9O/2RxZ2BdyrhkJ2Q8qaWYfB0ihDPzIB1HTkCf53pWhd5Y7b7WM5C3tyY5sFs
	 F6uwSx1Uf+Rv2Qckw+l6mxtvzI92BLDNDDQue5Y0tSFK8EY7wLF1PoT0fXAMV0ajoaauh
	 068J/6Fm8R3+vB76OSmbpkgZftB0VI+ia+8DUdfaPrJOBdgtn+6R/hdqM/Jdozbeop/O9
	 j4xvfTbY4+J/WG016ozrDCWy5N75dxHuDVj6zYqq2xdsOnppyQiRhQEPnyvh+dtryJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343762;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vKFvMCI+FH/FMW54RQifBiQTiHSDJXF8EG08Ww9TYGM=;
	b=ddImx6fm++nQC50iFpe16/404m1tOJWONVoL+ycUNZ401aadSKbyZ/mjAoh1jRyWmHBC
	 xv3CWuskNymeR7fJMmZhn3MeWa4x6roxiY8a6Zrv9T+eeoz8T0wIF259OLHf/fj8leRCN
	 OyoNXuw0k4Euid5VKW8Ssdvvyj8AsziZj1BydeWVjBLEiIRhvB8z6imimFVGK854jkMrv
	 mGzkhZxAjHOEhHD+9gcUsj1y5SXivr6mnhO3XmAqYgSsNoMHgrw5WNeGV25QP1IoTg3Oz
	 1x1YvV3j8scAL1PYwazROLdXz0oystORr8eo1I/QrofL+kseoCv4iRfm7ShWoCS+Ibw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYhA61kG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFF1606A6A1;
	Sun, 27 Dec 2026 03:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYhA61kG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343762;
	b=LdY/Nlng7/XFpICcIg6dxw2O3ntNJ/Sd5gLCWU8xwRiKNgcwreH3NEfOIIrfgH1cswsR
	 yAZxC+hrrrVQhhU4iCg+TFb8QadatvU9SZSET5YWY3a37qDw/jSTAmv9wUPzGRP5oTE56
	 fo6/1XmBshocqxZNkUN4r7VLBA7a3FEVldhKe0OGMeimExeAitSlDNtQfurB1NHDsVRcQ
	 YnIj3RAFvsnoUIFsLbwJX00e3n5wW2IK4/DXTrr9FO5zD7aK8dCQVk3olejw0lX2n/Bxt
	 8Nip7DxsFQA3cFPCBoXSM8jhvbPRuLz8CLHjOY6bty9YwlixukMp2aC987eKgbB77Uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343762;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vKFvMCI+FH/FMW54RQifBiQTiHSDJXF8EG08Ww9TYGM=;
	b=ClvIr6Jvh3nvBX48sTpX6rrzdBneHGGprtQwVTjxy0y0rEh5DdWoJpqwruwRKb2g+OFY
	 LTWJffSBqowBe6bSvH4UoX/f1/vDuJSX5UZV2B62xIzj8wRSNmLCbEZSIcA6TUd7wcI33
	 qn76uqGKR01NauJikW3+01wJe/vTLtoXCqtzj2s5ZQXipdotri2v64ZbNhNULHGUqDo42
	 nXftFaJFs0dFrzb25UUIhClPqTub/hGN3AqadPRC6vROPy0/HERwyJDeG1y4NHDicsGRZ
	 gfS5yLk+LqbAq+yMHmIiFgTP/0mKv+iFd1+ZZQspIH+0+T9kI96GH7mWqWmZRYuhaVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F9701F000D9;
	Sun, 27 Dec 2026 03:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343762;
	bh=vKFvMCI+FH/FMW54RQifBiQTiHSDJXF8EG08Ww9TYGM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eYhA61kGef+Qyl892ftZEP8T37MBNeoXI55HGsqXLOpdLLZyDALXE6T3oI4Sh6maA
	 MyIixbufJi4ScsQKX7xUWILwCV1q2Pu4QC9fsoEGoXXyRWsQDlssjLcnRpIwe2h4xZ
	 BeoWNxP8KGYviST9V5PVwzXR3XyZU1QIfE7En8SmSEgWaXqYUkQhxnAzclAFQxd0O2
	 jLseNjpp5ZouM9VtvoxShe0ctwNslGN4+uZJPgrq9P2OWM2MRI27AtxeWOSazsxFl9
	 f4JWRAOdkc6be4kQB1yuTH9YhYG/pQ52FrTul4sXeGSiSmKSOmJpCn3JtEKtom0Q41
	 R15+RciuxuVEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3321957F06;
	Sun, 27 Dec 2026 03:55:59 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:06 +0200
Subject: [PATCH RFC 02/48] dt-bindings: leds: leds-qcom-lpg: Allow using
 NVMEM cells for SDAM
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-2-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2832;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=I/u15OLiBATCQosvxaOss6w2kmgCUPtte82dxqdy+Zw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwe0UhrFD00BV0uB/JS7La8I/c8hwdVPZxab
 a8HfGFZAymJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMHgAKCRCLPIo+Aiko
 1WQoCACVYprXMdFbrd/6oyrsEB8nmiKvRxnfmh+Ne5OBLJ2fwsyF/SbOsiXGzQ9wRG7BBa/ieGg
 TQ9T+sIU2qSTqCCJ2Ff4C2IyhqM8XK/IRtpDixNhgTMn7Y3sbRgBsnjag19LepDk6Qbzntzlor6
 QQBTsTQ7CX/1IXCb8LnuweKqu8uKXswqXLI3AHnc/GdyKal68/a7Fw1unPIw38Oi2O7LrFP4Bpx
 oze4GQK1FWC/ME5EdW43rGgIL157QK30B6rtbjRz/gJlC3tt1oEORnXCE5auIObY237XJdtFC1E
 XAxyW7vlC3mFE/9ZqbRFg3JZZxLkaHPI5v3y01VCnLpkUiQp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The LPG uses the nvmem property to refer to the SDAM modules with the
channel data and the LUT, which requires each module to be an NVMEM device.
This is not the case for the PMICs described by a single node: they have
one NVMEM device for all SDAM modules and the nvmem property has no way to
select one of them.

Allow describing the modules with the NVMEM cells instead.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/leds/leds-qcom-lpg.yaml    | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml b/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
index 3da0fe532e74..893081907ce5 100644
--- a/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
+++ b/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
@@ -94,6 +94,20 @@ properties:
       - const: lpg_chan_sdam
       - const: lut_sdam
 
+  nvmem-cells:
+    description:
+      The same SDAM modules as in the nvmem property, described by the cells
+      covering the whole memory of the module (128 bytes). It has to be used if
+      the PMIC provides a single NVMEM device for all of its SDAM modules.
+    minItems: 1
+    maxItems: 2
+
+  nvmem-cell-names:
+    minItems: 1
+    items:
+      - const: lpg_chan_sdam
+      - const: lut_sdam
+
   qcom,pbs:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: >
@@ -165,6 +179,8 @@ allOf:
       properties:
         nvmem: false
         nvmem-names: false
+        nvmem-cells: false
+        nvmem-cell-names: false
 
   - if:
       properties:
@@ -177,6 +193,10 @@ allOf:
           maxItems: 1
         nvmem-names:
           maxItems: 1
+        nvmem-cells:
+          maxItems: 1
+        nvmem-cell-names:
+          maxItems: 1
 
   - if:
       properties:
@@ -190,6 +210,18 @@ allOf:
           minItems: 2
         nvmem-names:
           minItems: 2
+        nvmem-cells:
+          minItems: 2
+        nvmem-cell-names:
+          minItems: 2
+
+  - if:
+      required:
+        - nvmem
+    then:
+      properties:
+        nvmem-cells: false
+        nvmem-cell-names: false
 
 examples:
   - |
@@ -306,3 +338,22 @@ examples:
         label = "blue";
       };
     };
+  - |
+    #include <dt-bindings/leds/common.h>
+
+    led-controller {
+      compatible = "qcom,pm8350c-pwm";
+
+      #address-cells = <1>;
+      #size-cells = <0>;
+      #pwm-cells = <2>;
+
+      nvmem-cells = <&lpg_chan_sdam>, <&lut_sdam>;
+      nvmem-cell-names = "lpg_chan_sdam", "lut_sdam";
+
+      led@1 {
+        reg = <1>;
+        color = <LED_COLOR_ID_GREEN>;
+        function = LED_FUNCTION_INDICATOR;
+      };
+    };

-- 
2.47.3


