Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337469;
	b=DH1twy22bKNt2fHfHnwQeOVyH5brRUP/l6QmsQFmBQbXSLV6sVHaLLf87JM/KoJivZ+n
	 g5vlbtvRh4vIHIh7YmL0Bma7537TudXOcI1h5HNvSODWkKpBn0Vyh7991cT8ZYo4E5xiH
	 yLENDlRC13uh2Xh2d4349AKNLuQXOoVzz7LXmP63KjQx+gw3ZREbwZUr7fCriXTKC2MXJ
	 Grt8DUJfBCH5tScJiU1UUKbKZDsT0kY+175MHr1tHFjZw2rWelQbPMDzIHjejRCxey2hX
	 0jCDfcS+w6tnBTZt1MqS1Z8A85QyPh8gmHQG+kxgdxmPTn3Bekz68bLlloCQb+TroFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337469;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=1/vdQ2mZNZ5ypaVJ3mU+ltVxPilorKzQ54wOdQo6Ink=;
	b=kjoUtamn7kZIenCOV2U9VeS4qpNQngjil1sJVEGieFlnREVAgoMNkgki4fax3foEiXEy
	 uAwI/VGtr6C37Bm90JoDpbAmOn1P25O+U5l9UQo5jZ59IRR+f/jczU6gK14Cp0WHBXwba
	 c7BLsbu92aj+3ZhYWWvOrVjcoGHpPoYfqCaEVKCcfGPcG9bDUSl9czrvCZ0GtGBP2w0WD
	 IrRUOk9MacEdVWvb684nVWWGfKDZ8HeYI5PHyd1AVdtz0Xt8d59q6m9S1hRPV/agwANHB
	 suGM+6FxkS33pK6McUiwQ7kvH1TOypcquyVzI3oUL7jAuK+wo+fY+XD2kt2z1Ffsb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SESXZLA5;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379EE606A321
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 379EE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SESXZLA5
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jpbp14mtnz8vlc;
	Tue, 15 Dec 2026 13:24:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797337465;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1/vdQ2mZNZ5ypaVJ3mU+ltVxPilorKzQ54wOdQo6Ink=;
	b=SESXZLA5RXilpLQKWgpLEGkuVlawdp7aJUR+SP7O5d0CdhjfChLH+J94cRd3ShIo69Qtxd
	7LXii9qAe6F2VNjqBRgmwdKzJUj3fFWVJ9aouJd4sm2AYKfL+MO4RVpFxUhz+MGjvq2Kg0
	q3CsuBJUzzM8MpI3Cd//jeuaTatriobG1Z5RNNRoKSb/pAEZpISmGBZ1vEMPGTvMQdmBSZ
	Uy2BDHMPkPNNVUOd/xnMdEj9eoSbd4Soi0cZtVHzZMykh0TiqXmWaReC19VmZIDLgFmkxD
	5YNlv4jXg0OBCRXDxcm1x9aTTrOxVP0WCRlQJ+0FW+nykrBogb5n9PoLOUaDVg==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Tue, 15 Dec 2026 20:23:59 +0800
Subject: [PATCH 1/3] OPP: Add dev_pm_opp_sync() to apply the current OPP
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
Message-Id: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-1-a0a03cd70564@mailbox.org>
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
In-Reply-To: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Shuwei Wu <shuwei.wu@mailbox.org>, Aurelien Jarno <aurelien@aurel32.net>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337453; l=2783;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=qPlSpXSMVpylpDbPua2W8zPs9GMEyCrCKUNIfHTCjr4=;
 b=48F3NL7+OTcuKlDHisx6pCNdKi8cTGuHiwN+pykoZuvL9GgS4/7DccC3O8vMoRr2s9EOgGmAN
 KPRhs0ql+fkCzvte96n+FBD76z78uu0ElrCV7OhwPNtiXWjb4D5EoXj
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-META: n38bp869s8u5rki7zko4e7ayssds3paw
X-MBO-RS-ID: 74f827e72ca5b5f6829

Allow drivers to register a device's OPP constraints while it is
still running at the frequency set by firmware.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 drivers/opp/core.c     | 34 ++++++++++++++++++++++++++++++++++
 include/linux/pm_opp.h |  6 ++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/opp/core.c b/drivers/opp/core.c
index 4ccce7b6afcb..ce5271a04c5e 100644
--- a/drivers/opp/core.c
+++ b/drivers/opp/core.c
@@ -1491,6 +1491,40 @@ int dev_pm_opp_set_opp(struct device *dev, struct dev_pm_opp *opp)
 }
 EXPORT_SYMBOL_GPL(dev_pm_opp_set_opp);
 
+/**
+ * dev_pm_opp_sync() - Configure device for its current OPP
+ * @dev: device for which we do this operation
+ *
+ * Find the OPP for the current clock rate and apply it forcefully to
+ * register its constraints.
+ *
+ * Return: 0 on success, a negative error number otherwise.
+ */
+int dev_pm_opp_sync(struct device *dev)
+{
+	struct opp_table *opp_table __free(put_opp_table) =
+		_find_opp_table(dev);
+	struct dev_pm_opp *opp __free(put_opp) = NULL;
+	unsigned long freq;
+
+	if (IS_ERR(opp_table))
+		return PTR_ERR(opp_table);
+
+	if (IS_ERR(opp_table->clk))
+		return PTR_ERR(opp_table->clk);
+
+	freq = clk_get_rate(opp_table->clk);
+	if (!freq)
+		return -EINVAL;
+
+	opp = _find_freq_ceil(opp_table, &freq);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	return _set_opp(dev, opp_table, opp, NULL, true);
+}
+EXPORT_SYMBOL_GPL(dev_pm_opp_sync);
+
 /* OPP-dev Helpers */
 static void _remove_opp_dev(struct opp_device *opp_dev,
 			    struct opp_table *opp_table)
diff --git a/include/linux/pm_opp.h b/include/linux/pm_opp.h
index 789406d95e69..05114af18420 100644
--- a/include/linux/pm_opp.h
+++ b/include/linux/pm_opp.h
@@ -215,6 +215,7 @@ struct dev_pm_opp *dev_pm_opp_xlate_required_opp(struct opp_table *src_table, st
 int dev_pm_opp_xlate_performance_state(struct opp_table *src_table, struct opp_table *dst_table, unsigned int pstate);
 int dev_pm_opp_set_rate(struct device *dev, unsigned long target_freq);
 int dev_pm_opp_set_opp(struct device *dev, struct dev_pm_opp *opp);
+int dev_pm_opp_sync(struct device *dev);
 int dev_pm_opp_set_sharing_cpus(struct device *cpu_dev, const struct cpumask *cpumask);
 int dev_pm_opp_get_sharing_cpus(struct device *cpu_dev, struct cpumask *cpumask);
 void dev_pm_opp_remove_table(struct device *dev);
@@ -469,6 +470,11 @@ static inline int dev_pm_opp_set_opp(struct device *dev, struct dev_pm_opp *opp)
 	return -EOPNOTSUPP;
 }
 
+static inline int dev_pm_opp_sync(struct device *dev)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline int dev_pm_opp_set_sharing_cpus(struct device *cpu_dev, const struct cpumask *cpumask)
 {
 	return -EOPNOTSUPP;

-- 
2.55.0

