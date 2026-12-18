Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585179;
	b=F5GIjxSBP5s7SbWDBgoXRDT+lFqN8aqdzeYgUZ0/5S4eQ3EjFIXLKX591vRL1k4sBEk4
	 +EUOZ9M+31SuJCoou9Sa5m2L16mSOVboRWay41D76xlk9DgQRbdTHHP3/ZvxBlrehSR1a
	 v9A3vY+GWe5BpKtB6/cqiT8ZSlXdR+p3fvp2LMp5TdoD8VIpYNb6lFJ5CH+GZguACNyyl
	 NyqS77235b6ks6rvKoQ7KLfZMvW3d7ZTFkR8FE+TyVIKaUDDph6Qe3dXLql/QfCHDihJ/
	 W9BGVK9jwP9h70A5WEYBnAADLJDnWUrnzqXbogyMl6zjaLzjYu8g/xK2Hm/gtfoO1Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585179;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zyrleSqLcH2xUGzUk48fGvX7DUz2p29nFEIaUDJzCZU=;
	b=yNNA3QmOwf3y8xTvwuGgMYMWNjeqPQULn9u9Z/K4IJPtrVzIB1IwR5JUmSq21su+IATK
	 pBOJTvwpb3tx81tstockb/zwqOC6ctX9GfEWM1vqbsRQQ2oqszj9BJkF8zpvMb8zuz6dx
	 uonkJ5UKIg86eYFKS5+jd0qW4wXe/WI16u+xQdZKltS1P+L8uIjfMGFG0J23gaBQRQ9L2
	 3ELpElNROqEZC9eSUZQGMgDnBB12S62xUYAJqqiNMOC5YdKAc/OD+oL7cnwhcbGrNfHFu
	 0sFo2QJBpGbDQfqARc+iCpUI7FVqKOcqFCcvXO4mLRRVWb16yGNEVG0UMOtsqvu5XYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9A+wGqc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8862606A69C;
	Fri, 18 Dec 2026 09:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9A+wGqc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797585179;
	b=DCX9sGcRF+soBvFggBnuKy1HM5dQDOhcVS8DsKlaVm7PV00anbhnI58DTnC6DoFjh2vm
	 GuTAn/8BcUef3F5ncybL4hv81GMsqw9894MrGLwknZb+0wYw3qCZA+EdpQOFjg/3KSObP
	 tHdhpt8MW9KagAXceK7leG43qS1sat2aaTNaNEQv1KUyWft18SJsKZckjGBj7UkHHkFuI
	 5N7VCL8LaE/q76Sv7hd/87ny1m2etpekLpTStNT53JtQ3DYwSZNbai8yjbiN2iELeccPT
	 +Hu3rOBOcKKNvN2kPnuS/s9fARMo266RVFhYlK/JTBJAa8+zTmxhtbFrBIVtHYNDdpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797585179;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zyrleSqLcH2xUGzUk48fGvX7DUz2p29nFEIaUDJzCZU=;
	b=zz3ttoA95/OErJ+zI0cn9URvkYfNjMkyaps6egOi9xhzH2jkFX25WFgEYIURSjFOTHny
	 kKiK6fJXWb6UQdmVXiXg7hK6gcXV8fVhBFXR4eRu1wu+5jkve9gR3Bbp48gjkx7i+qfnU
	 AQexN8WJ7rRkGaDSpcHU4vRL+fSClOWNWSIaRdqEnV2MQGnQq2FXMpGMFVChRw3eDZp3v
	 asNaaIMWFaUyniyF8nym9imvsjnLvA0x9z2ZwrtpkplSrPXp7//XlcveIWNRDRqKWhVb7
	 dcAnTwIZXJoIpLNKl8jg3vFxmR6FPmWwZJqpPn7npcSh8fmMnSKVnBr2inxEFcoj2ZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1911F000E8;
	Fri, 18 Dec 2026 09:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585179;
	bh=zyrleSqLcH2xUGzUk48fGvX7DUz2p29nFEIaUDJzCZU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=A9A+wGqc5Zar3yUl6zuh9/KMM7NTnGRPE8M1byxsGwNn/4Hep8l0SQ0xOjdu+cALY
	 2pvcDwUBXX4jcHzCPr6CXrqQIS0qEyX3P1xSiTloscxxODUSR0JBc1echOXv7Cmpze
	 7IcbRIpQTW3IAme61iUchgmx/9Gzt8DQTHvRDNdrOB9SBoZbSWgS3JDUzvTH01YtJA
	 kmw1I3GUPymopqnZnh01s4FBb8eJJKG1QK6NqTfw+bQhWlcXSyCx3Y6ReOr9W+HLqi
	 WZH8IN5Do4GrUrVpSURaEcOYAVbyS4C6tYbwtOihb/TTozALCdD9Z+4/2nvq7lFyW6
	 MKCNpvBxnpYAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD5B9528D0;
	Fri, 18 Dec 2026 09:12:58 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 17:12:25 +0800
Subject: [PATCH v3 4/4] opp: Detect current OPP for multi-clock tables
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
Message-Id: <20261218-opp_core-v3-4-5ec89ca51b4a@amlogic.com>
References: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
In-Reply-To: <20261218-opp_core-v3-0-5ec89ca51b4a@amlogic.com>
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585176; l=1811;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=aBLSyU/ZyPFd2yaAtbKbtFYeQ0r7veZTfLeZwyBg87c=;
 b=URaeTV0X8iKN76sagP2QKLFiLbKqq+8GFXrPUqzzuSKKMQ682B2cPmuxFb5Tp7An7MIdbPadV
 3Sj2kgmmo/bA7AArhZmxtrKEvKFYLgOwlzN8/tEzF2KtiX1+Yq5HUdN
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Chuan Liu <chuan.liu@amlogic.com>

For multi-clock OPP tables, the current OPP cannot be detected through
opp_table->clk, which is only used for single-clock tables.

Without detecting the actual current OPP, the OPP core may assume that
the initial OPP is the lowest one. The first transition to a lower
frequency can then be treated as a scaling-up transition, causing
the voltage to be lowered before the clocks.

Use the first clock (index 0) to identify the current OPP for
multi-clock tables. Keep the existing single-clock path unchanged.

Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
 drivers/opp/core.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/opp/core.c b/drivers/opp/core.c
index 29f6a03de2f1..84f243e4a0cb 100644
--- a/drivers/opp/core.c
+++ b/drivers/opp/core.c
@@ -769,6 +769,14 @@ static noinline struct dev_pm_opp *_find_freq_ceil(struct opp_table *opp_table,
 					assert_single_clk);
 }
 
+static noinline struct dev_pm_opp *
+_find_freq_ceil_indexed(struct opp_table *opp_table, unsigned long *freq,
+			u32 index)
+{
+	return _opp_table_find_key_ceil(opp_table, freq, index, true, _read_freq,
+					assert_clk_index);
+}
+
 /**
  * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
  * @dev:	device for which we do this operation
@@ -1261,7 +1269,10 @@ static void _find_current_opp(struct device *dev, struct opp_table *opp_table)
 	struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
 	unsigned long freq;
 
-	if (!IS_ERR(opp_table->clk)) {
+	if (opp_table->clk_count > 1) {
+		freq = clk_get_rate(opp_table->clks[0]);
+		opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
+	} else if (!IS_ERR(opp_table->clk)) {
 		freq = clk_get_rate(opp_table->clk);
 		opp = _find_freq_ceil(opp_table, &freq);
 	}

-- 
2.42.0


