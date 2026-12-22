Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942666;
	b=ouNs1wBKRCwYqw2Kp+LMKEMu4hAj9tRMVvnpOsTnK6v6kI6MPVnlnt79zD9jY1C6qFkj
	 L6o6EtbTWDEWPTWqShJljVzfMBmScG8y0o43Mly/bwijRLsQ4YXTfpwpTEKoSyKObpP0g
	 QBm4j/wRw6D/qnZXaF3ECSUkBLPGlTmX/pkzLJRj6D22nqB+o7ZVH6jZLAXRc9pzQDuIl
	 rEfXi4Ob9hp4VCsMug/t2+R/Ijv0PsOQrlztO3YSH0f9pQQV7Yto84B8qx0qHCx7YxW7p
	 nA8tVNjLehVTmWH48jZbA3KmTDgWvnBJVzBM5KAFxVUsECG9Zd4YF4v8VvunZUFVc8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942666;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=D5Jsy8BNLQcLbiAh/9FtDyRq1FeqUKOi9OU4JG4+Ypc=;
	b=PhHtkDCPjxY4sfLLskNu7zfUTSKcRZm802kO1ZNFN245HeNjW8BtWqcNqG3+KX6yfadU
	 1pUjLD44Ay8IAkt/Crdt0UVV/OcDAysTJlELpUzuQQhkuAyvO1+DgHKmJjPWTRzl9H2za
	 mHRWsHkYZCZpuyrq9jg4u5yMrJ7yVMh+lllQV3DoVzMvQbiksYo1y1MBHRNks9k5+pYsO
	 qiO17avCZENPxg+/LM99d62kSo+TdeaQmGyhxXr2LTJlcuIZjE7I2b7wBXy6RV8kK6jYu
	 jg+NpIDD0xG19JrPq4QmzV7ZzVDmcBWsthElzh8WnUombSUptzxjkotF2SfxSkshz1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKX4A35H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B6A606A338;
	Tue, 22 Dec 2026 12:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKX4A35H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797942666;
	b=t7qb6zWbWc3788FxlUqJ5gzXQFp/te0jX3Xv/EJdYf8NGIFENygjb1rMFeIlXpxtibgY
	 VFKpmsaK1bfIDBlYcbEIiZJq+Xv5O6NeGE0ssDiwV5/Zvq8xrtXMinnkCuOrY6gay+nAJ
	 AjMrlOwjD42c7pjCR8SQgp0L4a+FmGeoPkDAF8YgYEAoH6Jey4qyxCmiNtBDwvg7fHkbf
	 Qt+Gfuji/WrqfxuAHNr+a5JFMOqC3NvJoO1624P1OhLeSEMofW1c1+O+xzN9OjP/6Bxy0
	 j3E1l4jl0fpoflcycosA6RVICfuFEo1Y53IwWeKH2bbnyPj+d6G2mdQGTzZCR/i0ATg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797942666;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=D5Jsy8BNLQcLbiAh/9FtDyRq1FeqUKOi9OU4JG4+Ypc=;
	b=vZS9D7fGOxgM7OqVoywuuPoHC7/5qaKNqeFelJuGp0fDaz0QnQzlCS2RrdiON0+9C4OC
	 4llve3ij6Bi03DYB+fMkJ1Cac4+/rsmWl0s1ck5ktg0n+5guM3EcCc4Ki9TcNcFLlpyOE
	 3BVm5AKcMzU90bi6wQIDsv7+GS7bChLhgwyAB8Fo+sojQFmgDRWp+JZW53z49/6493xB1
	 6O9iOSgGFFif+VOmIlejvJ3mk9D7tQ3nPmc1r1nNHVkDWVLV6B181Q8YPF37NJtsOHx0z
	 lB1ajmQ43Kiyc3Wq5T9iEmAssNP5emRTpALMnbFCrRJcWtxRFZuZUOzOUcHf/AWLM7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 101C81F000DA;
	Tue, 22 Dec 2026 12:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942666;
	bh=D5Jsy8BNLQcLbiAh/9FtDyRq1FeqUKOi9OU4JG4+Ypc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YKX4A35HQzlxcnDTBeVq5O3qsVjKOjbDHu5cZc02lBEmubhtEvSCIcqC642tYQ+/q
	 IfAAG+m93bnbGUDD/4HwOpezo5sIjLPBPPKxnb+T8Z4jeWU1x+C+vrZfvTFkU82QiB
	 bl2nvkXWO0EpgWgUamul3VK3bZaYcpkgry3Cj7KmWX+x7G9iO4BwmKEyVvXAulDnJy
	 6OLdV+BHmIsPBD+0M1Mvttc3p8qZojkYHyTQkhnPvVzPtizIxXPmLqcfiCPrgf6vkG
	 DekAx3zHlUB8D8yVQ2U1p+zQpGDfR04gCcYSpiu4xh48Tw307JFuDH1ieN+n7CBF0f
	 kfLCPqfqSeENw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 940BA56785;
	Tue, 22 Dec 2026 12:31:05 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Subject: [PATCH v4 0/3] opp: Add multi-clock support for cpufreq-dt
