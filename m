Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930493;
	b=Bp7WWTvHI3oZAQoRxkYKLt2UD/N44TRJ+3dPjqQd7HREPiJ8Aur8ThNvWUPiov6OFKP4
	 vcNLrIrqbXEx+cYcHgH/OSSCIgTZXKT4MFdjxJJgI0Y4gp3Pdhq/3p8dZ+vwOmgiBnZRm
	 QyrvnspkZ1CHWK8Jp7rABBjaSX2/zKr41i6pIGX2ZqW9YRlfIk1WGchGqUDbaDdsG2ULB
	 WZpcAzWzfjifdBl6ipUg1CsWaMFrotPEEzO8mJ3Ra/DDCT+iRnllRyfjIO54MfzyakStt
	 08ACIyGW0Jk+d66dMkEoy7znrHutlnOMMLTtMAFGqpimiYGng5KeJxQ6yLz5iVt9Gww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930493;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3EO366gd5uQ8Dz15bUHcWAr49kWnWXORBFNmlEHC92A=;
	b=vNdsfBmCIt3JaUza4tKU21jOtfp9trmcqQehX4BLpntKLlZQyPC4SQfXhnAgh0Pf5Wfv
	 YJIAI/1nQ1BitlaAx2b0z3IHsHz6JeZFyHRzM8dLYtjvuIDCzAKBoRJiSr2b/eXMxafPg
	 aOdeilX8bCVrxwlFNAhgOJjHd8idmggrYYB49yY1Mv8KPTY1bhESnOX87llH2RK1SQaGM
	 9Z4tW2PO/gu5jyYaY0fw6w9bG4yE6B54t6TB3ZM4fP/ZJkEHgxQjdyXrYTCVpmWQjRGQQ
	 MaZ7Mv1E2DHdYAbhwuwrdZujiBfcfLzY/8glSqkqdaBTBpo6nU5hadNNpcss9OeaMiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3pIDmvc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C3A606A33E;
	Tue, 22 Dec 2026 09:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3pIDmvc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930493;
	b=kQ9JZuuvvoNoaZt63v1U4W1LZRNxBaXJ4WAFqEK30q6nnzBFoAWpcem5O/U31TXMJCZs
	 sYUX8VR7uGRV8W7aiOTFcbYi2BDrVRuneIuPPbKxFZTC9RNoyzf/mHJBI51wFMqK6g2fn
	 WXQCb58hRvsQu/fATeCCyK7XFRPWpwRR2U3NQ40nm6DKMdfy5v3egSoz3wfo+X35+J5bR
	 rgDp4hxdGFv0Lg3McjGlA48nSoqayNECBvDnjRc/CxfGfEyxx+TcEWFWDgOaHiR0ngLjP
	 MGTAZHAbbFqdLGDSOctxFK2jqKlkkXOmFZ+1qI+v+o8YX0glIBYaYbUhIT2OBf3nloA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930493;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3EO366gd5uQ8Dz15bUHcWAr49kWnWXORBFNmlEHC92A=;
	b=oHiTFEx1zrFkPD+TkptrgW6S31djEuGxWzXtQ/ixVyzOrlByHNO+CmAf26v7TwwseczG
	 FtxG+oBMqtQOtXMUeRPP4C8eQ6MSftiLPjEaOeVe93abGEnOxHwn+h0AA9+HEwJFyuDAY
	 B7UR84oxKMzRqNlh08bDA9dvPVtn4dBJCTsCT9Psegyo8nhhP5yM88EEeuW+2uHbK+Vq7
	 2FzFk8KiNT//xH/qk0QPAGzBodGa5LQ/HCfYx9RqBlhBLjA4TP1ZGUv6qcKR7rty8WvqE
	 4G3ZEWNIqESvzroq+m2yx0SvtOQw6HYzL9KeY01WkcJtBMeJE9smiYNay7R546QRxTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 83AC51F000DC;
	Tue, 22 Dec 2026 09:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930493;
	bh=3EO366gd5uQ8Dz15bUHcWAr49kWnWXORBFNmlEHC92A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f3pIDmvc0eW4/jrxbE199F2zo7yyeUuqxAOKdlNPEhokdVGki7vGcqdqej2Slf1Ob
	 8YJvLpH3TQ2NisTYc+QrF6ETDdhqhL41pHwmc4nurWF7d9ZqmU9O1CTDCHfjMeJA8u
	 cIF2LVvd6NbJGVFZX5CSLGGjehuyErJN8DLHr8u2RatpFmfwWTO290Fs3aHjPIRyX9
	 rGVV5uekgwnTlr+CIYgUB0z9T6c1BITTcMi7JWxXklwVxq7x1RP1GQsNVEIUWwjkuI
	 6mT+1g1XtMNMl7tyx2FXdFQ9cfYD81Rm9aUgw4gXn8eb7vDTZwpC51Bgc9VcIZnZHW
	 l+ZqwNWn3ntdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1185B566F1;
	Tue, 22 Dec 2026 09:08:12 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:08:10 +0000
Subject: [PATCH v2 1/2] dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2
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
Message-Id: <20261222-sc2-pmdomain-v2-1-9fd7065c6aec@gmail.com>
References: <20261222-sc2-pmdomain-v2-0-9fd7065c6aec@gmail.com>
In-Reply-To: <20261222-sc2-pmdomain-v2-0-9fd7065c6aec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930490; l=1931;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=+ym+gWziEwVqenooa1CKLxaTpk3So5qzU/p0Kd23EQI=;
 b=ayL545XgnP7hA4l9aG8y9JAUiKiZnPdtva7i6UhCEHgg7K9owW6gOdaZ9QfWjh3eyTRHhEUjz
 7VGBGqaCqXFA5wBQcpEqvuAOfEp4q5kwMJ0t0W7+1oYixbfmzkyUdOm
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

Adapt the IDs from the dual-licensed sc2-pd.h in Amlogic's Linux 5.4
tree, retaining the copyright and using the GPL-2.0-only and MIT
alternatives.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml      |  1 +
 include/dt-bindings/power/amlogic,sc2-pwrc.h        | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..493ecc93cf5d 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -28,6 +28,7 @@ properties:
       - amlogic,s6-pwrc
       - amlogic,s7-pwrc
       - amlogic,s7d-pwrc
+      - amlogic,sc2-pwrc
 
   "#power-domain-cells":
     const: 1
diff --git a/include/dt-bindings/power/amlogic,sc2-pwrc.h b/include/dt-bindings/power/amlogic,sc2-pwrc.h
new file mode 100644
index 000000000000..ce77e3a4aaeb
--- /dev/null
+++ b/include/dt-bindings/power/amlogic,sc2-pwrc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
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


