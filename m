Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930493;
	b=3Ajb7Je9Tt3Zuj4VvH91npzzNiOxDpq83l66XzCQc206xU8PYPJP2Q2TwBRLm0+5w4LD
	 kMZpGjjYtvx/gcWnziWvR21u280v0bMyvu8ofT8vmMjaFUmJpNZmTlKIiShqkDbLewUCN
	 64tNSZ0diNXaQS0BESJRX01RFafQmzyattOIFfxGoKiAv98Y4L5S1ncIuDwiE3EyRIJrU
	 7+lQkEHeCjteSaI/ek+mbjRS5k2OOn3gRFBMUk1vCTyenDFCVI03/7wu5k6Ugxo0MGSzb
	 /2fo11OPQp0oL1T5cIYuh8e7WmUPTQLBD2k19S8nlBOiAdELcMgElNwllzBqBum1Hxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930493;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=usRsRj3zqd4PFQFU8stJw6Jam/eYTnmlp2OYJbRccHw=;
	b=wXqT2Dmu6frJKssNWzVIxk04nxruSPb3YMLgoIpIbsGgMGWIKpM9TcZe1FJbMcdAeH2E
	 E9JiqVph463C6pwKY4FrwneAH2juflZldvIchuW+RyRyub2VADUu7JgloUebVbjaUj9rI
	 vj1r6TsuagipANMiChy6fl6MZTC4zQl6MPC2aQnENbVfLDscKC2It1IEIkSTLv9KNXiY5
	 RoAKb2PX9tRNQh90Kz7COfV0EEMrVXQIIe+5zO5kOk97QDD+6JcV1t+LOJRmS8H5hnuFn
	 GnYu1q0tTWf6H7gOefapGlMZ2TlWEu3yXRcWUC38RmkyHUKMYwUUrRYI3aSozSZyQiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTgVAV22;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FFE606A31A;
	Tue, 22 Dec 2026 09:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTgVAV22
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930492;
	b=XT7Rn9/J/hWxkddC7Whbwxpi3XT6EhgaHXuodVmA7cLsn95a5oZCKK8rzJXx7wJFR6hy
	 Kffz/pPMsjfu3X5iOGTHZ5XI92/ljXWMO2Pls17rTxiaR4d1P0VO9i7gXVQEOI/xj2b1P
	 dfw5XD+b6uw35kooLgQiolM5ssF476G/UAeRxmvV2j2nQyJYjIOdVrv7JfJXVebPe6yGB
	 jL9wvz7rKQ/OSQQINNWJDOMfd7bTsg5KKZzOsi8zZA9qqnR7GS7CZ31Eh9gsrnbwDi0rh
	 jscqiq2B8AnsL2bkjvTtUhEAx0l8HbCQRNZ4acgdsc1gSJgoMAZZOQ4t2DSdXrw0D5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930492;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=usRsRj3zqd4PFQFU8stJw6Jam/eYTnmlp2OYJbRccHw=;
	b=cYF20ukNa7QNGhQs9ssALWctYpyCh/ij9LQzO4z25Trqx+GmZ54S2EKJQNsfbJzDwzdZ
	 pFpNf/czteRspLsZn2m3swQxCj1SR6VLLR/0gjNSGAO0Pi3ZJVY632Tk0kGWBrwzntu2i
	 e4DLR3zeVnn3fEDHGCpi6v4bX9OoUJTEfqUS2wE3MqAhXkxANnthl2FYIExIEAzOD1BSU
	 R3y6ruz3+uSJty1u2hir2Y7oZL35h5yVenK3UGdgXzvWOX8J+oY37fNB9J0uRiqyUbuK1
	 ex0Sf1Ky/JYKT63qBTiulFVb1nPC7rgA9fCR2dG6MnmWEwmx3c2jaK/lktjeKTyqmnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C4931F000D9;
	Tue, 22 Dec 2026 09:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930492;
	bh=usRsRj3zqd4PFQFU8stJw6Jam/eYTnmlp2OYJbRccHw=;
	h=From:Subject:Date:In-Reply-To:References:To:Cc:Reply-To;
	b=BTgVAV22QS4GmWPMeSVfZU+XzL2UP+X4wvZ1mgQe0tiTjnY3zB71M2g236ngfNhtN
	 o+QM/TIBvbIb3rxA5qdar/+S50N0bbDUsm5rvX6jTCVZmFXa4MOu3v94nRhbxEPcRf
	 muSK6Y+6VQw2WF1LBEMfZ+v/YePbAEHvYlVKaFog1eWn9WBeHWW7FKTDqAdwvXQus7
	 0FU5p9BE/BVvTAYDb3hNlNNbqDenGz3wD0KEn9pb4uRozbU4MuBfsqwBo/0BS9HPIN
	 9rM1Iz9rGBjAK1PyfLEOAykNY2dmPMrSZ/74R8TCSgrHa5c5WMz+F+7xaqDGoy6iB7
	 XnYKvDN4FNzWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD5EF566D4;
	Tue, 22 Dec 2026 09:08:11 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] pmdomain: amlogic: Add SC2 secure power controller
 support
