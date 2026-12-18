Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585179;
	b=GzCCVQZCwW82ZxFO28y+HZ88eAAUxR43mTbLb4ja3YzMYofE2dUQiMu6U9Gcd48tgiVm
	 0EX8D2Ltl9gnqo2H04BW060hj7rF7iJ0l5SYisKfR7cZPdx9fv/5tLxIpa4eSgFLb6fJd
	 oY5aZ5c2A9pGsCEe9TE27LywjnLfsRS1mrZroo9s1+Oxw07YWsW8ubFxRNhV7Oh5ejPXn
	 IIiv6wCoBTy6zdZIsmTOwl8ZMogjUxmMCi5+l3T+QQ14qUPpOijNTKh9E2KZozn5RvyDb
	 7CyAuBGn1zmIUckGqAATyly+ql1gLhQhKEmHyNNae6Du4LFdRZ9iEfrTHlpmeCM6cDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585179;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5mwraAtsGaamL7GNEg3wns4Kl888BmSFgeompZNxaMw=;
	b=Jd9uB5YG5X1iF8kNTnf098+nxVUz10Cq5JT/LcTpqXryWGUX1dlf4PfStuj4xXwZLeRG
	 1fYSML5qRG9eI0D/cp8BNTqsJA4qkQuxMPuEgXzZnGGnV2zMmHd1trLc8IA48nNb2bbrK
	 +nkl1kdFgobt/m2amDW2l9cd9HiLByD5M0rNJ9t4xBIFTwebcl6Kh/NgLn6wS7M7SACyI
	 DTLs0Rslxhp8jALUtQKshM7iN1wPANVWZWwYa+/NV1MRT1sI5pSyqkSlXZpaCeI8vuZZn
	 WV9vu5sLMKd0PmA2Y0K0kbBVB67DwzbpKNwOxtF9jQ+qAawbW8oXGsNpfU95AxmVeIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtXD+ngh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA72606A690;
	Fri, 18 Dec 2026 09:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtXD+ngh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797585179;
	b=Uh6iR4VNeG8THKs3Vh8G5NTjadozT7nO7GQOPJztIVcKOMBiHbEqii2LgMpvwGOwC6nm
	 t/3yH75HxcXiGLEX44pmadEUmDUa6aIETHEw08P4qSLP5i4ZyJgrCxqMfduDhB5C0zrB9
	 4SsgeYIb/I6Qj5mL3IPyY3Kh/HOjXTU9zJfok12wQKkvvv/GQtbGeukFm/Jn7rczsjTF7
	 GiMlrGRtgUU/18ZZfUAyrRcKCKfG4VJl7M4H7s+LSHs3lk7wGrHjDPlShME+qC0hGn4Wg
	 EguCzkFWOteja/Na+AS+bee9LKVY9+cpDVF4Zf+CS8mfA5bIpx4miiPgMmruH1J2MDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797585179;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5mwraAtsGaamL7GNEg3wns4Kl888BmSFgeompZNxaMw=;
	b=wSsenMUXmj+C/+163zrz/e7g0pEFv5bHDt6p+ZEfF0E2rquLFc1TfWEe3DVhm2zaI/jE
	 kndBAoAxAXVOgvLsotgw8bZIgwfg6RLLn4IIU2mDC90LXu7NE8C9kt39yKl9h/B/niU2x
	 9rrBoJob+X8ULgmKRhqcsXewwEeFwKXyus0rsXP+f6ywI90LOh7pS9ZvrzDqY5aza25zc
	 kLb2YseMi6+zr2SYTZTwYSAmEHhL5pfWzwhy+Rxh5dj8vHsqLNEltpF4rTGCOQBikfuks
	 H4MRa2UzSkm1GsoWRjhJfYm67/MrRyoTkgU6uEC8TC0IKXjdPNKVIPviWQYmy5jDZSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B11931F000DB;
	Fri, 18 Dec 2026 09:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585179;
	bh=5mwraAtsGaamL7GNEg3wns4Kl888BmSFgeompZNxaMw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XtXD+nghKyukUYAof8UMbmfq42v4VjGPYU0pO00DWbiu6kE41b63nzpdG2e4v47P8
	 egjEtgaL2doVT1gmz5cuFTgKRjYbcBndJDmGlmkGXhn8pDEkGxcnIEiQtOu0br1O87
	 N36ajve165eKcl5TPJO2jnUiXcPfG7dRlqAXcu7Q6u+hQkSP/5eEO62SZWe5s/DrzD
	 Ir12xmqXHgkaKSf+A1d/cjEj29jkMDo7DdvDB1Kdo697UGOn17hou8KeiMkt5Am24f
	 BeRnVX0D6CeYHx8+g7YFlODDi89t2Pk8UCGXiI4wPDdsAaLABfZf+VyoPYfXWUU1hs
	 a17IkeOdAEA0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4137B528C4;
	Fri, 18 Dec 2026 09:12:58 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 17:12:23 +0800
