Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914878;
	b=4AiH32522AUAuRG/lInrzwUEMWEO9ZEZEelJupWNRRvG0Ata9xXiPdUZS4f2L0hMQqmT
	 dFLVuw+Gc7e94jB1Rd3hUazhADL9LjvTzlNYk90RSi1GYVdfwGEhNp/Pmf4JFOV5rSeR8
	 sUDHO17oZjOEJ4RDsiULeN+CwrOy3y5dpe/qDXHMk2s3OA8ovwEdN6aHE8286qSH6ZxaC
	 09utCada4AdGhVUbTc6eYQJYcSL0BULDTS28WdVnSbvNPNEPHDIYpk2tbDM6yRfDWjvqs
	 8No6/2Qvld/tFj+SzvweM1C7/spee+Bi2/tKiFV98H4lCwKPaaf8/CbgutvcjJLVAwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914878;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=43fqm5zJVYHh3s6dCsR6QllzEmUrM9ZPPs7IIhW6CtE=;
	b=cTKF+42qAUod2YzSx6ht4TYqN468eIi+ZNDZwKsMCXVK1R5OQfFPMmstWIbfKI2RFXzn
	 7pZAx9QrPYXkdT9jumm/VVTTZQepaXRi4ZFCder4OEJotbOjxDtqau6gwUi7T31KyBv+4
	 ai77W7OV4Hxlx+KyR/j33FVVkxoJtQNOvPHupSgEqxzVEjtV8GjfkjFakV/gppgYy2f74
	 4tl8Tkf2abuUTEf6g/sTILkL7ZloFFSA3vuBlAKXkGNjIDCC690N2bAObTMypzOxjrzSG
	 b1cIkWZXdYTWC9O5wA44iWSR9iNzOo2LbUfD7Q9XZuckJoYfr02tmV9ngKNp4BQAmww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGamb7jw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FCD606A31D;
	Thu, 10 Dec 2026 15:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGamb7jw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796914877;
	b=N39cZtW1JdZ9GYdNCr3ycbyJQOX3DMvXnwpKNyFE9NUOPvooNc8ApAcQWpXmflIYxzKR
	 KFGfDqGQBZiVPuDAFqKgoA0xuYmGs5EM1RZIWwMibTNK3mEna5xfO8154kW5igZWlTp6R
	 PXPn/hMaDcSCrZxyaI67WtZP85vnuNw748xEyyF8PEAbIWPuujPWC3yTicSPFS4lrFcjt
	 jE2YpxFoor5YCrzbqdlvdjDjVoj5I9B4+6ahj2BAfG/u9nDzsf9K9+UyElZFSOke1KORv
	 qZ9NJVKL/UHbKbFQgMpyu1oQgYBXtJ3kbo9gg+z4vYTO8QXMcdgET3NjvNamAOHl2Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796914877;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=43fqm5zJVYHh3s6dCsR6QllzEmUrM9ZPPs7IIhW6CtE=;
	b=Q1rc/GaF0zS2y1MBp9QzH/cepCzeHVO8wUVLnlqGwhn+NYEX7MCU5/45/vBezLLde2Yw
	 1HCYtSrvNUsV5ealQiD2ySDRCcymYIT3GZVrwI4u8/WF5BtW/68fgVJj/UIkTY80PVz8z
	 750MvLTPw9wxqycLIwxAEP/EEBPIESjhE3QDdEOWg8yRv1gCuaaeAD4HFWP3yTbXrGo/J
	 fQ1/kW8oct1/bLFEl++SRlnucEHQ4fACCENzPRUD+vQ2qH2HoCunysU5zTtgP49MN+XFc
	 MdGji9pmQ8DA4VPhd84llrXjl5C+JoIwh+9dMTsTs81KTn1yxwvMcGn6me0wlFOKbCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 307421F00936;
	Thu, 10 Dec 2026 15:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914877;
	bh=43fqm5zJVYHh3s6dCsR6QllzEmUrM9ZPPs7IIhW6CtE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hGamb7jwx32B3V5SX9U0V18LV2KhsrfWJbpjtwnb4bxZtSEeS2qFdIca3n4SO/QH+
	 9XSvVDqB6jWVwJIZi0s28UEZ5oogTMNUj4OyThOC08zkPAjMLyh69181gN0rZPMw//
	 TBooleeO/cNODKkIWvJ1cYXS1gJOLyzZOkPF+SgcgGV+MiYd5eBzgUXp3OOf0CWl1q
	 LjOaXZbwpB/NvHR+0xU2qxNiSxEzf5FMPyoCAsDwLQ8R/ahxPBrCAW79najRYvYAwU
	 LZyftQFlDSiGmVXecEXcp/IasXBg77TJxNS6q3HTjNWG0gb9rL/A9trWcPgzjJdTIA
	 pCl3KZcLttGvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1A055210F;
	Thu, 10 Dec 2026 15:01:16 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Subject: [PATCH v2 0/3] opp: Add multi-clock support for cpufreq-dt
