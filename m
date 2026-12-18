Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635567;
	b=gJyH0dVyEyUl+11XB3oJobqllQ6Zp83blToYfbQKcYrzzBhl1HFxl9n4unmNc9TFBUQl
	 ZDKloVGcRKfZ1GeNPcS0pZIGGGmDqC0xrxCsiitArwnW4bzZ9s6RSguB5gUyRiVANMwhG
	 lBG3R68HFLSBR+tIxmzMM7j1RJSlKjm3t/731pNNPIRiTYT1jDISl3bs7NQ+sCV3K+pc/
	 Fpd0fuGJVOjZ8ZqO2/sGXsdu4B634NjZUJryCc0oouoGZtoE1fPjtLkQZS/yYIUqDPOO7
	 PebpvLL8bTQv4WUEoDnWT0Gyk6oqDMsWk7dSjmiqGdcrILBfkHfldITPsqhrReo4YHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635567;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bATNTUNWxWsCG2IM/dHNhfI/Mmc1qsHS0e1NVrDsNeY=;
	b=ER7m/AdzTQ0sUCPf9nPv1FlIvNAGIAk+XxjXK6EXAMKly/fYeZBv6Cx3zkFR8FEPwTZb
	 MpR3j9RYecxXNBDU0vssBLna+6ylYRG+adJy3O9bbJ8w47vzAUIFmqAx6SHxznv80rv+4
	 tUDtffeRXizEQ5q2NknbREBr4BfH5XerTI9TEmyE6vo5qSp5UADm7OvKQbtpSKA5xnjhW
	 RF+sCLkAgZOaal71uJGyu6nWu21XKfVRdd0YaT5HXZcVXYPXu8xQMu2Kt0WlYf79ooPwx
	 ELrm157MbSujmvnutldTMmRx3pzToKn5RWK2vkZilOGFgy0WPSGD6Tdn+fEBJmACOng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWwEMPpd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0408A606A6B4;
	Fri, 18 Dec 2026 23:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWwEMPpd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635566;
	b=KQObT3eRyNjiiKkqAaTVUHL9fzXhfp2bMGbPo6VKkMrp4/OdxbSX9kzUcclSCwLMeqfR
	 FTX8IUdvWWe2qFunL01Mksh+eKijKbDxKI103IV122uVauzZ06SGe//nEpi18ORb0obsl
	 FdWa3s+ld+t/EXhDOxIerv2wwSVWKnvE5gGw08R6aOpZJEtILlo8h+xEsKhboPKnr+nKk
	 IZfjsXQ6FPW+MXi6WckY1tGeDz/8vP4niIQA5PtRK0iCHNzhMVXrGW77HU0iHOCjLPspP
	 GkdnlhZBkMorQOo0B9tTmBvVzPwLdGI0BTvjSuHRJ1Njaa1sJ5k2mRjbeVYMt2SaYjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635566;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bATNTUNWxWsCG2IM/dHNhfI/Mmc1qsHS0e1NVrDsNeY=;
	b=Bni/RCW/V12RTcJdEkXS+AwR3NjH25JoFvJDqPegyT9Hu/2HUTu00FTfkNFCF5MmZV+b
	 fjDu0ZwI1n9tqgwg4DM2dhD2OBAbtd1MkDQD426T3yHNMU20FnyVafLkqu1ssEHYRZhiB
	 E4BA5IJZpfK54esFM1LmDCcn/Ijek2ylR0Kj/o4ouJAat7ZHsndDzwNaUlM9XmbCau+co
	 +aJIci2XJhZfZhG7x/aYj9BVPcz5INULRPvwYQcNsReSDHednk1JBwPzhcETilNBm7I+v
	 nhpVAn2FlVuSoPGLgWsaAT5UAOeZ5L12UTB6c5x35Y2D9aOsATOJeW85p8g3HAYkqng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A056E1F000DD;
	Fri, 18 Dec 2026 23:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635566;
	bh=bATNTUNWxWsCG2IM/dHNhfI/Mmc1qsHS0e1NVrDsNeY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dWwEMPpdbwdw9e82SrZLS3+ZzGIAazIotsarTXQumfAl2OmHBuKvv6W7ja1SQ6pgz
	 ddE8IPKNOAY+5s8P1YSCDcizFi44vwjluwJZagJ22UnaFszM7CJgTer1ZVYEyUMBCI
	 fJmY2w0w7CJ3PkHuVnyJhKnWEIq+o36WrCWA+yaMGJgbly2RcnUWGnU1Cq+gDY4hX+
	 F8gwFqXOQOW/1PM+agkCenjFcS5TJwlseVPttQUFn149iDfAe56OUyU7qTIXDrSZ/r
	 KMwpqqISy9uDu01mqhw6il43+6MbBj3puwlFSWLJqJIKEJIp5Wj2j+s0aHs27YpcPP
	 KUFDpzDX1RUDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1ABA2555F6;
	Fri, 18 Dec 2026 23:12:26 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:17 +0200
