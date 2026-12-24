Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082933;
	b=tKPSCTa7EdjmhccU7Kt7wkt0QrSwMbwOiet1u6igu/5KpSHcBE0zvhWmZx5YEexIVP48
	 qwvI8MnB5y2K47KrubIddZumhMKXXTpWu9WdwWdpicT/3YIi5zJUDUV673JU0uYr84BFx
	 KY0lpSlmnIf6HmwsLXTtzkyHvMFmoAiB34ag2Bq6eXSKS4Tvy8r6z0DGvX5taFqz9pR88
	 h/5Gvl/n/PinmWxUXECT9sv5Rh3vQ3/35q6C7f9c4QL9doc0xko1hUbETMsnBZtrhvyUp
	 iFSeDTaHesfWGrT+bTARjSMYRXlJEbf6ZOJ4D5SAENPLSIV6jIEPtzrz0L22oYRgu7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082933;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=bgZFTRjmIxrxSrIR1WIDheD3npjnIlYTdKiZoO3eyTM=;
	b=lXhfEs+R/ZEYAttHQ10rR9PsGYlpReR/lXs9oWvbLX/tfjxz6iQY1FisAyE82WQIqeQu
	 LRf/IhFYUAUZ+fN4co/4nSDKKbgOsUPLdaYZ0fc1OpwCGjCWWg/Cikd4HRhO2RsQvhMRp
	 QLGL+ycMC4nvIsoPYLOzobdhxLiN+EEstMmbIib9jNn3fjxvLUjJf82nzR2XS2AnYuVfv
	 Vdlcc+wF5kzqPJR52YqiSKpsxUIzmn5yxdu4UbQ60SRMmn5Gok0te7l57CM4Rh4l6CA2n
	 sznk54BPMZO1XMhKQ+pElGrVtqNSF6K4dtIcbjKjqQajqP6TrzyX7s2McTzCXclLpWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MU/9W8Xk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CC7606A33B;
	Thu, 24 Dec 2026 03:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU/9W8Xk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082933;
	b=pZ5Ly91gwYUiAgQOnDDZcKfXGR66Fr1m4Yw9dsO4c5cH1GNPZONreY9pDVqOrk0K4kLd
	 KVv0vXR+Acetw3cMRQynkvfp3L0tvVAZ5QdNkgXSliMM5LgnyRnSLAGUabbhGfAMIXlbD
	 zdnuqf36jeeNzOlbUOpqFCpA18tf5mgK5bsMDiTLDZl0RSw4IS7qXh7n9s8jaIlT1SGbT
	 txIfdTZ8TXZLfwGXZOSXMqJHB02VOHMnZFXUWSKt4quYpYFQYU2z8Y5eEW/mrWIwq5/3F
	 3EOm1Iplfs8Yl0hbb7ko2R/59/KyVbahlVcNFK7SVh2X3dqUrMAlclQPVchNCn55kCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082933;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bgZFTRjmIxrxSrIR1WIDheD3npjnIlYTdKiZoO3eyTM=;
	b=BeeKFfmG94CzJ++mrGzygQuv2fFllF4r77/vzETEmoQC2on25Sjz+N/tLwdxqu4rpPik
	 StYT/BuaVai6JefLjS7JuklrNov2J17SBR/SjCKRB/XbEqq83Z1icjcVcPh44qxUrXREE
	 AUVOepuJE0InsZ3/t72T97b70UllajyjDTteT+yrdqaz7vLVoFYYqmarx+lJDI/SLLko7
	 RHMOqORxESOWyVVzVxpqnhI2dLX8RDWGXErOMHxZsVL69qw4M0PaBWeUUESp36i4Mo/vB
	 OMpJCybGGF+vU3THWnNSC4ovoQjQp+XiS3rl9/Ff63yPimN21PucAMS0RIS0iSdQ9Xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA6791F000D9;
	Thu, 24 Dec 2026 03:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082932;
	bh=bgZFTRjmIxrxSrIR1WIDheD3npjnIlYTdKiZoO3eyTM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MU/9W8Xk3+vMVUtFv90uqBNnDeGnUYaOZhmNBcHlSexEWdhp/xrHHYTo5fWTxmE16
	 DLubUOVaQGcgRpcPM+AYD/hPKsL5poJv3r2KcaSRT5w/2oXakfekGMUzZQOTgFC3hw
	 mH4OeNh/hgL0uyUdpqQ4LUo5ryDwwjCmYqDkxCg8KrKzuu9RE50z6NF1jxZXpRDn7L
	 lf3F9pz/SOBlXFd9WVSeCmNNdwVPOg9xeK9oHDpGMDfq+Jn3oPw4GCjl4RpqYisJzl
	 RIFKjV5k38pA7PN0O1w0IRKQMmZ6yLmJevqTTa7viat26oxQe+xzBaouVUSYKx7B2A
	 dB8cGeKgBmxLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4CEA6572FC;
	Thu, 24 Dec 2026 03:28:51 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Subject: [PATCH v2 0/6] power: supply: max17042_battery: Fixes seen on the
 MAX77705 gauge
