Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914878;
	b=v4vUQf20pPjJHFCb0Ihktrj6YkoKe6qX52EytUBfIEgwu/Tu2yLfjGsRF+uNUzcdE9GS
	 SExd/vSd7wPSPRuD/qWxDvyjCvImVqIh9QIsRIp2uPi2R7t3DeFGZPYeEg4zdRf5sMUBG
	 uV4ZsoDUCwB+HiVptb4QucBK18MSIY9krNVM8sVj9h7kiSBz1vYcv/QuIXntLY9B2uX/t
	 pra/giOJRuf+VbWpXip4aNPmuwPK1afXLCh+NolnYx4YtXhAbLRNL/+Nq8jeoCcTv3sfo
	 WKhG4ZOoH87FQkeacI8/I41pi57qXh0+vn3+c0fLV/iSWfC/AU+Efn5eNfXMQkLaEvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914878;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LW5OIb8VthWpnEcNJKN/M2bRZAsSNGKb74DLV+atibI=;
	b=jqJlKJjv581BhpTZ3lzxaTz7TbocSI/ovtD2rdIwNf+bU+ixP0pqO8ukD0YaRLXoz4sk
	 vqr7BkR1mffnounoprXNUZUWAnw02hv1L7fXWx87GsVcrg8JgDuan0bGMA4KQ5txaNj3x
	 bqnZjkgFexKYGs2SLbcpE56MLy9tKrmKgCClaCc6BvvZU7r467WqR3hs3u7nK1RjmYjKS
	 COJqtzWehtQzPyYR7syzYik4RJylEkVXJiSe5TQtBdrrBx1rwBDI1q+C7cw2nR0nbtxTl
	 xa5PR2IQBpphlfvcpIkGTW00CKj/rWlslZy6P2TuDMYNv/gnxqty25Sm5tp7ep/s6rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaerUCoJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C807606A69F;
	Thu, 10 Dec 2026 15:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaerUCoJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796914878;
	b=JgvF5saSYbwVvKABgCCQO7+EXreneUfduwBpaF5EFkeaLybPiHon7OTEWiuBm6tuETwR
	 n+44zHc7CwTUE63aXW9PghO00aoWTxVlQus6KlXDaRjpNE0/Hlp/F6XETqDyC+492A2+n
	 3qUzgqWruooKtxhzFCera5aGVcZIsLYaOhCSAJyoNOQxMSiddTmXPp6fRgiGyjbgVPH56
	 jfHwIsDAR5O7c1YZOOemg+7Vq1/YMAGePweR3lQX++8KDKeyxKz/qMhl5M7KHFrd+Faxi
	 mSe4POIzYJO2/ao04DG1i2iC18sAgyxzRPxlcjjCoZlSBwznSce+p8+HlnxOUkAjVAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796914878;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LW5OIb8VthWpnEcNJKN/M2bRZAsSNGKb74DLV+atibI=;
	b=Sy8bumPgIn9zrC9rb7N7SnOIMqwvDYhQu2OfK4adOaxqentRFoKYHAgimoPFXpg4rtZQ
	 UGr0vvT+fGxwWOs/vHQbcOgfx2CyOyyakbhJsOtKTd73QsmpheQ9tAmVrnqRPfUiRHzU4
	 AuVMXmbVLe/xGdipn4MsQYjd01CjVLz6zf6/cm+Wi6nT9WHMkfwoRCC1d38mfVaLnqeyY
	 qo6W/yv0q4fgElYkQdfCvhJf7ifnWZkR6MMeGaHxFcusSaTn/nuY6BTXbb8YhlYx9osph
	 QwTiWBEdOG63RBaUucF6/6m37XLEBUZv7IxAYfthwwzULgeeKan/K4xltRX64zJ51vA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A992F1F00A11;
	Thu, 10 Dec 2026 15:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914878;
	bh=LW5OIb8VthWpnEcNJKN/M2bRZAsSNGKb74DLV+atibI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NaerUCoJ19sEStG7ws2MM4CDa0/GkKTICqqzoH+w1KdvL7IlxiipeLueSlBb4lTjf
	 /Qxd6tYuV9vPPfus4Uz2VEOxXKMhbYd1QpzwpwMp0oH+vnQgOjF7Btx9zUkmAbvkfI
	 YPXV+VnMqtdmoZ7q8R3V1/O/F2VBOygqo34QZ/lAh6J+YEQBrDrhYWokO4Rn68In27
	 XMGSpruURJDRKPh2RlXokLtuK5P2ZJmCLB/qZnC1epSAqbZVXgEKWd8TIiv1XrUQz6
	 OqLcHufeSu3in+hatkq31C+JcqssJ0XejrjxDI9yVxqQpO5pTA/myJ32Q2xN2pJ6CK
	 RGtWEB8a8yRwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 364D35211E;
	Thu, 10 Dec 2026 15:01:17 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 23:01:01 +0800
Subject: [PATCH v2 3/3] cpufreq: dt: Support multi-clock OPP tables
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
Message-Id: <20261210-opp_core-v2-3-ee08f482ac24@amlogic.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
In-Reply-To: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796914875; l=2479;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=kDGr5keUDktcpoLe5KBsDt8tdt0gGiQ6GaeZwxIpTqs=;
 b=2K87jPSQJ/I0rhjjfvE+AovzZyJFnx4DbYw/tQize/JBpAC1+jEQOWvagfj7tEyFnMDRAtt5i
 IilifC6+ExgD6+cK5yl4QFhcX0aWC/yW8ibPnpWpDGK7K27PM0APdb/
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

For multi-clock OPP tables, use the primary clock frequency to
find the target OPP, and pass the complete OPP to
dev_pm_opp_set_opp(). This lets the OPP core configure all clocks
through the table's config_clks callback.

Keep the existing dev_pm_opp_set_rate() path for single-clock OPP
tables. Use dev_pm_opp_get_clk_count() to select between the two
paths.
Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
 drivers/cpufreq/cpufreq-dt.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
index 7d5079fd1688..feda57a81ad4 100644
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
+	 * The cpufreq frequency table is based on the OPP key, which
+	 * corresponds to the primary clock's rate. Use it to find the
+	 * target OPP, then let the OPP core configure all clocks through
+	 * the config_clks callback.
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


