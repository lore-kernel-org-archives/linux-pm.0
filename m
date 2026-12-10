Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914878;
	b=oX3NR/aCgvinuBvvv8PqdisSe+LzCrvAc26sfpnvvPJeim1QNMcA9okJ4SlFsfhAxaq9
	 PxHQVmPMQPXuszz1XepGhDDS0BhJDogPQkQbfmiNhWSPcUurbqxc9oLctDplygnTu+SwG
	 rGjx7PcPuh2q5SclAZY16IOV4Eb/fnwXgFtvsD7zVjXDLMmI6Il/JadzSgzwXzoA4PYnA
	 nTMkcJC3mhEEWadykpBSCjrgYrvNM2nTU5YO1ve0NGblbNPuu8LaWx99PoHb5KECpgUB1
	 V/j2V79hQoNlpIDJIdqvTMtp2Y0/5Q0PG30eY1xA7e1IJhut2WGLFvZynWD5kgvsn/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914878;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kdl/I0evdR3Bc1UmIQaiChzWsALw6Z8c//RfIZNLAas=;
	b=eccs4X18QWhdHV6lLD5NxnD4XQYEfzRpRHQ0oQtNTTRXJSpPZcpBcXoQiSRVvujli+ht
	 AXT5twL67q/oLDzxFH4WGdj3PynMFhlLzzF6MmsWfu3F9shPkCaOXssHSQL3dAvKcCJDc
	 i9TS7Hzu7FhyQG7F5M0dRO4ABT3X99rO3DIl9KUMwFVXCWm5Do7/NbF1qAtz8Hchx+IXI
	 AgpfIH5DzYjCT3M43vt1/GhdE5moV26VsDSR86iMOfoUo6eKlVt2P8T0gUJ5h6zUlhuAa
	 +rcH5SVlWeI2EkNbYE6bMxRcDjo2X3EGU0dgHOqlKq7fDrfkItDjTQ95jRyB7f2F+8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4fxpm4m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBF6606A69E;
	Thu, 10 Dec 2026 15:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4fxpm4m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796914878;
	b=ODgNWxEny08m/G3cZOJPAZuf8aqXzsKR6UbeNZGs6CfmDOFrzQ9wegcOL6AJbUBx4eH0
	 gVuUVSpjGGJjhgUNkbBAhiDM5z/GCz8xk2qIL+PbBRFTOlnfxuDu4m7yU/h/ePoBIBBOq
	 Jk2eMONHn/q8HcZDj+MWe75PnLllPupsd+BZiKqDhxpGoZR82DMZ/hAQf61F6shQNQVXz
	 Lc/HJw9IKWHQbvLz0FhVZGg7i4k/MJk1LM5NoQae2NOnIMV6hwQtV4G6dYaoMrA5RKGkx
	 ptW/uevQXN/MGd96CfLamZsd98+GMhagcbKflBcKM3dUAUEBO2O9O98RZwZFZx5pR/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796914878;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kdl/I0evdR3Bc1UmIQaiChzWsALw6Z8c//RfIZNLAas=;
	b=e6xA45G046RlPCw0TF8uYMWFa1DVu/2MtFxZEhTXuFMSX34ZXAS+SeueRQo/AesxD/Pw
	 ZkKVoNGx6I3/noGgc5u+w5I9x5JF7X3aArTlG1neWLjBQiK4Z3dgRRBguoiqX61NalrqL
	 at+aPfyvnAcT2gCp//z5GHkhnWg9iyiOAU/1JZGZA3gr99rwnV/XfEPtphlD8MOyg8GdW
	 gMmF6kPSFPfypBmmcuTU0fbRNbzoLQQpjk+zbw6KNq9ZJ7c7dsiHNuL87tlo8DovuUgrX
	 hjS8/gAp8meo1dqkDqv2NusFF8kQknDfGrfLwlv5SK5YwurN2EO7aBaaX0Zro2OvsRw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BE771F00A07;
	Thu, 10 Dec 2026 15:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914878;
	bh=kdl/I0evdR3Bc1UmIQaiChzWsALw6Z8c//RfIZNLAas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a4fxpm4m1tALHe3IMVTFinrMoiFZxupFDpZbkBm9xj4leIWwoQnG9iMjsyhUo3/mH
	 mGWv3gk/eEiuAxItQVex3Smzc+im0TLJvg+m2kV5F8PNtsxqi9NbX+y1Rj1iXPSW20
	 nKXDzCxgQoV3nlerGQV0b6fhQ4uQPrYm48rnMbom/G49raMaecJqX03QVXLaJWMhE6
	 9SpU5Z5WlJ3NXQ7M+75CThOnqtf9CMrAl+MkFgEMmpm/W1aSczii8X5QhCTAfw1GCe
	 j8gdVQVVQao+jGwwLZUypMOjQMCWJO8nKC22m5S/ZBSHvKc298pAdois6XrewlAF2u
	 2CwCJBvoY7zMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A31F5211A;
	Thu, 10 Dec 2026 15:01:17 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 23:01:00 +0800
