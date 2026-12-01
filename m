Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117665;
	b=Pj2uBRY1HBHgMAEmJt2A4rknN8ECn4VCdSyEYqq1KVHQKMDDZLNwzfMs+NXjuzzysZ/w
	 oDLHCag0gttg2utkT83J0tsLL6qIK4SXVtJogixt9Qu4qJYVXF8qKaa6L2aDJUIHDle0i
	 rOONqdjpw4oqjKn3B844J7fDoSYZyIH7BMRPgCMRWP9aYmY0KA4nYlPIlqX/TxhtErvMc
	 n6HVpQJqCqrynNA4Xl7pU4OZd9FCK0ONrqKwYdAcp4w39YYU0FjwVHri9ef/jJNCDyPN+
	 2XzPBdA8JAaybwqaDzjzmrdMlQ8kkwlwW+al1pwBSrvfYHIBNp1mGqIpnT5VTGUm9vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117665;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=itI0Um5JdA+daiM0voJPHqCl75mEEZzbBGXODXQXcYM=;
	b=EcsGPCtSeAzav0Ue1qlXSQgQfIeS0QSztV4KI0T5wx1+npx9SRPxAN1ZcOlron44xoLR
	 SKqR1QUKhBcX6ZPrudwUl867sgYXDYsv+wGmxJvxx5rXwpVXQ4Nk17MUis+eRODefoHDU
	 HUBGDKYho0v5cg5x3ZFjgsy3C0Vg+n19VU8t+adzT7CxSXFA1srikM0oFctMOB7tdV2iU
	 LOVbrVd+ERpIw7iM+D0C6rTA1GweSjdxRAJZnETouDD6e3oNIYTVkAcClJ3xOcO0YfFvg
	 1aqcFn99LcfjaxJ+FcVV4v0381ThPCzwoFpTYzvMoX+tQmjTWqgNaL/jgfQrGW1Qsuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWN04ELC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0117B606A31A;
	Tue,  1 Dec 2026 09:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWN04ELC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796117664;
	b=XzF/hCja2kelegOCV05kHWEx5nMpnhxlQyGuvIaLgGX1sTaQO443wSo7xzS28nyr+u6i
	 zjLkrq7Y4ywGMQi00sZdvRmquVhsBFSeftKMaUSuswoUWxDVAFP02eXpjDIAK6b34xh0X
	 GQXiLu+dNw/K3axJN/0RnFm7XTubqutm6EGwkFoLeSxvohQJmzLpSYpMvXxKJGceh0hOq
	 II5h/28R0n0S603KJgR6ihoisQ5pwRNJbRrSOSOBV7tSpVN6t3WIoDRwt1cBimWhZ4ekk
	 9xXPtApNHa7w3ZPYkb6FlWQcat+jueHYW+Whth11nBzkuEwUFZtJt6//2hVCbo/OojA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796117664;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=itI0Um5JdA+daiM0voJPHqCl75mEEZzbBGXODXQXcYM=;
	b=iYfQtWMZCkFYnC2cxXE7ZOeLkoqnepE1O9670v8ZnvzWgxofowRGS2i65EAPSe0nYY5U
	 lBEfrs8sDs7qnFb2fIdxCRaBfHXGPVsbadHeRaoclVP7kThTWTfcS00+27YeVHB0DgFV+
	 ZnZKbdl9TJQQuWS46lURDlu95T/aiy4jeP/7Bng6+rjx6HtBWV1UJD6HHd1T8QUGpmRNv
	 a+MzmS+ImOWGHhtx52Mq0Xi5fGnYZKP4Q6w9JENP0SuBS1J2bxpU/9zKef3Pa5YAfFj8z
	 xZu4IEzW1enmr5FN6F90NMJcjzfCxpQKDWMtMvWtYt4eCWuMewFstLMdpJKuRaGdSIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 799EB1F00899;
	Tue,  1 Dec 2026 09:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117664;
	bh=itI0Um5JdA+daiM0voJPHqCl75mEEZzbBGXODXQXcYM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KWN04ELCl3dEmQFKH87saPXrAbngRV3u608R5htVfxVDK2zw1QqvsQnvhg9PWAnjr
	 2HOalwXpaQ+e0wJrUjtBzDPS5d8DZDQR/19dY2hFurytpZjL5cPMumLZki+EZabLYs
	 7DPEWawWLtvOMcF6v9tDHyN3iSsJ/uS6tcDfDAasROSL64wTTcmJLJIcfcYJKVtGj9
	 08SQvfevYnhs3nMsdEjG1jIAZn85UnFY9d+DvQKOgDuPkNrIyjQ9MHZczjXIZLz8xZ
	 ApD8kCydoFRwFeyKetxg0VNloWL1XJpsL8ayvYB2194NC6SIUK0lIgvQv1CB6PQ/YN
	 sQJJS3/VMa1ag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEBD74EC9E;
	Tue,  1 Dec 2026 09:34:17 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 17:34:08 +0800
