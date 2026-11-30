Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044397;
	b=y01tdszZkEbMQZnr/iYpC42lyg3wwLIhbe72m+ZH5bRnp+8MbYwqI0GNsbBJK+LLnzWc
	 W12eXNJzmEDV0sSFIvDmaT2gB+/jYTTO9k+jIR6ey8yCInAIs3g/RCk4VIFYOFNWQgMoX
	 RB+MnxTVaUQ52R4f4FAjE4YTcXEK/wvBBtYbP/i2emotgG+uZRzlx5keSHv73M+DVyFW+
	 4t1IyN+m8iajTrKKquxAX1Vjx0bbrxuzyT1PJpc47Xxdhl0bCt9rZaOvDRqysP4/la0+M
	 E5H/gSzZUrPZhBzj/vAL2cANNC4nT/6OhIVChHqaJV+sv/XnvT9aZPfOSRAePrTnbNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cmkSL2NeKTJZEGSFF7sHsd4LB3pClcdQe92tnGgogj0=;
	b=ykCoIw7x+b7QoKeyZNbe7BnNB+eluhNVDZKa098rVb68RHSP+vlEnkzs0twxYTnk6mIM
	 NWRG7/o2ngM6stCkHz1pcB2KtX0xXAe4mlbXBsVas/vrsWnxiyvkjbhMn5UnqOTGOkv9f
	 taY5qcwXpI78fBErYrsuU15R1pu1MgXxbmRFqpveyPyttb7LTW0qsggNHsU8Mnd4zXMok
	 o9cjT+eBJmL5h/5bgWsZMPBPcWwb2+xoPA3Z8D0LXqP9+WA4MGMEiyQO3tfqbFeM/0Eec
	 yf4S+TG1agyPF/MHgYSbJFJ4wtPyHjlIOQK5C5PTARh7lB+d9/NMCI82HXbUtYLXMpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3Dgqm2l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EA4606A31C;
	Mon, 30 Nov 2026 13:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3Dgqm2l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 410011F00936;
	Mon, 30 Nov 2026 13:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044397;
	bh=cmkSL2NeKTJZEGSFF7sHsd4LB3pClcdQe92tnGgogj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W3Dgqm2lMdF63j7wuiIsOXvt7qbXJOnoVuEDs2tjACqH3EPYOoyygpdCHVY6Xj+EV
	 7kCLDRHFP8Rtv7iOShI7GqbyPMv8lNW+qFM5VgH1LQr5ZpWjlNVcxVQVx3v6XcUMMF
	 zhEOiNuKEiLidXVDbF6lVxWRJqoZjSjuaeKSWnEQzIaNyWH7RP9Q5fajYOXb6Jr3o+
	 wm8ITVZFKTiv2gOFhcFTaUA4yyVi7g+SLUMHZ0n0ByJY0xyAu0luJLsd8kZ8BJolri
	 TnYOafnSI1Z9HraGemR9kI/XuXYEVuzCXp7cyhZE6mTZ7IW6EGOVbmMrXeatOCIP5z
	 f5aV8sFOXk7Pw==
From: Geert Uytterhoeven <geert@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH v7 03/14] clk: renesas: r8a78000: Shrink IDs to 16 bits
Date: Mon, 30 Nov 2026 14:12:34 +0100
Message-ID: <14c4d0f33c38d00ba567a5aa6e0ce8292e1af42b.1796043912.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796043912.git.geert+renesas@glider.be>
References: <cover.1796043912.git.geert+renesas@glider.be>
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

Reduce table size by shrinking DT and fixed-rate clock IDs from 32 to 16
bits, which is still plenty.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
---
v7:
  - No changes,

v6:
  - Add Reviewed-by,

v5:
  - New.
---
 drivers/clk/renesas/r8a78000-cpg.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/renesas/r8a78000-cpg.c b/drivers/clk/renesas/r8a78000-cpg.c
index 03fcd128d4293cfc..236c638834703f95 100644
--- a/drivers/clk/renesas/r8a78000-cpg.c
+++ b/drivers/clk/renesas/r8a78000-cpg.c
@@ -17,8 +17,8 @@
 #include <dt-bindings/clock/renesas,r8a78000-cpg.h>
 
 struct clk_id_map_entry {
-	u32 dt_id;		/* DT binding clock ID */
-	u32 fw_id;		/* FIXED_CLK() ID */
+	u16 dt_id;		/* DT binding clock ID */
+	u16 fw_id;		/* FIXED_CLK() ID */
 };
 
 struct clk_id_map {
-- 
2.43.0

