Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627569;
	b=D19bbiuHcupu3WSSDTzqyIUqIEelOEce8eADRuyFOTsovgVbrX/h+ZkrFJuw5GD2gdvu
	 eq8CN0d3Ts4fZjzlko71t+JgZ1Sx+Uz8tjilDdEJvG8eBPQaRUK9OcIdscjA+P6de8y98
	 NrSa636xILzmxIyh85XLAyO3oUunjy4XrDdsxgABBLbQT4BCznVClXaxTFyyk2BOe84+K
	 USJCx4k/VFdNoxCiSDIECiSRpewPTi9NHAF2TfIZcxkFVXX+MAnJQ/lmlv7BCBNnZmjoL
	 n64Tif4qi6lcvimNa4MadnObP2K/jgcYQjoApXUs+Mm19jdGe/3PbSeyyzK/r0mXEUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=cNHw3Lig1VgZdMOVeM2VSyWgmVTsdBe21KyBaCeGItY=;
	b=w3EZBnVIK27Z8wuCg9piskA4McGjnhhZVfWtQfPq3yFuQYS25pN74OTVygdNpz1Wqaw+
	 6+oyGdfI2tqaX4QbiaIglqIjlMs4ImDazZ1XPhdzynLrBzVxSSOV2TMEEfaz5rPBAJEa6
	 boZUnvX+hj/AuyhcLroPOmXudPl273nGuajVN1/g6vFgtfeU5jC6JaLTnWsUgbpOCyFHv
	 vuNMRDHaLXxckHPOVqoXLBRvCqGrj9p82euC1sFstp3uEH1gykUlj4NLXgzk+AiirtKPk
	 5CBHhYSfQCq5SpsrwZ63EgYp9t8NQdAonhg0bVoG4Bwonsh84DBgFFlqQnxEpeY51DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fLZ0MBsT;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557CE606A31F
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 10:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fLZ0MBsT
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so9323152a12.0
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 02:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627568; x=1799232368; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cNHw3Lig1VgZdMOVeM2VSyWgmVTsdBe21KyBaCeGItY=;
        b=fLZ0MBsTqK/eQ4GKC5Yti0u9nVHB7UmAmRXL8zdqHzK9TDbk9WkcEspn7YE+ja6P+g
         MToACiXy2j7QEOJr9d2DWuz5w8F+xsEWzCWP7FkRJi4Zi3rFOaiOkGoENhKTWy87J8/L
         YVs2qwkDfJRsmWThgB4usgazxcZrhvWbnl4zEl5qzzyy2W1N1OvzMjFL//UeYcVeZpuC
         cpv2CGAcg54gl9Z+CFY6aqDAz1IrDbBLiyIClfaWniePCYg8a8OP5JH95dnhOvFM1rIO
         mwuf3oqcBC7O0ZuaG/NoPuXbZOwWzYW58J4SM8vvhclQC9LuVISgaUb70I+SHTlY/X5z
         SJgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627568; x=1799232368;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cNHw3Lig1VgZdMOVeM2VSyWgmVTsdBe21KyBaCeGItY=;
        b=M/lZGBZ/k7KQ6qs1I/E0DzF/bIdUcxivq8XCQNpfA22Qc+AUQEp/uY8djmyN0cBTyr
         ReVFvyweClI/aXJxTE1JkLc4WB5X+ZV8hFbIGjz9464J+672qwlT6J7msIStM/hjwC08
         UrlNnx1OuxmnqjzgdwefXSLnY60lTRYyLNMN3Cc9+JGt8nLO1KvT9sgD75KGc+AGgQqV
         /8xiIvbph9v6Cyd5U8CtAia6xPf0pjqdcP95FKoi8ay1CKgZEIxQp9QXnDwC78BYMhDM
         xWNKmaxIOxOoBqJ2sBT34I/+9mNOBtdk3Yv6Sr/vEC8LVxo2UrW3duUyvv7bpkE+TrLf
         3qiA==
