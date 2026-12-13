Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156289;
	b=2TmCiluFYLLyApMhLyBpW5RGT7qE6Tdnn2wESZuQhfRoq/MuXan7/T2uM+GyNiTit5eX
	 52dtde8LGuh2TEBvaCjx3v+XRoHbPOZyGAWHjsXnUi/yA6f3OVOTi5udV7PVy6ihvRNu5
	 U59M6aeEWEvuTTgihojr3f6B47KdAbZfpEZT0ArLXdMJGDlJrV/wf55fqJeTqOfg6Bveq
	 h3gp6/LmDi6iNYk3pSMnRbXpVTzIO8jQyGQy8e+NPfUSTyXLKoqEfd/TyrE5jbus1UiYy
	 IM0aaSN7pLBwk36EyPuj8BpQQxtQlbPEfQF8DbuoY5K7AZV4YZbR6YlRhM4fvDLkV9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156289;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
	b=HIDykYSnn9oAV+ucIAYtuivz1fZ58esDYRtSrZ7faENplbvuognTWwc8a2Gx8e/A76Lo
	 A7qzeqSEvB04FT6dgapLuK3GizVrLKYYPadYlGDWPEM0BoRRHO06JJpkGTJTCagwk9bbs
	 fW6Ww22bMBGBKpYt6GDuxBj5xJiz8hpA0dsDFE9wCClznF9eJNYq3UGSyiAClCCk8Qubj
	 srOBjcxX5CeE7y2vsURZbityG6rtjwsOtyhD2bHDdlDM/gDMLQiF/xseLwwh7oynuA6fi
	 cMXKuVA0uZdEcBkWyaOOs3Y2nbk+/R/fx3GWXl8v1UdxHJZk+6xop/nXKzPXClZUyiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB4C606AD12
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB4C606AD12
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so202395e9.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156287; x=1797761087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=bQ7mSiggWrD1hBvhSZC49DfjrmIUKlFdzqtY0iH9FRglZ38lMvCVqett6hJcvRlcdp
         /3RmAe+MWnBwmIZhhkz+++XF/4EECRp5rsyA6YdP58RWXvMjIpGkRm0ux5VFtM4ao0c4
         1BWByO9XcKdSXy4zLUXqJV9toAzr8YldDWkLeZQW5VEOubWpcExjL9aZ+hm/5OOnj3+N
         zboIkFTcFGA3Mux/MYuTXTaUJljsLAGM7BBbYAOHgqYjR93XjugEEibn8frH6ajYtAIB
         md0YDsOGA0OJeUbBgg+Z+lU/gY5WyKy2eew6a7DP/6UAHy2yZB/MP/7P5V5o03OCMH5h
         Q5dA==
X-Forwarded-Encrypted: i=1; AL+hErHY1lXLiAJmAlNe95uwbNAefbjbHJnwSTb/qss2IUKCcq/ofANOSoy7pzI/WZS4mU5Usq84V7TCkQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9bVinF292rF9bmLUPtZnJLBXNddHKmmX/Mfe+He+n3EYx6QHnC
	3VMZIhahO/vmeSFjvOqZbaTMrJ5HpoEhRav8YcQp1DUc5dtF/2eYRv9/
X-Gm-Gg: AZFdTZexLd6CtB6VpZIRrQISscPytIaocPGcZLKgucsWBEhAQSxCPXNb+m1fDhDcjK4
	Q61G0t5s+aoAbbjQdju5p8y8OQLTMVVNY+hQiNxBa7j4yWhz6KLMrsbJynt4djufcNcvthAaxLO
	y3wfLGHJqdhf7KviNNJ0Lp13Ps/3B9yKeI8V6n9l+69nynPuVY6E8UANLVsvfeZ+VOFKMWeRW6y
	Ax4osxah7AvP3Qow38W7tjXzcM0+74Hm3CHCp5UsL3BrKHeIIT5JxZ6utUf7HpzXjjc9DunI7Ew
	aAJDPLws/jr54DW3DkBe4zr4v3o7e+p7twGatBgIOWHilcURc7haG42qbI9VZ50fiKWqeSXxja8
	PVp4eGL5yXofv1sDUXe57DyJ6qREwMXVjeCKvmNjCN4KAzSEvsht9JymuLYrbQTnPrcUHT5AFs4
	uSSrEnWoI2SHR6Yyc83WgK2dkvamBAxkXNeAfn7tFDc4FiAg+imaHE1NWZLSJCz0ARVg0Iy9Nv3
	J3/oClMUXK16FD1B/y4+qlejoGnqNo4JMxCF3ce2XSnwfJ2PA1sRC2tnOaTzyt6Zik0Mhw92cBW
	TfQGHEYbyX0RVUNWLPdVCdmOa2k/M//fVarmjkbWU8hufesBhhBmWdj9F8EDCyTJbtLQoJ/oH2N
	QTMh47mzz8LHKN1RGGrTTx2i2
X-Received: by 2002:a05:600c:4513:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc368de066mr57707975e9.31.1797156286957;
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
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
Subject: [RFC PATCH 20/22] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Sun, 13 Dec 2026 10:04:19 +0000
Message-ID: <20261213100421.907799-21-tanure@linux.com>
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

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1

