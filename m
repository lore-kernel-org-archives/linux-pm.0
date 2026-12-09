Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796797876;
	b=h3facXKG7+Bw71IoxgrAV8+mSPT5mk6xtxWQYQkDAT3+YFQZUfciUMHINGpt2bwpST/R
	 sG1k6RTfd/21O7SyA7Yecz4Zjc6OCQeVXzsV9YQHcQZ4Qd7Pp75fjclRAM7Lkpgm7MOfS
	 Hmdq+mtcq1yiMYGLLOTT8v+oxIYEj+qD6Dgnyr+yPGUe3OLXtVCczOwRlBbMWY7WWTkpB
	 lYUKzDOJHQ1ASEUnJYcCZx8xJkLnKTwTk4h1KQ4qVRs+S14t6pHHUlKDrYAXl0tJW6v1l
	 kzb/wW0676Ygt+E25QqcSXAzkGjFki9tvWDYjqI7ivf6qcp7nsBb4dA9bNGjUkJmD3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x5YwNgddURCa60u6WnKh6DaFgzcBMtDCkMTo9y7dYns=;
	b=faDNrQx0BNookQGLfDuWqliLMhpIhvjb/RcduEqPOeHqfrMmNrhp/+BOZfWR1yowepdP
	 BhBLCRslI0oL28T+rhR7pynJKZXJxrwtn7+b/jCcj8wJQxe6W8MDDQnvxYjSeDpTEt+/x
	 5e68cGoTufcHno9BkVKGzex6RinyI7CbW4NBQyycSTMEcYMYhzZ8MWlUv82EqH8zBjQAt
	 MBzCHaYN5X5QdUsyQQbNcyfKK9JocIkO77u0nb2JTU4g6VQJkoWaxI8WylNutcJmqe91P
	 DaHtZ+pRLC2Dx+m7TzTYgnbpgg8OFLnVhqsgH2I3dvzf9MoAonX+zpbQt3Qgfm6u82A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuVPq0Us;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4876606A339;
	Wed,  9 Dec 2026 06:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuVPq0Us
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796797876;
	b=FtyjzZy/GEIZ1TwIErPYsQJ8jzP3bwmVLx4wX47XYOeV5TiSHaKYeYLTvUMH5fBvZcGv
	 DRWDYRX5LQNntvD3i1BokoDzJKrqjWVZ4XDnQ7TNc8TkSOgtg23HCVpK6/Z97/v/VCtEN
	 kLuXD90R/JT0AafXbqvgQ8lpJ1tkOZS3bW688opUMRnqf+YndqKAs/8w7YyoUYi+15iBn
	 0U0/vQ6BUPrTqAbdJ4MwpsJYx/YJrW0fCSeDOdagn/brYzz79GZdstHa52SHt+44KJ4B5
	 97KmsyL+nU9MtsgEEiUFyMdgt7KVH128IeN+sQX/H7a7l/5d1qN3Gdwkfxj+Ilif0MA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796797876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x5YwNgddURCa60u6WnKh6DaFgzcBMtDCkMTo9y7dYns=;
	b=3G8IOsdpiUczq0zRlc/ucJ8QmpQn1FrfQEscc8H5Dd9Sn1N6GSUKy1yj6rEgLszTiqtj
	 qTmp4RpPrKXNb5F5lOSd5EUq6YCY3NpEYR3p9GqTtkQTvz6rDXji0OMQC/0ijXj3PgV33
	 msqZzeQP4YeGducgcbf1vlNU7YNHlGFbKQtesafXoZlwDNU3gOOvWTfNdWrDNFy64ptf9
	 9vVWWX760leg+u9+FtWF52ArlTcd+0JXBiKzaJltXJg9pTR/G43LMq2POPziU4lR9pOOE
	 bHf9xSJYE0n68OldXEEOEyLMXcurXn97SNGwczYm4a8Qe3QbjOyWdgQpWn+3BrL2OWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E08A41F00A11;
	Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797876;
	bh=x5YwNgddURCa60u6WnKh6DaFgzcBMtDCkMTo9y7dYns=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WuVPq0UskElVHr2bBil9QgO3HSDhx9A0a04dbHqsHWfgeCfJ4WGQscRqeUuAT/wdP
	 skQJTdt1TRqCcmnrqg+FL90nyJx2uR3AsjfesR5oMujN9bLVNbneQY9uoOqK170fzY
	 KTVnmO6jN61GuguCR1i0cGpozNALtjZ+nVXPOft3gnUxLacNxx5pxupEpi+NTDmBV/
	 dAwyzCa7S1iQD1tqm3CY8l2F0nfREAPWcL1a+Os5j2fvZ8HzQLTNiuCCUmpLgSd18f
	 IOKupB23Y5c5i+92alWUf2yUEeVV8OOiT5rD1e6uO/65VOXFpynAetBsnedeOdZiHZ
	 2wodZpQCn/qNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E2235175F;
	Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Wed, 09 Dec 2026 06:30:52 +0000
Subject: [PATCH v3 1/3] dt-bindings: thermal: amlogic: Add compatible
 string for C3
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
Message-Id: <20261209-c3-thermal-v3-1-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
In-Reply-To: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797873; l=913;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=J/w87uliXI0xyAfTUiq1B1N9YGVHIvcgLGXxO9PbVK0=;
 b=J+Izl9XSV8nNyrQDjvDekj4nqbJ4K4ik4NwErtJg/1NnwFfUIk5pJGdrgoTyZCuPtt0TWv3FV
 dBFLDXM+fIzAzlhl99019pxfbMcTBTgO6viGlpoXHfJ3qfMGzQ/j2c6
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add the compatible properties for Amlogic C3 SoC family.
C3 family supports only one thermal node - CPU thermal
sensor.

Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
index e72cb39ac635..ec9fc0399d4c 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -24,6 +24,7 @@ properties:
       - enum:
           - amlogic,a1-cpu-thermal
           - amlogic,t7-thermal
+          - amlogic,c3-cpu-thermal
 
   reg:
     maxItems: 1

-- 
2.52.0


