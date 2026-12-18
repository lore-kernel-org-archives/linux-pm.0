Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585179;
	b=kU4NutU8iP788SvwUK/kMS02DXWgHOmqi5iGAP2tjDLW39CcNwAkL7cVkz0hN4h9Vc4Z
	 glDUN0qdd0jiFR4dJBqyvYXnMXwrVzvwi9FN3f7J8Ogz9JVp8qegruDyAz6ziByaZCbxU
	 m/7yRMiUvOPF0g9275XMjcR2BllVA62FXnVDYuD6t19kCS48Y9Qn+ei7dZ24UbXDt6XRG
	 NdZLCfE/9GTmICCZpIdfkOZKv7jmotuGaTue3w2ZHhybafzE3x6+z1WToLW7P0gqxldsq
	 3OFf13MJHos8khN27PB9ZkDG51+2XM0a9HsfBDKV0pBAhdOHqzg//3Me32mDPLxIyOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585179;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3W5B8F8hkUxO3HBfsI79uYXDplazCGi1OQsp2IuLivk=;
	b=LUQrXvU/stA0dl3clBQ4l1BZR6f5PUIKajaae2IzEf2gEYuaLGuPnKrr/PndxfeTbE7Z
	 qrbYuCXnQcWxTAkelGj1aWSuatNzk2ZwRHr9KgudPLb50gtmCWH0PGN4lwQLZVBNDG3N1
	 eNymzzd9twDAenmUCYcZZGctqbAYJzVpK8q8V3+iKM5JlourH++FzRcTOpmLoKFPUkYLP
	 Zzg1P6CWajwAVQ+MG38IZf9gDfojYZlr6JfNxgzNQOOVFpnzofHjd8Rqg4sPNKBUqxBeI
	 E/2FuC+jIOWzOhVXkS3JLw2nSEKLtPWi+urTMWUG1BKyA23AdHQr8ZWVyfpzEi4+KoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abxwYI+Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B923606A691;
	Fri, 18 Dec 2026 09:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abxwYI+Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797585179;
	b=SQeeIJHrMENoLTLU6uEeTb3dX+wqKrwD6X9WXwsIcXAaGnM88Kl745JMfzQMqyLf6ut3
	 XUUHjeRG3e77QbfXFmw6O9/nqfsNdYwIF1C0l2YfLMF/GVGzJVFAXqrC7ElcF0ejykQ6h
	 qZ7Nfa/8/C+5b5vUL0f7TYuM87y2o+jbXcY6hqYpZUOd1xOxbBuilUtnZxvBqt/LOWZRT
	 Ot7qtBhieqb10+pXhraDOwhdjdg2xyuAzb808TpmlfBUJzjbo/gm/M7ukENoas8/cMSRu
	 FZ6TMPbqDW6qZoCr9DOvh0t3sncuL+8Q+o9BTzkWLZThVOCbz0jEua4bOYfvQqSOQ7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797585179;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3W5B8F8hkUxO3HBfsI79uYXDplazCGi1OQsp2IuLivk=;
	b=2QZVHA0balPHf7X0AUcLIPE9rbfbSXm/r3Utlm7HqEVks1+HdXzXxFzj1eaL9A7guQSq
	 TYtB2pMITUqQuYJqtBSxzAWidNRM75bF/YXEej9ybrargWPhXrueRTyLIbQ1J4Pjtxdt+
	 mrHSoPsPAqg5fFf5lSqpRonJH7q7J3+eUBaTk3cSBOJMOicrL7MsjsJmIdmjrQAMhub8j
	 iuNmU86v1ZlG3jWW5fXanEs7xcCTH1e2GVxH/P/Cbq25cNvKsXOfl8edYEmOxyF0IWHrw
	 86D+SZoYdqvCa3Wxrq2aWbORWqpnvujrAy3eXvyfsgRJ/GeLWy2HLMtf0BdVUiEOoKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 789671F000DA;
	Fri, 18 Dec 2026 09:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585179;
	bh=3W5B8F8hkUxO3HBfsI79uYXDplazCGi1OQsp2IuLivk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=abxwYI+ZHPMhLrxFqj6l3Y13363nvqmvXfVlsGAwdFjhTq04SZI9gGdhComijPuYV
	 UoMlaRE5l69ZreLvxP7aOzuanvFGzeq7FUc73RznxppQtfMZ4j3IJfilpJ2qhyt7UC
	 DDh6w9SBKDweCB0BOliLO7HODLMARNu9kGy75KKlVEp/Kwbr/IE0/r3DeA8uyE4tob
	 PNAiiKptspb1gEEETUgTmSPYrJO7CC+Kyajk2r1U6dytOgOn5LQOP2MAk28dwgI7tO
	 qePxkmm+Kz5LGm3foPjhPGtbAv7kEvO7EOmMDpVvei+eXmr4D3elWcBTGq9RmT/h0I
	 J6DgOBitAwqAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09213528C8;
	Fri, 18 Dec 2026 09:12:58 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 17:12:22 +0800
Subject: [PATCH v3 1/4] opp: Add dev_pm_opp_get_clk_count() to get the OPP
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
Message-Id: <20261218-opp_core-v3-1-5ec89ca51b4a@amlogic.com>
References: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
In-Reply-To: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585176; l=2749;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=Zl724GZKjdBwpO+/IJfnurXAimJS3C33btM4pe8QuHA=;
 b=M4TKYQcfh9LxQgjLbB1WfOMCtCQ39euK56DX6l91ZdDOzqRoc5x5QzRkOsN/64sT9ZOC1GOfu
 g1MWmvBsNteAMoVFov74ZeBQKt0YD8XXWYWRTYgaDrTkkGF2OrL/6f3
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
index 4ccce7b6afcb..29f6a03de2f1 100644
--- a/drivers/opp/core.c
+++ b/drivers/opp/core.c
@@ -1117,6 +1117,25 @@ int dev_pm_opp_config_clks_simple(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(dev_pm_opp_config_clks_simple);
 
+/**
+ * dev_pm_opp_get_clk_count() - Get the number of clocks configured in OPP table
+ * @dev: device for which the OPP clock count is requested
+ *
+ * Return: The number of clocks configured in the OPP table, or a negative
+ * error code on failure.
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


