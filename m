Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585179;
	b=VqWE8o77TJU00w/uT95kVivYhgS8+4nlnRRKQphW3ozBeuMK/izq+4SoHhQvZz1YA59L
	 br/kAH77UAsMJanfVxgN1uVTTTdEUbP637qe2LrHupxq7MbJMaBEZRhSiBDa3J+XJQ6zx
	 Sc6hBFN+pOsElz13YQwxFK2ESFX29KI0VKvhWsgvPmCMZUM7sus+2KOMmFP37RgHmw4ws
	 K+8dNov5choGW9grkco/KjF9TWYVoA3GYt6jjPmogA++0lwz0u2EIr85sqjESsS4Li7ek
	 9x16uMi9CYbnIj9Nf99JB3iiy4bickt/ge58aFtYV33qI2GPtqesW+GzOA5Dfhsz9zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585179;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=urR7El4HwKjuwLgvHNJPdfmYshOUH+oQ6b9puKlNj04=;
	b=L7PHHGAyxlgXhrufFyBed+Aj6TsJ4QDDyR++3lyvB0ShIUhVQdkLvhvcHSVNcsATqEun
	 sjzxXtBZ3zwh6n7lSofJKQvjyaAuwEZ5okN1SH9dKJXwuOq5U7vOmbVLX7ho3XYwBallh
	 7rXokTay0tk2JTYZ9kndGx0UAsouVCr1qODciEwyBd8MGGxOY6KU5xeoqV8PJeo+hX6nN
	 RtR7pktMNurrVaz5C7lHAygg5V2A3rcVqau8fcn1daQVt3ZqvkRQa2XaiB78upJmBxTw0
	 rXt8E5hZNplupoAcjFnQEVxMkC/dJFSl55PO2WMO5SM9G7sLPH7gYiKLHwkCz7wqjJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I1yO/Xt4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881C0606A684;
	Fri, 18 Dec 2026 09:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1yO/Xt4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797585179;
	b=OIkNMrqq9fq1/5SABOyOwj+tdctdUz+w2f0xdXwRfk73FYZL/cJdT+/j4Rhqa8EI2Axq
	 v7ltk71cKG7AX6hZGAlk7scZTOHVbRnyidPZEFqR+zc7EwjiHdAQjjwPSDqEhafN23CRn
	 33bVAnfH5SK1KJvHAsHGIDk0Y+LGXtmeMVJPW+xCZKt6woCXoM9VObMjBFk/kMxYB6Jbm
	 0kfx/hv8oREo9d8jwzUO56MhIZCGMvrPr9vPrzeVb7uyoA9skoEF7DwregrynBFpXJWyH
	 Kkx5oKUSKQ8hjpxtl76Olbq4wYmMJO+OXn0uNHH1qxCAfD1hiWLYKfa8O9f4pqqhMrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797585179;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=urR7El4HwKjuwLgvHNJPdfmYshOUH+oQ6b9puKlNj04=;
	b=xnCXk5fCzfRtTsv2ILyQIXPGo0fNobPyShNNFq/U4GkcSKcCDvgCLXAC6ZMlFdK1WZ6N
	 QNn2LxkgewzsphFWHqFGgUopjNJZzlJFcNpk/SBvmRtas2dgFqNpZVd9puEHvdxFjrHmR
	 pSsJD+9W5XBquDsE+BCDsj/lD0atmVv4DDni+13lrt3X75nEwaHkO/HmBqAjSBiCfCTPs
	 g6CdiRFGf3oDutyfI8jTj3ix8dImpndMT6LbXc8qXHJI0/aVynce+upSGQjZgPDEFHUxi
	 159hF5/M640hxbu2N+gS7Crp3TVQPvhRlzhiZgc405zbIWh8zyBml5N+qEUuZAbdmRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 691F71F000D9;
	Fri, 18 Dec 2026 09:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585179;
	bh=urR7El4HwKjuwLgvHNJPdfmYshOUH+oQ6b9puKlNj04=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=I1yO/Xt4s4OVa027Hlg33XyYepxqF56uZSG9494HJ7E53DhiKxBybEQM0pg+xdHnv
	 47chzMrJkcsLGGmWU4/WoMa3LY6lu4LiD+/HmIrpFTZnfxtkpVPKm038QSDy2EdkKj
	 XYNdzyEBwCsD0uMPMVEkWJ13Oo4mLRrTpucdqF/Lzz0S19fByHqvgjQ5IDrldr5bus
	 TZ7p+lEwUbnEhtUHn593yKXIvbkxanO+HPBotmEndGR6vW+4bgc1UR4DFbjgy+nGuj
	 86SpERLgarFI0q+5+5Xz89SqKm1M025G88KCnvIX4NE5mKLmulnFLbyFdSJSGBlhW0
	 f8kZ4WoLxEA1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0DDA528B5;
	Fri, 18 Dec 2026 09:12:57 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Subject: [PATCH v3 0/4] opp: Add multi-clock support for cpufreq-dt
