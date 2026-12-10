Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882409;
	b=dGTLOOvQqoo6Uv3ZgEBcdEx+WufMLrOlLjT0okHFL/EMErHzb3fKYNuy4C8U2O2HbNvo
	 D4XrAonEdp/AgJEPREvH9ehrJpmSU/LHUAtO9qf5J8P5sInhfUvaQ5f5MkGrS8JVPuWNl
	 TZJtg8GGt0JIkrhyQvWJSQG8Kbo293CW3/paGIITnrie5XrWkYuHqnFNzGhVwQ2QeiYQC
	 hZ4PZRK6CzPf4r3nFccAY4RjxkvuJJyC4HVu44Sqje1HGc3mW5G/uK/JtGbS74WNlN6E0
	 RX65i0I82NlrJqXoyU3ciOMjf5ugS8cNtoK3qKvxSGN9Surorj/taUsmzR9vP45U/bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882409;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0W4UkIGshLm7Rp4ue4OFqKx0FYwgkaUwqH73zw6UWYE=;
	b=IakAwYZ9UQf6Rpg0i7CnnuVdqBRFpcGxMxeYKndED1lDoKPTsMWz533kGBhXtN15JC7A
	 q9k5JL8KObgyJCnWOLy0GjI/h9OHr6LMjvfwPp4BsUjZ+grW91X9u+yRp6QAU0pq2rIM5
	 R2yasPfkPzbJud/fDn+s07+/Nv72gmcHDhaWEfK1ahlzE789IuMiZ2tQGILviYDNO8NNI
	 TsFspbCdKwkWMnIe+Rb/uyptDZxhB8W3TOVBvC/cjZN0L+Bn+jHZzJ/1JaZ3y3JGideIE
	 tMlWBF+ZqQpGnmpgvt9V8BIBeiPciiUzOK+adNeBlwSmwyy9TnNXk1F2cw0DnJ6D8yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyB0MAHG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7F6606A327;
	Thu, 10 Dec 2026 06:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyB0MAHG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796882409;
	b=Fo+CRa3ozbalLT4aiRyn3Mn6mphpyGvBJOPH9/gqlT4KpcgFk2jhLGoqIEVSjQXJA/Pg
	 pPtvJAfOU3NQZ3+KRqZrdvPC5ksCzxR2LfX/NrG8xEQKztWdH6PKlk1LafOVEMfLwF3op
	 vNTRR0/mHXxeCmv6nAVB4JlKgz6APmawFwRUMgSrvbNTPX4GqSW2xSr20AX/ahW0d8VUV
	 c5A5eIiRLH7GAX+bIjSoDkFZY2YoXWTxKXy6afBS59Vejq3fVgwWNPWw52Vc/4hrmyoIs
	 CGft5sgzHUEXekgpgIF7E/3Ob8WTyccD2I7H6Zu9k+sZfobe413vJ3uXEEVIdHjZk7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796882409;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0W4UkIGshLm7Rp4ue4OFqKx0FYwgkaUwqH73zw6UWYE=;
	b=vcy/dXdNkxCUfSD8ynLPPrcUm7vGcfaGsnWMCiHsCbh82r8yVqjjvy7DJ+6Vfo/dCJcp
	 +iYx6Rkfg7S2aiURoXkzp1oXsaqle1hzLG0qxt/W6VL2GgPvo4ZQAuhccyt+V6lJp5Yss
	 Twqr5o8q8xr9BBNTjHSq2FFDuH4ry6U93XNDLqNwT9f2DFwrhZOX8iiqpT43bqvQJZwV3
	 Le/s5dkhWCkZQs0CfBMhuVLSzDI2xzkIc3aB4Hw+foD+DI2wC7bBj6Yi4ewdH9WRg9YxU
	 1FVyneaCk61E+pMaTGoOBsCXa2A7d/r004v/7LtewvGLF8svpT5a00Mlsxhjy9i5nbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A8461F0092B;
	Thu, 10 Dec 2026 06:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796882409;
	bh=0W4UkIGshLm7Rp4ue4OFqKx0FYwgkaUwqH73zw6UWYE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HyB0MAHGEL6aEDZNpYdJ/RWdbpljkXYIWu61PX2JT089RJEoe4DikZ5MzPuc/dCTH
	 Yp4eqdsQP8IM/+zhEqkYEaBtv4/fHKRQ9vxbyYVlLD6ar9FssC1jxNF8fU+W5gDbxe
	 yAk5IJq4Px+Se0gIB7TgwJcaYlr49Pyex3uyIDxjeND5uvROaDSSf43YxKkERwtEEg
	 MeMpDWFok/BEh2yGaoNUmUvJnLG3XfPR+wjVHAahgrCve4T96fGbDMPlbkHHlyZ4gx
	 Gg4bMeKnZJ0WPj/GC62H1CnEYR9H2ioCcJ44OyECiecMXG/WuCBSL/Kwweiwd1PWAi
	 74itJvyzolZUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F9BD51DED;
	Thu, 10 Dec 2026 06:00:08 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v4 0/2] thermal: Support Amlogic C3 thermal
