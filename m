Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778464;
	b=n8vqDF748b6f3tDtWSY2xvZREdCogOZtj59SaAdGCAaz764B4kRE32/4ndqAU7BdHyRO
	 7Xiiql3Zy16nd4z1LnglX7OrZSj+tVV3b9XT3/oGR8Q5oImg/sdeRmcvQOSvTT5wUozKW
	 IQEeCkttIs2q/N0l45TECLeBsN2ZbLZ61g8d1HAB7jthzjCbj8wphLf1HQxuEuQrWZD6T
	 qGHplVobTxvr6GIEtTttaTG9t2NntpqB5OjWzD25kQQELi+kKkACUaOuoFwEAHDGVRg+i
	 +yNIOR6sjSFOeChpCczqcpc3pX/9thtJ0Y7ISj7GpZUT0yiNcNlCZJSuqoeMzjv+Zxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778464;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d3EQ7BRAgNXmW9PBrYN3Hso3R/ILpB+a3N06PJa7bnU=;
	b=QHybH+ldSDIWIYA1OyMP3KixjyK7/Ry4HFrDa/zTflM4D+TKJB4EpG/5Nj2lPqaDBhr7
	 YGH1BDsIYRRhLPA6zp1tlhDp1wwrfWpBCyFdCiJVVPj4tB7QqN0s05yUKY6E8MAKd0ebM
	 kEThe8ZKcUM4jthPB+VGUia65Qwk16ovdm2tO5RCX8+B+Vv+fehR4lCkZ9NwBZV1MS/yf
	 ugAr/YjcbnUsksz6381kxW0eWzPFeA7djlXiyedHV+eITijX8EMInb8A5C2skeyeLx8Hg
	 qOaehp/NDGkMw+OL+g9HoHJOcKTqUnk6rv8TlYR0GR1F0nPHU22zWkzYm3qNR1+Wpyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/JLV085";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B166C606A6BE;
	Sun, 20 Dec 2026 14:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/JLV085
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778464;
	b=fygzXOsyaf4MD69gzjjh3dFRuKVcueZQujmf5nNKftU8ZYjYFhBm+WVtnCBPfs2U3kTW
	 GWDloDs7QvhOG/Hc+HnFt6YflPkUmCluMZ5+QVu3icmD8edtU9Qewty0Yn6xC/wHCiyzk
	 HojswHUk9vIFjMlzhv3BdIBz68Oi2fb/fRNnHoqi7SepIJSxmC6ugbq8SxDaHhU1NXOnC
	 6SRI6MgbKDRL1hEKu/Ljuew+4bSvbGUuuQRn/5fUUm+V7hXvBfQDgNxHtpRCUdBxmEeiJ
	 op7KRdT8cTNPr3gyw4aY8fDbJ7L9Oc0BsLUbymuRih307J/6VZ/Za3MUQahYID9setA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778464;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d3EQ7BRAgNXmW9PBrYN3Hso3R/ILpB+a3N06PJa7bnU=;
	b=1yyagkWzsejQ4CTxFe//kF2yG1TRcuRx1NVWCIj2kkSEJxCSFjuQD3cAvHxlRjx5h6wg
	 YXUU8Ih8AEPrFEn2NFBc7P1Hf13yKSZ+OKph4P8aaS3RbNaO7cdZmWA4Bq2G0R83IkXKI
	 lZI4T29nj5qEBkOc8H702trIs3Br6s9cEB8ufRyMvF4wHjml6zhkSwDfMBNpXrC20NEC9
	 lNgp3Ov5UMK5Y229WbqPtdqKgGs8kNO1jiY9uKykg17d6bM41AEpRE5aaewg918NelSz1
	 ETqDuKBMxHiL4FZiCwMrH7deZ0TXi82OkQx4XPeezhXToYoGK9n+8gGk+ZQP+PsERyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D70681F000DA;
	Sun, 20 Dec 2026 14:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778464;
	bh=d3EQ7BRAgNXmW9PBrYN3Hso3R/ILpB+a3N06PJa7bnU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m/JLV085WwJKDhiPr4XYD0qwoG85z4P+W7KI492KuaFveOvdtrH3lO6tk84GRy30X
	 l8Kavhta7AL7VW2d+1vVp4y+PFySGR7hDjUkB3NnfvGGFd2+nraYCLaU/Uj9XT/2hh
	 a9A7vyjRfR+qGVe+0CDgi9c2wNVW5xU+87qoodZZWN+b6UO8k8tXR3TM3GYVmip0rt
	 WdrKfN+0PWlScgEXWJATILLHxUMyhAHfu3ta1QaU24GeCwCYGoXPp1XqHUNbHwGGUj
	 ardcWgHbltqsQo8PdLAqFOpBBEBw5AEfSFFtB2BR8aXq/g4eGCL69aMH+wovApHpwu
	 T7ai71FG0eIXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 673CB55D0D;
	Sun, 20 Dec 2026 14:54:23 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:22 +0000
Subject: [PATCH v2 1/2] dt-bindings: mfd: maxim,max77843: Describe the
 charger child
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
Message-Id: <20261220-power-supply-max77843-charger-v2-1-d84ae3806cad@gmail.com>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
In-Reply-To: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
To: cw00.choi@samsung.com, sre@kernel.org, krzk@kernel.org, lee@kernel.org, 
 robh@kernel.org, conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778461; l=1391;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Ha00IH0mQY62h16OW8amV8NlZ2wrnk3QIs9qsLciMzs=;
 b=ZpKfibxzk5Or/Oljflsjc4DOwACLlxz/V5G9JnddatErqme7GKc2dYqfanT4XM6FLrjAYR45A
 jKoGnyDL87lBA8M5MF3/LQi/KeI3MAzwYVqLI0Yxw+8ZrM4Z5v6hyDh
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Document the optional wired charger node separately from the CHARGER
current regulator. Use the existing MFD cell compatible and common power
supply binding.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/mfd/maxim,max77843.yaml        | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/maxim,max77843.yaml b/Documentation/devicetree/bindings/mfd/maxim,max77843.yaml
index 2e2a2a8..d38a5f0 100644
--- a/Documentation/devicetree/bindings/mfd/maxim,max77843.yaml
+++ b/Documentation/devicetree/bindings/mfd/maxim,max77843.yaml
@@ -27,6 +27,20 @@ properties:
   reg:
     maxItems: 1
 
+  charger:
+    type: object
+    $ref: /schemas/power/supply/power-supply.yaml#
+    unevaluatedProperties: false
+    description:
+      Wired charger sub-device of the MAX77843 PMIC.
+
+    properties:
+      compatible:
+        const: maxim,max77843-charger
+
+    required:
+      - compatible
+
   extcon:
     $ref: /schemas/extcon/maxim,max77843.yaml
 
@@ -72,6 +86,10 @@ examples:
             interrupts = <5 IRQ_TYPE_EDGE_FALLING>;
             reg = <0x66>;
 
+            charger {
+                compatible = "maxim,max77843-charger";
+            };
+
             extcon {
                 compatible = "maxim,max77843-muic";
 

-- 
2.56.1


