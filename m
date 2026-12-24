Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798094421;
	b=iJWtmQJtmgOR55DrthX9mK54jOR6FlWQ1kX2AFRdMijsRUMFmY+30fwYAKnpzDgZ9qOF
	 FoOxcKEvnSZOBBkJKomWWJd7v3T4JFwZvQhfsUIPjC1+j434kSkzkQdaccK56N5FJgByp
	 +nfVdL1fIKeTC6E37UkRCWwBcN0yHrqrvzFruZrSqOnT++ldG0A2te4GcLNPZBwzyKwtV
	 wx9YBjWMBFUDd47lqtuOu4iNTqbiHJtthEzm1bsZzGx2Eh3e5t5hkFmUIpNVDeaFx7MmP
	 xLb5aw+Nt9qfHn+3bqao1Ceramc9JT+BmtPSF1e0QbvCq7AUfZ9tLfG4oV3ByJpBsYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094421;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0iFhnZBESgbW8sslJzTlw3oEKqwvB3ogSwR1oElR0CM=;
	b=JL0pkpiP5j5EEXwAZ5mD811syv+rmkvxldJlTB28VNpqobkq46IBgjjnLYac9ZvYjT+c
	 zyuWjG8XH0FC0QLH2EtpizhyDyNHlOwjkyTzqteblgpn5bgjjlGfTVKB2dLhsn2SHfGtU
	 C9jkvW30185yw+2+HMzTeMu1K52lLVUQ/uBtHey3WMXd6EHNE6+BZAclmlKmGoAb7lDW8
	 y446aVmc8KR+v1NmRNDx6Kocepxrl8rRnbP+QsUatU39irz2IGSZzRamaf3g5xTZ3Ykng
	 2iBcHShi/wn+pyEz8PEXw16Hbknx3IpZbl07ZmTfg18exnerNng86jeSt0URVHzRfgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byxiUh8y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07704606A31F;
	Thu, 24 Dec 2026 06:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byxiUh8y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798094420;
	b=NVot//uNs6+AISjyWplnjXfIKcPmBkv8A8vDXUVMRh6exSaWUQ//uohBB66Arr2aXlAY
	 z+Gt6pR+Df5HMOffd7J1wkEslKzzgeyNLL9ldOiWXUEOSuLYZX3lEi79ATrQv7XWirY0S
	 9slKqo8ZMFaG5TlX1xeAHNPmYt6Ilf7USYW0RJMr7EvrvU4VMittfXt4bZJAPFdfdW4b8
	 kkY832cYxyYTMeZ45oJILL/6kmfuSswne2YC60H/vlRVCKjbpOPd2nr4Dz8215RZ9hF1Y
	 kzFosvAKPa/wzo9ELh+UNb2El5QMemcxoIfB1iQFE4eNQnY3atGHDE2mRj90pgJ8W4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798094420;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0iFhnZBESgbW8sslJzTlw3oEKqwvB3ogSwR1oElR0CM=;
	b=r551RHqNfKOlZQojsP9ulN93lYvQSO02R0vKUsQJivz4n2iQY5jHVOW2jxVpvi5cJn2p
	 ve5I/20pGI8HhSjfBc3dFDxRgxCYJzo52Y6tvc6ifs9lSu1c6YoSbnBqbnxKTl48wKM9/
	 mscpKRlKXFXeuyhrs6JT+JR2THN93RhTHFqx8E+Erx323cbXMULBaK1bLR0zwOHEGyFsz
	 s6wGLmt33oaK0VmQ7dxX/6GN8Y68dqyii9VcLML5wGSN2XnuISb6d+/W8C/ShZ27I4J+o
	 IRR202IQzuecvRckJwM8SPFvs32I8DavnOtpEIbqWXWCsGSGxNZDFuGq1JYxGOIUp4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14D881F000D9;
	Thu, 24 Dec 2026 06:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798094420;
	bh=0iFhnZBESgbW8sslJzTlw3oEKqwvB3ogSwR1oElR0CM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=byxiUh8yLEifklUgG1cuhphbE1gohXGRHNUzXv7mWlvnyWcn5DWHdL3gvb/k02M3e
	 tZlRnoiAt0FAhJ2XebhNlhIXUJqypZ0PeL5lp4kvaeEKU/R7vj5MV9LI25yHfDnZC9
	 tLRz4KEjlUxM0BR+9cRaNQOlMM7AWO4Nf8nU+jxqmbAU2/eZO8R2ilMO1jDjPce9fO
	 cGb6SSUUhoZCkP6y2zf7RPp6uVqtm8sa5/7JDOUQkhI2Lp+juvnZ41KJYjsvcCnzUT
	 pX/2BeGvUoelp+XJb9FJkP9y92RY3vJJaBYH6BsACZ2UElhgrjLzjTpC1skoJd3Kju
	 JHPGUKiyVA81w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D60A573B5;
	Thu, 24 Dec 2026 06:40:19 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v8 0/2] thermal: Add support A9
Date: Thu, 24 Dec 2026 06:40:04 +0000
Message-Id: <20261224-a9-thermal-v8-0-a29f54d8c6b9@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAEW+LGsC/2XRTWrDMBAF4KsEreuiGVl/XfUepQt5NIoFcVzsY
 FqC7145lMbCyzfwPTSju5h5yjyLt9NdTLzkOY/XEtzLSVAfrmducixZoEQjrVRN8M2t52kIlyY
 ZJE6Gg4ckCviaOOXvR9nHZ8l9nm/j9PPoXmCb/tUoua9ZoJFNtM5EZakL2r2H4TKeM73SOIita
 MEndgAVxoJtjKRUB9D5cMRqh7HGqmDJNnRJ+RZYHXG7x7rC7fZsl8g77SkhHrF+Yg/1zrpg5zF
 a7ywqhiM2/xgQXIXNtjNb5w2nZMgesd1hrD5tsQWTpEDl0kqTr/G6rr8GsSyvFAIAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798094415; l=2641;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=VovljA2FZd3/eokOi5awY1/XiVJzKVS65Ug4qebqkDg=;
 b=JihN0DuPtxreHL3cIPRFnJnPde3OmMRP2F5693oXzqG3IbVIv2PrHbDFphDHAxT8n1CRhfvo0
 a1OJscvV9VlDtGn0+VPhuod/0VBTaVCI/nxviIunIH9zpZSHRehsr4R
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
Changes in v8:
- Clamp negative and out-of-range temperature codes before applying bit masking, and use reset_temp to check reset configuration.
- Link to v7: https://lore.kernel.org/r/20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com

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
 drivers/thermal/amlogic_thermal.c                  | 94 ++++++++++++++++++++++
 2 files changed, 98 insertions(+), 1 deletion(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20260703-a9-thermal-f62cef6ea91f

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>


