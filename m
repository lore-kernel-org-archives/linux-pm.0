Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839316;
	b=1u0xN/8pT9SrfcOtpwSc87MMkXvPo/EfVqYvoegHr3qhPmcFAGTA/9bIq3qq6Y4Jps2p
	 VwtCzsPSM9U59sCY3ooW7A+85D27WT48wOtpry7+fLlLOcw42AkTz1NtWABOVHLiSj54Q
	 Dm3J5Yq+/2gyn4R4rZPG4Tn0DBaXSkypHQI5maVDWtxEdmxR+CYQfS43TO+eJUCzPXC1J
	 DLoHvgWBovSJvqYFFGoPmN1ncJ4UN80EqSPmJjzaK2Yn7guX9z68Wbe5T0dXcCtRwLexa
	 metoHhXlW6UcjGciIC/5OZ619EJbEtgKvj4JnFgiPhqImnzswsJr2G+lCDyQW+m4upA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839316;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=f+vsXtxzj8AW0HNz0vvLsPh3iNm3LRJr3dMFg5XKJK0=;
	b=fe9jxJcks/eSqKCpVJ6wsfShAxJ+M+lCCa1GadnzQ38RLtYLk0r6DtYrhkhVSsglfEKC
	 LhV0/HLYUMIxEzBYaXyUKe4Cku5UcljJyj2PfJ9Xu7A+bjN5kpPLgIPXi76yOMqvTcauf
	 0bf50OQA9jwKngcrjwVqwkw2gQq0wS+AetK1t8kTvC+UUA3Y1IE0ggqVLIse2eI6KbQUW
	 RbvqwDXiBL7DaUcx6ik6r3M/OCGCGFrBvGAdKy76EeO5PxW4xYSpCMXN5fuTMJKG4UX6T
	 1/rMcoXAzkqG/bJtlViiMLaq5JXZYd+16IYtrvte5GZmhk2dtIiHHo76I8ICVmbEFBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkemATdE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA77606A31A;
	Mon, 21 Dec 2026 07:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkemATdE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839316;
	b=y9/mv/5zpcukDHxvj5Y9PrNl5dqlnY6Ap9rAUzVm2cEREAQ3kIKN1BdriK3UxFMl+j0j
	 MnbGioj6KrxPV4fUyZJ+vs/WgYvdVxZWUEO6Z0nlsfNq7y56rTdjnS49+6q6mZI27Svn6
	 OZ2BIQseYhWgi2D84ojpTJDmYUpX7YKu3Aduq1Q8UE5r9I3rez755VtylCMijmElommt1
	 mPsBu3nqAzpjyzGd5mHVCckCv8c6NQ8FHUHUZCZb1Xeu1YXLJ5/aRzzSKlx2tvcNuuorh
	 rWiKRNCPYSGlr3MkBXMV4HMlmBUNoT97NwrmE0Zq/lMnjUirZO4vpSPhnvtwr2YbbGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839316;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=f+vsXtxzj8AW0HNz0vvLsPh3iNm3LRJr3dMFg5XKJK0=;
	b=BkSJfEBtAA+S+uKuNykRPEo714+iuRYs8+pBtkNPCTm132UzFnyzK8T7DGOcx0YMQsjs
	 KXpcHv15JiVzukCt7VR2UK3QFUhcE9X53p3gqw9qaq5CAUI314XINILJgnOCqBAIjJkUV
	 KZftbXgwGZnDK2WVPbwkmyNx0QguFoRtJTTh0PmxFmLouRmDBW5JJOAHfki0108Z9fKr5
	 bOTk/fQHxOXe+PvaigtiNRJaFQ/9vfxsREw2S/Yk7JJCVraxK12x/zyVE+4G01W+oNSYw
	 6YvKqgYdVSUAdUu168qFeSc161ULP6Q5k0X/7WQdiaSMj2TI+tFPax+Zg6pxcC/mkdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C1E21F000D9;
	Mon, 21 Dec 2026 07:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839316;
	bh=f+vsXtxzj8AW0HNz0vvLsPh3iNm3LRJr3dMFg5XKJK0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hkemATdETTFReocVeH/DRPBe9MX7+oh72flo52NgFKhc/aK2AhTSTbijYUm0fqekb
	 K5JmJm7YYWANFvlbV8y31fgAPwSYRmcGjkVkQnzHmr0MxnGMLAdwPYvJdOBszwIQRW
	 Gt9BHMve27CEdEPK8LOfAieTbGgylgWtfrIrXdvUUAxw0sY9xqz7LOoEwZksM/qQUK
	 VmoK15P03SeXcUS0e+8p8OxwJ/2w7p589mfOrsUFfNIJonhvZOmW09igolhMm7LLOf
	 kxuhrzb+JX5d4HuJX2sv2hZ/NOHmQuxB0Kiv1nduInrvxypTsZqHVjBh3eCy9uIhje
	 rjD/CFNw5hvfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20DEA56033;
	Mon, 21 Dec 2026 07:48:35 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Subject: [PATCH 0/5] power: supply: max17042_battery: Fixes seen on the
 MAX77705 gauge
