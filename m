Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882410;
	b=I21U2FBVFTCjlxKWWM4UpL+tCD4x5FIYvuE6TL2jxcZZVKZ3HbsFKLg6tCILcD8DfunP
	 VtiQAnYE5XFM6yqDSZS2UPRmLhUpA8wnNJFzFcJg4033nFbeY5Vi5tTdMUJ4SiGsRc6Nv
	 yhFhnRm3Qv/GibF4BP3ZttuAQMiqlOJ48OUVK/75/t1P+iUk1XxZGWJENhNui2P3S8c/9
	 yzpygXwtmQP7FqJrIe1AZIRcxTdwaOPTxl55OHFhzwNxYmIWYXJ9Excnhw7NASaYzIbZP
	 YaFlb9VhB9ZcosQT1IjvN4dyRDlLD2li8cYu/1MlBq3jOikPisoBhvOu39qYZk+3X8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882410;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wEfBG4r7Ld57LrkUQqHqMkQKXK0Ho63nkRwKwD7X8Po=;
	b=hoS114I5PabhvViDryPgRKkTDCsrIADDBrCj0Ey/QIjGTeiG1nTaHic0+xp7fLnv02IX
	 57AgKHrkwo9nCUA4CNYkSf8ja9uolkRJVHoOIEzgHTJ2DrWUNrz3mXLY3DbWB0bRTgHUC
	 Pu7hwLtKruXnqtJD0SDGEW8QYjdfokokSSZMk3+0p0THYzSz5oiXTnO7/5wlA6AdMYU1l
	 +Yadqc1VY8ZNEEZ+tbFDHyY8exqNvd41h6nqn5EiuTfIet1gUc89bXsJtI5gk3lXXKowT
	 xe5bGAgiY8IiYfJpuvbunD+Qhp2DjRJiOY39d1FMbXUiYV97WLqBpkqp3OqL0aprNGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAjEF7Pi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D0B606A330;
	Thu, 10 Dec 2026 06:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAjEF7Pi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796882409;
	b=n4L701SmBeehQK3uL3DqtHEubMG4mq0guyRoj4quaLTLXwXi5odoYlD4GGNRa7teoGWn
	 y5ZE/JeIwu7onV5EIb3UcEA1SJxvAXi2q63fN6RHty53xaBtAk6b2b+Dr8JeMlfF87nVX
	 djPqynNHW0C7HlZqs/UVSvsHSH0nrVNrS/V/b6QOu4M5WAqovWIh/vVxeW1s0iLGGYgEg
	 ZLk6bCMfeEYUq5rw0QFBWD9Gjdi904xiMEbm9wZyQ/jwVDVb+pp/3tGxF6ytmKRCcR42g
	 oM6IY5aJO5bpymhckNw0+olQVsuDnnNZVIT1obUrl2y1lyepKEHvwE1QnEqw9R22JUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796882409;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wEfBG4r7Ld57LrkUQqHqMkQKXK0Ho63nkRwKwD7X8Po=;
	b=ft7Z/447PtvDI0dVgd0bZeUC/XARpnXyfWaopU6WcaFGBd4EIFSOu+RotqIqqFmNK2qz
	 xABPMfgKWAioxfCCCKS3fwf68JBDKVQAH6YO3d2E3YySzuLgoZtqxTwHAwAmOTh+WZ26s
	 IWOuBWte/7TF/27fl3OIXQnc4h0McAiBhHHAZ3A8+frjV8Kh6ANTuFXVG2O+CAcYH1jrE
	 gqgOvuOd7aLY8j7gxSQw1ymKMXGJ1y3afSbuta4QTEnHhmM62WjK8PUjM9owDlM2ON/BC
	 mEmBd5Etfm9Jn5Dh79nb9U9SY95BdXDZFeD/MVxU3VScPodiN5amuXnetKoz90mRkEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E02A11F00A04;
	Thu, 10 Dec 2026 06:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796882409;
	bh=wEfBG4r7Ld57LrkUQqHqMkQKXK0Ho63nkRwKwD7X8Po=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AAjEF7PiwiCiJbgIZywXGUGkJOa1gA4Nre1qtvGH2tQSaefY30Viev1gDmtRsIT1C
	 oGPoyFfUIAwgkdQfjRf/xZn/bUH6pRIDaxmskh4V5dIwgh/VG0c0KqffG46Rr0fIAL
	 xh2L+W5tsxSDnXr5nixU1tA4F/hmrVdgFOz0Qv3b/eUrlrOl5tppQRWI5b4kY6xB2S
	 eY54dZnGfKEe7dRnkCXLVIJrroVA7eI4fmDN/dcNsDIBblnJSJqGsVsHTjfRpvZQBc
	 U/ScecQ/OE1OF/Icv09bg2JHlpyq+/OfPsp4pX58vyIeMq122VNwEkp4Xd8+c1mSOv
	 QvKZrP6kitPTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6629851DF8;
	Thu, 10 Dec 2026 06:00:08 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 05:59:50 +0000
Subject: [PATCH v4 2/2] arm64: dts: amlogic: c3: Add tempsensor controller
 node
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
Message-Id: <20261210-c3-thermal-v4-2-ed58dd074bd0@amlogic.com>
References: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
In-Reply-To: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796882404; l=1409;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=3aTZk4U1QXxxuVcKTJjaRFP23YhDUFuWtSImD6kWl9g=;
 b=DCJtrHoJMiWp18M0ST/lD3EwDpQkZ4jaibKC9+DQN5Rwx0MsVcQnhkq2w3iBM9DAs41m2tp6t
 6gLjB/RECdjCXFA3GPKiY66wNxHjNrk7lfEPeE9AfEMxlXgdn9XdPVc
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add the CPU temperature sensor node for the C3 SoC.

Use amlogic,c3-cpu-thermal with amlogic,t7-thermal as a fallback
compatible, allowing the existing T7 thermal driver implementation to
support C3 without additional driver changes.

Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
index 4e6757a57fb9..7535c7dd4aa9 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
@@ -757,6 +757,19 @@ clkc_pll: clock-controller@8000 {
 					      "fix";
 			};
 
+			temperature-sensor@20000 {
+				compatible = "amlogic,c3-cpu-thermal",
+					     "amlogic,t7-thermal";
+				reg = <0x0 0x20000 0x0 0x50>;
+				interrupts = <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clkc_periphs CLKID_SYS_TS_PLL>, <&clkc_periphs CLKID_TS>;
+				clock-names = "bus", "core";
+				assigned-clocks = <&clkc_periphs CLKID_TS>;
+				assigned-clock-rates = <500000>;
+				amlogic,secure-monitor = <&sm 1>;
+				#thermal-sensor-cells = <0>;
+			};
+
 			eth_phy: mdio-multiplexer@28000 {
 				compatible = "amlogic,g12a-mdio-mux";
 				reg = <0x0 0x28000 0x0 0xa4>;

-- 
2.52.0