X-Forwarded-Encrypted: i=1; AL+hErGhRc/bYvBn8fJumXNbe2J97wBm8XtWq0C/vRsXcJ4ZSI8KqrpXWQ9i+joygt0BNdLBmXu8/SqgIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEywU3l4Vnv5WTXWl+2YuHIbjC/BglVei9Nefk3HC7tt2OzmWaP
	GxhSD60/Ot4+UM8UQJiWQVBTJagGZw374eUVMqU8YO0PeAslmgFAXDspmcAHaL+ZBys=
X-Gm-Gg: AZFdTZeMsVc8rNmwLD/qfxmUfqrt2esFheK6ZmzUVeSZvBR1UDmuQ3NgfW1TizOOmBS
	JarGXS6OntRVpLqunuTxV8N7kjdfgauWcnml8S+iEH16B+GfB0QoyJs4Y+z5/PLXhb0WDK3sFlX
	IqyQ27oBpZWnBCnyUNHJLHfGV4MwTtbIFuJ//DFxeatUy4SLX/3DPdkG7aGf3VXgG2an+n9BvUb
	G8uLFFC3E6uzmiOryojP6tGMDuG+TBi5676r0WD3UOorohan/Fzty9JTq41G/lrPXsd+gKyHC0K
	KznmnnotnRHV+U7FK6yCKq7FKW1ObrAQiiJe7B7qKomY4kAD+xOh15vc0CQz9vp01SrkX6OjJmR
	i0zUiv4zOcXG6rAwqyIIdamnxUx/owCmDwfs80iCrv8eN6tw0VggbT2tOiCPRDYUMu6PgHn5qTB
	lasIpuKydjyMvqn9kax6VpicPVvPHbIcxqxrdJBMgIOpBUUYF9Oy8z9zM8bbq9mYMYpIQNZZ/8v
	D2h9hPXqMg36VZqhtNCk+hO3o4BfF+jkOgVrfkIzRv/U7gMxkTQildb2rSM8vI5i8I9R2OwOaI6
	Fx7UrjgzBuPxv6MfJomdbPccIHLqqlR1f5huqV+48YSiJZ5VCpFuT6Om2lbC1xnqi5y+3d+Suog
	CR16n0OQwbn/3UZNXzXga0gFPDxMVsdBTwM/rXsU=
X-Received: by 2002:a05:6402:2750:b0:6d4:8a7d:ab6f with SMTP id 4fb4d7f45d1cf-6d48a7dad02mr10158415a12.26.1798627567752;
        Wed, 30 Dec 2026 02:46:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v10 0/9] pmdomain: samsung: add support for Google GS101
Date: Wed, 30 Dec 2026 10:46:01 +0000
Message-Id: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAOngNGsC/2XPS2oDMQwG4KsErztFkh8ad9V7lC780CSGkgkzZ
 WgJuXudQBoHbwwS/n5JZ7XKUmRVb7uzWmQra5mPtUB42al0CMe9DCXXhiIgiwA47Fes7ykP2eT
 kOTOE0aj6/bTIVH5uWR+ftT6U9Xtefm/RG1679xD3CNlwgGGCFCEBSuD4/lWOYZlf52Wvrikbt
 dI3kqrUkwkuRwqT9p3UjcR2pq6Sowb2rL0T7qS5SwdIYyNNlSkKx2yDAQedtA9JYBtpq5Qsxqc
 cLQfXSfeQ+km6KscUvdUJA5PuJLeyvZOrBD1xYu9sDLaTYyOxvXOskgxa0sZBxP5O/y+RqJ3pr
 9tSkExOtFh6kpfL5Q8+q54rcgIAAA==
X-Change-ID: 20251001-gs101-pd-d4dc97d70a84
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

Hi,

This series adds support for the power domains on Google GS101.

There are a few differences compared to SoCs already supported by this
driver:
* direct MMIO register access via plain ioremap() / readl() / writel()
  does not necessarily work (on GS101, PMU register writes require Arm
  SMCCC calls). Instead, the regmap created by the PMU driver must be
  used.
* DTZPC: an SMC call needs to be made before and after power domain
  off/on, to inform the EL3 firmware of the request.
* power domains can be fed by a regulator rail and therefore regulator
  control is implemented.

