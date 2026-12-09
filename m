Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796797876;
	b=mFEJ7l8G8ifbcfsYn0gcUhj+P9azg2QFUVBs/OylWovGKN860BOB1TiSrNtNduPUKPf0
	 dF+/hOSEU2VVBkkrML8Rmt29i9jGto//ZEYoyVhqr9J1yhQUgjfgX0W1xMaw8buhPZq2A
	 7p7luvpniF+6ZlecMtasPYSamXz7YNFb+OLUQnVBCR6qTO5hucSQFKZtH9I5gKNbK5Ksj
	 cqM9A82ddJraHC1DhS2lOd56lTX5ilWTH2Jxr0H5rqdeLeBIUd0guNEFG3AsCywcF9Vgo
	 MMro0g9vp/kRqh0baQu7qZflcF4Lu+KlqR9WTpTWBNEQ7XsYkppZe85WW1I+sc45VVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797876;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5lVYmQ0M/j1yyMgQK25Uh8Q6TmqVpPsrLWt+ONhfsZw=;
	b=w3GqCvlhbNrJsHZ/vAwGqu0w/i9PVdsIlnfaE+iXXQYtxqmNnhXyGhDnwbDZQZLXVinQ
	 zbGg9h4p308H0kXGBRJH20ARh0IFKt7zwppWegoOnOXdAD81r3ZnVfWVw5t3aPbbH/5LZ
	 Nui7PreGn+eQCz/K379hujVOPhRO1c1s6sijojCD6YMSKNL8FQeTSUsvnj6biu7C/zrKK
	 4kJdK27l691SK7av4Jbv1X7koX/EfiKOv+Pm6eeyMyhx/0Rq2biYKctpvBwKjZEbsFYyf
	 m4m0x/hxMRUxCtMiR4oMV7MlolkpGuPFqSAlPiQ1Gq21frUSqjh9MvomU/IJxkRpxDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i4/cgkiI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CE8606A31D;
	Wed,  9 Dec 2026 06:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4/cgkiI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796797875;
	b=NwLh+rtnjmX8Bs6xWSbfavN7HvNP2R4oavVang6iTFvdst+Psib3V1vxHmGv9e7eRQa/
	 HDO0SVVlxFMu7zWkveL0vzl+9zjL1+2uC+Lj8n1r1kdQz9/fOgoR5E1/m7Ex3n7Zq5Veq
	 QtOKoGLWJWiJ+XiVl8L7umv1yLuvsbFn40XPs5XNEiImZ+B1FTwzXApXc0DCmSGCS9XWU
	 +9kAE98CST/K1fEAy6xoPgGIEJT9rqO+5N3ygALNd6iOn1x5z7kndRTwbzReqb+iUqF+w
	 8QmoHjK381qmaDLsOQI+ThpAsC3kFhIYk+EEklB1PleBRb+Xmodsus+R3fJKDRtgSmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796797875;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5lVYmQ0M/j1yyMgQK25Uh8Q6TmqVpPsrLWt+ONhfsZw=;
	b=jYdkpSouD/+YtPfkYUXWOAAWBeBriZdrbiCoJ3bd+Diqm6wIz8Lma8fPY6Bv8aacrIDf
	 FPfyJDrdrZSQAECWlqNKMcU8de5zXRx5RT7nU9I8sZnqWnJurW0Rcw3RoSzo+LNHVg84L
	 ibRVsL1UoZmlngG3mbph9HhQjr1cpTjhHoCDabu40bDWc+Q3UjDQ91etpuw+9N1wX1dqv
	 g38MDJqute3GFj5NrzvbtZ1vfVvMTNLBNDSeZlEdke39ZxStwjaOz9XUsuED5Sefz2zIG
	 VI4I6U8b4T4XKGoUEsXDWnWiSruaeq/cQl7Q91Fi8xyLNBfX1taIW7hAMRWAOJOdlNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6712B1F00936;
	Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797875;
	bh=5lVYmQ0M/j1yyMgQK25Uh8Q6TmqVpPsrLWt+ONhfsZw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=i4/cgkiIS/cyYi9bDElC91cF75Mdy1dZxjpJrf8TQ/oKlhBPt2N1282zZ1D/MyUKx
	 eIMChnMdPK+cxy89G7eft80tEpgvbNpptTFN2ISOuV87zxUMxMhta+ANjosOyuBVpo
	 7PBZuI0xaz/EdUUO+ZAYSKzGhO40f+J/Sn13MhrjxqgVSDQeV//JEQliQpZE41NoqD
	 3Dhf6veCgpYL68TPLnKstJYBZt9gj0FmmOCrs59w5rRAJOqISZ1UVfJQAcMouLvb0Q
	 paq2hG6+Hq8wKbpaQ2LGJI9qsftXA68UbeoZ261HGpNU5d0rDkZ0zn2C6fRaCTDVhD
	 aYVmzqQt/HEFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB59B51762;
	Wed,  9 Dec 2026 06:31:14 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v3 0/3] thermal: Support Amlogic C3 thermal
Date: Wed, 09 Dec 2026 06:30:51 +0000
Message-Id: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAJv1GGsC/23MSw7CIBSF4a0YxmLg9iWO3IdxAPTS3qQtBhqia
 bp3aUc2cXhO8v0LixgII7udFhYwUSQ/5VGcT8z2euqQU5s3AwGVaOSV24LPPYZRD9y61gkNxrg
 KWAavgI7ee+zxzLunOPvw2dtJbu/fTJJc8LopndJKyVqJux4H35G9WD+yLZTgBwMcMGRsAAppS
 oONwiNe1/UL89uOa+MAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797873; l=1139;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=Dku+9VYVH67tM85VhXvQ7xLJLHSsy2S3N8B4cQRgn2I=;
 b=X4ND1X7WbjDToOP0XNi/6M+3gUzFTdgsYg/gMp7nfsfThXybJg5AxOadYZxVm4Iz1PM4uFBJD
 1zmDYiF39c3AGuPUed84uwGNY8+vEJxjxBucCoodIOej1cbu4eBto7q
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com

Add Amlogic C3 thermal compatible string, private_data
of driver and device node.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v3:
- No code change, only rebase code and add reviewed-by tags.
- Link to v2: https://lore.kernel.org/r/20250722-c3-thermal-v2-0-b2231b4be79e@amlogic.com

Changes in v2:
- Modify the binding file according to Rob's suggestion.
- Link to v1: https://lore.kernel.org/r/20250718-c3-thermal-v1-0-674f9a991690@amlogic.com

---
Xianwei Zhao (3):
      dt-bindings: thermal: amlogic: Add compatible string for C3
      thermal: amlogic: Support C3 thermal controller driver
      arm64: dts: amlogic: c3: Add tempsensor controller node

 .../devicetree/bindings/thermal/amlogic,thermal.yaml          |  1 +
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi                   | 11 +++++++++++
 drivers/thermal/amlogic_thermal.c                             | 10 ++++++++++
 3 files changed, 22 insertions(+)
---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20250718-c3-thermal-cfdf0a2bbf52

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


