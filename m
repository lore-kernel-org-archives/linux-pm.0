Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797678336;
	b=lcP0mDyCFv6T8G9lqO6MY8P+WkQdu1f8ytWcMXdQoHsL4r/6uDfSkFuuHXUBBSrUFISQ
	 i77yjax287Itp58zZ2IfleE6uxvLYmY2dxx5iO01rjnih9LZnuvkPJTKJPJvFUii9z4CM
	 zw5VkFZlBi8EBfulEnXhCWzFfOE+GPipASR8xROcKLXJUjtu77sDQxwqEtKuaFVik/GE4
	 +0XOzZjTEoUvxzvFRxK6aT/7fGtIWxvPepdE8aWoUyTa0fypyDJZ+o9omZecdmXvAA34k
	 M6HvN/xCa6C6wGVAp9BK4Ztytc5+h/lZ0jKnGFdtPWXE5GvAIpyvAGsTQk4qQEoL64A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678336;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k6ThgjV/rMMpFC8m/pH3d6sHXdyUJHwZ2+QEuTeAO4c=;
	b=jv/qtSJmJPbpfThcm5LFHBvQsVgWWcv7qakfYsAXyvZ/IVyqP2e2mt/w7JjsWLcr6uvT
	 S7UmTtoTjd3PJFEsGQXSlDrIyY1H6rYKQKftEDZD7yHry5mkvG3uq5t+kt2ZIvdhrb50D
	 6Eu2aFARqatwB+eemd7+OP5vuJGNBeEQQCBIV76xCNYrhyCvPOmhTNMRT63abSyJ98mUK
	 Hzj8toCzKj4T/EUSYMdtPGq7N10a37IRqjgKaGZVsT4H2FQ91Kqh73LCgEJCYMELZ9+/F
	 LaA/4NIj9qEEJWqkGsvbpQqiZ7td9pc6Jk+Arjbp+AFnitJniR9BjZle96CM8YDAC9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5Ml49I2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC77606A33D;
	Sat, 19 Dec 2026 11:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5Ml49I2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797678336;
	b=njVZhlYCFa+AXnXiSMaorSWunR1kYykB7fRvQwsZI/alyEZmTn5vy6V16H6cZ5DGE5tw
	 jDUdxf4yH9MP3ScT14epJhEMzeThmyJPGpfBUo+ZhIOG+yNYbzK0Xg+fvKt0Fp8IkL7Ab
	 LEwZ4XoMBjkdaIpt8VAhwarMmAD+EnkpGXxC4zzJJwi3X/eg6KbdKs8+p/wiCPFgS2L6w
	 bRFRHjNbjeVUAV6p+k64pYylXI8QVyswOR4ftzzc2KKpUAOvb9cFqx75CcHea3WWSKocL
	 ELQNip5xhFvtAFE1UWFQlTS1hRsQIKwlIIghCpBzXtlCmoShd0XY46adqpDFDAuOixA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678336;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k6ThgjV/rMMpFC8m/pH3d6sHXdyUJHwZ2+QEuTeAO4c=;
	b=yLyXIp8zRZTmt1Lvwft4UPWPMvgXUx+Wa0Eq6/arh3BAIHkJjPI2bnObpwkfqP2jpQzb
	 /gx3GSwd8KJmz5OQA6Ad67eQUjpz9vrP4KRVF4RHbXDMlxWrJ98BUrgLCJYHEscrMdu/Z
	 OldBbRV48U2Az2VRkXHfM5esHAI1ow2WxQDbpIn/bSZbX8JPYjZOVOoRE4QhNl7YZXmqK
	 GbJkvrtsg70YUVSFJJOcsPtFpc6LgWqbsVhpSwBJNIaat+AB1kdj2pmjReEDrJwbGGK7m
	 R/MgYY4xWqderSIMBBm8vk3XuDRmST3jDOPnx9cdl+CGKEY9Omg0R6vF/9d0QueOJeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 247E51F000DA;
	Sat, 19 Dec 2026 11:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678336;
	bh=k6ThgjV/rMMpFC8m/pH3d6sHXdyUJHwZ2+QEuTeAO4c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X5Ml49I2WrCHdoEtXxKQAn9/dmh8yJHbxMkSOIOSftvnephY/YQOvHXFeYfRzoIri
	 tBZZwZ/VasIvdewjtonZM6XFOkRr129Tq/HcO+LoZ0S6KdcYGBQ+V+gmfiMu1mGgJ5
	 54hgwP9IEFWvDn5HKwuEjB77DvVi83akR+I1nPwkCr5l0tNl5V/cUr4zuhLU6uS2Jt
	 lHTA0uc4RE4+5Ca2ezJ91pvmGD0TbfoWduRF7fWaL8UPB78pYLUJA5wYK6Dcx4hZE2
	 Q1UupQr27hdbyBpOH8V5FlOKDWXqNsEzX+95J6Liz8aIOrnQnw54G8S+KI2qrEktga
	 874DIFrkzIbiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A37155583E;
	Sat, 19 Dec 2026 11:05:34 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 11:05:34 +0000
Subject: [PATCH 1/2] dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2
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
Message-Id: <20261219-sc2-pmdomain-v1-1-2f7aaddbde47@gmail.com>
References: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
In-Reply-To: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797678335; l=1810;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=aG7cGL7Oc4trVEq+sAxAaxFBi7zOfPNQIAly7e2qOCg=;
 b=wOK/LTefPyMTisPiHejK/zCbdAzCL+Q4eovTLvZH2wSja78mpeCKbto5dkR/HGpFpNhdTwHTg
 rVgkRgjpnWdCeA0Ni0zCigVU5S1AE46Yl8u+4XScxfmelNoEX4NMncC
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

Add the compatible and the power domain indices for the secure power
controller of the Amlogic SC2 (S905X4) SoC. The indices are the domain
numbers used by the SC2 firmware.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml      |  1 +
 include/dt-bindings/power/amlogic,sc2-pwrc.h        | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a289dbf68034 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -20,6 +20,7 @@ properties:
     enum:
       - amlogic,meson-a1-pwrc
       - amlogic,meson-s4-pwrc
+      - amlogic,meson-sc2-pwrc
       - amlogic,a4-pwrc
       - amlogic,a5-pwrc
       - amlogic,a9-pwrc
diff --git a/include/dt-bindings/power/amlogic,sc2-pwrc.h b/include/dt-bindings/power/amlogic,sc2-pwrc.h
new file mode 100644
index 000000000000..b95e0b83f63c
--- /dev/null
+++ b/include/dt-bindings/power/amlogic,sc2-pwrc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0+ OR MIT) */
+/*
+ * Copyright (c) 2019 Amlogic, Inc. All rights reserved.
+ */
+
+#ifndef _DT_BINDINGS_AMLOGIC_SC2_POWER_H
+#define _DT_BINDINGS_AMLOGIC_SC2_POWER_H
+
+#define PWRC_SC2_DSP_ID		0
+#define PWRC_SC2_DOS_HCODEC_ID	1
+#define PWRC_SC2_DOS_HEVC_ID	2
+#define PWRC_SC2_DOS_VDEC_ID	3
+#define PWRC_SC2_DOS_WAVE_ID	4
+#define PWRC_SC2_VPU_HDMI_ID	5
+#define PWRC_SC2_USB_COMB_ID	6
+#define PWRC_SC2_PCIE_ID	7
+#define PWRC_SC2_GE2D_ID	8
+#define PWRC_SC2_ETH_ID		9
+#define PWRC_SC2_AUDIO_ID	10
+
+#endif

-- 
2.43.0