Merge plan:
The SoC-level DT bindings (google,gs101-dtzpc and google,gs101-pmu)
have been split into the companion series "dt-bindings: soc: google:
add GS101 DTZPC and PMU power-domain bindings" [1] for the Samsung SoC
tree, while this series contains only the pmdomain binding and driver
changes. Both series can be merged independently in any order without
an immutable branch. Applying only this series introduces no build or
dt_binding_check warnings and leaves existing GS101 behavior unchanged.
Only the follow-up GS101 DTS update adding the DTZPC and power-domain
nodes depends on both series having landed.

[1] https://lore.kernel.org/r/20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org

Tested on Pixel 6 (oriole) with draft GS101 DTZPC and power-domain DTS
at v9 and v10: all 21 domains probe, hsi1/hsi2 are marked always-on via
EL3 -ENOENT, 16 unused domains power off cleanly, and power-off timeout
rollback was verified on eh and mfc. Runtime domain-supply switching
(including -EPROBE_DEFER on S2MPG10 ldo31m) and unbind/rebind teardown
across powered-on, powered-off, and subdomain domains were also verified
on oriole. Note that the power-on and power-off failure rollback in
patch 7 also applies to failure paths on existing exynos4210-pd and
exynos5433-pd domains.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v10:
- collect Krzysztof's Reviewed-by / Acked-by tags
- move "pmdomain: samsung: use dev_err() instead of pr_err()" before
  "pmdomain: samsung: convert to using regmap" so the regmap patch uses
  dev_err() directly (Krzysztof)
- patch 8: drop custom supply_enabled tracking in favor of standard
  reference-counted regulator_enable() / regulator_disable() handling
  (Krzysztof), keep supply untouched when exynos_pd_power_off() finds
  hardware already off, release supply with a warning if power-on
  rollback fails to restore off, and check
  pd->pd.status == GENPD_STATE_ON on remove
- Link to v9: https://patch.msgid.link/20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org

Changes in v9:
- split SoC bindings (google,gs101-dtzpc, google,gs101-pmu) into a
  separate series for the Samsung SoC tree (Krzysztof)
- rebase onto linux-next (incorporating devm_kzalloc_obj, of_node_put,
  and pm_genpd_remove probe error path fixes)
- update Ulf's email address to ulfh@kernel.org
- collect Peter's Reviewed-by from v7 on patches 1, 3, and 5
- drop Marek's Tested-by on patches 2 and 6/9 and Peter's Reviewed-by
  on patches 2, 6, 7, 8, and 9 due to substantial changes
- split parent-PMU regmap support (patch 6) from the google,gs101-pd
  match entry (patch 9) so google,gs101-pd is only exposed after
  remove, parent regmap, DTZPC SMC, and domain-supply are all in place
- patch 1: clarify samsung,dtzpc in hardware/firmware terms (Krzysztof)
  and split google,gs101-pd into its own example block
- patch 2: fix PTR_ERR(pd->regmap) typo (Krzysztof), avoid reading
  reg_config.reg_stride inside its own initializer, drop silent
  dev_err_ptr_probe() for -ENOMEM, fix unsigned timeout underflow and
  off-by-one, break early on regmap_read() errors, guard resource_size()
  against underflow and clamp max_register against 64-bit truncation,
  include <linux/ioport.h>, and document why
  regmap_read_poll_timeout{,_atomic}() and readx_poll_timeout_atomic()
  are avoided (Marek, Ulf: regmap_read() can sleep on non-fast_io
  regmaps and readx_poll_timeout_atomic() cannot inspect regmap_read()'s
  error return)
- patch 4: new patch implementing a platform driver remove callback so
  unbinding a parent (such as exynos-pmu) tears down runtime PM,
  subdomain links, OF provider, and genpd cleanly
- patch 6: select MFD_SYSCON, validate parent platform device, and check
  resource containment and u32 offset range
