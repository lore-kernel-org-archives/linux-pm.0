Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889931;
	b=ibrXiN8alyY7nFjagS/HfFvq4sDT3KDNthch86LoDOnGMantXdrTt+sVJFke3bykXdD0
	 AbGu9kFGGn6nKinu6eTl+QrABYd3PWQsuIodKwHqYTytzWH6RQ9V1p5H4hpzEnika5i/T
	 J9VfT0kBvnKejg7ICscy4iTBN8ZivYCw61QIDEH3KDqlaq/coCq4rtMDrq2SMdc9mEGI5
	 nulvDtyRY+/8GQ+YwzXW1asX0/761bdKmPiSjEMfpkJ9ppVEYzfOufX5M8MC37/f5V7lk
	 2G8xv5gt2Zo5xuPWF6qnxA+Ajg8DV6d4GxNOq702uBDug5J/YAYV1SXVukGOs9YX5Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=;
	b=nlRG8MM0onqG2Kc6Z9pgwhHMUc4aXB+BlCf1OAxt4YeaRCgsDcZZn2DbiL/QMVDlcSpC
	 it1xDJWGOKOoO0BbUbRWTD2z4og3HrTLgHHZxT37O8wIWn2qNqRrdIq+W4UI0+jU9muyl
	 zj0jM02Q0pBelKR0pI5QLFE92XWvYwNMEbnZH+EQlgGYyduapcIvlLM6n0JVfEE6ssoH7
	 EYnJBqThTEI5FKb8i/af5sm8tjsLHQy7qPG0CeWDC4OjQeyYJiPh7P/UbIVm4BU9zG1b6
	 q+7j2I4DHb6dpHkheOI2KV3/zB1I91geXCfLeJ/ouUZhAGnCDmBx5okFaI/YevBPArQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usd7KHUy;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997E0606A334
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 21:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997E0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usd7KHUy
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1aefd1bf74aso141901c88.1
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889930; x=1798494730; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=;
        b=usd7KHUyH/qHDEJeKmcEq3CVgU4RUGplL2DcCxtYosJ16DzZyLC9Cs1WmX0FJ56ktf
         UM/Z1sjmFU08/t8zmx66jKlT20A+y1OzDCxTn6oJd1RCMRSyG5ZUdxrnV6yvHSsR1BWi
         KBs9P3Jg7es/T17jL0/RGdrppSTmYk16Rem8xdDKJ5R5EvpFmR0XiZC4R9YhbpkdzqwS
         8GHQuK++/LEQhuVr7Ut/ThGLb0qShkQziL7etzhhiHKYiyyljzmdTVElXj0MgtaLV4sw
         6h8K0OkWXlqiXnOBg/NtWgkPTMLrinqFIuiQH45fv1YdmkB0LbdkaHTkQAtnwNDSoJ4C
         W/vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889930; x=1798494730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=;
        b=V6Wm38g+CnK/uQTmwQmo/lL0KyoO8YSI0Gik2epH7tBKXG1D97/YHW5MfI7Gka6nGs
         v/PHIAcnzRoT77Gs6TydXnUfi1KBM6CwIiVL6au729fsdrAcO6ztwTtVPiYZZnWiXZEl
         g1EgN6A9z71XbpRCQjL14rqMouUsN3IjRHaRvFp1SIll5YCwudfdqyo+VXgvTtGnMUlZ
         J8O6jURBxUIkA4p1Yqb/8L0PbcKRqAj2m56tn24K3ApipeySiCH7FzbJXjnUAiE4oWCj
         wpPn9zPIAV44m3eCLw7YjbxzN7nvbH2DJ/KuIFsNWr5GsesjtyLPi9PoZCQccaXIahFl
         ibKA==
X-Forwarded-Encrypted: i=1; AL+hErEKM+aQ9p9aT5MQaxNuD4L8aUxwAb5JE7W8OIhNKtQhWaxoKtai/NE+0/ITVyesDPhRkAyRIVbmoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIbMhKPMdWxXUwBZrgExKwR9wyGOrPYLNvRLjAOOx0qWrVlGFn
	YuKld1U34g3xko53w+9msPyKiDjw9ZFkyFWegtH6E3MZ2bMGkgwKdxHi
