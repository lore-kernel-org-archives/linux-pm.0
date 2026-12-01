Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156022;
	b=BGo6Kya3z2h2GN7h2mWtBGoSACIPpaL0KItZGuisUdm+KWggHLq7WvWiu8CyIcjXmrtC
	 4GXtEkuIcc7eeRJpsrTZBv8iymS/z0HJ0Im8hq1Qlkz9RZLC4oaxB+KNTtUCr23lFg4I6
	 nYfBY3dCse86IH7xwzh5TQjumkg3LgIkMZgQ/RWz6jye5MK0o68iwDE1OuRCt+4gY8y8p
	 CLwnkE/1GjJWxkC/GTpS9puNy0/nQYL4semIPu2Q66ArC8X6YVcl1WJdYzo3ND4HtMt3u
	 rXoD26r1VXDj0D2WRRN+TVQenM2EWhwHlvfpSR8fmD4Kp4LIRgsfgE9Xs+FfVQjwbAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156022;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s598CZVf8npgh92CTRu8VFKUrlJjHj6zUb0kOpGbdBA=;
	b=POtn0X4msJ/0OvRcB0v9FUKIgFkP2fxlds6+0DNYSJSOFfb2drllrReAC+tuN1ye02N5
	 e7a3JttmH5fqLanUy51nwhxLdSElcMhJsC+HH4yVqW/0m1EI5uecG+531WEXwvVGiH9wh
	 tv3tLvXqV1GZVBrAS6RyKdPAwcWTjaDwq61DJ4UZFhL4/8tjIciqpBJosHiqU3S/svW45
	 9NNHuKvcZRHyag9hwR8OihhZzTkkF8Ci0ATf9wMXU6QsqzsQzBsZnztYf1dqB0rYYjfdd
	 hOc+3KB24DW9M9/e6SKMsZz7V4ZuKt5kC+eOcVrqjOXiWvcoUJ8cQt+68MHw+TOJwYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tb+S/kYO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4730B606A31A;
	Tue,  1 Dec 2026 20:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb+S/kYO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156022;
	b=F6xw1XbOd3GkS1gS0QZFowNO+S+HPqHuaJ5NwG6/cv207JUCE1dzROcWkI5m+f3jvZH4
	 gqNx2mm7jhqNl9ywUNGVXz5/x6XXtQaYC5d29RM2+4hjJxh4nKOGEO8RAyAC48KwoIA8p
	 a11YdSd6P+CqUcND2tHJzBfT8fdNPxZsyFJqEKa19ztyk37huVqf7pAu3cEtNb+Vluj6c
	 gFMN3rb7oXcBk6sNEjnUcPdzD7aA/FbD3xXr78mcy5GdeSBI7bXP8Wi5x8KX4UGjD1P4N
	 fR2k3Y8yz/QLDx5v0jR8/pgv2lfs8ciWItIZ3Op9tvDEP7N7vjsgUJV+9fpTa842iPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156022;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s598CZVf8npgh92CTRu8VFKUrlJjHj6zUb0kOpGbdBA=;
	b=lpcUWEBh4Gq+0AzwMWUeePq57/up+UlGVNqQDBTMj8GE1OQHZnBj2dYIiNg6Vjck3PLA
	 2ct96XhiVaZIZsYeBDLPlh1OzewSFuCEPWvhbd42oWBjCwGALsC8zXG3+e+v3l22Be3K8
	 WqDUHWvX89IApzAMupkqiSHEOdjnyuMjizjgmtWBOgTz5h2OWPNDyUvjmZbGW1IIwwc9L
	 U2wA3tUTLdBpTLtuHobK9cuWKPa8M5oEgYhRhikTob/bDRsOmFvxXsNvwjRrJmPtn4jJE
	 55wxvfXhUiK6ZX49Kd7RfC0UQQ6XjegYAhNnCP0aisjNu3lFZm8CRmxU2WT2qV7YKew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6DC611F00898;
	Tue,  1 Dec 2026 20:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156022;
	bh=s598CZVf8npgh92CTRu8VFKUrlJjHj6zUb0kOpGbdBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Tb+S/kYOyDpLby7TRx0QVRncMSa17P3TjujkS6D8Td5p/a24phINHDAwzc9KzMpA4
	 73RRrtQ/62JctDLZR1UwrGxC6NTOd0EFEXpP7OTaQ7LDvEGiseFAdU4hSfp+yUf4+f
	 +qJIYizW2FxJACdfsEe9bAK5O1luXfyxHUkFII/ZXRvMBaH4dfjj5uDAkiQBmzjyOG
	 V7COhx7zcPhG/Olm60FFm38V2k3QCOvDZ4RW/vgVJTLpUpZBwXTMRd9DvUCEr01Kt/
	 Htu5HoUVmcRWc54s1J2AcljUrG/10BPtwaFBJJi3Dl86FY9bRM+PxXhV7wJ3IEP7Su
	 12lpgCaoL4HmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E40844F057;
	Tue,  1 Dec 2026 20:13:40 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 01 Dec 2026 21:12:49 +0100