- patch 7: read power status before probing DTZPC SMC and before
  EXYNOS_GET_IN_PD_DOWN in exynos_pd_power_off() so powered-off domains
  are not poked or marked ALWAYS_ON, handle SMCCC_RET_NOT_SUPPORTED and
  positive SMC return values, document the 32-bit EL3 errno truncation
  and HWACG DTZPC PCLK handling, verify 32-bit room at smc_offset in
  the DTZPC resource, log unexpected probe SMC errors, split power-on
  and power-off paths around exynos_pd_set_power(), and restore
  hardware state before EL3 rollback on failure (including failure
  paths on existing exynos4210-pd and exynos5433-pd domains)
- patch 8: parse the DTZPC resource before enabling domain-supply and
  enable domain-supply before the probe SMC when the domain is already
  on at boot to balance regulator enable/disable, still drop an active
  supply vote when exynos_pd_power_off() finds hardware already off,
  keep supply enabled if power-on rollback fails to restore off, power
  off non-always-on domains before releasing their supply on remove,
  and log regulator enable/disable errors
- patch 9: wire up gs101_cfg and the google,gs101-pd match entry once
  all prerequisite infrastructure is in place
- Link to v8: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org

Changes in v8:
- correct use of ranges (patches 4 && 7) (Rob)
- add missing \n in some of the new log messages (patches 5 && 10)
- Link to v7: https://lore.kernel.org/r/20260306-gs101-pd-v7-0-03f7c7965ba5@linaro.org

Changes in v7:
- really be consistent with quoting (Krzysztof, patch 4)
- drop invalid tested-by tag (Krzysztof, patch 3 & 4)
- Link to v6: https://lore.kernel.org/r/20260305-gs101-pd-v6-0-8cb953c1a723@linaro.org

Changes in v6:
- collect tags
- patch 4: update commit message footer to clarify that while
  old/existing DT are now incomplete, they'll be updated once binding
  is accepted.
- Link to v5: https://lore.kernel.org/r/20260205-gs101-pd-v5-0-ede49cdb57a6@linaro.org

Changes in v5:
- add domain-supply to binding (patch 2)
- Link to v4: https://lore.kernel.org/r/20260128-gs101-pd-v4-0-cbe7bd5a4060@linaro.org

Changes in v4:
- drop unneeded or already merged patches
- drop patch "pmdomain: samsung: convert to regmap_read_poll_timeout()"
  as Marek reported issues on some platforms
- rebase
- DTZPC related changes
- Link to v3: https://lore.kernel.org/r/20251016-gs101-pd-v3-0-7b30797396e7@linaro.org

Changes in v3:
- use additionalProperties, not unevaluatedProperties in patch 2
- fix path in $id in patch 2 (Rob)
- drop comment around 'select' in patch 2 (Rob)
- collect tags
- Link to v2: https://lore.kernel.org/r/20251009-gs101-pd-v2-0-3f4a6db2af39@linaro.org

Changes in v2:
- Krzysztof:
  - move google,gs101-pmu binding into separate file
  - mark devm_kstrdup_const() patch as fix
  - use bool for need_early_sync_state
  - merge patches 8 and 10 from v1 series into one patch
- collect tags
- Link to v1: https://lore.kernel.org/r/20251006-gs101-pd-v1-0-f0cb0c01ea7b@linaro.org

---
André Draszik (9):
      dt-bindings: power: samsung: add google,gs101-pd
      pmdomain: samsung: use dev_err() instead of pr_err()
      pmdomain: samsung: convert to using regmap
      pmdomain: samsung: don't hard-code offset for registers to 0 and 4
      pmdomain: samsung: implement remove callback
      pmdomain: samsung: allow obtaining regmap from parent PMU
      pmdomain: samsung: implement SMC to save / restore TZ config
      pmdomain: samsung: implement domain-supply regulator
      pmdomain: samsung: add support for google,gs101-pd

 .../devicetree/bindings/power/pd-samsung.yaml      |  37 +-
 drivers/pmdomain/samsung/Kconfig                   |   2 +
 drivers/pmdomain/samsung/exynos-pm-domains.c       | 464 +++++++++++++++++++--
 3 files changed, 463 insertions(+), 40 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20251001-gs101-pd-d4dc97d70a84

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