Date: Fri, 18 Dec 2026 17:12:21 +0800
Message-Id: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAPX4JGsC/1WNwQ6CMBBEf4X0bM1uqYie/A9jDJQtbCKUtKbRE
 P7dggfx+CYzbyYRyDMFcc4m4SlyYDckyHeZMF01tCS5SSwUqAIxB+nG8W6cJ4mQWB/rky4akeq
 jJ8uvVXW9Je44PJ1/r+aIS/qVKMCfJKJEaXRuSgsI9cFeqv7hWjZ743qxaKLaTHHzH5UESQSl1
 aWqjNL/03mePzkh+NrdAAAA
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585176; l=3672;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=kfSKFayeXRZfRTbAyMldSgk9IGgIfce+P/Oq09rTZKk=;
 b=i1Nha/jZmp8UftymrD+GtvmERzUl8+U117NQx/dpQH+Bj0eqfAjvHiIt3eB1LUR3eKqYo67fc
 JghwLU9OmrfBVIn1LnmrtSoYr+Z/xO+S6sHkyMFdiI7o5vm22RXIMdo
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com

This series aims to extend cpufreq-dt to support multi-clock OPP
tables.

The OPP core already provides support for configuring multiple
clocks through the config_clks callback. However, cpufreq-dt
currently relies on single-clock OPP interfaces in several places.

To support both single-clock and multi-clock OPP tables, the series
first adds dev_pm_opp_get_clk_count() so cpufreq-dt can identify
the number of clocks configured in an OPP table.

Based on this information, cpufreq-dt keeps the existing
dev_pm_opp_set_rate() path for single-clock tables, while using
dev_pm_opp_set_opp() for multi-clock tables. The latter allows
the OPP core to configure all clocks associated with the selected
OPP through the config_clks callback.

Additionally, the CPUFreq frequency table initialization and
Energy Model lookup paths are updated to use
dev_pm_opp_find_freq_ceil_indexed() with clock index 0. This
allows these paths to work with multi-clock OPP tables while
keeping the existing semantics of the non-indexed lookup APIs
unchanged.

Finally, the initial current OPP detection is updated to use the
first clock for multi-clock tables. This ensures that the OPP
core correctly identifies the initial operating point and
maintains the proper voltage and clock transition order.

The single-clock and multi-clock tests pass based on cpufreq-dt:
  - Amlogic C3 (1 cluster, 1 clock)
  - Amlogic A9 (2 clusters, 2 clocks)

The corresponding test patches are available here [1].

[1] https://github.com/chuan-aml/linux/commit/61a0f014f33ca73ec77737c13891f5f451b870ba

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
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
Chuan Liu (4):
      opp: Add dev_pm_opp_get_clk_count() to get the OPP clock count
      cpufreq: dt: Support multi-clock OPP tables
      opp: Use indexed lookup for multi-clock OPP consumers
      opp: Detect current OPP for multi-clock tables

 drivers/cpufreq/cpufreq-dt.c | 27 +++++++++++++++++++++++++--
 drivers/opp/core.c           | 32 +++++++++++++++++++++++++++++++-
 drivers/opp/cpu.c            |  2 +-
 drivers/opp/of.c             |  6 +++---
 include/linux/pm_opp.h       |  6 ++++++
 5 files changed, 66 insertions(+), 7 deletions(-)
---
base-commit: e237d3ab5ea30ff98c8ca66457863454ec60e4a8
change-id: 20261130-opp_core-1011347b946d

Best regards,
-- 
Chuan Liu <chuan.liu@amlogic.com>


