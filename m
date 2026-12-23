Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797992395;
	b=Q5+/u+EsnXGJXxNEUv3B3pNLJwTFMM4gzzctkD31xTvWshOMvpgj+EYuNQYqfDtXKRfu
	 ulyhCiDtcUrE6cYftgSGyk0En1pLH7mtITohN0b7ibf2oY3iXM6NS0O2v35eXDUNe+5mx
	 5IEhMbMrDseWb+3Gj/ddtkrOCpgV5x7Spkndl0BEewMCMX+1+fpzhgu3Uo3kqi1kn3shp
	 EkR7KpQ5GYV2Jla0m0+kvEbdoE6Obki1viY/qhyg46e20cWLdtbd4qJ4yv5J/i+mz5Nfg
	 HhWocT6RSD6igAj7v3IjfgQre3mhpR4I03HcFPgL75rS5CXeKHKCmlcNOTDkUvbE26w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992395;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ocP3pcmaVmMpTZYJ9npKpM+cwRaECUY/eKvrUE1aTlc=;
	b=y0yM+vpCp9QlcW9Y9VqkonnWII5BzK9thM/gtWPLpdfiKQSeS0YnHMeodXl96wrM6AWz
	 P3DNd4zofMa9Ga1qttiAY9kDFIzOFbDVKfnOKupbvEVZeFkZHdXiSrZ3YEh5FmPRge+9y
	 sAPa7dVV2bXFf6+j9f31LMtFNOQuYtE5nsuZOB3bA7QI422U7cL9b2j1rzmYmkSXDO6Xq
	 6+kxaspVBqi8bsOXjK3rUdJtROx/3a4V+ka4lJ/E7UZApsF6AWO8QatG6qC7aqwzTfKf+
	 QrZuNQsBp7N418tOMxWT8jqQTabkKBulQ9NcVleiFUjAA8CKtLdrX1mWq+wk/42/fqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luLkCmUL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DEC606A31A;
	Wed, 23 Dec 2026 02:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luLkCmUL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797992395;
	b=JsDRgM3czLtc0qb1phUvMUl9gaU7UjroeJa+T2xEbofrLNFkFrnNPNBoNGkN2DJTTAxM
	 zTRCuKTercRvkRpqg+sIsqENa+bSWYGP1Z4p31kaD/HM3rFECcdBHeheEqnO2mgZhSqQQ
	 i1K59AniHzw+hTb91BkhybOwWzzQH11nLzJvSf8vOIb1G33gKIPEQzrdWgl3PLquiKhgx
	 hag5EN9LbBvYacRWAm5xSLgAKRcLndE34/mkRzcYFo8yF1Irawryk1Vh2DILOGEqgXFvE
	 +37i50xk08pBAITXKSVJThqQX6d17vJE4bOF6In3dWm29ZT8XqF+Cr97eUfI3RoyFcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797992395;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ocP3pcmaVmMpTZYJ9npKpM+cwRaECUY/eKvrUE1aTlc=;
	b=D+e3rl+RCc60d+MvyYVCmOOH25xdm5cRh8/aNeDKS12IRG/BvmEYFAawdpWY4hS0YG9c
	 myzUv2K6VizLPLzqFn54EyFKFEcD6TVFInL6G0hSCbc5+I1qRar/0oG9TPmfJVsmHi39n
	 ZdzpyzOBBBuHVEfvKzxR64cl21x/bdg8HLyYzsK9aBP7WvRfag7ujkx7UgzQAwtu5oPf+
	 MpUbHH1yN+38CM4hM1lyG/LRtp9FXVH/W1J04ZLCKQ4lJyRrUy5JVS04+1nDDGghO253+
	 CgWi1vFqoCHoLw9hI4lh2gPCVbdfzZAONgm7ZdsJcGE4792qkQ4+H7OjwZxg+IIkGXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 757261F000D9;
	Wed, 23 Dec 2026 02:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797992395;
	bh=ocP3pcmaVmMpTZYJ9npKpM+cwRaECUY/eKvrUE1aTlc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=luLkCmULUyRoOtKWUFEFJuK1oithMrRMP09nGHU+EWxEINhVGJMGLTwHVrVNdRMK1
	 FLtGYaWVunShMNu82hoyX9Pn0zZNT9Pj40ONPjb0ctSho/gdtaCBQmKLIWu3GLjiNH
	 gVOxYomDGyDT30kQGTyPbAiBY+VC4w4JnuCuBd3RJ00Gz22O4AbhygDBMQ4GzYQXIr
	 9OxJiFC5si2Ob26MQLJXPyZ2Nf2Db4Yc4oKBedtTuYOgkBnBXE0sjwos7bQf1bqqd2
	 TwYED7XvpJwhediReaZqdU2WOY5olRlqR4wPsqti8CH1ry/rkacU08BoFbPq5G+Wqw
	 qyhDoF400Qwzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C334856D34;
	Wed, 23 Dec 2026 02:19:53 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v7 0/2] thermal: Add support A9
