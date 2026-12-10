Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882409;
	b=4Wh74TPy/QBLtdjBWyDy63YojlYbNw41V6SasHW9kwyKtRnwoxC/6H4znXYqxFZCJr46
	 uzI11BPX53mxfvPysKCCgfKMZ+29DELMm2retXSIaE3Du2JXYwIrteGrL8MBao71nt1Tr
	 tcMZ2SftE4dO76H6s9mKU0xbQqaFgypR3KvikGPCwkLyARo7lE+Oemw47UkQE2Kgk3kAP
	 MLqG4XI5ED9lfKY0lwEnfhEwsPPjatXghFFDls+1ELAvdeZlEuAyBO4LHWOa9/ePcu4Dp
	 LykN4+/fS/MOjPZcrhWv5uTzFosjxd6QHtqwGau0yUb/nn0Vaz6YzC0ZkxWIanF/F7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882409;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XeZXgqWr4ITJmc8kNOjU5UVR76OjZouaMuKU3r4tv4w=;
	b=ZnLjHWULZ4Fhax7oZOyUMsjmYs4zE8c1A5JscdwoZtz/9AJzZ86Bc12P57k/mwu00M+u
	 fM5DjwOj82L5ExmJmjIKxBUx+snKAtIPfgudcETEc6RudHMPfzd9MG9ZskbSATx0XMGLQ
	 mEC8pBF+lxS5m/Aczp+KcfAKcQST+Cd5xXTdE1ksK3fZbu+c9c0ToQxnr/NVwJoF8zVJ2
	 Al9VQ1raCDCuXzK2OKySnojsvaTjeFZmhbcRCd9P6EKY1Z8qYThL65Ar7zKWgdyhmVzJ6
	 0mzSe2Bdy28OTw544OEf26uzMlg6oDE4JjxIQgDQ8lHMUduk7GUin6mq5Tp4Z1VnKZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqaa16EA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823CD606A31A;
	Thu, 10 Dec 2026 06:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqaa16EA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796882409;
	b=TJnL7GX3nRzyg5vv4QWGDu4+lokmY6ft8Zio/ePp361bhDwyUZ9ebGUjZ5TKZ9SMOhU0
	 4nQg7f/m55jkRsFNgkdMwcNMXnw9IfoLWPSGIxHEgmIpEBMKAo7X69rZoHsDaslO5Hy1U
	 x2Pz7W3gaDXmXDwN9gTwQ2HTTRyyrtkVtJBU60jMnkAXIfEBg+4h3pKazyWuL7lLvRy77
	 mxCuwUYw5WHLRCiERkFt32A4ACXj+J1a0eaijEoA+ug3eVhFIlJGh9lwNZumvgYek6zFQ
	 bzPsdOJWVYGT1JxtDkNJcG2C/V0fOhL3LsOoFw4SNsFS2cLGFDseIxkPrYk/BAsjs7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796882409;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XeZXgqWr4ITJmc8kNOjU5UVR76OjZouaMuKU3r4tv4w=;
	b=B4kQjVyKK3LxXOiOf1gjoYgGw/zJkfu8hBCeNKr+nBrwD4IDKwBI9hZKn1ZnVGv7/ipZ
	 LpLsDedfIvWT3hyWF714BGZqh38JGue7rRx/GpGbjNLvdWVx7O/BQ5xKIr28F2JLNiPFj
	 B29r+Dy7Sc85R8q4AnKX+XQBJc+nVzTSkgtzppBP4o/vCmiCszQ6RPVsdlLmEP+PpfFq1
	 BcOn/Naduxf3gnoEjuCw8hBQJgB6hpqAWFLQxX/hHd7DTS+3yy74ojaWyJmOH/Z1vBktd
	 8kiJKamnIGHmeKGf42Oc/LFmz4ToWrkJN0tnue0J5Vs8qveRr68NDQt7ZqBc9ad+kcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B895C1F00936;
	Thu, 10 Dec 2026 06:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796882409;
	bh=XeZXgqWr4ITJmc8kNOjU5UVR76OjZouaMuKU3r4tv4w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kqaa16EAT5grKjnp/0YzSEvVcWBUIkaBm/74jIinD9V9yIPxohtM+xsvuVX/TKEdR
	 TtWE/k/17lcJ9t6mu65O02JRT0I6N8oDed58l6hlht+GCS+Uxu3O7XAvEVG9j6AlyS
	 CQyO/GI5+ic+oYSPQCORPKHXYeoZhSlPE/p9cq7wkY6qhXm4nOj9BSfqCt4wh8L1Nu
	 y8dD00b9gN5UrVBbNevh9mw3Qi2GRokqaUqAn8WmcAg1DEpfEm39QGa+ri5SWC6ZRc
	 o7pZgfJrsFa0rC80GITMO8EiuKHuxDZT6ii5ZcSbUaEoEF/2WwEvU6CWEd1QCQxYUa
	 zduQOYl2C+u6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C39251DF2;
	Thu, 10 Dec 2026 06:00:08 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 05:59:49 +0000
Subject: [PATCH v4 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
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
Message-Id: <20261210-c3-thermal-v4-1-ed58dd074bd0@amlogic.com>
References: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
In-Reply-To: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796882404; l=1164;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=M8T/Ny/SYTE12dapgKWJQ3kLIGJMf2KH2Q0GoMSv83A=;
 b=fHm4Eb/tBfhAbLdyxHlFu4yhQWLv4f9Xf4t/tPlcxmV9PbkJ4s43SDOli/DQZcfX35YXTMdVe
 TSlkBmb/6UKB4kM8144MpaCyGjYXxMxANCrroovEZ8KMUMqF3iEhOG2
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
thermal binding.

C3 follows the same thermal data access method as T7, allowing it to reuse
the existing driver implementation without additional driver changes.

Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
index e72cb39ac635..d125e92742a0 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -21,6 +21,10 @@ properties:
               - amlogic,g12a-cpu-thermal
               - amlogic,g12a-ddr-thermal
           - const: amlogic,g12a-thermal
+      - items:
+          - enum:
+              - amlogic,c3-cpu-thermal
+          - const: amlogic,t7-thermal
       - enum:
           - amlogic,a1-cpu-thermal
           - amlogic,t7-thermal

-- 
2.52.0