Subject: [PATCH v16 51/70] cpufreq: blocklist SDM630 and SDM660 in
 cpufreq-dt-platdev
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
Message-Id: <20261219-cpr3-gfx-v16-51-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1237;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TncZZ5UTaAWWU+bqbMFdnGnnoij5Bz6QCIO8dSlZLNE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2+GN9hw8RFZeNgewdZpw2nvnAw6sR0h2W1z
 3Cji2SW9hKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9vgAKCRCLPIo+Aiko
 1eJkCACawReZhux+KnYHBxRwh3bG60pB/krNZThDlDiBpzaSzX6U8fHAvtzBGA3I6yShb8zJBtI
 +Av9ZLARW3Zr4XYu7NcFj5gm1jhr1se9BshTbk3scaWDQB7G1OiK5jwguZ8Ti9d3X9s0yYeO8/X
 W2cfaq5rL0y6DgVSYDDBK42PpMpumL0LfrjV+T/iFIX7SSjaqoBQnBQNJ8H7rdUeV22UY1/yz1V
 ePBBXVd826n0lqrQ44ZEwUwy3y/1uhgzUCJS+7zMVia0582qPYYYM9sdLj/a2B6Swficci+FcQF
 Zga1p/WdJlrlEhqyXmpOfT7SJl1IS1Xb5rQ/Ja8ZXYMC55v1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Once the SDM630 and SDM660 CPUs get OPP tables, cpufreq-dt-platdev
creates a cpufreq-dt device for them too. It fails to probe, because the
OPPs carry opp-supported-hw that only the OSM driver sets, and if it
ever got a populated table it would race the OSM driver for the CPUs.

Add the SoCs to the blocklist since the CPU scaling on these platforms
is handled by the OSM driver.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/cpufreq-dt-platdev.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/cpufreq/cpufreq-dt-platdev.c b/drivers/cpufreq/cpufreq-dt-platdev.c
index d9db93554a66..478c06c7c2a2 100644
--- a/drivers/cpufreq/cpufreq-dt-platdev.c
+++ b/drivers/cpufreq/cpufreq-dt-platdev.c
@@ -173,6 +173,10 @@ static const struct of_device_id blocklist[] __initconst = {
 	{ .compatible = "qcom,sc7280", },
 	{ .compatible = "qcom,sc8180x", },
 	{ .compatible = "qcom,sc8280xp", },
+	{ .compatible = "qcom,sda660", },
+	{ .compatible = "qcom,sdm630", },
+	{ .compatible = "qcom,sdm636", },
+	{ .compatible = "qcom,sdm660", },
 	{ .compatible = "qcom,sdm670", },
 	{ .compatible = "qcom,sdm845", },
 	{ .compatible = "qcom,sdx75", },

-- 
2.47.3


