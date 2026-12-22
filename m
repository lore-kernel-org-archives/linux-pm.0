Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942667;
	b=Yte6kQgfg0b1f5qH1fAZWAYcptIFprrj2MLUQUgUnvNRgs1JwNDDkOooWvrYDcF5JkU3
	 zU+qH3PlXEJgIcMPjLHIJ2mCQyvM361x+tkwzg1sUYzi4epuUcHrY6Ex2FvEMA+kwnykd
	 b4yHLnjgnV86oLsQMSVY7IIDI/tSmmtXwtam2u/7t1dVhJ+9kACaA5+/9I6gzr47TtUab
	 Yd4367qujH3ruSpYvghJ2wTWuQ4wEpKBRI6eSlz4Tmat2CfaBtldWMTTSs00J9H+Tb3ch
	 i2zGwh6rL3PUkkj6HxSnfm2KI0tFC6uEwwZOKfISdm11r4AqK4Id9jOmf4zm3WuN4Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942667;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nMW0RVVxn3cGsGkFz/lchAcd+nHZEu4xrmjgcGFSceQ=;
	b=i83e1I7LEbllii2k78vNYheYg0HHmMGC0lJZIgduYhneLZxsaU3huMcGYeZyUUQqUvcV
	 srdTw39HKyq2kljqY6cT7Yd/ZHv7HNY1X+4GVdbPfXYJWS5nmp6El0x25xKWURjyTH0he
	 CqWf89FiDWm7j92DBwjTRA3xgioUzCS8cDFCVscvEucMJnLNCpeAUqSoeZ9cv5qobgE4z
	 1LLnLieQSqQHV46C6HBgC+bDOtxAVoMbYPIVIcVOnA31INWU1jfAll5LmJZiJomKNdrzk
	 /IAnOamuA6fR1ib+TAApfht5WNoNmI/nsX+nYo7dSJXG2mySHfkTcnaGolgMZIiqRqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAqVNpXg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523D3606A681;
	Tue, 22 Dec 2026 12:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAqVNpXg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797942667;
	b=V1nlRvb8M6Bxv4fdkgrWcYwzHW0stDUd7bioHMEp8e1TtVIt0ZwT7lo7+AH85GTLICOv
	 oFjMlp8N4Ebfv1CfMS7knba1nVmj4HaFdkJ7f5GsQ/eyCLfiSoq4/0XKYv+50uSaVTF3l
	 rQhQwgPyLf7efZZwGn81uVt1kwNfViRNObPoGQaMFd+Svpw10lb5d8xT+hcNyL485ke0U
	 pW6ZxCYQuw8QlOJw5zY6rhj8LnNM9xxgvF5FY8P1gLXrWkiWXFfMs4I5xOnKkvaYwBF+7
	 r2LJyP7sCatWKR14A9rpC6kdkBH2EUeIqb7P021e+k8bmrCD6b3bfB1ooRAEFh+rhSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797942667;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nMW0RVVxn3cGsGkFz/lchAcd+nHZEu4xrmjgcGFSceQ=;
	b=nSO9H2PbKQMHhziABxsIp9KxBt5LXuoHaNnGtLSKjwF5lyx3tHBKHG+WE0uG/lw+onoU
	 8ZyFx+VjzXhW94dMRNUrvszUczDcVyKp1cE2+d1Vobd445EbBy7zANoT7i5NM4QgYPmfZ
	 PkF/SJkTBbStGT+MIF/xDzf0VRgJx9O/Cwm050dWg+sgnP6pikUuBtf/fV3HJzBZ0fsFJ
	 JrOZdaiXINLWErmFnEOQfOvbycpA4ONhiyUK668Vn16wbIdB3WzNwoZO6cmrannk5dDBs
	 gwZDKzZYTPUhHdwgY/JgApgJiyBjlIm0NT+8KwsqxLUv82EsnFbnWnyCElMLN8ogOjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8859E1F000D9;
	Tue, 22 Dec 2026 12:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942667;
	bh=nMW0RVVxn3cGsGkFz/lchAcd+nHZEu4xrmjgcGFSceQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OAqVNpXgU7PJ/WFUhtcICu2CoQ8fJQtTeSyjSbllScMJMJKLgntkaofkZW4WjZUVO
	 1dP/x+BQl82Wk+6wGQ4VB0NjE06FCSwsayxNMikaPXVeUw9fh6I5LgvLSkcqd93q4f
	 X7lgfiL/oG6KOlQWIh1GpiYzaa4q9YGlvKtrXPiEjFUkro2BzErcAWmQ9COhz5wjDe
	 zFSjusoLhCNSFWOkB8QrHCKO6sySWds05H/8kyUxeFyeoZIJut73Vrqg5nd8PPb0fr
	 POr8+5UY8L4Vb50TFBWHw7LlhqCKXXrBAl3LhzxmxUK/z+SJJ4urJCFn71gFX0DhzL
	 YwbZ8KZgjhXcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1994C56795;
	Tue, 22 Dec 2026 12:31:06 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Tue, 22 Dec 2026 20:30:59 +0800
