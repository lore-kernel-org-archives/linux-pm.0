Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337476;
	b=DIcOOMMkTW58nkZTEtsovL3fhhV+Zez6NUaaM16XkjB81vRmzZoohC0T+dF39w+thxJD
	 X0ernt4rxKvuLWlDQ4LAY/nhl9gmJPvSP6IbIjNYHKsySk37zcTi/vqVXGhqY3rdGmeie
	 ahOOCbTQdvRrBZyKmgxj2ZMsMbKlfvDEicHmBZq8NTs+Pp6rHiRDBJFqNaItyv22c9izf
	 A1S31QO5yDdX8m/bvcFvzfGT7uTW3J3IlK4hQkW5FlXQoC+ZL1paAfUagTBGCaAkNPZG7
	 8UdqPra9wksvECAIvLj3XHBK2CGfpGZ4GiMPHQIujaknRuRlLLl7mTlFp3SGDgjSfNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337476;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=ruM19OTLkf/uSxhlfwsZPbByN/EjRLXRkwT/eMFrDzc=;
	b=xzznRsuarWB6h00yBbkhIVgs1i4PH52eV14ySMW9KS4u/6J805NytL1oXlG+Zw91l7Jx
	 M1LXFmL97ZxmYPwKaSNS8LKw4mgJT4hm1Z0meF+YN/Ydc3fZzPtVQhGa9O5Z1tJMeQ7fJ
	 ZmrYWuGa7ZiDxeFinUxOmS1Ea8w1I09kRxJn2KI15l4nFPB/ZeO+IdsoSoQEbb3yFDgqX
	 nvz8d9J4QLbP/CD1vOP3T2yyijn6itGJpKlFFRK0Qw5qa2HqUFtbAebDbFCurDdcRoz+G
	 q+O6prArkduclcgQlYZGuxOAa+10HwXIHHKz/JeOduUi7XxRaT0QXdiuTUI0Oo9T4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=uYoHLkZ+;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0400C606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0400C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=uYoHLkZ+
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jpbp82HDBz8tr8;
	Tue, 15 Dec 2026 13:24:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797337472;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ruM19OTLkf/uSxhlfwsZPbByN/EjRLXRkwT/eMFrDzc=;
	b=uYoHLkZ+pafniHWPmUqQEiMbs9G4f7rcAgucmIAiuENm5EvRYxXyEtp9P0SRuaNndV1BmW
	bzK5xLfqzH5sxJVVa3Pt2cznA/nqxYh+aTL2Wn6fsoAJTtpJZIn3RcObgFs1+tOCvZPZbl
	UKJJIBNit75KFRiwd7AGT1V6aeaWKweHF9hCaf61UbInVvabGG+SLe8vgOz+lUFRMx0Gb6
	io5/jT/aws4LTq2AVr5aDXst/0EqyyiigI3a3JegLZKMMkdcpc1LxhOJG8pw1KaPYxiyW7
	aT+qgrtXroQNlEPFc712fE+jq6+jZ1nrSiDkSTm+sXYSacjLWp3AQ0Yve8JVSA==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Tue, 15 Dec 2026 20:24:00 +0800
Subject: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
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
Message-Id: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337453; l=1887;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=UtYnIHSZ3aIn9WTk0+oWfGgDHhPoMsok2zlluj5Lcls=;
 b=EcDzOT7POfIxvNogY7DqN5FPW0Mzf+im7E2lGLkcVRbbyJsCUiGPoDKYE0+qOjLth/GvawqBI
 wAZIeVSE+0IBet5QlsaemQb6PBCGpnxP+qEbRLwWoUA1x9QXLh56gs0
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 7dd7f97cca40a74f551
X-MBO-RS-META: j6k7h73j5jrrnzffceqam8sedaurfm9u

Add a sync_initial_opp flag for platforms where multiple policies
share a regulator. When set, apply each policy's initial OPP before
calling cpufreq_register_driver().

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 drivers/cpufreq/cpufreq-dt.c | 13 +++++++++++++
 drivers/cpufreq/cpufreq-dt.h |  1 +
 2 files changed, 14 insertions(+)

diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
index eb15650f99bf..f4a861bc88dd 100644
--- a/drivers/cpufreq/cpufreq-dt.c
+++ b/drivers/cpufreq/cpufreq-dt.c
@@ -280,6 +280,7 @@ static void dt_cpufreq_release(void)
 static int dt_cpufreq_probe(struct platform_device *pdev)
 {
 	struct cpufreq_dt_platform_data *data = dev_get_platdata(&pdev->dev);
+	struct private_data *priv;
 	int ret, cpu;
 
 	/* Request resources early so we can return in case of -EPROBE_DEFER */
@@ -293,6 +294,18 @@ static int dt_cpufreq_probe(struct platform_device *pdev)
 		if (data->have_governor_per_policy)
 			dt_cpufreq_driver.flags |= CPUFREQ_HAVE_GOVERNOR_PER_POLICY;
 
+		if (data->sync_initial_opp) {
+			list_for_each_entry(priv, &priv_list, node) {
+				ret = dev_pm_opp_sync(priv->cpu_dev);
+				if (ret) {
+					dev_err(priv->cpu_dev,
+						"failed to sync initial OPP: %d\n",
+						ret);
+					goto err;
+				}
+			}
+		}
+
 		dt_cpufreq_driver.resume = data->resume;
 		if (data->suspend)
 			dt_cpufreq_driver.suspend = data->suspend;
diff --git a/drivers/cpufreq/cpufreq-dt.h b/drivers/cpufreq/cpufreq-dt.h
index fc1889aeb4f1..e926298520fa 100644
--- a/drivers/cpufreq/cpufreq-dt.h
+++ b/drivers/cpufreq/cpufreq-dt.h
@@ -13,6 +13,7 @@ struct cpufreq_policy;
 
 struct cpufreq_dt_platform_data {
 	bool have_governor_per_policy;
+	bool sync_initial_opp;
 
 	unsigned int	(*get_intermediate)(struct cpufreq_policy *policy,
 					    unsigned int index);

-- 
2.55.0