X-Gm-Gg: AZFdTZc0EBfLo+L4fbtCwcd2p1fl93LsRQmLvi/DYPY7CD7bFokcd2dfOqmGH22pV2c
	cmQ2MM200zAuybFfmZCK7jbjFSfQ1q4SYmGfRQTZIpo9HlqUUb02mQ6zMhguyx+2LCMEe8rmFBA
	5YikuSzaajs+aPatGXA9aUcbfUQyjv8omw4XV1uNC+/7F9LUgXXcQRtGhiMFZLHFsxSlsVYe4Jm
	JJsdn9e8/TPP8XBtGYPxlJmUp3T7HG1d/hrYs4FRAp2Vplf9J1ITPOQgoMBTeY4hR0wgnHRSHan
	iDkbM7/43yk23tj+l4xsWpW2qHy/1AS2IGsMjwijEaVWGlMcbIh6cWyMpzdHNT1ZyEafnmacRWB
	Qs144ltyybgQjphj+qM3XQhYQJnKd4W+fwMNcf7RMV6cfjmF6rIasJCz3tkh1p+4GpMdqycsi9a
	FayK5l3t3haexoH5LVAEeLMR4zYBSnc3eFqPzeKSsSp1eoUFzRdR1YaaJsB3SN2BmAEWFtgFlHq
	2JUxyqLrgiDe/bSqLfVo+vGI3khXjncqJMop6JXRJDmE0wKSsbDt7T+fqVqG+WROw/hhvNW4wdj
	6AugcoJYw/q0Eyk7HVm4PLZkVIbwRulHgb1BZddJuBObyRS+Z+1MD+sKNUwJ
X-Received: by 2002:a05:7022:b052:20b0:1b6:1327:be4f with SMTP id a92af1059eb24-1c8b80b669emr1347387c88.15.1797889929666;
        Mon, 21 Dec 2026 13:52:09 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:52:09 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:05 +0300
Subject: [PATCH v2 5/6] ARM: dts: zte: Declare nodes to enable the board's
 dwc2 controller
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1980;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=VM93HH2t+Y1jF4XnpLTskujk8HKKI0SNwO3Nkis00qQ=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8dV6ltkrI1NOVwxra5JiWkp1aPw9BOK4gjh
 XQGyBDK0uKJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiI+gxAAl71+JpRhDHwddjgzZcwoJ/OmJ8/SyCy
 IRVfilwp3m1CO90Pm5YtVNdKmzNWsjjHl/js1DVbfvjgeDb8Nk2WWD3CbEptV2jaTdeoR8fT57f
 Qbefqz5nLiHIcSJQH4IrYma5gkiNYu4W0EUqwaNSk/nK8yyJICazZpsiL8aj+UEfy5ZawuiH5LY
 q+Uw/7MgJpejTU+5G6wOApjvG4IbGQ4yXcuujPgDYXw0OlQ3HE9gfSAzrgaMqE2Fh2fhxTgh2so
 Xrpwt/s2dveAvenNm9/iWMRyydYZB/T+bZXgrD1gsOu8CDYg6iZR1Wwie72+73+/rht8eEU06UL
 lmAFTXQ9cYOEstCpwJTaD4GyC4n7yBvwQTut2ITZrJRoGc2Y3120lc4F3Iwf5L/HXgdYYIOFGYc
 HYhPShTYVSvvH5e/lJlVuzX+DKA+NJquvmqqLLf4lfZJy23WtykJdDdtCvTg7ZK49aIwyuS+A20
 k0SmFtPvipuD4Ftm52SXGQxKQiNPTAPAjhxAWeT0FlX6n+oFGBovMfC9hcF3G2N/4mJgim5NFki
 bU+nlX4Tq99NvWdexD4fP8o0Z5AlTX9A4fY8jyKm/MY5ygLKH8SVWo5H8Mc3ubH2SM0NOJ4N/TT
 tz5yaHGJvjxfuiHZM29BTWQR7+hpzRUojYqty47LsyTnokYA+CBc=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This adds the socsys syscon that provides the power control for the
controller and the dwc2 controller itself.

On all boards I have seen so far the USB connector can only operate in
peripheral mode - including one device that actually has a USB A
connector. DWC2 and the PHY can be programmed into host mode, but there
is no VBUS power supply.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
 arch/arm/boot/dts/zte/zx297520v3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index ebac3cd137df..2fc888b10006 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -5,6 +5,8 @@
 
 #include <dt-bindings/clock/zte,zx297520v3-clk.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/zte,zx297520v3-topcrm.h>
+#include <dt-bindings/power/zte,zx297520v3-socsys.h>
 #include <dt-bindings/reset/zte,zx297520v3-reset.h>
 
 / {
@@ -111,6 +113,13 @@ reboot {
 			};
 		};
 
+		socsys: syscon@140000 {
+			compatible = "zte,zx297520v3-socsys", "syscon";
+			reg = <0x00140000 0x400>;
+			#power-domain-cells = <1>;
+			#reset-cells = <1>;
+		};
+
 		matrixcrm: clock-controller@1306000 {
 			compatible = "zte,zx297520v3-matrixcrm";
 			reg = <0x01306000 0x400>;
@@ -176,5 +185,19 @@ uart2: serial@140d000 {
 
 			status = "disabled";
 		};
+
+		usb@1500000 {
+			compatible = "snps,dwc2";
+			reg = <0x01500000 0x40000>;
+			interrupts = <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_USB_WCLK>, <&topcrm ZX297520V3_USB_PCLK>;
+			clock-names = "otg", "utmi";
+			dr_mode = "peripheral";
+			resets = <&topcrm ZX297520V3_USB_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_USB_PHY>;
+			phy-names = "usb2-phy";
+		};
 	};
 };

-- 
2.56.1

