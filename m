Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337482;
	b=cLQiZ59JiJ1bTou1KqOtc6XKvcbYiWn3+od44nyRT0NybXrbr/y9I3NI1B5mxVeN84mP
	 rJ5/M75X+WGUZAm+e1KJIM9O45LB+jasibNGcrRZVpOZg2KZq3gGHC32mgp8ISI4YhTpJ
	 xzT1+QV+QjPniJeIz+ck34QHa+JSKkVbPHBztxKhSRM99mM8eYIG8C0oJd8AZr9z3eK1p
	 VJfwp4/fPB80pG0rvwaMSksVaUw4v5NR5qVEmb/b09xQmPT4qOxEsKPu+rU7X6ZrOzLxk
	 hQhtbZmXPE8eSvwfKOW1/eKWoWUes8sal20cnhFcjJbNZzeHnz8RmpeZOi93ktrgNMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337482;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=sEecyGqbiondsNgcnsxWS4eMdi/qH9wNH2XQ3IfhJ8Q=;
	b=B7uk/IoIhxa9F1txlQK3Odjr/f6QRrKq3Czsmomz6oZ5gJpGSu6Lh5DdPjTX+x9usS+P
	 FmWf7TzRZC4qwpYjciYrVP5w/tfarUWz2Va5RDEsPdd6k8dZZFuysobPRCiLpSFY0OVqw
	 aaFqB+iJrFXq5RJp+6f2E3qacyxh0y74RLH6c9ZQGJkLxMjmkuuZJ1V5NcYirOtjExsXa
	 KzsYs4hB9NzUp8vZ1Y3IO5ob8gQcZIA58dCPSeAzG2H8GYWvKuxqf2RCTAQmT1UtPioJ7
	 tZVsn6SMbEGnkBIk7AJK67+9oqlM3wkRmhOXbPXF0OK/WseCKK+BK+lxSYaegdSBk3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZIs+61dW;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FEE606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FEE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZIs+61dW
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jpbpG5GWJz8vl9;
	Tue, 15 Dec 2026 13:24:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797337479;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sEecyGqbiondsNgcnsxWS4eMdi/qH9wNH2XQ3IfhJ8Q=;
	b=ZIs+61dWiIFU/2XfqnzS0iF/pe4oLudHDfmOUns6PdISvmh09BTuEzdziZckktp/ojyreK
	nOjWp5L9VqLsu/+9g3qHK6/ARa3oLJybU1ieMND228g1zwNckABXDrHJis2VIPoLmLxuK3
	sAR6XOScLuibBJy5UmvXNftljpHPXocRsI3Ui9W6ioG+y9kWiMrn1C0UNVWu2PnlQ+XojV
	2utK9jAMCIWRDTO6klo/gxy3bLtW4bjFam52zjPFEpKn+BUz05hoNqaOOxuewuuHWKDc0E
	4dtlb7FeGe9ceQ4JtkzYZAlbXZaRnpI6ZlyMdV7UENdrLurh9Ir/aQa+2O8HEw==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Tue, 15 Dec 2026 20:24:01 +0800
Subject: [PATCH 3/3] cpufreq: dt-platdev: Sync initial OPPs on SpacemiT K1
 SoC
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
Message-Id: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-3-a0a03cd70564@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337453; l=900;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=A5vVj5FeSSTxiK5gr1OSk8biglOtVt02FCwa+NUlCzE=;
 b=PbdXFrdaj8Z6IhlOVBMIgcbXegDFFaTv6wAyD+GAhcjUhPVAS33zk37U02sP4fRaLC7kGEh1z
 Qp5zf49uXZhDhFqlnyUXsaesj+YbQbaoWw32eYZp69/07ujBwlZyow7
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 072133612d39f96e0b3
X-MBO-RS-META: 9qoqxs3sb9sgjkd9e8h7cyytxfu6h6zi

Enable sync_initial_opp on SpacemiT K1 SoC to ensure both clusters vote
for their boot voltage before either can scale down.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 drivers/cpufreq/cpufreq-dt-platdev.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/cpufreq-dt-platdev.c b/drivers/cpufreq/cpufreq-dt-platdev.c
index bce4c87573a1..553a6c60b202 100644
--- a/drivers/cpufreq/cpufreq-dt-platdev.c
+++ b/drivers/cpufreq/cpufreq-dt-platdev.c
@@ -81,7 +81,10 @@ static const struct of_device_id allowlist[] __initconst = {
 		{ .have_governor_per_policy = true, },
 	},
 
-	{ .compatible = "spacemit,k1", },
+	{ .compatible = "spacemit,k1",
+	  .data = &(struct cpufreq_dt_platform_data)
+		{ .sync_initial_opp = true, },
+	},
 
 	{ .compatible = "st-ericsson,u8500", },
 	{ .compatible = "st-ericsson,u8540", },

-- 
2.55.0