Date: Mon, 21 Dec 2026 07:48:24 +0000
Message-Id: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOwQ7CIBBEf6XZs8SCta3+ivEAuLVrIjUsGkzDv
 8tqPL7JzMuswBgJGY7NChFfxLSECnrTgJ9tuKKiS2Uwrem10aNynbrbrIe2M2pnDs7bSe/7cYC
 6eEScKH9tp/OP+elu6JMopOEso3LRBj9LJLgNmJP6+6U0E6clvuVTKeUDDdnI0qMAAAA=
X-Change-ID: 20261218-b4-max17042-329bcaf15687
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, 
 Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839314; l=2158;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=EwuJZQp9ayjuxmr5fzZIo3RrCndLGlkA4QqhPpKpr3A=;
 b=Zs6p75aH+mcGqt0pEqwXHD1SF3wnwiuzIHJGw+LM+5NCF4l4G9VcYWC7Us86t6EqrmAKZOmPU
 J3Kai8a4eYQDKwAw6c2Bb9hgMpR3z3vTCTD2thlhjHzsXlKJgN9vUba
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io

These patches fix four things in max17042_battery, found with the
MAX77705 fuel gauge of a Samsung Galaxy Tab S7+ (SM8250), which the
driver serves as a MAX17047:

 - Patch 1: a gauge cell without an interrupt logged two errors at probe
   and passed -ENXIO on as its IRQ.
 - Patch 2: cycle_count was reported in percent of a cycle, 100 times
   too high.
 - Patch 3: the Age register, the gauge's own health estimate, was not
   exposed. It is now state_of_health.
 - Patches 4 and 5: a board that wires the battery thermistor to an ADC
   instead of the gauge can name that io-channel, and the driver reads
   the temperature from it.

Tested on the Tab S7+ with next-20261218 and this series:

 - No IRQ errors at probe (two lines without patch 1).
 - Cycles register 802 reads as cycle_count 8.
 - Age 0x5c17 reads as state_of_health 92.
 - temp reads 22.5 C against 22.544 C on the PM8150L thermistor channel,
   and stays with it (22.6 to 22.7 C) while three minutes of CPU load
   take the SoC from 28.4 to 61.6 C.

Patch 2 divides by 100 for every chip type the driver serves, and patch 3
assumes Age has the same meaning on all of them. The MAX17042 and
MAX17047 datasheets support both; the other types were not checked.
André, could you say whether this holds for the MAX77759?

---
---
Erik Peterson (5):
      power: supply: max17042_battery: Treat a missing platform IRQ as no IRQ
      power: supply: max17042_battery: Report cycle_count in full cycles
      power: supply: max17042_battery: Report the Age register as state_of_health
      dt-bindings: power: supply: max17042: Add a temperature io-channel
      power: supply: max17042_battery: Read the temperature from an io-channel

 .../bindings/power/supply/maxim,max17042.yaml      |  9 +++++
 drivers/power/supply/Kconfig                       |  1 +
 drivers/power/supply/max17042_battery.c            | 39 ++++++++++++++++++++--
 3 files changed, 47 insertions(+), 2 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-max17042-329bcaf15687

Best regards,
--  
Erik Peterson <emcp@enser.io>


