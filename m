Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635537;
	b=4Q3BggZRw235Qylf55TuFydKCMKD77vHjjckoX3StRV5agruMs5Nxs7AEtEcSuRS9FNA
	 6ZFt79Plu+khV6B5omkxaK4gAdabVVh+AsTk9uAwdi1X7mJmwxkc8RfOXZklWQSv9loLg
	 3vwXVM05egUZO7U2J9H+WOBkWuDnyvBy0cIXaEliLlsUj2QqTdsCBxIfQQNEvDr/za4+B
	 HJriTLxF9SBgxxMMixjq29CrxV++vkTnhIUZUq9Wnv7a82bMLUJRLV96BDOFuogmhazJp
	 Poq2GPKtMwUsX0ty0g7VlS+rnIhxUC5ICfg3KbTrIPa8gHVqvbluJIaBswkR53jk2sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635537;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pn/C1b+N5L149nsukeslnAzCQWW7BqfT738cYOS6aJk=;
	b=kgU07SZFlRKrEmz9aRgRvnGwDD4vOCC50Jy3s5cwMqHaXq25lUjfXP6Iyg0gPc/jnhXh
	 9JdqRRRFlnvZGFETiQiYvQEsjwdtqbh7twJNs+k4eJZnR7EDR0HGEag29AZAE3elKOJG5
	 oTRj0hYMToxd7/MniRW7d836Ii7gtDqWc/EmDnJLER5wW2jt8xI8MNf0lMMl3zV1O/hRL
	 ib5kcmkpO0CEn0k1Cq8yWNFEPm72Kx/L/PlueQ9/SGzJPAaqErrqHuM1tJ7x6D1hjvtxx
	 8040djs0BufQZAnKfvKWSN7BLt2Li2xwSJPhNi0zQGp95n/HYdbnv0S99XXjj1TW0Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atZBom0M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F083606A6B0;
	Fri, 18 Dec 2026 23:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atZBom0M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635537;
	b=HIEbh9GPNQpJ+eqwSGv3LPO32c7t/+q86GV75Q/FNBW85H6+g0/0Mv/kn9ZZlzgAV0r+
	 i2pES5i5vwl1G7gwgSTAosGmdk3SiGYH8nSt5x07+J5g+CMjoCCv6YqVhyOW8mfWxci8o
	 9+yOTPaquqtmf19GzQKOWz7eHPR7sU0YsjBc1HbQcS0pJMs3vkA0FOFzT5LLFMEQOiR53
	 jNNmkSRSqfBTb4GkSubuv6ofNZVmVQ1DvzK6RqXJCQR3wkjnDLpe5rCC5iAak4vc7+yTZ
	 Vp0UsQegLW01T1TF7vGrKf267GouLqFRQgGci7uWyZJWzPCdPhg6h6QKU+lPjh9tn3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635537;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Pn/C1b+N5L149nsukeslnAzCQWW7BqfT738cYOS6aJk=;
	b=jJnZEXQKqVRjv6kd/E4feZFlN7ALTD0/M/JNZ6jfnMfs8iYyWTloWq5TwrrNK1CX0Yl3
	 qCKhnnAD0nAxkPCBb+VRkevyD4KJuWV4BYGkB6iwTDFhejujbiIZL7JAHTTt/YBIWVyCn
	 pgcpCmFgkIzZuNMmoqiO+C+MY/V5CgdYUb4QNN2B59jPb/OypmyO8LkFoTqAHqv/x4hgl
	 lWIghRTZ1q+HylaPecfvk5uKxWc1pGnr4Khw9V9nbDckSGVUblh54iC7INHzUCF8jBBwO
	 m5saFYVEPOCdvGSRJCKi9Qs7wUE81ldQ3i7CSBSTq9orPGNsfkiCBLuBzq2lEZUH5Mw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 691751F000E7;
	Fri, 18 Dec 2026 23:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635537;
	bh=Pn/C1b+N5L149nsukeslnAzCQWW7BqfT738cYOS6aJk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=atZBom0M1Q/pJdrSdhlosbSeiwSOFTk7o3WKbeAp16XqTY1OR6rMx8TyQW0k8bJ6R
	 9GcsM240oaiqNK5rVj/WPfBUL3c14T0Q4GCHkg2DqP8a6AYV8NfCqCrSpFIjSfZuER
	 UKflFYjD3EAaoTfV1mPw7OZYnP8iTrrkKSwe2lgD7gMf0A7IPRu4knPLn0e32aLWlq
	 iqIj3eqtb//wmF0eaUWu/2EFzoOYiJaNlslcWxoOo8/vyGYpISUurqBbOpb8l8RYN2
	 LaZl1vwMT6cunEhBV/2K5DJo2p5e/CKz1RYMUYfPeKE6z5wuBB98Nl/DHdFw5n6H/G
	 wLoFAWPTb1NIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA22055556;
	Fri, 18 Dec 2026 23:12:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:34 +0200