Subject: [PATCH] opp: Allow multiple clocks for primary clock operations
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
Message-Id: <20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com>
X-B4-Tracking: v=1; b=H4sIAI+UDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3fyCgvjk/KJUXUMDIN/EPMnSxCxFCai8oCg1LbMCbFR0bG0tADM
 wZP5aAAAA
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117656; l=3943;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=iEGCwquQM9yLdg8GYvGFatSsiNFmn3sC6uzFLnKzTWg=;
 b=R2KEMeTs4cWc3Tj7EVuvgMZmMwo5y0v+cPV7QxRhbdaVcVzQ+Zdvibk9nCOVNrXVdZm0KMZdm
 5FhYNPXbvMfBvt2GJjUlF3tR1FW2AFo2lX5fFCt1TILNnv7nRMHqdc4
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Chuan Liu <chuan.liu@amlogic.com>

The OPP core supports configuring multiple clocks through the
config_clks callback, but some of its helpers still require the
OPP table to have only one clock.

The CPUFreq helpers use the primary clock (index 0) to build the
frequency table and find the target OPP. They don't require the
OPP table to contain only one clock.

Use assert_clk_index() instead of assert_single_clk() in these
helpers to allow CPUFreq to work with multi-clock OPP tables.

Also, keep the primary clock in opp_table->clk for OPP helpers
that use it to round the target frequency and find the current
OPP. The additional clocks continue to be managed through
opp_table->clks and the config_clks callback.

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
This change is motivated by the Amlogic CPUFreq support discussed in the
following series:

https://lore.kernel.org/all/awgLGFpH73_fcnbC@vireshk-B250M-D3H/

Some Amlogic SoCs require the DSU clock to scale alongside the CPU
clock. The OPP core already provides multi-clock configuration through
config_clks, but the single-clock checks in the CPUFreq OPP lookup path
prevent this functionality from being used with cpufreq-dt.

This patch removes that limitation for the primary-clock lookup path,
allowing cpufreq-dt to benefit from the existing multi-clock OPP
support.

The changes are kept intentionally narrow. Other uses of
assert_single_clk() are left unchanged, as they may rely on single-clock
semantics and are not required for this use case. This avoids changing
the behavior of unrelated OPP paths.
---
 drivers/opp/core.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/opp/core.c b/drivers/opp/core.c
index 4ccce7b6afcb..089d7327d70f 100644
--- a/drivers/opp/core.c
+++ b/drivers/opp/core.c
@@ -766,7 +766,7 @@ static noinline struct dev_pm_opp *_find_freq_ceil(struct opp_table *opp_table,
 						   unsigned long *freq)
 {
 	return _opp_table_find_key_ceil(opp_table, freq, 0, true, _read_freq,
-					assert_single_clk);
+					assert_clk_index);
 }
 
 /**
@@ -790,7 +790,7 @@ static noinline struct dev_pm_opp *_find_freq_ceil(struct opp_table *opp_table,
 struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
 					     unsigned long *freq)
 {
-	return _find_key_ceil(dev, freq, 0, true, _read_freq, assert_single_clk);
+	return _find_key_ceil(dev, freq, 0, true, _read_freq, assert_clk_index);
 }
 EXPORT_SYMBOL_GPL(dev_pm_opp_find_freq_ceil);
 
@@ -2376,24 +2376,24 @@ static int _opp_set_clknames(struct opp_table *opp_table, struct device *dev,
 	opp_table->clk_count = count;
 	opp_table->config_clks = config_clks;
 
+	/*
+	 * We could have just dropped the "clk" field and used "clks"
+	 * everywhere. Instead we kept the "clk" field around for
+	 * following reasons:
+	 *
+	 * - avoiding clks[0] everywhere else.
+	 * - not running single clk helpers for multiple clk usecase by
+	 *   mistake.
+	 *
+	 * Since some OPP helpers still rely on the primary clock, update
+	 * the "clk" pointer to the first clock.
+	 */
+	opp_table->clk = opp_table->clks[0];
+
 	/* Set generic single clk set here */
 	if (count == 1) {
 		if (!opp_table->config_clks)
 			opp_table->config_clks = _opp_config_clk_single;
-
-		/*
-		 * We could have just dropped the "clk" field and used "clks"
-		 * everywhere. Instead we kept the "clk" field around for
-		 * following reasons:
-		 *
-		 * - avoiding clks[0] everywhere else.
-		 * - not running single clk helpers for multiple clk usecase by
-		 *   mistake.
-		 *
-		 * Since this is single-clk case, just update the clk pointer
-		 * too.
-		 */
-		opp_table->clk = opp_table->clks[0];
 	}
 
 	return 0;

---
base-commit: e237d3ab5ea30ff98c8ca66457863454ec60e4a8
change-id: 20261130-opp_core-1011347b946d

Best regards,
-- 
Chuan Liu <chuan.liu@amlogic.com>


