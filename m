Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161686;
	b=pXoF4oA4U2X4z0JASKs5ooqsR1GLux7GWeyGy9serQ0fL4roDJBcFLW/D8FSiVDTI1fK
	 XMKg39B6BV82EEnDzfhlXCVJwEGMY+A7DkbCAMaHONp7nzUVT38mIBodRY6x4xa3vMSgP
	 KSPJHJE/Ttr2SqI7bdzU85OFrgSSJRzJBo1tZ5uPS+beGxiKTVA3zjgrtBtIR0WfSdlTw
	 6u2rG7sp7uLKcstWpOTFCKKqj0vlbCY4n3cG1dPpaXGq8QSlBH7EB6e8yjQXYCSvD6rfT
	 vFNyfmHnGzDmBPPYgwYpcQ8z7XVBRtuAkCZs5zIcxk22euBINDFz4cH4ZEyqWBuDypA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
	b=npDV7lLipOvyQixfd8KM+KkQKnRdbLWzEDSMaWtuo+15+eqE63Z58TvkOD2MMXNacNiy
	 LW6uSkqPZiVAS0rEI5zFzye6HXl5JWkkDNbNbQn9O4V3IYL3lt2Upnul7iuTLNnja13f0
	 t1MvAM92jgB6/J2yqpXG+oV5Xx2zzY9dFnvpTOhQ7fFI+V3jRjTGW57F/KeqAu6OLK8DC
	 MeWvV2QMEPQ3coInuji6UvtIhrkAcD9GG0d09QUxh2+iZqcjHS+xYLbvqj3G8MkMA7yyB
	 LclxnWkM4eJVh7XzwVIAttNLDsGPtqH+S0J/dfWugpqgeJOfQCFNYwdvVF/1bvIp07Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NWU4G/Vz";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD32C60A5BC5
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD32C60A5BC5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWU4G/Vz
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2468141a12.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161684; x=1797766484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
        b=NWU4G/VzLfuyIPDBA6i7v4q4Uf/8ysUSmeeRaJmNMK+Et4zlC9n7WqBBdBEVALsQ0y
         RSLKM1h7FeP1AVWsXGW9KiFCVG4NKWXRnhznfmmmIzpESmqpUCRWWZXqcjk5zVJYcBXL
         ldtsVIFYwuqkLag4IQAL0YyJXEcPZvbny8Y8gZW2Qw0lwyGObdb4wfv1SaTHLWEY0h0G
         wBdhheVuEoWLyD+mRXBBx2dz7N3Vti9ZqAjgtUDdRn9RFUzvFrgmOpeO5zA5UAJmh1eE
         UP7BX0XT6PEV7mcRNwDIt2YrXKx8CzCRo/dLxdaWEKg2sANgXgvFHdlKM63fRJ2pNx6R
         loeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161684; x=1797766484;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rTwN9D6UrYX2Ho2MOiEkOK0yuVITso+708wSL8It6rs=;
        b=wmFDeLmXc16RceXGByYNAnaBWbUuzNXueuwSRA4p6h7K7vcyCJsPX03QiSO644bBjn
         n0GCuduqnfiLbROW01KJD6txOB5Yyl28T+C6TzKDtY3CnAWsfbGSSZXpvx7bSHdTfqbx
         LEEmpV7pmU5r1oGjwJhAFkb87IaiJY0tSqPS/NE4BVNfPTaYoYV9iDBR1f/xddewqQ2s
         4AAvvnI0jQ3Ei78MLdh13X7HqIAoXVuXv8xvL9ZAtlHJaQy1PYz48UrpdF5bSrfL4av1
         tuD97GYzfROUvSSHoemUxWWpxWDdHEHuaeoOqjTzT+UgEOJWhlC5BySSpuG1nOwAYoMP
         ocwQ==
X-Forwarded-Encrypted: i=1; AL+hErGfpvkkQueJX15B8fsyRejiuByg+auD7kBbQ+5WK58eb2BNQ2KRPNJhVBnl81SBbf1ZaWmhr1Scow==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIq4+9YUJ5151O5pjrh3zc5XKoDuJDjvpsXEwVQVVwL+DS68mO
	HNG9hmA05NsXVg9hYZCc0W6hYwTpN/IdJn3WGTEHHhlYCAVE+DtgGkC5
