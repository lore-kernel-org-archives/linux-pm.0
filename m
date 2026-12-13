Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156271;
	b=072ZXbrD5I8wleXJjiLXyJ5zbt1R4pYuxDUMDsHu4YWTPTqFREez8vpDxpBNXt8f/ulY
	 Y0UVQ5jD5DEX1Sonm3YKyNDvcMjd0r4DgChSg3rU6qVp8yVgPBV8XcW56qOVxL706wpAF
	 E/Fr3bd2+d7mOqX6lO/w4VZ3GwDjPImcU8zh1M116sFBMrwz7JO7df0xuhdpeyeOsH30E
	 oLuR+5/B982RlxTq5fx1qPBZLHqKCON0rRWcX+Q1eS0iyU6VyRFM/T2sazXAy0CVUbpD1
	 rwX5jLPueaD258BJxdrSPjR15x89nHs1Kuo6zydehU7j0ahvLcbMDdXq1vJ9vsZ7veA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156271;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
	b=IhJfCG07Od9g0YBts0351eryVFy1OVpLXba0Edxtztea8WQgg3mbr1YhJGuRLZiojEM6
	 DTLXgZKzMZlKt0to5VAqj3rLa/fAm9/KF4xOBq+hAYTMux4b4ZgK+DEzheI1MSRM3EP/T
	 tcrjuPt9NefA946ffR5P2r343Hrw5kiYgvKhQMOineAz9SwnmpxGXE8tywuNAmxBhqNqa
	 Aa3QL2xYKhL9llhxbwZQXQL20FX4yu8N8KpsEwmG43opwrBa7iB6l5dKz5p5JPh1wzJuR
	 U2whhD/jubluxESsBBbNjNh7vNFQYPWIvmOjqxGsUtf9wFLsFFlv+lZrBVt+0H2ezRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673FF606A6B0
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673FF606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354025e9.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156269; x=1797761069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
        b=2e9wE6YkslpawhO1SC0ATR3D3gMCr69p8ENnSlmD7Oc8OxIxYXJyMQwIENUkqIM56E
         g63TNbHfeso7daScoHssBOCA8yn53LJ8yeW5UOrvhsSIeErBUWuAj8eWBIg6ggfTb0jE
         lQRrHLLKXjY0bqJrP2Fdpga4+dlf3lL5KCZiPp9+2RpemQUqZmVGsVrPATOGz9e4HFRH
         vgNfem7pd+Tic8/fvRW8c3/843D3rcdj3nyMwrgL9cTmMquIfQCR+xU32D5MqDqcFrO7
         4tfkE02Bzyyeu1eof5rTSY411wgoZZrPAQreYEDzqCV82+RVO2EqBdSGN6MkWVjQVVmS
         vuvg==
X-Forwarded-Encrypted: i=1; AL+hErHhHgS0ZFF40zWxFMNiGviA9ImvNUHucuP1dN1v/rIgBQmfMHYEhVerh+D62+6I5evWpkrIeXTZrA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+I1Vi/RAQ98/a2cYRqzzgcS7N7LZHS9ys4ARIP8HcNMDTmL5HK
	bxb+WWYygKYQrzES5cHsgHE0YndrZXoYRkgIcJCbKAABZMpfDcZjCekt
X-Gm-Gg: AZFdTZf21rFbLWS69qQpvZq2lp4me96MMhjNZPDu0QWnhOMCK4KLh/CAyYgVK5xwaW5
	htYzJAPNDdrsEI4NHLQj1Fgi5sqcYoXtxTQ7DIppW7fh9a7CEVYG43nDYoebaugcbFnsLW5owTM
	b4vfzknwsWhcZzaWJuKimC5apwIjeX/A/Lv2rvem9/2X1FYMmV1nya3a6AZ2Zp9u6tcwlEdvYYC
	UdkdafjJsSs+bkSy968AekFVhsKlRzo29BA7izztHC99wupctm8kLRr7uyBJi/6rUw0whKPqQEj
	p5hJunDMsR6oYtB1pIuGyc58J5iG0mogMEu0GXHFLV4A1stjMYlv0LRO9UtXKDDBGdOWHoSWjwA
	+2Ny5p4VZQTqvpzW15CMN8AHELXSuqOissuLwl1R1vijrPp0Ao5aNu3Hh0rQOE4wBfAzqn9Y9nU
	E97d53QUFQl0q3Si3730NN4xYLeaPfFOAPH7mTDfNN+hwiqy5Jb5XKESc8stdimn+7KRAFXtpHT
	TOlEeOkRDNlWOi+77YmrFskuqVkfa6tQBa+V/uUpM1ih1IW8Gewyc0b+gTLCGhENte3Ufzs710R
	DHIRg4bBZtUYRAZDsHbu9+jptW+sIAbe39sGLHXllINSz8nuwbECrIbv5m03gIiIjXhhBevpUyC
	9gnjp3gyf79BOXdhZdhUGMP+l
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bc39e5d217mr28081225e9.5.1797156268790;
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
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
Subject: [RFC PATCH 03/22] dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power controller phandle
Date: Sun, 13 Dec 2026 10:04:02 +0000
Message-ID: <20261213100421.907799-4-tanure@linux.com>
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

On the T7, the secure firmware switches the power domains on and off,
but it does not touch the memory power-down bits of the domains. These
bits are in the power controller registers. While they stay set, the
memories of the HDMI transmitter are off, and the transmitter does not
work even with its power domain on.

Add an optional phandle to the power controller, so that the power
domain driver can switch these bits. Only the T7 accepts it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a28455910532 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -32,10 +32,28 @@ properties:
   "#power-domain-cells":
     const: 1
 
+  amlogic,pwrctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Power controller registers that hold the memory power-down bits of
+      the domains. The secure firmware switches the domains, but leaves
+      these bits to the kernel.
+
 required:
   - compatible
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: amlogic,t7-pwrc
+    then:
+      properties:
+        amlogic,pwrctrl: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