Subject: [PATCH v4 2/3] opp: Use indexed lookup for multi-clock OPP
 consumers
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
Message-Id: <20261222-opp_core-v4-2-56dd866779b1@amlogic.com>
References: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>
In-Reply-To: <20261222-opp_core-v4-0-56dd866779b1@amlogic.com>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797942664; l=2249;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=zuxMR3KUbETyPEijq+0OGgeEd0TGRY23ipXovOaWm7U=;
 b=jpE/PZAG7ehTjesHCmX5+PYPGX/3XqDeiDNZW9QGbPJEabYz6/NYk/7JkvJqJDqFUF+Q7jOlO
 2K6NaoFvdSLBrFiAg/HSeWN6IqxXDNNsmQrCMA/6sWwEUd9N0Vi6J9u
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Chuan Liu <chuan.liu@amlogic.com>

The CPUFreq frequency table and Energy Model helpers use
dev_pm_opp_find_freq_ceil() to look up OPPs. That API intentionally
retains its single-clock semantics.

Use dev_pm_opp_find_freq_ceil_indexed() with clock index 0 when the
OPP table contains multiple clocks. Keep the existing lookup for
single-clock tables.

This allows CPUFreq table initialization and Energy Model registration
to work with multi-clock OPP tables without changing the semantics of
the non-indexed OPP lookup API.

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
 drivers/opp/cpu.c | 2 +-
 drivers/opp/of.c  | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/opp/cpu.c b/drivers/opp/cpu.c
index 0ea69c5c5001..875b7933819e 100644
--- a/drivers/opp/cpu.c
+++ b/drivers/opp/cpu.c
@@ -58,7 +58,7 @@ int dev_pm_opp_init_cpufreq_table(struct device *dev,
 	for (i = 0, rate = 0; i < max_opps; i++, rate++) {
 		/* find next rate */
 		struct dev_pm_opp *opp __free(put_opp) =
-			dev_pm_opp_find_freq_ceil(dev, &rate);
+			dev_pm_opp_find_freq_ceil_indexed(dev, &rate, 0);
 
 		if (IS_ERR(opp)) {
 			ret = PTR_ERR(opp);
diff --git a/drivers/opp/of.c b/drivers/opp/of.c
index ea9380079578..84de80be87c4 100644
--- a/drivers/opp/of.c
+++ b/drivers/opp/of.c
@@ -1442,7 +1442,7 @@ _get_dt_power(struct device *dev, unsigned long *uW, unsigned long *kHz)
 	opp_freq = *kHz * 1000;
 
 	struct dev_pm_opp *opp __free(put_opp) =
-		dev_pm_opp_find_freq_ceil(dev, &opp_freq);
+		dev_pm_opp_find_freq_ceil_indexed(dev, &opp_freq, 0);
 
 	if (IS_ERR(opp))
 		return -EINVAL;
@@ -1495,7 +1495,7 @@ int dev_pm_opp_calc_power(struct device *dev, unsigned long *uW,
 	Hz = *kHz * 1000;
 
 	struct dev_pm_opp *opp __free(put_opp) =
-		dev_pm_opp_find_freq_ceil(dev, &Hz);
+		dev_pm_opp_find_freq_ceil_indexed(dev, &Hz, 0);
 
 	if (IS_ERR(opp))
 		return -EINVAL;
@@ -1521,7 +1521,7 @@ static bool _of_has_opp_microwatt_property(struct device *dev)
 
 	/* Check if at least one OPP has needed property */
 	struct dev_pm_opp *opp __free(put_opp) =
-		dev_pm_opp_find_freq_ceil(dev, &freq);
+		dev_pm_opp_find_freq_ceil_indexed(dev, &freq, 0);
 
 	if (IS_ERR(opp))
 		return false;

-- 
2.42.0


