Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751565;
	b=lHvzVhcQXux5eFQ7vhsrTcD+zsYl6SnEgqw4PDodV7rvJQYXGB7K6C9bfANiwfmA3LUX
	 waICrEObU/tSdVVbcrsQBISL4t1yN0zOPVc6YYhTJZ15wpqdm4zzbz1RlJrbGZWyT/f89
	 8ifYmIuhcwzG3yXDaEWrS5n2nnn05UwWZ6knsX1jcalj1iDYR/rF8ftbFKI5ZOFkHthK7
	 0mKMYPqPPVvFGxW2jB6EH02hEGNItYTidSF2bnUJuvdDI0WtIHb8Z8O5J22fPaQcg1cfh
	 ECz36KUrKal0zF5wmNhlHnFvH4gLDEu6DQmKfffwZS7nkTa5ZysO8hhSiu5gLHJtBgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RewyVPE+J+i/4kY0H/hPXuCvF8WhxWNB6D+DSCQIIac=;
	b=qjBlTwg7J6HfYDs2RSvZpEtgDVSgXvovClpmomkiEj7nTjPKT9Of7gLSmOnhZEz7UI+t
	 K7dbEEAATNTeytGJN97U5YyXFBIl5OEu/5k6eVyqg+/1wnTXm7LP9Me3JwSVX+cHwgyXP
	 3OaEVZlhLsZVhvpOanxSMIXz9Zol0DBoj0Gh2qtGm4mHUFuu3FzrlcfdOVimi6DMZjVlA
	 gmOMwKhdYwvTK1h6OiLnEeBVj4CJ4jN5Ss7fn5wKnxFMjD36gW7rpDgOmC20KqE0EPeCb
	 SjMwu9s0UBtsO+Q7q8LooJQHMdmdfgPIcJupVxJe186XGYN5qmkFaQ3Esm6THzsi23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NoS8Nqs/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AC9606A685;
	Thu, 31 Dec 2026 21:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoS8Nqs/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE9B1F000D0;
	Thu, 31 Dec 2026 21:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798751565;
	bh=RewyVPE+J+i/4kY0H/hPXuCvF8WhxWNB6D+DSCQIIac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NoS8Nqs/obao1teGz+Q8JXTO6va5RTONiUUqI2V0wcPXlmWiimOg/pX+Ecx/AUZME
	 LPZVo6o8Y+48o0P8+MpYhR7szDUnOEFPYCSVeZFKUIBOAtFaSnIgbqHaauB4Ll87v2
	 4nWQH4oERMJaHnQ08s9drjFS5x9RD95nrorZIfJvpvhFbWeUIIuZog0Ez767YRPTYK
	 JNTMo71ifNVaB311O82FlsnniAsRmOdnhdpWnjaKcv62sqODdNROh48hd/oJ5Kk//B
	 bzj6la1GM3F+tqPdpkPZF1mDzKSuVJ31510k6yT19d9oeq9sZJuK+1NIb+uqvwK1nO
	 +86mfG1NGTxKg==
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] power: supply: lenovo_yoga_c630_battery: fix oops when the probe fails
Date: Thu, 31 Dec 2026 16:12:38 -0500
Message-ID: <20261231211241.900903-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231211241.900903-1-sashal@kernel.org>
References: <20261231211241.900903-1-sashal@kernel.org>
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

If the EC does not answer when the driver is probed, or if the battery
supply cannot be registered, yoga_c630_psy_probe() jumps to
err_unreg_bat and calls power_supply_unregister() for a supply that was
not registered. ecbat->bat_psy is NULL in the first case and an error
pointer in the second, so the probe oopses instead of failing. In a VM
with an emulated EC that did not answer:

  BUG: KASAN: null-ptr-deref in power_supply_unregister+0x22/0x130
  Write of size 4 at addr 000000000000061c by task (udev-worker)/177
  Call Trace:
   power_supply_unregister+0x22/0x130
   yoga_c630_psy_probe+0x325/0x3f0 [lenovo_yoga_c630_battery]
   really_probe+0x2ac/0x680

Return the error. There is nothing to undo at these two points: the
adapter supply is device managed.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: db9cc848128e ("power: supply: lenovo_yoga_c630_battery: add Lenovo C630 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/power/supply/lenovo_yoga_c630_battery.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/lenovo_yoga_c630_battery.c b/drivers/power/supply/lenovo_yoga_c630_battery.c
index 01d356bd538bd..7afc3d6e655ec 100644
--- a/drivers/power/supply/lenovo_yoga_c630_battery.c
+++ b/drivers/power/supply/lenovo_yoga_c630_battery.c
@@ -459,12 +459,12 @@ static int yoga_c630_psy_probe(struct auxiliary_device *adev,
 	scoped_guard(mutex, &ecbat->lock) {
 		ret = yoga_c630_psy_update_bat_info(ecbat);
 		if (ret)
-			goto err_unreg_bat;
+			return ret;
 	}
 
 	ret = yoga_c630_psy_register_bat_psy(ecbat);
 	if (ret)
-		goto err_unreg_bat;
+		return ret;
 
 	ret = yoga_c630_ec_register_notify(ecbat->ec, &ecbat->nb);
 	if (ret)
-- 
2.53.0