Subject: [PATCH v6 01/13] dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl:
 Fix compatible matching in conditionals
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
Message-Id: <20261201-meson-drm-create-hdmitx-phy-v6-1-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3505;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=qAkjMKNm9MnjQBVJmm1niIIW9tadW7TocfZF1+T0pUI=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQza/Vsy17fG2SW9en+46eCibz81gYXvwsq3qchmVvhuzp
 v5Z7FTaUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEyE7Skjw7WUO+oqWkZT5d6U
 HzsvtPvx/uP65/af1PSKEoox65EV9WD4K/lJNvVcOosAu9f0j4s9/4kIihr3pa55NfNzaMxcBrF
 dvAA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The conditional schemas select on "compatible" with a bare enum. On a
list such as:

  compatible = "amlogic,meson-gx-hhi-sysctrl", "syscon", "simple-mfd";

an enum applied to the whole array only matches single-entry lists, so
the if: blocks never match as intended and the per-variant constraints
are not applied reliably.

Wrap the enums in "contains" so that the conditions match on any entry
of the compatible list.

Doing so exposes the "phy" child node of "amlogic,meson-gx-hhi-sysctrl":
it was forbidden (phy: false), but some DT legitimately describe an
"amlogic,g12a-mipi-dphy-analog" PHY node under this system controller,
which resulted in dtbs_check warnings such as:

  system-controller@0 (amlogic,meson-gx-hhi-sysctrl): False schema does
  not allow {'compatible': ['amlogic,g12a-mipi-dphy-analog'],
  '#phy-cells': 0, ...}

Allow the phy child node for amlogic,meson-gx-hhi-sysctrl by referencing
the amlogic,g12a-mipi-dphy-analog binding instead of rejecting it.

Fixes: 4d023beb3998 ("dt-bindings: soc: amlogic: document System Control registers")
Fixes: 960a4140ade8 ("dt-bindings: soc: amlogic,meson-gx-hhi-sysctrl: Document the System Control registers found on early Meson SoC")
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 32 +++++++++++++---------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
index f3a85c67ce8a..285edac4c082 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
@@ -40,8 +40,9 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - amlogic,meson-hhi-sysctrl
+          contains:
+            enum:
+              - amlogic,meson-hhi-sysctrl
     then:
       properties:
         clock-controller:
@@ -53,9 +54,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - amlogic,meson-gx-hhi-sysctrl
-            - amlogic,meson-axg-hhi-sysctrl
+          contains:
+            enum:
+              - amlogic,meson-gx-hhi-sysctrl
+              - amlogic,meson-axg-hhi-sysctrl
     then:
       properties:
         clock-controller:
@@ -67,9 +69,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - amlogic,meson-gx-ao-sysctrl
-            - amlogic,meson-axg-ao-sysctrl
+          contains:
+            enum:
+              - amlogic,meson-gx-ao-sysctrl
+              - amlogic,meson-axg-ao-sysctrl
     then:
       properties:
         clock-controller:
@@ -81,17 +84,20 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - amlogic,meson-gx-hhi-sysctrl
+          contains:
+            enum:
+              - amlogic,meson-gx-hhi-sysctrl
     then:
       properties:
-        phy: false
+        phy:
+          $ref: /schemas/phy/amlogic,g12a-mipi-dphy-analog.yaml
 
   - if:
       properties:
         compatible:
-          enum:
-            - amlogic,meson-axg-hhi-sysctrl
+          contains:
+            enum:
+              - amlogic,meson-axg-hhi-sysctrl
     then:
       properties:
         phy:

-- 
2.56.1


