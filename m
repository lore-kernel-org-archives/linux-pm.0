Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314434;
	b=aywXDE2UFxY56N2V2hI4LImWmRVdnyi3tafSNFtsIbWB2h6YaFijTt/6w9A2p82ccBlB
	 sIOgASKlOc6sOAeXEtk7swTTEO07XYS5nT8jNN8ei7FZXEy75HNZzxypm5tpo8EBQAu8R
	 IWp4QdX0CDPGxTgraTC1fKVufovQy0nbXcke8cbLGd9+GDzP1R8C2HdKfJRBMql9WPjvv
	 0b6kk33BzaMsMzuOP4S6CDNWNXgxL4cHt+R2ThPZyVP48IXYdKJp8kXpnuA+EHrvs0G9V
	 q7mJvpt65iGm2pSUqouZYqLLHjsKMllCtz6d5h6UZ8yiXKOY9ERKoxloPwvR5s4KoBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ucj+ts67Cihuve9meu4ST0ceQ/NDdqVzvOB2vx7kTqs=;
	b=PRWjPtMycxUT+3kM31yADP2enmYkwQSLLebKrk848dKKvkM1reRWKN759eiJDm3TGveO
	 9Nqa0kuRch9ZyUyxG/93lRfHbWs+kfpTLXKX3xcfwDZ5JqzU6Cw/fEa/N56n+cjcP77TM
	 74gCpX4mLJVFB9t7GvaF9xSUxC3Btl/mCqjW4MpXhvp4B0pcyy5EkXx91E1tDFEHdLPM+
	 rRiEmb2THRghhnMSSlH1VYYxXyFEEImZjZrsly3bFkYxBV2XugHDycqJWzwKQ8+N7WvRp
	 2l8qxXXtDCE2V9osqSC9GKjy7pkBUGrXT9XAWyL52TlD+d7APdJBp5Ex7H6rwwdZM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMaSEKRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E73606A322;
	Thu,  3 Dec 2026 16:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMaSEKRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE371F00893;
	Thu,  3 Dec 2026 16:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314434;
	bh=ucj+ts67Cihuve9meu4ST0ceQ/NDdqVzvOB2vx7kTqs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IMaSEKRqXLy2IX1vROjLscLj1iNVmjpRpJn7I/khmjp6ldzi3Nv2mZTsa+YDGLRhD
	 6ftUwk1yYgxndcZR7xp6HA2Cjk7fVSC9xeGA1NlWkaZucbeGZwRiEehoghONbFB+XJ
	 sz0zr50CDnrtUlu7uRx61uRvtpvTvBSy4rtsL+tZlsIxfv9j8xpm4YH2fghchxOHmm
	 2FccCz16leksrxBHPIiCSy5KH0WSEQmWsTpy//GBKXL5cexyx5Djblexq+OPV9vKmN
	 vwnYVqo5or+xhEOoRCMq2g9Dp6iX5U5oEuBkj2zbzRFfqv2Vs1SeG3r5IBO9tDdDgX
	 D84jA2ie9uBXw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Johan Palsson <johan.palsson@stericsson.com>,
	Karl Komierowski <karl.komierowski@stericsson.com>,
	Arun R Murthy <arun.murthy@stericsson.com>,
	Anton Vorontsov <anton.vorontsov@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 05/10] power: supply: ab8500_btemp: Remove unused global device list
Date: Thu,  3 Dec 2026 16:12:26 +0000
Message-ID: <20261203161316.319090-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203161316.319090-1-lee@kernel.org>
References: <20261203161316.319090-1-lee@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ab8500_btemp_probe() links the devm-allocated device structure into the
static ab8500_btemp_list without ever removing it on probe failure or
unbind.  A subsequent rebind traverses the freed list node and corrupts
memory.

Since ab8500_btemp_list has had no readers since BATCTRL thermal mode
was removed, delete the unused list and its node field altogether.

Fixes: 1f855824757e ("ab8500-btemp: AB8500 battery temperature driver")
Closes: https://sashiko.dev/#/bug/linux-1b556e1a-3976-4c4b-a368-b92b6f64cc8b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/power/supply/ab8500_btemp.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/power/supply/ab8500_btemp.c b/drivers/power/supply/ab8500_btemp.c
index 1e11bbe3baaf..5dfee700d65c 100644
--- a/drivers/power/supply/ab8500_btemp.c
+++ b/drivers/power/supply/ab8500_btemp.c
@@ -76,7 +76,6 @@ struct ab8500_btemp_ranges {
 /**
  * struct ab8500_btemp - ab8500 BTEMP device information
  * @dev:		Pointer to the structure device
- * @node:		List of AB8500 BTEMPs, hence prepared for reentrance
  * @curr_source:	What current source we use, in uA
  * @bat_temp:		Dispatched battery temperature in degree Celsius
  * @prev_bat_temp	Last measured battery temperature in degree Celsius
@@ -94,7 +93,6 @@ struct ab8500_btemp_ranges {
  */
 struct ab8500_btemp {
 	struct device *dev;
-	struct list_head node;
 	int curr_source;
 	int bat_temp;
 	int prev_bat_temp;
@@ -118,8 +116,6 @@ static enum power_supply_property ab8500_btemp_props[] = {
 	POWER_SUPPLY_PROP_TEMP,
 };
 
-static LIST_HEAD(ab8500_btemp_list);
-
 /**
  * ab8500_btemp_batctrl_volt_to_res() - convert batctrl voltage to resistance
  * @di:		pointer to the ab8500_btemp structure
@@ -787,8 +783,6 @@ static int ab8500_btemp_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, di);
 
-	list_add_tail(&di->node, &ab8500_btemp_list);
-
 	return component_add(dev, &ab8500_btemp_component_ops);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

