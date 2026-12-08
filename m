Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726822;
	b=5OXBLiR59YQfFdJLsKLtjZ7XkBU6nyCe4Hv2nsPBB+H6TLkjRJD1BVCL2HUJLFpt39I2
	 7O82SbY/pZnFpLwJ++JZTqpH5zFsQ1OeAIHz7RlYI59ycuAL8D5uvqdTrhVEi0VIuGU8s
	 MC44SHjCqUv5ou+DL+ihPmlscko2SNb5/XbwG93Iaiqnc38mFl6koBtzUcHulG6dk4A5S
	 2h0xGYXxnBC1LRzY0T4sE3QTZQHdxoacWMSVm0s0vc2BLY9PsEyKGE2ZVG/4NFhtY6aoo
	 wYJdAkC2HvoukYt3kPCvB0GTnCkkXbeJFlWefxKGdx7MyY/4Y7nDWxHMx+DW7qnCr9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726822;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KfgGKCFs3+nf4g5hdIsh/DKeVp0mJp/6LqOXfXyvAQQ=;
	b=FiSn8njvXotM5W0RmoGHA53KCL1xMsC+6uk7r3EOSFnlyQ/1S5Scjr55vtkL5EA0oFCw
	 pSZrOjnghwKemOJGTxDcLoECeRnxpKPtX6gkAmmZntIlh/8VWoSWWINYYy+dSECxVA1KD
	 DhMO5f+S5hyGk2iOn3GDIPSHfBjGNws2JV8VDAtTENYYrqkWmXFX31RkfvHkoKw+pBpG5
	 P+thfa/FBJykIOtdlUWE9tRmT6C3ePjRXKR75w2azVUCcdTFxdhssEpetLz2anPSWtEqh
	 Scipk/kUxv/Ldn4gvYEQWQ5JWTTLrRqSunGWi0OatsImwk3jAHzSYTx2ZQswZ5qzdEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdFtOCqM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72536606A32D;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdFtOCqM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796726822;
	b=JdS4vbZciOgkdoRJeqAaPi1BkCuyMNtMFAN/ZqjfKZEzdQ23ZbQFFy1gIIt152nbVG7J
	 GCkhiZXeDSnSmO/yiOplBwkGcpm5jj5CWAIXEcSxqMkQJ8klDVFBhw43mDovRu8sLSbVN
	 Fk2lI7HxPJAQkUfGImxtB6zq7pkuGzlypjxo8zkroFEVpbTYGjRVZHtp268luK7sbsA7j
	 I2PwrnzPY9lpC2UG7YPHGihT7Slv25mGk7am2wQ5X/a33dty9ZwKIY0Auoz6hbD3xF1Qm
	 7yD6UlrP5+VxfZGxzUiG81KXD6rylU7Oy6QWUzu4U571CUqyi9fuHfmFwJqoB5XCGlg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KfgGKCFs3+nf4g5hdIsh/DKeVp0mJp/6LqOXfXyvAQQ=;
	b=1wRqu7Q7uS3lAXYKE2KZE42Ef5fRgrLtZfYS/jueJA2D5IDq/jbKi+IRSCU4CK12GwoN
	 MGbdcVkY3hgo6l2HlGg5d5ap/GHuRulGDFExDKnTnYGbYAmm2j0NiUUHaeT1/3rA/CuqK
	 B2AQIRENxpLbAjdJi+RX/Jjhn0AbIa892/TvKf032zcJj+HRMlAraTUQ4ry0qZM650QQH
	 qqZfRLWasb/eSsWQINtKjrwGZUIinmcdtH9DLNiTevaPodxgqs974itT9/mnxCDYadBzu
	 aibHyTmMf2BK4aVQTUXzfmjZziBY/fE0idp0pcBJnbzb3amhgFYUdTtZCpbQDOs6O8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B68331F00A04;
	Tue,  8 Dec 2026 10:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726822;
	bh=KfgGKCFs3+nf4g5hdIsh/DKeVp0mJp/6LqOXfXyvAQQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RdFtOCqMuw2+XTciky+2qYhD18bJd6bflzIcEkt/z+HqR7t4rk/7HrGHc4njvxJxJ
	 Lkk3okbArpyhGdeSzPk+46z351nEFUOloPNxnjQelJc8MMFzq+9sTcz88X79NHfosA
	 AfONm/RjAWo6/rD5yY6cobMOYFP26t3ykidT3DKJ5J4I2QXj3OeSnwBM3qUuzIF7ig
	 piGq6mz7eo3OEs/aqLB+M4OgT70uIZb8ztNAd7+eGBmdHUGhooWuPOGgf2ZE61/QtL
	 SPRL6qvwG1duj+btHJZoyCs/AONo/pQKXvuh7A7W/uCD1ZBpddxlmbfgSlENzU4cnB
	 +q7nnvS9Dt2Lw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3FF905129F;
	Tue,  8 Dec 2026 10:47:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Tue, 08 Dec 2026 18:46:57 +0800