Date: Thu, 10 Dec 2026 05:59:48 +0000
Message-Id: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIANQ/GmsC/23MSwrDIBSF4a0Ex7XozdOOuo/SgZprIiSxaJCWk
 L3XBAoN7fAc+P6FBPQWA7lkC/EYbbBuSqM4ZUT3cuqQ2jZtAgxKVvOG6pzOPfpRDlSb1jAJSpk
 SSAIPj8Y+99jtnnZvw+z8a29Hvr1/M5FTRqu6MEIKwSvBrnIcXGf1WbuRbKEIXxjggCFhBZBzV
 SisBf7i/IMrDkwccJ6wVqYqRNlAWesjXtf1DU6UKtwgAQAA
X-Change-ID: 20250718-c3-thermal-cfdf0a2bbf52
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796882404; l=1588;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=nYFjdkLZ8MNOz+gAvLSWOjwiyeofih6bxCEBcKsodyQ=;
 b=c9+t+B4YQmhC3vfD/YI3QKAiJqMwrrS6nYp1zjVspSBdaNUGUWRZTNNqarp7Q2Aej2L99qddY
 JE3d1wxkGNcAKI9RoDN761mHqnVm6qLhG/CMlQnVqJ2Q1a6TJmKSAZ0
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com

Add Amlogic C3 thermal compatible string, and device node. Use
amlogic,c3-cpu-thermal with amlogic,t7-thermal as a fallback compatible.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v4:
- T7 introduced the use_sm method for accessing data, and C3 now follows the same approach as T7.
  This allows the existing driver to meet the requirements without any driver changes.
- Accordingly, the related binding and DTS changes have been updated, and the driver patch has been dropped.
- Since the changes are relatively substantial, the previous tags have been removed, and the patches need to be reviewed again.
- Link to v3: https://lore.kernel.org/r/20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com

Changes in v3:
- No code change, only rebase code and add reviewed-by tags.
- Link to v2: https://lore.kernel.org/r/20250722-c3-thermal-v2-0-b2231b4be79e@amlogic.com

Changes in v2:
- Modify the binding file according to Rob's suggestion.
- Link to v1: https://lore.kernel.org/r/20250718-c3-thermal-v1-0-674f9a991690@amlogic.com

---
Xianwei Zhao (2):
      dt-bindings: thermal: amlogic: Add C3 CPU thermal compatible
      arm64: dts: amlogic: c3: Add tempsensor controller node

 .../devicetree/bindings/thermal/amlogic,thermal.yaml        |  4 ++++
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi                 | 13 +++++++++++++
 2 files changed, 17 insertions(+)
---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20250718-c3-thermal-cfdf0a2bbf52

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