Subject: [PATCH v2 2/3] opp: Add dev_pm_opp_get_clk_count() to get the OPP
 clock count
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
Message-Id: <20261210-opp_core-v2-2-ee08f482ac24@amlogic.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
In-Reply-To: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796914875; l=2760;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=3fJBYod4rgXAMnT55gOCIl6VYnY+Pv+ADFuoYqQiGwk=;
 b=LJPaT+SsM3r63oz1GFwyQi/rYQ6fywkQN6hvRnvYnsc2ZInu9duFcM5hwt6kQTwzFS+N2wbHX
 2fRlr29lJC5DVmSgqhxxE7BWas4sXhor8xhA4GiSYvImMTqtYLsdiGT
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Chuan Liu <chuan.liu@amlogic.com>

CPUFreq needs to distinguish single-clock and multi-clock OPP tables
to select the appropriate OPP transition API.

Add dev_pm_opp_get_clk_count() to return the number of clocks
configured in an OPP table. Return a negative error code if the
OPP table cannot be found.

The count reflects the OPP table's clock configuration. OPP tables
which don't let the OPP core manage a clock still use a single rate
entry, as required by the existing OPP representation.

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
 drivers/opp/core.c     | 19 +++++++++++++++++++
 include/linux/pm_opp.h |  6 ++++++
 2 files changed, 25 insertions(+)

diff --git a/drivers/opp/core.c b/drivers/opp/core.c
index 69a872522da4..c1b6ad73f535 100644
--- a/drivers/opp/core.c
+++ b/drivers/opp/core.c
@@ -1126,6 +1126,25 @@ int dev_pm_opp_config_clks_simple(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(dev_pm_opp_config_clks_simple);
 
+/**
+ * dev_pm_opp_get_clk_count() - Get the number of clocks configured in OPP table
+ * @dev: device for which the OPP clock count is requested
+ *
+ * Return: The number of clocks in the OPP table, or a negative error code
+ * if the OPP table cannot be found.
+ */
+int dev_pm_opp_get_clk_count(struct device *dev)
+{
+	struct opp_table *opp_table __free(put_opp_table) =
+		_find_opp_table(dev);
+
+	if (IS_ERR(opp_table))
+		return PTR_ERR(opp_table);
+
+	return opp_table->clk_count;
+}
+EXPORT_SYMBOL_GPL(dev_pm_opp_get_clk_count);
+
 static int _opp_config_regulator_single(struct device *dev,
 			struct dev_pm_opp *old_opp, struct dev_pm_opp *new_opp,
 			struct regulator **regulators, unsigned int count)
diff --git a/include/linux/pm_opp.h b/include/linux/pm_opp.h
index 789406d95e69..722ec86b88d8 100644
--- a/include/linux/pm_opp.h
+++ b/include/linux/pm_opp.h
@@ -210,6 +210,7 @@ void dev_pm_opp_clear_config(int token);
 int dev_pm_opp_config_clks_simple(struct device *dev,
 		struct opp_table *opp_table, struct dev_pm_opp *opp, void *data,
 		bool scaling_down);
+int dev_pm_opp_get_clk_count(struct device *dev);
 
 struct dev_pm_opp *dev_pm_opp_xlate_required_opp(struct opp_table *src_table, struct opp_table *dst_table, struct dev_pm_opp *src_opp);
 int dev_pm_opp_xlate_performance_state(struct opp_table *src_table, struct opp_table *dst_table, unsigned int pstate);
@@ -448,6 +449,11 @@ static inline int dev_pm_opp_config_clks_simple(struct device *dev,
 	return -EOPNOTSUPP;
 }
 
+static inline int dev_pm_opp_get_clk_count(struct device *dev)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline struct dev_pm_opp *dev_pm_opp_xlate_required_opp(struct opp_table *src_table,
 				struct opp_table *dst_table, struct dev_pm_opp *src_opp)
 {

-- 
2.42.0


