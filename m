Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584703;
	b=q6qAfYFLicJ6tyIzSwZo01Pc2Bl6luOz1dVbTPb5U6gty36fJZvCfqtWHdtoxNsFwxbU
	 f4am7mEgKYpFXDMk6O6QyUmbfQZCxyipVybMJFdhC8Vwrza3AApHdmyUlaaGVRGVtwb+9
	 ZCd625zrSKlDtpJxscP74c3ALNc06fQEcHcKjPcddwZXVL07YohBB4Fu7HIAyxE+mnv5T
	 q8YNFNFzWzuH6vfz8Y1nlTXdoNUP9WBgyo+VYkGQd/I2qJBkUQOaSsmoszsHWYZuOofVl
	 u83DFfsHmlCjzKagGIwwr/jaKGduqJgig9HzqljJkr1r/xcA2y6qOXsS3eukv0ETTfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/vm4ZxXouQ175yLtxFCqalWZEvSo01agfpSqfQzlh5I=;
	b=XunObKa9Prw1vbH5Y5WFvQ4WG2Mp0W82NFtPBU3+SNPW4w5eIRcD/Ady5jeSnag9a4VA
	 XR48J2GIeP3YOp+rNRITf40BIzxML5Hd7k9YNAuZ4uNwk0nEHwi/RDXnDnMwFZzYu75Lh
	 aPDogV8GwccNS4E5VHSoHQDzV8ujgtreldo6Cd/o5YIauMHXSejZk4MPJTPq+4oo4b3VG
	 N6PgsXklBshjAvIPE5OSTaXjgy64yDTR2qmlkWjed5Y1NZ1BKvTRD2HnSJJFsl0/K+YTc
	 PNg4+kpIX4uMp4qnsDjCcCw38RfNKLRAzT7U6jt/cH0VaCWSGC6pWU99mbtLchC1VHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hk9Vuniq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44759606A333;
	Fri, 18 Dec 2026 09:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hk9Vuniq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584703;
	b=HOnPSnlQLVLNAIFi98HcAOysDiPNQKI0ZdrmxbShAIVZzQEISO2Zvd+an+VYiaikm8Wo
	 4D+7OdxCAQ3MhmcQ7yK0SqLfYRReN1Qq87bYMdArVX3xFGbY5P2u63pQp7xAMW3WFEu59
	 PY/RQWsn3v5H/qPZQrh/DTLxCE5Z6RAxfZuMpRqr8zW5sZn+dR3UDAyuSikaan8//Zijk
	 ZvVPzt7EDIn5N5MRV2F+K1XeeTFsKDvgNzT0Cb2oHzcebyFMk2fb78cNOlnKDGbLOLhJ3
	 za5nu2/7CSYpPV5tKsFfti6/1MRBxU3Uxx9o2VfJhZoTEg69QguEWxwCH5ZtSomdwpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/vm4ZxXouQ175yLtxFCqalWZEvSo01agfpSqfQzlh5I=;
	b=kjM8KgFZKzZ4A4MpvE+CkBDqh3JBDG7auVOe1OXM/VuWlvu+DokZHQhC1sfLw4uSfXpd
	 bdsPkk3BeIOVkw29+i1dp23/K1pRpE1dGaQiE0SV9kcj7e594xa8vxMShrp2EpZgL990A
	 7VH99Z3tbieF2hyxi6d+judvUkqd+ObyjvrRrHa6by6g0e8C6eiJ4i2dscjSZtAWg5bZ0
	 vUPH+ti3hJs2IPMGTkDmFWQ6Urb/U8rN4RtXXbFWjJfieZG7HwGkY0hQ1eMsILhie3AOK
	 taDjfhPArE8iRzWJqxyRgSIkuYUpv/bZF9/E2Zvso5tM8yeJIHL9of4hYagBZcnuFew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1F771F000DA;
	Fri, 18 Dec 2026 09:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584703;
	bh=/vm4ZxXouQ175yLtxFCqalWZEvSo01agfpSqfQzlh5I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hk9VuniqzVk0osJ1SiHABnitpKd+iF3Ij2kgtaDZS3srFEXeV87Rh7jbAzOZWANRP
	 96D/XjCR8OYXJ9JTh6Cjqq5pO7EEsWZw+JxTgQT83wbbQK0DixfyQTKjpYNg5tG4zG
	 elKHgeicv1eYhEx0kJOPN635bUZFGoeNsgtLHIhde5jh9Z6vxl06cCqEbwV18DAvDt
	 UZH8fX1QCDh773PAkjPwqUiD0Vxc052MYSZDGedadRjv38s4d/CmLdNgcboX6caVvK
	 u5B+c8UA/5zMJYrf9utG7EodQLBZvh/oLt0Sk1dGGfHGKhg0K/6dJEKV++WdYlx4se
	 HWhyQvCDTaKIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59F9C528A7;
	Fri, 18 Dec 2026 09:05:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:30 +0000
Subject: [PATCH v7 1/7] dt-bindings: power: rockchip: Add RK3572 power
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
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-1-716d4a7448d3@qq.com>
References: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
In-Reply-To: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
To: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Elaine Zhang <zhangqing@rock-chips.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Lina Iyer <lina.iyer@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Cunhao Lu <1579567540@qq.com>, Finley Xiao <finley.xiao@rock-chips.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=2881;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=Yz8++0jJEyM6jpRaxaYzUUyKYLMJsbJ8sMwDcbfL7LA=;
 b=WEFComfIZOW8HHBDLtZdAgsyBqz+0iBNxWZ0VwGogPOj8bqbjm8UZys+MRk69LKoTI9WbwAV0
 qkLmsbVBSwXAiIbj3RRoXYmbOabds35UFLrIfZwAybzdRXjRZjdbhOZ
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
2.53.0