Subject: [PATCH v16 08/70] regulator: dt-bindings: add the MSM8996 Kryo CPU
 cluster LDO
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
Message-Id: <20261219-cpr3-gfx-v16-8-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2724;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t2pl/Oih+k1R0kJeTNxCxcsXs+hrIbBCbqrb8oraRok=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGslvaehPr3CkKNIYCubOGK4OFSObrf342PgSpTCvcFCNJWlX
 YkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrJb2nAAoJEIs8ij4CKSjV/soH/itr
 sULcE6cwgCq8bgAzqRP8dgNsnhWQ1TZbAms/rq0eh0/Qp9lzUt8hasuvQY/wrTug/+EEEm3OM6J
 jDttR56PtcmoJWFokh4U5kPOADwGErX62YNm6RHejgdCUeP5QxEI7eSLyWOwD02QltXl6CVa5wn
 6+wxHuoKnHOOlpjt9VggAENKz5SsMWQLpzypj+CXRvDU4QUakh7VVxeg+nPBbyTnDDorn8Ic42B
 geVlgBLzRH6LM/oMttRVWaNXCC79Qjnm6tBxoVr6D/iZAMZfoo600Uwc1xLUqXo30v4/elEuz/P
 eN2O+5S4YeMWC/69ThAAV4U+rxMkBpGOVLdFUgM=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Each CPU cluster of MSM8996 can run from an LDO fed by the CPU rail
instead of from the rail itself, which saves power when the other cluster
or the CPU bus fabric holds the shared rail well above what the cluster
needs. Nothing describes these LDOs.

Document them, with bypass meaning the block head switch to the rail.
The CPU CPR moves the clusters between the two, so require bypass to be
allowed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/regulator/qcom,msm8996-kryo-ldo.yaml  | 50 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 51 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml b/Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
new file mode 100644
index 000000000000..112636df744a
--- /dev/null
+++ b/Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
@@ -0,0 +1,50 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/regulator/qcom,msm8996-kryo-ldo.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm MSM8996 Kryo CPU cluster LDO
+
+maintainers:
+  - Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
+
+description:
+  Each Kryo CPU cluster of MSM8996 is supplied by the CPU rail either through
+  a block head switch (BHS) or through an LDO, which lets a cluster run below
+  the CPU rail voltage another cluster needs. Bypassing the LDO selects the
+  BHS.
+
+allOf:
+  - $ref: regulator.yaml#
+
+properties:
+  compatible:
+    const: qcom,msm8996-kryo-ldo
+
+  reg:
+    maxItems: 1
+
+  vin-supply:
+    description: CPU rail feeding the LDO and the BHS
+
+required:
+  - compatible
+  - reg
+  - regulator-allow-bypass
+  - vin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    regulator@99a2000 {
+        compatible = "qcom,msm8996-kryo-ldo";
+        reg = <0x099a2000 0x1000>;
+        regulator-name = "pwrcl_ldo";
+        regulator-min-microvolt = <468197>;
+        regulator-max-microvolt = <892467>;
+        regulator-allow-bypass;
+        vin-supply = <&vdd_apcc>;
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 08f70fe7acaa..ee5275471994 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23451,6 +23451,7 @@ L:	linux-pm@vger.kernel.org
 L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/power/avs/qcom,cpr.yaml
+F:	Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
 F:	drivers/pmdomain/qcom/cpr.c
 
 QUALCOMM CPUCP MAILBOX DRIVER

-- 
2.47.3


