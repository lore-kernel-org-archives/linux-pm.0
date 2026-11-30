Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044463;
	b=jZLz+WWSMf9D/4VfobrLw1sAeHZNbX7oCF++14HsoJk76BRx5ovQO4V5oZUcG0qRj2xx
	 5rwUWRqHGmb/GhxP2tDQMJT+n+4E26nbOXixz8yZucHKNajlSQwTh4+UK52KVEoEVPc6p
	 E1dUm4UPzs39zs61lakKmoDwGf60vJU8ihnCNqUKA55e2aBVMDumi32xU1p8bDRPf6g2m
	 i5U5k7xFORQ20L4p775QXINUBfKjNxj6bFS/tcUvMc3m55hw2mLmSOAXefJGGNPM6Tvih
	 9sk2OJB8M4AgQ1bl4rGz9thxpNy75mao/+IHghtFPOG7UXM99gbVIUH5QW3lDqF2fTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cZI1edigzgiN7ah2XbAqo8ySBx79Ob0wR7Q5nC1wmQk=;
	b=bp9rzqt3N/5cS8MlT7Jw1kTijPd0Ka/iieVvxHTF73wtr3czPYDLhHCwC7/1Ow/ZgGwJ
	 3BfOp4ZZGW4D0zVduN6X6wi94TKBR4U6/kkVTE69JLjWcrGhwPs7eklsHB6YT7BKmRdcS
	 9LHcD+/seeiWE+g8iSoQ8IoZH/4tztE9jR4gZYioabglXcjrmm5gb1Mto/fCTj/TTaQ0M
	 IGYO6de54RMXboMdMrrTteDjci+hLOpyA/Jd14kIRiV4KyKjrsMn4jgNjsd2PfOohTWZ+
	 qZXL0Gkc69VUb/7yoGO27FSq9qGyNf09thp4uGpNjFcBm2Eg9OkDo+u9ldqydN2bd0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQfPSrVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84174606A31C;
	Mon, 30 Nov 2026 13:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQfPSrVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164FC1F00933;
	Mon, 30 Nov 2026 13:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044463;
	bh=cZI1edigzgiN7ah2XbAqo8ySBx79Ob0wR7Q5nC1wmQk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gQfPSrVb/rhIJZaTQKZHosTSfKSBdBOwUU0Vs+gqK94q0BxQ7GWfmMl6iUxeaOekA
	 oCh8TbhC9Utlc7VGSzLGT2tGjEg2/AalCleFl7E92tO5BPHc/WqU5hdFZQr+4RJ8f4
	 vK2fWq+HZu2h50EpGcwtiy9ZvZEVfNXsvT0255rcOzu9CHL5ewcIdvGhlCK75fjSks
	 nIVYiFaj/epKee8zJMcDP+iZQchd/W+RxXb6AUOFmPhyEhj/rQ+G3nD7mutkww+g0l
	 JuHxONeURjEBbZ+1SahqfLy4ikbFyYmovCvnuiFL34xOT/Zt33jkxqd4M2UjkzfiIH
	 l34uLWo4S+6JA==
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
Subject: [PATCH v7 14/14] arm64: dts: renesas: ironhide: Enable SCMI devpd, sys, clock, and reset
Date: Mon, 30 Nov 2026 14:12:45 +0100
Message-ID: <f4ea7fc63505c35c0ce34408163f9838ab015119.1796043912.git.geert+renesas@glider.be>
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

SCP FW SDKv4.28.0 and later for Renesas R-Car X5H Ironhide not only
implement the SCMI base protocol, but also the SCMI power domain, system
power, clock, and reset domain management protocols.

Enable support for the latter by adding the corresponding SCMI protocol
subnodes.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
v7:
  - No changes,

v6:
  - No changes,

v5:
  - Add Tested-by,

v4:
  - No changes,

v3:
  - No changes,

v2:
  - Fix misindentations,
  - Add scmi_clk node, as it is no longer added in earlier commits.
---
 .../boot/dts/renesas/r8a78000-ironhide.dts    | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r8a78000-ironhide.dts b/arch/arm64/boot/dts/renesas/r8a78000-ironhide.dts
index b2d6b06c63881896..ade8bcd3a0e5ee8b 100644
--- a/arch/arm64/boot/dts/renesas/r8a78000-ironhide.dts
+++ b/arch/arm64/boot/dts/renesas/r8a78000-ironhide.dts
@@ -31,6 +31,25 @@ scmi: scmi {
 			arm,no-completion-irq;
 			#address-cells = <1>;
 			#size-cells = <0>;
+
+			scmi_devpd: protocol@11 {
+				reg = <0x11>;
+				#power-domain-cells = <1>;
+			};
+
+			scmi_sys: protocol@12 {
+				reg = <0x12>;
+			};
+
+			scmi_clk: protocol@14 {
+				reg = <0x14>;
+				#clock-cells = <1>;
+			};
+
+			scmi_reset: protocol@16 {
+				reg = <0x16>;
+				#reset-cells = <1>;
+			};
 		};
 	};
 
-- 
2.43.0