X-Gm-Gg: AZFdTZd0qE8C+IUDSNcQA4CM4RBN+nMdrmV4YD80D1GuMW3QdKVmmMyNQvPU1ycsb9E
	NtyEtQJU1OptKrS8ShsjbC4eCrmJj5c+0TAac/z9g9EVEGcUNVf2Ih8iWQVyPrafYyYJpRw3Dq9
	uNl134VC3+oYMMzOYqJVwELXTGRV2m/heRwK62m25MUD7Y11N5MEdWRHs2Qc9tBPd7BkYmRfiQx
	1eYWkY5z1IEnxwzP8QA2fpYVIJCjSSqJv05BK20MhmDWCV5juNLxbGt8exZ7G1+AA2NscQhFSzu
	tRLkwQdjWfmgR8Toik4S9EQNUoHtMQO1FPsrmGezz0xH/6xnkkd2p6cKz4oPfuG4rr01XBAKzVg
	GxiOOwM/1gjEk2d+lTlaRjH+KHHFRitGdaKjB60KkNFMYL/cbMrewhsicgwVY7/OmwB++Tr9MzJ
	Wi4CpN4iH7pr2eHLWOqZx3qnlsvJBejNeWnIslzZ9LlM/fa8WXfQu+JZKxQqCeHglC1VCugHKHT
	RgrYO1pyM7/DlNbxRpAJ5mPAcsxtHFZoOlcTF3sBoPuVu2H+vcbfL7I7VptItLX6oBXgP6WJdQR
	r5487zSw6cAYxTx5oaz/wssnuQ==
X-Received: by 2002:a05:6402:440b:b0:6c4:4db9:1310 with SMTP id 4fb4d7f45d1cf-6c44db914damr1080769a12.18.1797161684007;
        Sun, 13 Dec 2026 03:34:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acba171sm1032954a12.1.2026.12.13.03.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 15/25] ARM: dts: broadcom: bcm47622: Add PMB and WLAN buses
Date: Sun, 13 Dec 2026 12:33:50 +0100
Message-ID: <20261213113411.2139181-16-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the PMB power controller and the two WLAN slices as bcma buses,
with their power domain and the D11 MAC interrupt. Enable both on the
RT-AX56U.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 37 +++++++++++++++++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    |  8 ++++
 2 files changed, 45 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 4e9fc2a85b26..760cf136e084 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -5,6 +5,7 @@
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/soc/bcm-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -102,6 +103,12 @@ psci {
 		method = "smc";
 	};
 
+	pmb: power-controller@80320100 {
+		compatible = "brcm,bcm47622-pmb";
+		reg = <0x80320100 0x20>;
+		#power-domain-cells = <1>;
+	};
+
 	mdio: mdio@80411300 {
 		compatible = "brcm,unimac-mdio";
 		reg = <0x80411300 0x10>;
@@ -129,6 +136,36 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	wlan0_axi: axi@85000000 {
+		compatible = "brcm,bcm47622-wlan-axi";
+		reg = <0x85000000 0x1000>;
+		ranges = <0x84000000 0x85000000 0x1000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		#interrupt-cells = <1>;
+		interrupt-map-mask = <0x00ffffff 0>;
+		interrupt-map =
+			/* IEEE 802.11 (D11MAC) */
+			<0x00001000 0 &gic GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+		power-domains = <&pmb BCM_PMB_WLAN0>;
+		status = "disabled";
+	};
+
+	wlan1_axi: axi@86000000 {
+		compatible = "brcm,bcm47622-wlan-axi";
+		reg = <0x86000000 0x1000>;
+		ranges = <0x84000000 0x86000000 0x1000000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		#interrupt-cells = <1>;
+		interrupt-map-mask = <0x00ffffff 0>;
+		interrupt-map =
+			/* IEEE 802.11 (D11MAC) */
+			<0x00001000 0 &gic GIC_SPI 51 IRQ_TYPE_LEVEL_HIGH>;
+		power-domains = <&pmb BCM_PMB_WLAN1>;
+		status = "disabled";
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
index 329b79bbcb1c..d36a574d6b1a 100644
--- a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -148,3 +148,11 @@ partition@f700000 {
 		};
 	};
 };
+
+&wlan0_axi {
+	status = "okay";
+};
+
+&wlan1_axi {
+	status = "okay";
+};
-- 
2.56.1

