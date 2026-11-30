Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044439;
	b=vroSWA4eG9o55fsXbmv/U7sXkRg7r6U4oUiTeDYWpb/S3BuIVaZp3zsusWPSvTqXB8Et
	 SIsJkI5oLOEosHkHQtOfGwWe38ss1ryaJq5k8edBEIJaOuwUIyLhtlnY02Zrhiq5uGLXM
	 Xh+Gs14pgMq8j7td757xPvVXVW+Q04Ln6erNdXKuiQdEuS3ZW+oyaiR98wMonCXfmFBPd
	 IOatclsH/51KUzaogWLqXi9l85LhsF5mfbObH4PRtaNoKZmdsLdjl5bLn5lOqJdSvTLsJ
	 D2UsN6T/eQHg9vZ69CkHP6oFr89yW34uYgb2WtWGQqyYU43VhApw8NVdZhylzJFLiZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U4XMdwCOwpZ19kx0LrH+qNlsKHORziHV8OvxrjoPN58=;
	b=HyLWIJtKksRXo43sgjyShG+kvtXPV40rfW4l79DjHv9JcGtBo9YcDPJF7TT0CwYdxs8N
	 e0xydhSZ4gXB5l5Nm/g0p3eZK5DjZWLdXiBaRgY/iDDNV+lOdYRQ8tNlkqnnUvLXI5QW6
	 OD6LZjSUERRT488tfvkJ1XxoAKzbew6TVqsOa35+dpmP4UKCSBgKQBPjumAR7KlEfsnVa
	 itwb9Nh5wock3Juw6aVt1BJNNYUJo3LBnuVOdKGyptV98XnJTC2kbH/+hPse75njMsyMy
	 fA33qA05xQ+w1DQ+OUezVNyM4N3L+sIlkLHlrupOCQ8UrW1FdBUxa2c4nfbmvyyrCdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOFZsIYa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DC9606A32A;
	Mon, 30 Nov 2026 13:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOFZsIYa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8FCD1F00A18;
	Mon, 30 Nov 2026 13:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044439;
	bh=U4XMdwCOwpZ19kx0LrH+qNlsKHORziHV8OvxrjoPN58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TOFZsIYaDg8jrxjiwO8aflqiqUFHob94nxLMnOJIeOFm91ihIZr1fcLjLTgM47FOa
	 Xl5L0apzsVWOe9TH/sQEn/of2+veNT253kkgvwyFGFAlw1Z6bxam45yFxAGJddZXw/
	 6VAX/G0JABo2AAgYGi41/CU9pQm2pa0Hzkg6OtrqYfzriuZjFiKnlf3c1Ie1mI1DCJ
	 vyajacow/cObUGiy/TNZK6loQBEZ5HCrlHCkco7TtHmKNi/Y2h/WS2cmz2/FSc9DjW
	 QyGqVkCMJq/iXxWESf6U238o4H7wMEm78I42e0vSYz9quQM9910TJIdZRTKHgiZz7H
	 0UTzEE7yw8Guw==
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
Subject: [PATCH v7 10/14] pmdomain: renesas: r8a78000: Drop MDLC name comment
Date: Mon, 30 Nov 2026 14:12:41 +0100
Message-ID: <01bff2aa5bf2814c0a75042979ab496de6921020.1796043912.git.geert+renesas@glider.be>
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

There is no need to document Module Controller base addresses in
mdlc_info tables, as a mod_map initializer already contains the Module
Controller's name.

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
 drivers/pmdomain/renesas/r8a78000-mdlc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/renesas/r8a78000-mdlc.c b/drivers/pmdomain/renesas/r8a78000-mdlc.c
index 75de869872de9e82..1ace1fb10870f646 100644
--- a/drivers/pmdomain/renesas/r8a78000-mdlc.c
+++ b/drivers/pmdomain/renesas/r8a78000-mdlc.c
@@ -299,7 +299,7 @@ static const struct mod_map r8a78000_mdlc_perw_mod_default[] = {
 
 static const struct mdlc_info r8a78000_mdlc_default[] = {
 	{
-		.base = 0xc05d0000 /* mdlc_perw */,
+		.base = 0xc05d0000,
 		.mod_map = r8a78000_mdlc_perw_mod_default,
 	},
 	{ /* sentinel */ }
-- 
2.43.0