Date: Wed, 23 Dec 2026 02:19:50 +0000
Message-Id: <20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAMYvK2sC/2XPTWrDMBCG4asErauiGVl/XfUepQtZGsWCOC5yM
 C3Bd68cSmPh5Sd4XjR3NlPJNLO3050VWvKcp2sd5uXEwuCvZ+I51s1QoBZGSO4dvw1URn/hSWO
 gpMk7SKyCr0Ipfz9iH591D3m+TeXn0V5ge/3LSLHPLMAFj8bqKE3ovbLvfrxM5xxewzSyLbTgE
 1uABmPFJsYgZQ/QO3/EcoexxbJiQcb3SboOSB5xt8eqwd32bZuCs8qFhHjE6okdtDeriq3DaJw
 1KAmOWP9jQLAN1tvNZKzTlJIOpsXruv4CtsM0KtcBAAA=
X-Change-ID: 20260703-a9-thermal-f62cef6ea91f
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797992392; l=2401;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=hHbg9xaGr01DkZ+cKzh9rjyz+te3S0NiioFZ/zsjX5A=;
 b=Rct6PsXOmaXyVXPm7VCn6Qk6nG/sS8Dmgswusdo+sOQtbHpYMWVBT8tBqCT2AYO6HkHoNIRUZ
 lgQHhd764ITCRd3+K4buyNSAKrBAL8HZxte3tCEiBnmLLTHM/0Q9WAv
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com

Document the thermal controller compatibles for the Amlogic A9 SoC
And add driver support for the Amlogic A9 thermal controller.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v7:
- Remove redundant descriptions "bindings".
- Reuse existing register definitions and FIELD_PREP() for reboot time configuration.
- Improve temperature code calculation and ensure hardware reset is disabled safely during thermal sensor setup and teardown.
- Link to v6: https://lore.kernel.org/r/20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com

Changes in v6:
- Bindings: rebase code, only add compatibles for A9.
- Driver: rebase code, adapt the exit code, and modify reset_temp only support A9.
- Link to v5: https://lore.kernel.org/r/20260910-a9-thermal-v5-0-892d798723e1@amlogic.com

Changes in v5:
- Check enable clock func returns and set the restart time of register separately.
- Link to v4: https://lore.kernel.org/r/20260825-a9-thermal-v4-0-d8fc9859cf22@amlogic.com

Changes in v4:
- Fix type error in comit mesage, and set factor valid value. 
- Link to v3: https://lore.kernel.org/r/20260821-a9-thermal-v3-0-0e7abf3941e3@amlogic.com

Changes in v3:
- Binding: add restrictive conditions for clock, and remove remove "amlogic,hw-reset-temp" property.
- Driver: add private data reset_temp instead of get value from DTS.
- Link to v2: https://lore.kernel.org/r/20260811-a9-thermal-v2-0-7ddc33b11b9a@amlogic.com

Changes in v2:
- Fix the spelling mistakes (clock-names) and reset-temp properties is visible to old chips.
- Adjust the clock enable sequence in resume func and remove the clock disable in remove func.
- Add the judgment on the divisor zero.
- Add description of support for over-temperature reset for old chips in commit message.
- Link to v1: https://lore.kernel.org/r/20260730-a9-thermal-v1-0-d786d37cba58@amlogic.com

---
Xianwei Zhao (2):
      dt-bindings: thermal: amlogic: Add A9 thermal controller
      thermal: amlogic: Add support for A9 thermal controller

 .../bindings/thermal/amlogic,thermal.yaml          |  5 +-
 drivers/thermal/amlogic_thermal.c                  | 91 ++++++++++++++++++++++
 2 files changed, 95 insertions(+), 1 deletion(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20260703-a9-thermal-f62cef6ea91f

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


