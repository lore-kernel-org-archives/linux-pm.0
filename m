Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156272;
	b=nAhjCkxGT3rwmOupxCj5WEotElGfu94H3Q+sQ5fjTKY5rwsliNMkR2/3YwmSpck1PRy0
	 sKA+WKngZQGBhA27K7FsY346XSMtHJ3c13zMWSBI9uLCMVpy0BOQR9ZKD4IMRPtgQISD0
	 bczOE3vhflJuiJfb/mW7AV3TH+6FeboKviSKwdw0V7UAt38/MU2apq+p8DJycUgMFuIUP
	 GrOZstrfxLW6o0pxuYp5jeWCAm6HP2TswBVOoRR8W94XvOKQldk9UaGm6KDIaOkTrJFl7
	 y14PQ3EI4UklZgesxFYXXTgPad03Pow1wSe71PsUVAIWKVO4cIewpljYoaPLHybCzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156272;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
	b=jC5erVIY/PB4TgoRn8njX8+8wEMB/MkOPOQp2F2XCaU11jO7g8rxXR9Kt17r8HeLE4q+
	 V4/qgE8aG48TljpIvSOKhjI/z8uVHEacs5rz54OuOfl3ds9AFTpFjIf+Nbc9F3/6z55xk
	 jJKdOsecFGGsWlfvKSJCDwnJypcYSPWz7CNxRmO1KX+PPMnZfwNRzpv3od9Wc+gm0vJnp
	 eJNq/ZB0oN+CvV7XC7OSl2pCHNk3fNk5mNR2Nddw7Sb2LcV95BSkhC+wZdP2888N9ESkG
	 zWSXoZlyFAiyBecBSZ57IfvmmxaIBCbtBcfXuJHPF9n+YRpN/Sb4u6lf40QEr55OMHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2F960A2616
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E2F960A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so13595275e9.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156271; x=1797761071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
        b=g1wbAxs+77ZdQJvroPBLvS4kdDX7Ax0ScS3u+8WL2kfdHI4FQPTsKkUAxHm4FXmUGg
         wegQ7uYyR6IETj/rctbdQQvRrVhwrEHtig+ZYHRZWkeSbUlv0N6Yt5nxUFhzJ9HP4QXZ
         d/xIUeDVwJo8ke72iyXGIsubD88ipM9aJd54u4WzGuhqFBbtE8vClQgktfvM6V8yS/S8
         dPqkXgd091gMvLdZi/tUa/XrCoLVMB9QTiCrB4/ydGHou4VcXa3osR1PtdAbBnbJcQfp
         /2DdOEJy2+nCWPS4xD39YfXnwZqNOwSPat/7LPTGH9ariJbLFu/QRPbXGeQZU03+4/E7
         sing==
X-Forwarded-Encrypted: i=1; AL+hErGBLrWEFUWPPp4yOPvVURs70i6IBiGJCCgVnMJArKIcD6LXbzmxFcsoGzLP58fVIXZLs8IfRvDiHA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/yAydJkJqrQwL7aDKMemzMINChieqhpzlzaVXx1r2DKvAwvwKH
	yWVMpo1oqeQnrHZPiBeqn/JwbUGcxYh194+Ml+7OpiMdF7z2GKLhinlG
X-Gm-Gg: AZFdTZd/KpzDMkVQSnweO5Td96j7l7iOq/tKjEnVUDXW2wIoivtXosojBCMmPZV4t14
	JVWWT8sTjtRUTMANB21AkhXfdmruO86bIvfLJMCPirDhGrjGd+enIe0o9ZCyaMm49L/KBabgTUI
	UxbRYxWejv8KNoyPnZMjB9VZfg+3ZK2jS5yeEknJ4xyXXhcBcqbxqTCkQ4l6R00up497ulQ50QJ
	8c+4ig6FSNT5/US1gmxpZP1ClSWNfuFxJLQc0Tiel5AtnCU8tqNrci5+1eLgBpYRdEy+bOZbspz
	stKJYtpMVUsFqRx0SuSA9b5V+8AdbDdCKmQxL+9cmSPHiFqDyrEDagkX5zdacurrCxUuISIZpvu
	5VQQ4Qlvb7XzGyuzmCxCHAm50UjEVyGD3EffLwuwHPN5lhEUKkRqLH0C2PekBcCmbnGLotdMjEP
	YUYlE7RVuOQl8vJsxYnKRbPiLiQSPqqtVjfs7B50iYMbvvumOJTtO1NUpkiqYeQk6GorwGmj5jY
	+WJ6XrIvVT9BgZCpQqiuCaM6oaGvYPHjOtZuF0O5d+4A+V00GvkrmZ1tJ9SBWZ8yrMwk0YMSj2B
	yxBMVL2NtQqAafpD2u4Dqnwe5sqxWSOVoQKNuBbPduKsaOfwW4HAk2MzVtWpl5JVkKHpE99zWfG
	RcdyPWJbXNd0My/HOaWjJTp96
X-Received: by 2002:a05:600c:8b85:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bc34d1a582mr61042955e9.9.1797156270714;
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
Date: Sun, 13 Dec 2026 10:04:04 +0000
Message-ID: <20261213100421.907799-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The analog transmitter of the T7 HDMI output has no binding. Its
registers are in the analog control block, next to the HDMI PLL, which
has its own clock driver. Without a node of its own, the display driver
has to map that block and write registers that the clock driver also
owns.

Describe the PHY as a separate device.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml

diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
new file mode 100644
index 000000000000..8fe27b1b31d9
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
@@ -0,0 +1,39 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,t7-hdmi-tx-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 HDMI TX PHY
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The analog transmitter of the T7 HDMI output. Its registers are in the
+  analog control block, next to the HDMI PLL.
+
+properties:
+  compatible:
+    const: amlogic,t7-hdmi-tx-phy
+
+  reg:
+    maxItems: 1
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@fe008200 {
+        compatible = "amlogic,t7-hdmi-tx-phy";
+        reg = <0xfe008200 0x18>;
+        #phy-cells = <0>;
+    };
-- 
2.56.1