Date: Tue, 22 Dec 2026 20:30:57 +0800
Message-Id: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAIFtKmsC/2WNQQ6CMBBFr2K6tqZTChZX3sMYU4YBmgglrWk0h
 LtbcCHG5fuZ92ZigbylwE67iXmKNlg3JFD7HcPODC1xWydmUsgCIBPcjeMNnScOIrE6VqUqapb
 OR0+Nfa6pyzVxZ8PD+ddajrCsn4gU8I1E4MBRZagbAaLKm7Pp7661eEDXsyUT5UaFzf8oueBEQ
 jdKS4NS/avZVtUbNUtqTqhLNDlUyvyq8zy/ASFR4cEYAQAA
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797942663; l=3837;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=5rvoDFQwr/Q/dYTqoEC7nx6QkxvXqvPecUUSSRTag1Q=;
 b=rMf7+xQCJREvGjCRh0d4iOrVnQ4twUwEFpkXYPwBwB2A2x4WK7vb3OStwHWhiMcXSAqQUKmVl
 0WXnRwafFbfBzsk+hIXg03QrStw4qZdkQn8mw2W9Cc/VBfeVSQeUKA4
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com

This series aims to extend cpufreq-dt to support multi-clock OPP tables.

The OPP core already provides support for configuring multiple clocks
through the config_clks callback. However, cpufreq-dt currently relies
on single-clock OPP interfaces in several places.

For cpufreq-dt, use dev_pm_opp_find_freq_ceil_indexed() with clock index
0 to find the target OPP, and pass the selected OPP to
dev_pm_opp_set_opp(). Both APIs can be used for single-clock and
multi-clock OPP tables, so cpufreq-dt uses the same transition path for
both cases.

Additionally, the CPUFreq frequency table initialization and Energy
Model lookup paths are updated to use
dev_pm_opp_find_freq_ceil_indexed() with clock index 0. This allows
these paths to work with multi-clock OPP tables while keeping the
existing semantics of the non-indexed lookup APIs unchanged.

Finally, the initial current OPP detection is updated to use the first
clock for multi-clock tables. This ensures that the OPP core correctly
identifies the initial operating point and maintains the proper voltage
and clock transition order.

The single-clock and multi-clock tests pass based on cpufreq-dt:
  - Amlogic C3 (1 cluster, 1 clock)
  - Amlogic A9 (2 clusters, 2 clocks)

The corresponding test patches are available here [1].

[1] https://github.com/chuan-aml/linux/commit/61a0f014f33ca73ec77737c13891f5f451b870ba

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
Changes in v4:
- Use dev_pm_opp_find_freq_ceil_indexed() and dev_pm_opp_set_opp()
  unconditionally in cpufreq-dt (Viresh)
- Drop dev_pm_opp_get_clk_count() and the associated
  single-clock/multi-clock handling
- Use opp_table->clks[0] to get the current frequency when
  opp_table->clk is not set.
- Use indexed lookup with clock index 0 for current OPP detection in
  both single-clock and multi-clock tables
- Link to v3: https://lore.kernel.org/r/20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com

Changes in v3:
- Use dev_pm_opp_find_freq_ceil_indexed() in CPUFreq and Energy
  Model lookup paths instead of changing the behavior of
  dev_pm_opp_find_freq_ceil() (Viresh)
- Preserve the existing single-clock handling and non-indexed
  OPP lookup semantics (Viresh)
- Reorder the patches to extend cpufreq-dt multi-clock support
  before updating the OPP lookup paths (Zhongqiu)
- Move multi-clock current OPP detection into a separate patch (Zhongqiu)
- Clarify that the first clock (index 0) is used as the primary
  clock for frequency-based OPP lookup (Zhongqiu)
- Link to v2: https://lore.kernel.org/r/20261210-opp_core-v2-0-ee08f482ac24@amlogic.com

Changes in v2:
- Keep opp_table->clk unset for multi-clock OPP tables.
- Use the primary clock (index 0) for OPP lookup and current OPP
  detection.
- Replace single-clock assertions with assert_clk_index() where needed.
- Add dev_pm_opp_get_clk_count() to distinguish single-clock and
  multi-clock OPP tables.
- Extend cpufreq-dt to use dev_pm_opp_set_opp() for multi-clock OPPs.
- Preserve the existing single-clock OPP handling.
- Add testing on Amlogic C3 (single-clock) and A9 (multi-clock)
  platforms.
- Link to v1: https://lore.kernel.org/r/20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com

---
Chuan Liu (3):
      cpufreq: dt: Support multi-clock OPP tables
      opp: Use indexed lookup for multi-clock OPP consumers
      opp: Detect current OPP for multi-clock tables

 drivers/cpufreq/cpufreq-dt.c |  9 +++++++--
 drivers/opp/core.c           | 16 +++++++++++++---
 drivers/opp/cpu.c            |  2 +-
 drivers/opp/of.c             |  6 +++---
 4 files changed, 24 insertions(+), 9 deletions(-)
---
base-commit: e237d3ab5ea30ff98c8ca66457863454ec60e4a8
change-id: 20261130-opp_core-1011347b946d

Best regards,
-- 
Chuan Liu <chuan.liu@amlogic.com>


