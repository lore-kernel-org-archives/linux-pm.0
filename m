Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942667;
	b=rJem/FVHIGV+7rcXnW/MjnggA2IDsZvp/0PbGmi0WnPxQZrWF/LIZrEpLA2xuQUPyJKw
	 vXQq3Lkb+O+TdRn/xexpzqsSL62Z/WLJVh0OIf+nOx1PmS537KW1UawQyUcmUm/2yXpIL
	 wn8ESOBcalJbZZBePa7x6KuJJkEqZP4M6P1au+ypYGSTHD+e/mVzh/putJeCu9W5YiVHJ
	 87ZgWbqhgdOkAOZNodz9uMmgvdmg1j9NOcfwT4AnokWvbFbYkZo3Nui9qmUR+Y17AiMKe
	 3OaLnB8CTxFych5ZZBy5VltP7rWJAU8gCFmsD+Vin31OshEq20+gHYiPEaH8xGL1Jig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942667;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ofgnMHFKz/H36LZr3bJ5A6W24mKHjfPcpHwVOLaklCo=;
	b=WwLckrIshRVMmUgCh8BDVrT30HE31n5qXnOSlAc19Q9De2N6ynvQ014RF2D+p6iPdi6z
	 KaJu4pr80w9MzP3aFsSBLTYMDD3bt4GB2vzvao84rWup0+acTQLNKhHAHE8XqAk7Pr0If
	 tcDqOOMpIct3uO07LD+U09SlznwuSI2pVeu6aWxDOcxYPKL5j0FCI05YDkOFsqyOydfDN
	 vIvPB448Kjl5b+0vdPLXgpw7r5/8RVYqwVhmp1ndUoCNFu6U/hfs/Jxpc3uhrZlCz1f0q
	 lbsGaWyhleNNqoRQMlW2uxPkQUzRgZ2HJ5hf3j4gfz9xPdr/3tkhizdu+lJ68sFDpnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0XCD+C1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E255D606A334;
	Tue, 22 Dec 2026 12:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0XCD+C1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797942666;
	b=XCRkO3KhkMEVH7mPGr9fZ4tsjOUjlOP8Y6zF3UH7egibxqlCBcUVXAorQfseTuQTXKho
	 edAcyGUuoSKiNliSBeuyBjmi7VorVucd9lsPQSVMIMTZYjDVStZ5+L43hdkZrfa82qCpV
	 lf5Q0FrNRR0ru4g4H1k3su//OrYUf6TMnAoTejXA1tPTuu7sCoeRipdT5GSIaOKSBuWpT
	 s+uf6JLZZrRELP6BGrFbzMlrKi7IErV0RXhPcfRzO6uvZPYYcdZOmeQL7Tt0Lfkpkywe4
	 tYT1PJrhTub3RZBazNIKqxHpDi71+Vq7ijgedUoOMviFLjBi/+04QSgFHkdxQaixnJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797942666;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ofgnMHFKz/H36LZr3bJ5A6W24mKHjfPcpHwVOLaklCo=;
	b=zDKdWRAifjrs4aODQRU/lS/OFnSCETsThP8+LvJ92YIdPfAqI0evuxnFeYP/DE/6pp67
	 KyO+SdYm2MbqVEzZnO7r6lwwRfIYaQY7rSsQqB4Iypm+7b4qVozrXmtCBMpBQ56rj3ZhT
	 loizJHLtpX4Mbyqf6u/JBvSYxy8LmQk43+SoSDrCG39tm9OtSp+cO/6+kU3AcV5lLo241
	 IvrE2sH1MGr/vscBdDFZblQ3oN/t3xHm7I85M28COraU959t9eD8vGOc5R7PUatQXO/bS
	 v92ZZms9uu6ktj94QfG8MUrG7zugmSXNv+PPTF+BzGTFG2/r6dYvgrIpPdaamV6dr4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CD391F000DC;
	Tue, 22 Dec 2026 12:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942666;
	bh=ofgnMHFKz/H36LZr3bJ5A6W24mKHjfPcpHwVOLaklCo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k0XCD+C1f1wnG7q8i+Imd9mG6yrZwBWO02byXnFE+kL/zdr0sR+C4nqIIodNzlyYH
	 9+qe0f7FGaE6Rk2tHNnD9MZ8ajDJZgYva+98Jc0hGRIDtDavpjE+8OLqecS2pR12Mr
	 vbw5p3qC6122+TbuzlAFe7hwVtYDo5oF8AgMCZzxakDZOf6/NcAenndhPbSaFKMQNK
	 e708qiDpuYtzRT8YVs0xEwWs0Chp5gzz12tDcXlWLT56pIaqAdvETQ6c9aC5eE3zqy
	 2I06wtY01nByWBpJgWnLNzRGOJGi7SsQ3O/4n2IjvZWEF0pepGK/zHeav38chfpwA2
	 K2KH9troFF4hA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D18B056799;
	Tue, 22 Dec 2026 12:31:05 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Tue, 22 Dec 2026 20:30:58 +0800
Subject: [PATCH v4 1/3] cpufreq: dt: Support multi-clock OPP tables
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
Message-Id: <20261222-opp_core-v4-1-56dd866779b1@amlogic.com>
References: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>
In-Reply-To: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797942664; l=1373;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=vwAEzjCiU9u+pj3BW9ngfMC+0MHR63hF28Mvfsu70E4=;
 b=f5NdRM0k/suQtvqIxIPjKdU57Js98IUp22XYRBSlUoVqsmN67+J2diLCvUoZLXGvqk3GN+VAE
 UbidFsKFr98Cv5nsgh6TtDs8DSxJCbfPMhFLyJ31DmldmxUnTsoO9y8
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Chuan Liu <chuan.liu@amlogic.com>

Use dev_pm_opp_find_freq_ceil_indexed() with clock index 0 to find the
target OPP based on the primary clock.

Then pass the selected OPP to dev_pm_opp_set_opp(), allowing the OPP
core to configure all clocks associated with the OPP through the
config_clks callback.

This enables cpufreq-dt to support multi-clock OPP tables while
retaining support for existing single-clock OPP tables.

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
 drivers/cpufreq/cpufreq-dt.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
index 7d5079fd1688..0be527d9ca66 100644
--- a/drivers/cpufreq/cpufreq-dt.c
+++ b/drivers/cpufreq/cpufreq-dt.c
@@ -51,9 +51,14 @@ static struct private_data *cpufreq_dt_find_data(int cpu)
 static int set_target(struct cpufreq_policy *policy, unsigned int index)
 {
 	struct private_data *priv = policy->driver_data;
-	unsigned long freq = policy->freq_table[index].frequency;
+	unsigned long freq = policy->freq_table[index].frequency * 1000UL;
+	struct dev_pm_opp *opp __free(put_opp) =
+		dev_pm_opp_find_freq_ceil_indexed(priv->cpu_dev, &freq, 0);
 
-	return dev_pm_opp_set_rate(priv->cpu_dev, freq * 1000);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	return dev_pm_opp_set_opp(priv->cpu_dev, opp);
 }
 
 /*

-- 
2.42.0