Date: Thu, 24 Dec 2026 03:28:48 +0000
Message-Id: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WPwQ6CMAyGX8X0bJVVGODJ9zActllkJg6zIcEQ3
 t0N4sHj1/792s4Q2FsOcN7N4Hm0wfYuAu13YDrl7oz2FhkoIylIVKhzfKpJlFlOeKJaG9WKQlY
 lxImX59ZOq+3abBze+sFmSIqU0Cowaq+c6VIp4dHxNODmJ5FCnQ1D7z/rTaNIMvi1/9aPAjOsM
 8VSKJLGFBd28Z2D7aFZluUL2Zxfu9wAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082930; l=3450;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=Hkae2eGKvX7bafD0P1P/HI1v1r9zzAqSch4LNT5p7ZM=;
 b=yojUn19n9UdTLUUhh4yC1VYYK3IrBeHkZJ0agLbpU4otzWdBMGA8166W+gKQqlb58nEhc15ca
 jWeglOo83i/A+G5d6uOQpHL47AsHGBDVXpSz3/C4Rz276s1mfhrmREY
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io

These patches fix four things in max17042_battery, found with the
MAX77705 fuel gauge of a Samsung Galaxy Tab S7+ (SM8250), which the
driver serves as a MAX17047, and keep the gauge's own temperature in
step with an external thermistor:

 - Patch 1: a gauge cell without an interrupt logged two errors at probe
   and passed -ENXIO on as its IRQ.
 - Patch 2: cycle_count was reported in percent of a cycle, 100 times
   too high.
 - Patch 3: the Age register, the gauge's own health estimate, is now
   state_of_health.
 - Patches 4 and 5: a board that wires the battery thermistor to an ADC
   instead of the gauge can name that io-channel, and the driver reads
   the temperature from it.
 - Patch 6 (new): when CONFIG.TEX is set, the driver also writes that
   temperature to the gauge, so the gauge's alerts and its own model use
   it.

Tested on the Tab S7+ (next-20261218 kernel; this series' driver loaded
as a module, v1's as the control):

 - No IRQ errors at probe.
 - Cycles 0x0359 reads as cycle_count 8, Age 0x5c17 as state_of_health 92.
 - With v1 the gauge's Temp register stayed at 20.6 C while the
   thermistor read 19.0 C. With this series it matches the thermistor
   within 0.1 C: every 20 s, through six minutes of CPU load, and after
   s2idle (a value forced to 30 C before suspend read 19.7 C right after
   resume).
 - temp_alert_max at 20 C: v1 raised the gauge's Tmx alert from the
   stale 20.6 C; this series does not, and raises it at 18 C.
 - With CONFIG_IIO=n the driver builds and links; v1 did not.

Not tested: gauges other than the MAX77705, and a gauge with an
interrupt (the S7+ cell has none).

---
Changes in v2:
- Patch 1: only -ENXIO means "no interrupt"; any other error fails the
  probe. Fixes: tag. (André)
- Patch 2: Fixes: tag; the MAX77759 counts the same way. (André, Sashiko)
- Patch 3: state_of_health is clamped to 100 and is not exposed on gauges
  without current sensing. (André, Sashiko)
- Patch 4: io-channel-names is required with io-channels. (Sashiko, Conor)
- Patch 5: the io-channel code is built only with CONFIG_IIO, which fixes
  the link failure the kernel test robot reported. The TEX limitation is
  stated in the log. (kernel test robot, Sashiko, André)
- Patch 6 is new: write the temperature to the gauge at probe, on resume,
  on each read and every 20 s. (André)
- Dropped the AI-assistance paragraph. (Conor)
- Link to v1: https://lore.kernel.org/r/20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io

---
Erik Peterson (6):
      power: supply: max17042_battery: Treat a missing platform IRQ as no IRQ
      power: supply: max17042_battery: Report cycle_count in full cycles
      power: supply: max17042_battery: Report the Age register as state_of_health
      dt-bindings: power: supply: max17042: Add a temperature io-channel
      power: supply: max17042_battery: Read the temperature from an io-channel
      power: supply: max17042_battery: Write the io-channel temperature to the gauge

 .../bindings/power/supply/maxim,max17042.yaml      | 12 +++
 drivers/power/supply/Kconfig                       |  1 +
 drivers/power/supply/max17042_battery.c            | 92 +++++++++++++++++++++-
 3 files changed, 101 insertions(+), 4 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261218-b4-max17042-329bcaf15687

Best regards,
--  
Erik Peterson <emcp@enser.io>