Date: Tue, 22 Dec 2026 09:08:09 +0000
Message-Id: <20261222-sc2-pmdomain-v2-0-9fd7065c6aec@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPk9KmsC/3WOyw6CMBBFf4V07RhaiEVX/Idh0ccUaqQlLRIM4
 d9t0a3Lc3PnzN1IxGAxkluxkYCLjda7BOxUEDUI1yNYnZiwkl0oo1eIisE0aj8K66BppNKVMty
 IiqSTKaCx66G7d1+OL/lANWdHbkgREWQQTg05yjZZg8N1ht8LnmuDjbMP72PWQrPuz4KFQgnMc
 CG0lhpr3vYpf56VH0m37/sH7qIcLOEAAAA=
X-Change-ID: 20261219-sc2-pmdomain-88bcd3cf7fa3
In-Reply-To: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
References: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930490; l=2474;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=VoI70P3FlglUVLv4e+i3ayv91RAP5qZGoRCODbH1Mes=;
 b=1xjrOr9wTPtI1AtSg+6JQyzxWAkBZxePUb9VoSkcp3ETCZ8iSK1nSg0EM5bl8kfeBJJh8Vzka
 MtDkXLEfk5kDGse5CqIZcJDOzkyDh1PsBziw64dKL3CK51prmIPQnLx
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com

The Amlogic SC2 (S905X4) firmware controls 11 power domains. Add their
IDs and the SC2 compatible, then register the domains with the existing
Meson secure power controller driver. Keep the Ethernet domain on for
wake-up, as in the Amlogic vendor kernel.

The SC2 device tree needs the power IDs from patch 1. Please make
the binding patch available on an immutable branch if needed.

The ID header in patch 1 is adapted from Amlogic's dual-licensed
sc2-pd.h [1], keeping its copyright notice.

Testing: Booted the combined SC2 series on next-20261217 on a Jio
JMSC200A. Unused clock and power domain shutdown were disabled.
The secure power controller probed and Ethernet negotiated 100 Mb/s
full duplex. Suspend and Ethernet wake-up were not tested.

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/include/dt-bindings/power/sc2-pd.h

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
review, builds, hardware tests and drafting the submission.

---
Changes in v2:
- Use amlogic,sc2-pwrc in the binding and driver.
- Use GPL-2.0-only OR MIT for the adapted domain ID header.
- Move the source reference from the commit message to this letter.
- Link to v1: https://lore.kernel.org/r/20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
To: Jianxin Pan <jianxin.pan@amlogic.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-amlogic@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-pm@vger.kernel.org

---
Mayank Raut (2):
      dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2
      pmdomain: amlogic: meson-secure-pwrc: Add SC2

 .../bindings/power/amlogic,meson-sec-pwrc.yaml     |  1 +
 drivers/pmdomain/amlogic/meson-secure-pwrc.c       | 25 ++++++++++++++++++++++
 include/dt-bindings/power/amlogic,sc2-pwrc.h       | 21 ++++++++++++++++++
 3 files changed, 47 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-pmdomain-88bcd3cf7fa3

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


