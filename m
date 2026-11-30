Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044427;
	b=e/faHPkfEw+iTMHqZ+HbHftHsjkiO+L4EP++gavsq3vviQE+ALl1sBKmc0A35PbNi216
	 zV+PNmVruAA4u+P+kQwe0RsdoO5lAah/S7jWlyauLLPkmMuZrFKn/yIulonvyUt7qg7FP
	 vUoP0tx2wvEcWCPiRnthMXAb7rZXsMB0+Di0n76Llf5jfsh7wbPIRxP1ipldzWnbFX5R+
	 3c/CiDAdcIRRhrTLiLm1O2gqknSA6iSOdU4rxsZfsbaRVKLMChBoQeR99n9gCi2tf2bSq
	 jkH+c1GAm8iqckIV+I4Vl7Lc3gdgEALDJziYPNP4ZHLsekoBkXvE8KHsaTIv0mA/ZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t15+qWNbBCb8OIe1P70TMbHlHhS4Hx8oaFiheny8emo=;
	b=A+bSuOfagvn5Mw1D4koR6oHftMAJ67mF3luk837EeJydC+n28QY31AAjy1ZJ0XFGpgQ1
	 5VYwLVseuJFCkk6PtbuLIHlSZvJb43/IJDtg6vl/BzLc7WtlAgSCJomc7nr6op6349avc
	 n1b4hQM7mdjV3vJetpXMNGmWpjapQ30OJQxeDhL/4lAT+EjUeyKyMFuAs7J7hZSC8QnDc
	 O5ShFGnXHD9tQyZc/2ioV/oi+qLCax+h/OVv2Ba9CjLo/wjTkjApInmetJDdGq+4k74ZF
	 pld7FZ/Wxi7wLqLRQHRSSGQOcZeCTtdhUzBu6DvisdbU253nOs2gtSsZ4iNAg6JIuGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONiMHroS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7800606A329;
	Mon, 30 Nov 2026 13:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONiMHroS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A091F0089A;
	Mon, 30 Nov 2026 13:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044427;
	bh=t15+qWNbBCb8OIe1P70TMbHlHhS4Hx8oaFiheny8emo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ONiMHroSEYK2V/a6nFoqt3VU4kn900Y4wmp4X1F9gcsE3UcCM0luVhsfh6PSSUk//
	 1ks3dHmahR94seEEFnVEObbnfdIagH876AqDzSuapTrAb944ztbazY33Eh1LMD71X1
	 02wllvHjGeLkp4xLhreYgYBzhU7wa0Cx0EKJE0ETbh228NVNS2CIBWhokiAKpE3ib1
	 sIYrN52y+JIHc6QWSlglKTxkeFsbhzMFDFF/35OPtp+J7zcP5Ry4DI3GZOA8CX6WAq
	 UvNBnlLBqgRJ18dutSr6ThrcA0YR3rXZg5qxTM4oUZ1IIKx6Tab8pNPpa/eNjoqOt/
	 y1tn08hrN/Rgw==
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
Subject: [PATCH v7 08/14] pmdomain: Make genpd_get_from_provider() return -EPROBE_DEFER
Date: Mon, 30 Nov 2026 14:12:39 +0100
Message-ID: <7fc4fbe94bcf7f5c7ae2833d1e9f812267ac23af.1796043912.git.geert+renesas@glider.be>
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

Unlike provider-based look-up functions in other subsystems[1],
genpd_get_from_provider() returns -ENOENT instead of -EPROBE_DEFER when
the provider is not found, thus not supporting probe deferral.
Currently this is worked around in of_genpd_add_subdomain() by remapping
-ENOENT[2].

Fix this for all current and future callers by returning -EPROBE_DEFER
instead, and drop the no longer needed remapping code.

Note that other callsites either don't care about the actual error code,
or propagate it up.  The latter (e.g. of_genpd_add_child_ids()) thus may
start returning -EPROBE_DEFER, which should be fine.

[1] of_clk_get_hw_from_clkspec(), __fwnode_reset_control_get()),
[2] Commit 18027d6f392ee8d8 ("PM: domains: Make of_genpd_add_subdomain()
    return -EPROBE_DEFER").

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
v7:
  - No changes,

v6:
  - Add more clarification about other callsites,

v5:
  - Add Tested-by,
  - Clarify that all other callsites should be fine.

v4:
  - New.
---
 drivers/pmdomain/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 4e0a76f1f08fc64f..633a6e642b1ba50d 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -3037,7 +3037,7 @@ EXPORT_SYMBOL_GPL(of_genpd_del_provider);
 static struct generic_pm_domain *genpd_get_from_provider(
 					const struct of_phandle_args *genpdspec)
 {
-	struct generic_pm_domain *genpd = ERR_PTR(-ENOENT);
+	struct generic_pm_domain *genpd = ERR_PTR(-EPROBE_DEFER);
 	struct of_genpd_provider *provider;
 
 	if (!genpdspec)
@@ -3292,7 +3292,7 @@ int of_genpd_add_subdomain(const struct of_phandle_args *parent_spec,
 out:
 	mutex_unlock(&gpd_list_lock);
 
-	return ret == -ENOENT ? -EPROBE_DEFER : ret;
+	return ret;
 }
 EXPORT_SYMBOL_GPL(of_genpd_add_subdomain);
 
-- 
2.43.0