Date: Thu, 10 Dec 2026 23:00:58 +0800
Message-Id: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAKq+GmsC/0XMywrCMBCF4VcpszaSSWO9rHwPKdKmSTtgOyGRo
 JS8u7EuXP6Hw7dCtIFshEu1QrCJIvFSQu0qMFO3jFbQUBqUVA1iLQV7fzccrEBZWh/7s24GKHc
 frKPXRt3a0hPFJ4f3Jif8rj9ESfwjCQUKo2tzchJlf3DXbn7wSGZveIY25/wBqPg/TqIAAAA=
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796914875; l=2484;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=hXRTOJYwTa6lmwE6ro5J3zuo9GB0I6FrWoNxUPgHNpY=;
 b=pWzUrJExXVgDNC6LO2ySRUIOoVWJeiTvQGntos7QImGEh9lv+KJ7IJiOazmh87l1ANMNGTQYb
 n3AW9qI8VfOCl7rvVDq42ut5fbLDuP1sfp34d7+xJ1lhHMUt25MYdDf
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com

This series adds multi-clock OPP support to cpufreq-dt by using the
first clock in the OPP table as the primary clock for frequency-based
OPP lookup.

Although the OPP core already provides indexed lookup APIs for
multi-clock tables, the existing cpufreq-dt Energy Model registration
path still calls dev_pm_opp_find_freq_ceil(), which rejects multi-clock
tables through assert_single_clk(). This series replaces that assertion
with assert_clk_index() so that this lookup can use the primary clock as
well. Without this change, multi-clock OPP tables would still fail
during Energy Model registration:

cpufreq_register_em_with_opp()
  -> dev_pm_opp_of_register_em()
    -> dev_pm_opp_calc_power()
      -> dev_pm_opp_find_freq_ceil()
        -> assert_single_clk()

The changes are intentionally kept narrow, leaving other single-clock
restrictions unchanged.

The single-clock and multi-clock tests pass based on cpufreq-dt:
  - Amlogic C3 (1 cluster, 1 clock)
  - Amlogic A9 (2 clusters, 2 clocks)

The corresponding test patches are available here [1].

[1] https://github.com/chuan-aml/linux/commit/61a0f014f33ca73ec77737c13891f5f451b870ba

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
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
      opp: Use the first clock for multi-clock frequency lookup
      opp: Add dev_pm_opp_get_clk_count() to get the OPP clock count
      cpufreq: dt: Support multi-clock OPP tables

 drivers/cpufreq/cpufreq-dt.c | 27 +++++++++++++++++++++++++--
 drivers/opp/core.c           | 37 ++++++++++++++++++++++++++++++++++---
 drivers/opp/opp.h            |  3 ++-
 include/linux/pm_opp.h       |  6 ++++++
 4 files changed, 67 insertions(+), 6 deletions(-)
---
base-commit: e237d3ab5ea30ff98c8ca66457863454ec60e4a8
change-id: 20261130-opp_core-1011347b946d

Best regards,
-- 
Chuan Liu <chuan.liu@amlogic.com>