Subject: [PATCH v6 1/7] dt-bindings: power: rockchip: Add RK3572 power
 domains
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-add-board-ok3572-c-pmdomain-v6-1-600a5260268d@qq.com>
References: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
In-Reply-To: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Elaine Zhang <zhangqing@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>, 
 Lina Iyer <lina.iyer@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Cunhao Lu <1579567540@qq.com>, 
 Finley Xiao <finley.xiao@rock-chips.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796726818; l=2881;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=7CY3dHyIw7dJ5n6G8tc1WO7xDi0kRd/2OAVu9mEMbLw=;
 b=iSxjbONT0UBHYm2lRxjjXPoWZa6XvK4E8ektqKtqd9tHPNiSXjKeOxg1cGqbOjyR5T9W9DYC7
 vf1K/xfiu6rBmV7jmUuqXqSbZI+0QCmqopGpTAXwDFjuvahdDpjsn/G
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com

From: Finley Xiao <finley.xiao@rock-chips.com>

Describe the RK3572 power controller and define its 14 power-domain IDs.
Require the system GRF phandle used to check firmware shift-ready status.

Signed-off-by: Finley Xiao <finley.xiao@rock-chips.com>
Signed-off-by: Cunhao Lu <1579567540@qq.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
---
Changes in v4:
- Describe the system GRF register as firmware shift-ready status.
---
 .../bindings/power/rockchip,power-controller.yaml  | 17 ++++++++++++
 .../power/rockchip,rk3572-power-controller.h       | 30 ++++++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/rockchip,power-controller.yaml b/Documentation/devicetree/bindings/power/rockchip,power-controller.yaml
index b41db576f95d..fbf3e0ab4cd9 100644
--- a/Documentation/devicetree/bindings/power/rockchip,power-controller.yaml
+++ b/Documentation/devicetree/bindings/power/rockchip,power-controller.yaml
@@ -43,6 +43,7 @@ properties:
       - rockchip,rk3528-power-controller
       - rockchip,rk3562-power-controller
       - rockchip,rk3568-power-controller
+      - rockchip,rk3572-power-controller
       - rockchip,rk3576-power-controller
       - rockchip,rk3588-power-controller
       - rockchip,rv1126-power-controller
@@ -57,6 +58,22 @@ properties:
   "#size-cells":
     const: 0
 
+  rockchip,grf:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: System GRF with firmware shift-ready status.
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: rockchip,rk3572-power-controller
+    then:
+      required:
+        - rockchip,grf
+    else:
+      properties:
+        rockchip,grf: false
+
 required:
   - compatible
   - "#power-domain-cells"
diff --git a/include/dt-bindings/power/rockchip,rk3572-power-controller.h b/include/dt-bindings/power/rockchip,rk3572-power-controller.h
new file mode 100644
index 000000000000..c2316fa859df
--- /dev/null
+++ b/include/dt-bindings/power/rockchip,rk3572-power-controller.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
+/*
+ * Copyright (c) 2026 Rockchip Electronics Co., Ltd.
+ * Author: Finley Xiao <finley.xiao@rock-chips.com>
+ */
+
+#ifndef __DT_BINDINGS_POWER_RK3572_POWER_CONTROLLER_H__
+#define __DT_BINDINGS_POWER_RK3572_POWER_CONTROLLER_H__
+
+/* VD_NPU */
+#define RK3572_PD_NPU		0
+
+/* VD_GPU */
+#define RK3572_PD_GPU		1
+
+/* VD_LOGIC */
+#define RK3572_PD_NVM0		2
+#define RK3572_PD_NVM1		3
+#define RK3572_PD_DSMC		4
+#define RK3572_PD_PHP		5
+#define RK3572_PD_AUDIO		6
+#define RK3572_PD_IMG		7
+#define RK3572_PD_VDEC		8
+#define RK3572_PD_VI		9
+#define RK3572_PD_VENC		10
+#define RK3572_PD_VO		11
+#define RK3572_PD_VOP		12
+#define RK3572_PD_VOP_PRE	13
+
+#endif

-- 
2.34.1


