Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180638;
	b=jBsMbs2Fso0etG/lWX5sd017qXIs5jsfFsYKqiSFx+hdPLyHUbG0IkXorX+3IwC8ALUD
	 A8gnVmfhmTg8GHiJ1EkPYq+qKooN7Xyxa1p+pi2rG31hcGLWsYDimEu9qbUh7nCo3fgcM
	 XUhW/7jkSGtflYOCGsANdUEIMBOVZwGgLhtheGmgwVzk5B4qOmhj7T2GJUgIj8umsEQW1
	 Ato78NGZfmlUbfnqOdO0tOnvX/kxNJr75PeSCju5n/KHHj6kuuAU8aTMi48T/OuFr7hGA
	 xeNxOK80JhntuiENWQlgFplxGnzOpY8Z6gp1YBl4JZQFXfoDREqMvpB1Qucqh/0puEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180638;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JMCSWkP9U+/6u+us6LI6IBhMDciEWW3zuw8WiRacBk0=;
	b=MINhbUeEeMA1QVHysJ6icDxJAMNTwCOANLjYe/ouBGpzC4URgWtCVcxGke+DsJhQZuCn
	 3EjbW92g7Ujihb93Y+CDHueT5sBe1bsyeur0rfg9HOnwTvmzo57qyPEJ72LTjnNDQqTC0
	 vambx0MGs6QZoChb0DJooo7CVdQZ8YTNdMdSE4zdCyQsPGxwyZjyfug3vH5hItlWPQVxU
	 9UtXd7Iv56whaqR7mfPcX3sc44UcVElzSlFqXQd6JooGc921sVixeuSJFWzH5PKKDdTLQ
	 ldGpMdJju79Coj3kdi7nvNzFVt4/CZqm1uBbDr2QG4E0G4yBTb/CGSeF6PHVlbD77eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvU73xdH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89393606A329;
	Sun, 13 Dec 2026 16:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvU73xdH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180638;
	b=onylIqw+wX/dcFQ0ccevKufkEKQAI1fuqiCvzhC7V41UNQ44PBRGlC2oQqCoQAQw4e/D
	 MWQ0pgOOqrL/332u/FEmIdVh/WebD1HvKlDBkKj1KH9pcGhu4LX9VV51tTa2lWw98lnYr
	 XYtqpnaLwc0wQR5a++IyWvg5F7VrVWLKRcQ1IcEnvSzVUQnWq+HSL6/sjGA2SUT2jX+Co
	 OHI6qtZN+08CGLu+gzMSP1CEsxX7l1rJwlF6Wqu6r1bwrDB7VcqrPb9efZDqSwi9gtwBz
	 HILzFMSPRrdgD1fBRpu2CyQq9GXNsEhYqOYpLpRU50Eu+Mkgx3M3D3X9rsCYcVvEb/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180638;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JMCSWkP9U+/6u+us6LI6IBhMDciEWW3zuw8WiRacBk0=;
	b=F5LbqKw5DaYig59AgyU9LQ1nve//LJy2InyKgLuxn0VoK6JqGSgrKb5LdDAzTa7U7MmC
	 o+zufdz1NDVO85+pOqCc+vwI9Dp8YiyOedJdZlAbHUUcey0PB63E1iuyttPdP+72peFZ+
	 ceAWqRwkAS70keSmHcsz7BXVKRtMQhLytakpN6mQIuYSWgCzUw05MT2yVinrBWnl0f00Q
	 Jq7vW5R80xEXmYBfGCs7dNt/RWHCsmYYoi06hFKfyaSKjbmRw5EGkJ52E4VHAwbAJEqwY
	 jKyxaf/7djTaMYIysnnZUHcOb/9IdMSm45IXM6lyXkwjdUlA5ZmZC0rYNQHRHiT5EKQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B0C71F01562;
	Sun, 13 Dec 2026 16:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180638;
	bh=JMCSWkP9U+/6u+us6LI6IBhMDciEWW3zuw8WiRacBk0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AvU73xdHeD5aBKJthfTH8yPImqskgIq5bGQNFOSTKXvm/fNiAmAyWEWRQyFM9Rqin
	 eQ9D3FHafH4YdF3hfb8GmcDJBvTEGURHqauFwkrK1cBl1EiJcPWgTXohrIo+lAwRPK
	 fR1yuCxZQJrJd0SMC/GRPDTt4g5TJbiFJtjIPDYO/9iLDkv4ypC+XUkhHWl03I21oP
	 ko8OpdPjxvsH126s4c28RqL5LGCmt85i7yTNLE+tnuzpTV+rp19T6WY5h5SVPX4mnh
	 4+DmNXUQG9If3p3DaL+RhoeTLIHv6KNajdyeEfQvWefieDbqOZdVCsddfBhhIHVmyc
	 OVBrZFPZT5ZZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D12653576;
	Sun, 13 Dec 2026 16:50:37 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:37 +0530
Subject: [PATCH v2] dt-bindings: cpufreq: mediatek-hw: Add MT6983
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
Message-Id: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6DIBAFf8XsuTQuWEJ66n80HpAuhSYVBTU1h
 n+v2HOPk8ybt0Gi6CnBtdog0uKTD/0O/FSBcbp/EvOPnYHXXCJHwXTRmRlmG2lkVire6eYiFBr
 YN0Mk6z9H797+OM3di8xUIsVwPk0hrsfhgsX7116QIRM1WtmgUlLo26pdCGcT3tDmnL+V1r2Kv
 AAAAA==
X-Change-ID: 20261213-aries-cpufreq-f682ba45381c
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hector Yuan <hector.yuan@mediatek.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180636; l=2321;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=cHCTpLiHDK3fTzWxCiHvYUDWs84Q/cploEMEvbY/Voc=;
 b=UM9p58yoYRp63YDfZyecURFp57F5imRK6Mv2TJjacyQCizjZJ3vIDkVP90Z3c8NkAliLZez9I
 zmS1f62VjfbAWN+Jk8YLhC+60Vv4O/wsvciWN7RYuk1utxx9bhCv72h
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
Cortex-A710 and Cortex-X2, each with its own frequency domain and its
own register range in the CPUFREQ hardware.

Add a compatible for it, with the generic one as fallback, and allow it
three register ranges. The other SoCs keep at most two.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
I used an LLM-based coding assistant to help write and split this
patch. I reviewed every change and tested it on the OnePlus Pad.
---
Changes in v2:
- Add a mediatek,mt6983-cpufreq-hw compatible with the generic fallback,
  and allow the third performance domain for it only, instead of for all
  SoCs (Sashiko, Zhongqiu).
- Link to v1: https://patch.msgid.link/20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com
---
 .../bindings/cpufreq/cpufreq-mediatek-hw.yaml      | 23 ++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
index d0aecde2b89b..f595584be369 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
@@ -16,11 +16,15 @@ description:
 
 properties:
   compatible:
-    const: mediatek,cpufreq-hw
+    oneOf:
+      - const: mediatek,cpufreq-hw
+      - items:
+          - const: mediatek,mt6983-cpufreq-hw
+          - const: mediatek,cpufreq-hw
 
   reg:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
     description:
       Addresses and sizes for the memory of the HW bases in
       each frequency domain. Each entry corresponds to
@@ -38,6 +42,21 @@ required:
   - reg
   - "#performance-domain-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: mediatek,mt6983-cpufreq-hw
+    then:
+      properties:
+        reg:
+          minItems: 3
+    else:
+      properties:
+        reg:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-cpufreq-f682ba45381c

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