Subject: [PATCH v3 2/4] cpufreq: dt: Support multi-clock OPP tables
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
Message-Id: <20261218-opp_core-v3-2-5ec89ca51b4a@amlogic.com>
References: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
In-Reply-To: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585176; l=2537;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=WGEArSn02qTWxqdwNr/iMp9D7yUaS9EHJj79lH5jX8I=;
 b=g9MN/ajBoRkSkPBfUzvbYHq4njQ/V7bCfcHL2OqzD0XD5NIsJYwjnfOAQaDR8aLsGoD/pXqQ2
 Gzmbjv1U0PRDsxtdxxLmvZ3JF7FutEKQlqmGr36ZkGxwXDAU1E3RGWS
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Chuan Liu <chuan.liu@amlogic.com>

The cpufreq-dt driver currently changes frequency through
dev_pm_opp_set_rate(), which is intended for single-clock OPP tables.

For multi-clock OPP tables, use the first clock as the primary
frequency key to find the target OPP, and pass the complete OPP to
dev_pm_opp_set_opp(). This lets the OPP core configure all clocks
through the OPP table's config_clks callback.

Keep the existing dev_pm_opp_set_rate() path for single-clock OPP
tables. Use dev_pm_opp_get_clk_count() to select between the two
paths.

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
 drivers/cpufreq/cpufreq-dt.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
index 7d5079fd1688..10189b66c310 100644
--- a/drivers/cpufreq/cpufreq-dt.c
+++ b/drivers/cpufreq/cpufreq-dt.c
@@ -31,6 +31,7 @@ struct private_data {
 	struct device *cpu_dev;
 	struct cpufreq_frequency_table *freq_table;
 	bool have_static_opps;
+	bool have_multi_clks;
 	int opp_token;
 };
 
@@ -51,9 +52,23 @@ static struct private_data *cpufreq_dt_find_data(int cpu)
 static int set_target(struct cpufreq_policy *policy, unsigned int index)
 {
 	struct private_data *priv = policy->driver_data;
-	unsigned long freq = policy->freq_table[index].frequency;
+	struct dev_pm_opp *opp __free(put_opp) = NULL;
+	unsigned long freq = policy->freq_table[index].frequency * 1000UL;
 
-	return dev_pm_opp_set_rate(priv->cpu_dev, freq * 1000);
+	if (!priv->have_multi_clks)
+		return dev_pm_opp_set_rate(priv->cpu_dev, freq);
+
+	/*
+	 * The cpufreq freq table is built from the OPP key, which is the
+	 * rate of the first clock. Look up the target OPP using the first
+	 * clock's rate, then let dev_pm_opp_set_opp() program all clocks
+	 * of the OPP via the OPP table's config_clks callback.
+	 */
+	opp = dev_pm_opp_find_freq_ceil_indexed(priv->cpu_dev, &freq, 0);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	return dev_pm_opp_set_opp(priv->cpu_dev, opp);
 }
 
 /*
@@ -245,6 +260,14 @@ static int dt_cpufreq_early_init(struct device *dev, int cpu)
 				__func__, ret);
 	}
 
+	ret = dev_pm_opp_get_clk_count(cpu_dev);
+	if (ret < 0) {
+		dev_err(cpu_dev, "failed to get OPP clock count: %d\n", ret);
+		goto out;
+	}
+
+	priv->have_multi_clks = ret > 1;
+
 	ret = dev_pm_opp_init_cpufreq_table(cpu_dev, &priv->freq_table);
 	if (ret) {
 		dev_err(cpu_dev, "failed to init cpufreq table: %d\n", ret);

-- 
2.42.0


