Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044385;
	b=ofSl5iZNO6KZyDg99vbVBv+Ux3yJ4O96Kh8oLz6QmfQYpn6vD5f/rPeChB/sdxon5lCU
	 EtaGaUrpWVy5mcrwG7bk9DKOHjLUctsRpDSx1sq7ZTkdXbJwH1trk679ltElHXwJUXSZr
	 cMsaZu/gF3L7iI7LlBzSM6FHtLX+cn8A0JvNxdLMRS4PFcPPWtcdO2H7uzD2HxJY5TyHx
	 RaUTdS+qHWh7L1FFGHDwIFgSgBIKkgUJ3g0GV2ODQNadXJ+aS+EWoIQus53vz9aKX+cuJ
	 jx94rd8qFAs7zuq12xIsTf8vx+weG9oM5ptVPiQgbHLVhyVlhRwnOZ1E5KAAM5LwWWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g4htx1GLmLkIFjIKi/grtAUDR5yWaeqauD/EOTv5t1s=;
	b=Y1jc/eJCyK4bOSeM3rbviG2VSqyn0v2BmZSbqspXKkLd3/F7s0zaOqDP4BFc4LjiLk7M
	 FsgPsKvfbG87lAepFd/mb7s54smARfe4mrNr+pgQMzmJQktA0cK2f/Rpo3lWKszsK94oe
	 TJcCGzXGDvsORauUVb8efdyCQxsHypgp5O+wioPaANS5B3npT5Nb1U3ItQR79gcYLxsSP
	 rCcAY20TGe3TZIREAp9K3nqS85/+7jzsJI4NTchYEz/Qn/CL2ZztYOK2vgrNm4xK00Ig3
	 lfortdAHTTLbRL1A9k1rItYCjfV/vCtJpgBPly+/EhwaqmeJ1cUuocRadQ0TXsrwmNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5GQhHOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C94606A31C;
	Mon, 30 Nov 2026 13:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5GQhHOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07671F000C1;
	Mon, 30 Nov 2026 13:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044385;
	bh=g4htx1GLmLkIFjIKi/grtAUDR5yWaeqauD/EOTv5t1s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m5GQhHODOVl93XyoUGKG1daC10aTdfL67uyQlTgiUVeIOcHHZBBvG0v0PGNXkSEoj
	 A+dNBZ4zLZTpvch+yGC7dU92R0RqCU61WDVrEU9Nue3gDYGOSE2DDKzxbbbIJJblhQ
	 lO7tndgCsTPOYQnUhtCFZDe4dFNX6MwCWdbRcfs/HQ9EoLDBOHADUKCwsMjtdsqMk0
	 jxzLzMCdw036O5SMouiMjAmGwOyByibXFfSrMh7ti9xMcoBpG1gdWg9f/iG3l3DdNA
	 WCjZjd3xm/wbH+EZHY26FhkSiIOTK5x+uIhnlNC45uT0MfuaGos+CFAfdX5TPqaKes
	 RAgl2BRumFasA==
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
Subject: [PATCH v7 01/14] clk: renesas: r8a78000: Merge debug prints in r8a78000_clk_get()
Date: Mon, 30 Nov 2026 14:12:32 +0100
Message-ID: <375192b6f64eb102ccf2a3d57e9a3de314d57fae.1796043912.git.geert+renesas@glider.be>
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

The two debug prints in r8a78000_clk_get() are very similar.
Merge them into a single debug print.

Note that the clock's name is still printed, but its ID no longer is, as
that is purely internal.  The printing of real firmware IDs will be
readded when their handling is added.

While at it, unwrap the (wrongly-indented) continuation of the
r8a78000_clk_get() function header, as it fits on a single line.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
---
v7:
  - Add Reviewed-by,

v6:
  - Add Reviewed-by,
  - Clarify that fw_id printing will be readded later,

v5:
  - New.
---
 drivers/clk/renesas/r8a78000-cpg.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/renesas/r8a78000-cpg.c b/drivers/clk/renesas/r8a78000-cpg.c
index 6fee05a899f47bf4..0e11ae139fbffd80 100644
--- a/drivers/clk/renesas/r8a78000-cpg.c
+++ b/drivers/clk/renesas/r8a78000-cpg.c
@@ -62,8 +62,7 @@ static const struct clk_map *clk_map_find(const struct clk_map *map, u32 id)
 	return NULL;
 }
 
-static struct clk_hw *r8a78000_clk_get(struct of_phandle_args *spec,
-				      void *data)
+static struct clk_hw *r8a78000_clk_get(struct of_phandle_args *spec, void *data)
 {
 	struct r8a78000_cpg_priv *priv = data;
 	struct device *dev = priv->dev;
@@ -82,12 +81,10 @@ static struct clk_hw *r8a78000_clk_get(struct of_phandle_args *spec,
 		return ERR_PTR(-ENOENT);
 	}
 
-	dev_dbg(dev, "Mapping DT clock %u to fixed clock %u\n", id, map->fw_id);
-
 	hw = priv->fixed_hws[map->fw_id];
 
-	dev_dbg(dev, "clock %u is %s at %lu Hz\n", id, clk_hw_get_name(hw),
-		clk_hw_get_rate(hw));
+	dev_dbg(dev, "Mapping DT clock %u to %s at %lu Hz\n", id,
+		clk_hw_get_name(hw), clk_hw_get_rate(hw));
 
 	return hw;
 }
-- 
2.43.0

