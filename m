Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044451;
	b=NeQKOllPGc4HGwX7SrqAn55VQgFP8BM6jlSXpcNS5Y6oV3dvpjNNO8whJ2l+xyCAKGDg
	 av8a1e5fh2FzIKA2Z2kHjV1JR1+r+WYdg4TYGHls5CDa/qFZs/APzBiTfdDXdzThcq/OU
	 L8sZbrGRnkho9hvVBMubywxSoIV+Hevyb9Nd9qiycRboBQv2k7Aje437XeBzbmeHkxXn7
	 skSurPB3zAppmYve6UbVGBOX3/Jfdc7CEeIzHSeDR6m5KmhAuwDoLjUEKVShDR7G0k19J
	 DSfXdWPVPCOepp3BJeOtnnbLOIwG6jYtVMVZWy+rONEPqZ6e41T2Eo7nCCN2e6CDNog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bso15GDc0Tc9ov2hf7xDq9ZErvojClp/T7DCfOfjSrU=;
	b=ZEOql+exLZF0dEOYn8P+D2FoxZT9kfuRSzrqZRqmGR0eaoFpu4nKnUHGT1rqjfuxIFJ/
	 QzBAPJqA8d1U0VfvGLhML7x6tXwksDTt2wMuLNCI+naL1LMTgRABr5KH9YuTrP0LZ736k
	 prZ5bxsKy3ZmHQ8Xqdge1+/vwT2TbG499yUd31jwzbdrivwnSLhtwfY3gHke9X0Zp4Cro
	 wZhM9F8zrkRZzprV/h2tPVlo5XR7m4a48EHwMKnD6rzsCwqAGvJ7ixqm7HobmbApWGqFN
	 7znPxZnb8e+LDFYsWEaCgckmdUi3lzRA0DkRJhz7291HDKvw/dnphjoLwVntTs21iIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0KPCcgi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBAA606A320;
	Mon, 30 Nov 2026 13:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0KPCcgi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C01E1F00A02;
	Mon, 30 Nov 2026 13:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044451;
	bh=bso15GDc0Tc9ov2hf7xDq9ZErvojClp/T7DCfOfjSrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P0KPCcgiVHzQWp4NhQgqk2fGwqkhyb1Sg9XOXndXWBAA/Wn+FehSVbd+vYzB3Syq6
	 Xm+lsVDIm9D/Cdigyj54ZZPvCafg2C6XVMVOOCMeo44i39ZelUyqjf4E/kh5PeVa6Y
	 I2QP8ZczUMpvIsv/2KHwCi501b4oysBpn2kTortVZIO1C5kte1bOkmowJdMYs7Ww7n
	 VG0O10z9n/ku6o10xIZGpRZtAcIK+NvMgfVuv4a8Yij4gpigsh8mAzZo7pAUKHnlwJ
	 kRt8S2sJXvk7kRSepjyz1q0m4HiiMMRq8Q7xtG1A1KIa6tlA0l3D+MON4tfYNTV8vx
	 4eybnxlIXeD2Q==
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
Subject: [PATCH v7 12/14] pmdomain: renesas: r8a78000: Shrink IDs to 16 bits
Date: Mon, 30 Nov 2026 14:12:43 +0100
Message-ID: <ee34f3e1714fb4f7759d07e33a9433db6f9b44a2.1796043912.git.geert+renesas@glider.be>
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

Reduce table size by shrinking hardware module IDs from 32 to 16 bits,
which is still plenty.

While at it, use u32 to store of_phandle_args.args[1] in
r8a78000_mdlc_attach_dev().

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
 drivers/pmdomain/renesas/r8a78000-mdlc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/renesas/r8a78000-mdlc.c b/drivers/pmdomain/renesas/r8a78000-mdlc.c
index 6477abe64511e880..733bf68dab2ce6dc 100644
--- a/drivers/pmdomain/renesas/r8a78000-mdlc.c
+++ b/drivers/pmdomain/renesas/r8a78000-mdlc.c
@@ -17,7 +17,7 @@
 #include <dt-bindings/power/renesas,r8a78000-mdlc.h>
 
 struct mod_id_map_entry {
-	u32 hw_id;		/* Hardware module ID */
+	u16 hw_id;		/* Hardware module ID */
 };
 
 struct mod_id_map {
@@ -148,8 +148,8 @@ static int r8a78000_mdlc_attach_dev(struct generic_pm_domain *domain,
 	struct device_node *np = dev->of_node;
 	struct r8a78000_mdlc_priv *priv;
 	struct of_phandle_args pd_spec;
-	unsigned int id;
 	int ret, idx;
+	u32 id;
 
 	ret = of_parse_phandle_with_args(np, "power-domains",
 					 "#power-domain-cells", 0, &pd_spec);
-- 
2.43.0

