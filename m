Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797560650;
	b=JT0oEWqtvThZXAHzbmaiL39otsYRtsTyRz2aVmCbWg/+Saey7kH14xkWO8QaxL/l0i2y
	 WhKedmkhkg0Rxs9UzS2IvK3eNZDIkDmWPS/Q9uSVJkewKdCe5hcvVjxqlWIVhOoobKxij
	 SStr7CebPRZ5h2RwiYLzXDrEmHD+UjzRUjgrD16PFjN6869wx5sv58qj+tGIxTyDMEv7w
	 /CnUh6OVQJ4TAFLM40MuVIUgP4YeArRrM7oHpNiP5RbDcNUHQguJX9oj9YyUHjqvWU6bx
	 P1z/AEROVM9/h5qRB141r5eT1CuXIyI4SOpZ7Hkzg8Ck2jUEeiZEb3Oq+N35WOneUPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560650;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nqrBhpQTKgg+hbD6ZBgJnxwknJK5KrcyZknZRnzxJNQ=;
	b=fC2Ozu/eOeOzscCwLqYvZVmOrrZtwLITv41zNkT45cc12q1g3jaBEZsUNGK6O6Thh13w
	 i0ntMNuoeAq+1QMwNL7qdYP1it2xNgLwh8ZUjcV9YW9Fabz0NwbF94UKKsMv50uSaMz6X
	 eJ05MR800lFRUyZpFNOWeC1lUpCE6Jg7MIDgwgizVdcupxlhj11rrifdD5MEjr/HDFShF
	 PejCV8VPrJgmmgVJHGFpmO0mmriV+pOrKkpqGMI9yknKKfpc6C/R3d4Q2fnLAOCYE0K1G
	 PMZb/qQVK/+A+GyuH6V7nS0O7/gxGmoD+MCLSucfT3F3SvZ4oXoVlXka6UmkAKHHaAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ejn2zV/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1007F606A31D;
	Fri, 18 Dec 2026 02:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejn2zV/f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797560649;
	b=MUAPuR1Wee+ZuOlpO0lSOfxXZ6Tu6Q37XP4l7HijlHoAI0xCqozOY7XYG5i9Ydmi5ahB
	 U8Co7RJe/bG8iZV06hOvldTT9BMaamf+Nm6dKfCBaRMEt6M/fTkb+PL0fJMIV/+Se9EyZ
	 jEG250CMflsRSykqYsFTyleD62ywDe2DJVD6UAvEBS+n8akfX1Ae8+3HLABHx32jBwlIJ
	 mp/m0mNQaaaxbJ9qivrzVLm1BMFeN8A1VwN4Ad87JmeW5U4JrjF1T+XzTIKwni1lS9/PU
	 ixKXwbagHgMePa/4J+idJ4Gt1aDjuP+zqLE17NFeNGMB1NVyW25ZVmYAnU+7zXsfyGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797560649;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nqrBhpQTKgg+hbD6ZBgJnxwknJK5KrcyZknZRnzxJNQ=;
	b=WirbARWdMKNfYwh4O724PafL3ydHcmsLP937UmUzjYTAL8gv1Ysm1ca2+WEPb0Nzwupi
	 4qFCPhwsPS7R225oFeUblqwQxfHMLXO18La42KUKD+Wfv91apuXjcr7DFw9Bis0yr9R6c
	 k4X2jbQXQYL2vpNu1GlXr/xv+i9jwYBeEIjpZyu+o4wxMHlYn6exFxB91e/wvphSLnopO
	 UuIdTCIPMnXZ0piMjPT4EDIfVyi+IOYM+uGWIgytiE+Hv3eZ/77vFl4fnYm1KHiJLQaCQ
	 SiTWzlHIdEqbsdM3kavGo8XPvzexztqg4RfZz2QHH6AJu0DK5Kc1mi3CKkG8RzPiKng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F007B1F000DA;
	Fri, 18 Dec 2026 02:24:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560649;
	bh=nqrBhpQTKgg+hbD6ZBgJnxwknJK5KrcyZknZRnzxJNQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ejn2zV/fcK0Oo5j7zEdjVHNR831QVapL0RJtL7C0+VUU8pYmO3+ANR/UpIj3JriUE
	 uk7f4IflmSUsQarEUKXtDaQ7ROCyH4KCqke5a1ydreZknBN43w9tyl2wInHFRYfeXX
	 kTRva2BaI9Ra8teyUGSNnrJpqVZ1Mx0dPceonaLcl4GU099IYpU+L9BZ/oCoNowHei
	 MhE3wU8x7W96YyMFcK4zfLouIIEbKI/598LV6uHwWsA/X2tSKgoNEWVLqnM7ezDZ4v
	 IEaskVI/72PCnVOP4KCNaA9wRgy7TO7iS+UaBkTc4FPDwIiX99DuPi6jbJ3labtSMX
	 OrAoqtML9iF3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4CFD64229E;
	Fri, 18 Dec 2026 02:24:08 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v6 0/2] thermal: Add support A9
Date: Fri, 18 Dec 2026 02:24:03 +0000
Message-Id: <20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAEOZJGsC/2XPTWrDMBCG4asEraui0Vh/XfUepQtZGsWCOA5yM
 C3Bd68cCrHw8hM8L6MHm6lkmtnH6cEKLXnO07UO/XZiYfDXM/Ec62ZSSC2MQO4dvw9URn/hSct
 ASZN3kFgFt0Ip/zxjX991D3m+T+X32V5ge/3PoNhnFuCCR2N1RBN6r+ynHy/TOYf3MI1sCy3yh
 S1Ag2XFJsaA2AP0zh8x7rBsMVYsyPg+oeuA8Ii7PVYN7razbQrOKheSlEesXthB+2dVsXUyGme
 NRIIWr+v6ByFVAO+aAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797560646; l=2031;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=+HSJhHa2aVwWXo47QinlqCftWpNQtRNcMR6ZdU4YJoQ=;
 b=Klei/ymjvJReHA4d1kdNr3Mrh22psJWs8qFyX0uCm5R4kaNdHgL9afW3R60UfOVfBKdLhu3/0
 OEswzSkxvRxBJ+G4NIg4NgQhbdegm/pb6tVb1yOCAM3WmYp/Rl8VO2b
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
      dt-bindings: thermal: amlogic: Add A9 thermal bindings
      thermal: amlogic: Add support for A9 thermal controller

 .../bindings/thermal/amlogic,thermal.yaml          |  5 +-
 drivers/thermal/amlogic_thermal.c                  | 87 ++++++++++++++++++++++
 2 files changed, 91 insertions(+), 1 deletion(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20260703-a9-thermal-f62cef6ea91f

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


