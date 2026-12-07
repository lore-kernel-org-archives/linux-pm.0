Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608263;
	b=Hj7IdJTze3DuQAPfCChPfifElKRAs0MVKWHAnidrynp93ZfMI4+k86bK7MqPapi3hLDi
	 byIyOCWOFuF+U8ITaqgLbn9q1GTyBztZAzY2wYwCFuADIq9+atflw9mHdywTU1W77Q/6z
	 D92LnPks4n1SPCyQgphBKQ+Sh1ElE9XLy95OJB8ePZujXq/jdZE6cBaIOIPqJNpGCX+1n
	 02O4JWn5vUjT3Vl8zF4JbAATFh5gGCLa1vxrV0M6s2HzbHMJNTUKO1s97cc40bMfGFyym
	 j/1L0tleob7wqsanWKp0sIEfnrEUzi+Ym1LHNIAVBqMpvyYx9Jvzr05xlEaQk868ppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608263;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WxFUcDCovPa5kUnJKHC3z/pu9OsatGVkeDY4pKXL6ns=;
	b=SPu2Klsq2Bsg6FzENfko+T7pf8CQ3gJOWV0TTFDOMz8WILPmJu1aKDvQe/JMesKfWKuo
	 OwCJBkSIUkUEdQJbb1JwXLrH19+TZV898fR2UGuniQyzzr7K/AuTGOxrKp9e1JM8lrt5m
	 m5F6wJavyCOOdhVBKR6mW44+FXJN65/U0unnH2AVcuXAYz/S+TI31lzay0Bjd0uTKlVYz
	 aJ9d83ydIXOy1jH1gltO1iEnJwoeybhLxXw0R6T9nxJHEWq3av3wO280AN8255T53m51F
	 0GuttrPfTWzoXP1OuYLRGLWBDZMajVKMH9sZ9EGJEDEKJUqv8xX5K/T6Ny0GAe0nG9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N201y0WD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QYWburaq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50755606A682
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 01:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50755606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N201y0WD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QYWburaq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608261;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WxFUcDCovPa5kUnJKHC3z/pu9OsatGVkeDY4pKXL6ns=;
	b=N201y0WDFYNQYkHjdWR7KZAAWOf6pj5YpQzY4aXkb741lCAWkLvRVq47BxSZGr7RitWgIQ
	AA5vautMGdwKCisEoQY5MxOZwm6l2vFSYUKgvixaCqAePKZN4FBmBqcLuxm3JWe1RAOFjH
	WHpb8AOB4h4ay17I2n6N3eErh5PpjyQ=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-119-xROcLNaeO6Cgk9nlsI54Pg-1; Mon, 7 Dec 2026 01:50:59 +0000
X-MC-Unique: xROcLNaeO6Cgk9nlsI54Pg-1
X-Mimecast-MFC-AGG-ID: xROcLNaeO6Cgk9nlsI54Pg_1796608259
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92179251e32so54337696d6.1
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 17:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608259; x=1797213059; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxFUcDCovPa5kUnJKHC3z/pu9OsatGVkeDY4pKXL6ns=;
        b=QYWburaqNfw31D44N99uttaaabERNvHlaJU3pyaPb24siwCqePVUNliRjOcMpO6RL8
         yEOjurdniAVougg387RUec3dUXBplpFsaDokuuikMErPyy4nTtASV3QFPoRtIPQPjL+q
         1klO+bDeaAtyyB9KxixzIJ7g5QMEdEDG9I30pSBrpFebgko0Dr7SSkNv+p9Q9xshiR2k
         yau+HDUafrJ4ilgrI0Q3yfAXnPaZvsmiLEd3CgHvQ5pmn/n0wLn4V2EldRGxYgn6mLfz
         TPEM17aK1nZrbA2wvUG4pXUchm+ol1uuE4Lz+ewkeGMKv4wI5vDqgupwOqzZcKARRHfg
         WPcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608259; x=1797213059;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WxFUcDCovPa5kUnJKHC3z/pu9OsatGVkeDY4pKXL6ns=;
        b=Wxh0HQeJTzzOCADKHVTlEyMekNgqH1CCl9pf1Zf/yg82h4nSmlfyI4NdBDkHjALeff
         nHb14uAclkqyGVbbdvy9n+QeXP6VfcsgB1nR5oK79bpEzVrW1Ti4oSzSyz7yP622X8Yu
         DBwaWAz6qN1mkeHn8ApxE+gArtEm9YsWcZqCNotxoDdcmg7cWwilfJXl4jTZDlLfAMKL
         E6E99eg0VmJmKTDrYBW+61TBEh2CTcnhf/dVnJEGLwUBX+m5h/H/h68yMsS/BYrTod15
         vp1qIwhhHcvj51+px6m5WrOPBDskl0Yc6tzCNY+k1xPJdPmwngW+AUaTZk/WpMGyC7yx
         idhA==
X-Gm-Message-State: APuU4Z/7C8s8IqtMdvJliqs1kTMo5jOcINFfbTJbYBV91pLAI4k+NKRr
	cYbqg9eVjl1OlTMVaH75y/H+3UYtkZ+9DkLB255w5tFfIq4V50ZVVmaHVOYHjGUnZwKaE0/FB3t
	nWSX/WelPyA3Uu4fj2RIku/WBd/KZmVY5BcWQz4w3YoS/PjDgOBi0ISuQsbje
X-Gm-Gg: AZFdTZce8OHdemNIG6D6Ns+QWf/dGXks4hH3kHtg596mcm+z4NXgiK7410gmvS1dlGU
	JnwFjO+jxRkILWArIRfA1b87ClyFfYndBVfmYiL8cDXp/sJwYMRQLCzdacq9oxobIwYG28AmiL3
	8aJzyOFaMtJbp9nUYQXVNq+Dqrmmvdz/B8+aw4RihLPSaNE/ea5UH0MhWAg8jz3I7aff6cn83I/
	XfJn+BYrfnGtWlFFP2ay2kgQXu/PfZ0zWcpTpawzWz/pjVYeHmVFrAMShEl8pbCav/dOBD+xFaP
	dhYPMnzzkHM8wwO1l/Y6GkuItkn12W1GU2Jj5iigF2xeajlVT8wSS91RKpDUEZf2i/MA5qYpVrm
	leSFAlr4u3OZbBgZCjJpgJPASof0+TJWVj4qgnyVZ6MqXcgzFnN+M1B1L0ykhhDFDvDUB0J56pV
	eYKl+MjKztixLBMcX9bXMjpFMZpdUEG8MqbzxJ15rJWJCvSWuh+eA7zjkc
X-Received: by 2002:a05:620a:3190:b0:93e:fc4e:c48d with SMTP id af79cd13be357-94a82de452fmr1386313485a.61.1796608258827;
        Sun, 06 Dec 2026 17:50:58 -0800 (PST)
X-Received: by 2002:a05:620a:3190:b0:93e:fc4e:c48d with SMTP id af79cd13be357-94a82de452fmr1386309685a.61.1796608258217;
        Sun, 06 Dec 2026 17:50:58 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:57 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:42 -0500
Subject: [PATCH v4 9/9] interconnect: remove icc_sync_state() callback from
 all drivers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-clk-sync-state-v4-9-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=22124; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=yjhg4WWHOHQ74prY8MEP7uxy+D9zq0YtW3EJ0hw6GLw=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBG6+3azmu61hmUbSY6aUKGbR4Dp1tXh1nWkxpyu+f
 X575Bh/RykLgxgXg6yYIsuSXKOCiNRVtvfuaLLAzGFlAhnCwMUpABNZ8Y7hn1lB9sF7rXaReuwv
 G+P2H50WWPLpsviRwoybR8NexP0J7mH4X7a0/u7u2CC//AqRxWqZt8MSF+xUeK7wIjzORMIr6nc
 DHwA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Most interconnect drivers currently call icc_sync_state(), and it's no
longer necessary to set this up since the interconnect core framework
already configures all providers to use dev_shared_sync_state(), which
calls icc_sync_state(). Let's go ahead and remove the icc_sync_state()
callback from all interconnect drivers.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/imx/imx8mq.c      | 1 -
 drivers/interconnect/mediatek/mt8183.c | 1 -
 drivers/interconnect/mediatek/mt8195.c | 1 -
 drivers/interconnect/mediatek/mt8196.c | 1 -
 drivers/interconnect/qcom/eliza.c      | 1 -
 drivers/interconnect/qcom/glymur.c     | 1 -
 drivers/interconnect/qcom/hawi.c       | 1 -
 drivers/interconnect/qcom/kaanapali.c  | 1 -
 drivers/interconnect/qcom/kuno.c       | 1 -
 drivers/interconnect/qcom/maili.c      | 1 -
 drivers/interconnect/qcom/milos.c      | 1 -
 drivers/interconnect/qcom/msm8909.c    | 1 -
 drivers/interconnect/qcom/msm8937.c    | 1 -
 drivers/interconnect/qcom/msm8939.c    | 1 -
 drivers/interconnect/qcom/msm8974.c    | 1 -
 drivers/interconnect/qcom/msm8976.c    | 1 -
 drivers/interconnect/qcom/msm8996.c    | 1 -
 drivers/interconnect/qcom/nord.c       | 1 -
 drivers/interconnect/qcom/osm-l3.c     | 1 -
 drivers/interconnect/qcom/qcm2290.c    | 1 -
 drivers/interconnect/qcom/qcs615.c     | 1 -
 drivers/interconnect/qcom/qcs8300.c    | 1 -
 drivers/interconnect/qcom/sa8775p.c    | 1 -
 drivers/interconnect/qcom/sar2130p.c   | 1 -
 drivers/interconnect/qcom/sc7180.c     | 1 -
 drivers/interconnect/qcom/sc7280.c     | 1 -
 drivers/interconnect/qcom/sc8180x.c    | 1 -
 drivers/interconnect/qcom/sc8280xp.c   | 1 -
 drivers/interconnect/qcom/sdm670.c     | 1 -
 drivers/interconnect/qcom/sdm845.c     | 1 -
 drivers/interconnect/qcom/sdx55.c      | 1 -
 drivers/interconnect/qcom/sdx65.c      | 1 -
 drivers/interconnect/qcom/sdx75.c      | 1 -
 drivers/interconnect/qcom/shikra.c     | 1 -
 drivers/interconnect/qcom/sm6115.c     | 1 -
 drivers/interconnect/qcom/sm6350.c     | 1 -
 drivers/interconnect/qcom/sm7150.c     | 1 -
 drivers/interconnect/qcom/sm8250.c     | 1 -
 drivers/interconnect/qcom/sm8350.c     | 1 -
 drivers/interconnect/qcom/sm8450.c     | 1 -
 drivers/interconnect/qcom/sm8550.c     | 1 -
 drivers/interconnect/qcom/sm8650.c     | 1 -
 drivers/interconnect/qcom/sm8750.c     | 1 -
 drivers/interconnect/qcom/x1e80100.c   | 1 -
 drivers/interconnect/samsung/exynos.c  | 1 -
 45 files changed, 45 deletions(-)

diff --git a/drivers/interconnect/imx/imx8mq.c b/drivers/interconnect/imx/imx8mq.c
index 6aa4f06b4676..280dc05565c8 100644
--- a/drivers/interconnect/imx/imx8mq.c
+++ b/drivers/interconnect/imx/imx8mq.c
@@ -90,7 +90,6 @@ static struct platform_driver imx8mq_icc_driver = {
 	.remove = imx_icc_unregister,
 	.driver = {
 		.name = "imx8mq-interconnect",
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/mediatek/mt8183.c b/drivers/interconnect/mediatek/mt8183.c
index ed607a8b86cf..c4b82ea555f9 100644
--- a/drivers/interconnect/mediatek/mt8183.c
+++ b/drivers/interconnect/mediatek/mt8183.c
@@ -129,7 +129,6 @@ static struct platform_driver mtk_emi_icc_mt8183_driver = {
 	.driver = {
 		.name = "emi-icc-mt8183",
 		.of_match_table = mtk_mt8183_emi_icc_of_match,
-		.sync_state = icc_sync_state,
 	},
 	.probe = mtk_emi_icc_probe,
 	.remove = mtk_emi_icc_remove,
diff --git a/drivers/interconnect/mediatek/mt8195.c b/drivers/interconnect/mediatek/mt8195.c
index 0f0767639f19..912b8b401459 100644
--- a/drivers/interconnect/mediatek/mt8195.c
+++ b/drivers/interconnect/mediatek/mt8195.c
@@ -325,7 +325,6 @@ static struct platform_driver mtk_emi_icc_mt8195_driver = {
 	.driver = {
 		.name = "emi-icc-mt8195",
 		.of_match_table = mtk_mt8195_emi_icc_of_match,
-		.sync_state = icc_sync_state,
 	},
 	.probe = mtk_emi_icc_probe,
 	.remove = mtk_emi_icc_remove,
diff --git a/drivers/interconnect/mediatek/mt8196.c b/drivers/interconnect/mediatek/mt8196.c
index df5a975f0ad6..04dac256a114 100644
--- a/drivers/interconnect/mediatek/mt8196.c
+++ b/drivers/interconnect/mediatek/mt8196.c
@@ -369,7 +369,6 @@ static struct platform_driver mtk_emi_icc_mt8196_driver = {
 	.driver = {
 		.name = "emi-icc-mt8196",
 		.of_match_table = mtk_mt8196_emi_icc_of_match,
-		.sync_state = icc_sync_state,
 	},
 	.probe = mtk_emi_icc_probe,
 	.remove = mtk_emi_icc_remove,
diff --git a/drivers/interconnect/qcom/eliza.c b/drivers/interconnect/qcom/eliza.c
index ad03adef79ba..c6631a9779a8 100644
--- a/drivers/interconnect/qcom/eliza.c
+++ b/drivers/interconnect/qcom/eliza.c
@@ -1572,7 +1572,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-eliza",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/glymur.c b/drivers/interconnect/qcom/glymur.c
index 9b9ed99ef242..0c144ca9192b 100644
--- a/drivers/interconnect/qcom/glymur.c
+++ b/drivers/interconnect/qcom/glymur.c
@@ -2530,7 +2530,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-glymur",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/hawi.c b/drivers/interconnect/qcom/hawi.c
index 6ece9828c62d..150bdecad3a6 100644
--- a/drivers/interconnect/qcom/hawi.c
+++ b/drivers/interconnect/qcom/hawi.c
@@ -2008,7 +2008,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-hawi",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/kaanapali.c b/drivers/interconnect/qcom/kaanapali.c
index d6e7327bfd7f..91fdb9dc9d5d 100644
--- a/drivers/interconnect/qcom/kaanapali.c
+++ b/drivers/interconnect/qcom/kaanapali.c
@@ -1835,7 +1835,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-kaanapali",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/kuno.c b/drivers/interconnect/qcom/kuno.c
index 546622cf8cea..0ec05b41e055 100644
--- a/drivers/interconnect/qcom/kuno.c
+++ b/drivers/interconnect/qcom/kuno.c
@@ -968,7 +968,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-kuno",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/maili.c b/drivers/interconnect/qcom/maili.c
index e5eed7f998f9..0a65d244a7fb 100644
--- a/drivers/interconnect/qcom/maili.c
+++ b/drivers/interconnect/qcom/maili.c
@@ -2071,7 +2071,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-maili",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/milos.c b/drivers/interconnect/qcom/milos.c
index 8b5b5ee53e3b..7e3e7b85ad85 100644
--- a/drivers/interconnect/qcom/milos.c
+++ b/drivers/interconnect/qcom/milos.c
@@ -1899,7 +1899,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-milos",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/msm8909.c b/drivers/interconnect/qcom/msm8909.c
index e222cba14b8e..73a48323f1f1 100644
--- a/drivers/interconnect/qcom/msm8909.c
+++ b/drivers/interconnect/qcom/msm8909.c
@@ -1319,7 +1319,6 @@ static struct platform_driver msm8909_noc_driver = {
 	.driver = {
 		.name = "qnoc-msm8909",
 		.of_match_table = msm8909_noc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(msm8909_noc_driver);
diff --git a/drivers/interconnect/qcom/msm8937.c b/drivers/interconnect/qcom/msm8937.c
index a9a84f276e1b..e6b85d2a8464 100644
--- a/drivers/interconnect/qcom/msm8937.c
+++ b/drivers/interconnect/qcom/msm8937.c
@@ -1340,7 +1340,6 @@ static struct platform_driver msm8937_noc_driver = {
 	.driver = {
 		.name = "qnoc-msm8937",
 		.of_match_table = msm8937_noc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(msm8937_noc_driver);
diff --git a/drivers/interconnect/qcom/msm8939.c b/drivers/interconnect/qcom/msm8939.c
index fe249e906259..53384d3bdea3 100644
--- a/drivers/interconnect/qcom/msm8939.c
+++ b/drivers/interconnect/qcom/msm8939.c
@@ -1424,7 +1424,6 @@ static struct platform_driver msm8939_noc_driver = {
 	.driver = {
 		.name = "qnoc-msm8939",
 		.of_match_table = msm8939_noc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(msm8939_noc_driver);
diff --git a/drivers/interconnect/qcom/msm8974.c b/drivers/interconnect/qcom/msm8974.c
index c020c61126ca..d5260609e72d 100644
--- a/drivers/interconnect/qcom/msm8974.c
+++ b/drivers/interconnect/qcom/msm8974.c
@@ -1592,7 +1592,6 @@ static struct platform_driver msm8974_noc_driver = {
 	.driver = {
 		.name = "qnoc-msm8974",
 		.of_match_table = msm8974_noc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(msm8974_noc_driver);
diff --git a/drivers/interconnect/qcom/msm8976.c b/drivers/interconnect/qcom/msm8976.c
index 11100264ef69..9ee6ff030234 100644
--- a/drivers/interconnect/qcom/msm8976.c
+++ b/drivers/interconnect/qcom/msm8976.c
@@ -1431,7 +1431,6 @@ static struct platform_driver msm8976_noc_driver = {
 	.driver = {
 		.name = "qnoc-msm8976",
 		.of_match_table = msm8976_noc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(msm8976_noc_driver);
diff --git a/drivers/interconnect/qcom/msm8996.c b/drivers/interconnect/qcom/msm8996.c
index 7fc808cc5975..f4e15288388f 100644
--- a/drivers/interconnect/qcom/msm8996.c
+++ b/drivers/interconnect/qcom/msm8996.c
@@ -2113,7 +2113,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-msm8996",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	}
 };
 static int __init qnoc_driver_init(void)
diff --git a/drivers/interconnect/qcom/nord.c b/drivers/interconnect/qcom/nord.c
index b3ca5675e7c8..b6429c5639b7 100644
--- a/drivers/interconnect/qcom/nord.c
+++ b/drivers/interconnect/qcom/nord.c
@@ -2662,7 +2662,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-nord",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/osm-l3.c b/drivers/interconnect/qcom/osm-l3.c
index ecad636b53e0..812fada89021 100644
--- a/drivers/interconnect/qcom/osm-l3.c
+++ b/drivers/interconnect/qcom/osm-l3.c
@@ -299,7 +299,6 @@ static struct platform_driver osm_l3_driver = {
 	.driver = {
 		.name = "osm-l3",
 		.of_match_table = osm_l3_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(osm_l3_driver);
diff --git a/drivers/interconnect/qcom/qcm2290.c b/drivers/interconnect/qcom/qcm2290.c
index d4a8142c6ac4..867747f66502 100644
--- a/drivers/interconnect/qcom/qcm2290.c
+++ b/drivers/interconnect/qcom/qcm2290.c
@@ -1370,7 +1370,6 @@ static struct platform_driver qcm2290_noc_driver = {
 	.driver = {
 		.name = "qnoc-qcm2290",
 		.of_match_table = qcm2290_noc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qcm2290_noc_driver);
diff --git a/drivers/interconnect/qcom/qcs615.c b/drivers/interconnect/qcom/qcs615.c
index 017a6017421f..613a98f3bfac 100644
--- a/drivers/interconnect/qcom/qcs615.c
+++ b/drivers/interconnect/qcom/qcs615.c
@@ -1699,7 +1699,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-qcs615",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/qcs8300.c b/drivers/interconnect/qcom/qcs8300.c
index ebf167182572..7ac55f71ad9e 100644
--- a/drivers/interconnect/qcom/qcs8300.c
+++ b/drivers/interconnect/qcom/qcs8300.c
@@ -2356,7 +2356,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-qcs8300",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/sa8775p.c b/drivers/interconnect/qcom/sa8775p.c
index 998a22d9d46d..a3fc2593e81d 100644
--- a/drivers/interconnect/qcom/sa8775p.c
+++ b/drivers/interconnect/qcom/sa8775p.c
@@ -2689,7 +2689,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sa8775p",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/sar2130p.c b/drivers/interconnect/qcom/sar2130p.c
index 34cb3fc1f995..ab18fc0f3727 100644
--- a/drivers/interconnect/qcom/sar2130p.c
+++ b/drivers/interconnect/qcom/sar2130p.c
@@ -1738,7 +1738,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sar2130p",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/sc7180.c b/drivers/interconnect/qcom/sc7180.c
index a2f5445c1954..55d251ade8e8 100644
--- a/drivers/interconnect/qcom/sc7180.c
+++ b/drivers/interconnect/qcom/sc7180.c
@@ -1796,7 +1796,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sc7180",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qnoc_driver);
diff --git a/drivers/interconnect/qcom/sc7280.c b/drivers/interconnect/qcom/sc7280.c
index da21db2bdb7f..31545109cc43 100644
--- a/drivers/interconnect/qcom/sc7280.c
+++ b/drivers/interconnect/qcom/sc7280.c
@@ -2048,7 +2048,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sc7280",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qnoc_driver);
diff --git a/drivers/interconnect/qcom/sc8180x.c b/drivers/interconnect/qcom/sc8180x.c
index fef77cd2bf69..612387b13dfb 100644
--- a/drivers/interconnect/qcom/sc8180x.c
+++ b/drivers/interconnect/qcom/sc8180x.c
@@ -1898,7 +1898,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sc8180x",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qnoc_driver);
diff --git a/drivers/interconnect/qcom/sc8280xp.c b/drivers/interconnect/qcom/sc8280xp.c
index 15e284fcd89a..e0e15e7646c8 100644
--- a/drivers/interconnect/qcom/sc8280xp.c
+++ b/drivers/interconnect/qcom/sc8280xp.c
@@ -2734,7 +2734,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sc8280xp",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/sdm670.c b/drivers/interconnect/qcom/sdm670.c
index 9280921d44d2..ab13385a284c 100644
--- a/drivers/interconnect/qcom/sdm670.c
+++ b/drivers/interconnect/qcom/sdm670.c
@@ -1522,7 +1522,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sdm670",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qnoc_driver);
diff --git a/drivers/interconnect/qcom/sdm845.c b/drivers/interconnect/qcom/sdm845.c
index 1c434fd12ead..5ba20d2a2c1c 100644
--- a/drivers/interconnect/qcom/sdm845.c
+++ b/drivers/interconnect/qcom/sdm845.c
@@ -1785,7 +1785,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sdm845",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qnoc_driver);
diff --git a/drivers/interconnect/qcom/sdx55.c b/drivers/interconnect/qcom/sdx55.c
index 876788a14e6e..ed247868017d 100644
--- a/drivers/interconnect/qcom/sdx55.c
+++ b/drivers/interconnect/qcom/sdx55.c
@@ -905,7 +905,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sdx55",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qnoc_driver);
diff --git a/drivers/interconnect/qcom/sdx65.c b/drivers/interconnect/qcom/sdx65.c
index 92003df39ea4..fe0dcd987a60 100644
--- a/drivers/interconnect/qcom/sdx65.c
+++ b/drivers/interconnect/qcom/sdx65.c
@@ -889,7 +889,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sdx65",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qnoc_driver);
diff --git a/drivers/interconnect/qcom/sdx75.c b/drivers/interconnect/qcom/sdx75.c
index 5cfccc6cfd1b..35b02d76f6f2 100644
--- a/drivers/interconnect/qcom/sdx75.c
+++ b/drivers/interconnect/qcom/sdx75.c
@@ -1020,7 +1020,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sdx75",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/shikra.c b/drivers/interconnect/qcom/shikra.c
index c5593a08c01a..e309b6b1641b 100644
--- a/drivers/interconnect/qcom/shikra.c
+++ b/drivers/interconnect/qcom/shikra.c
@@ -1816,7 +1816,6 @@ static struct platform_driver shikra_qnoc_driver = {
 	.driver = {
 		.name = "qnoc-shikra",
 		.of_match_table = shikra_qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/sm6115.c b/drivers/interconnect/qcom/sm6115.c
index e1cd898bc943..d18863388cc0 100644
--- a/drivers/interconnect/qcom/sm6115.c
+++ b/drivers/interconnect/qcom/sm6115.c
@@ -1405,7 +1405,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sm6115",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/sm6350.c b/drivers/interconnect/qcom/sm6350.c
index 8680d242ccfa..a865f1b1b4a5 100644
--- a/drivers/interconnect/qcom/sm6350.c
+++ b/drivers/interconnect/qcom/sm6350.c
@@ -1968,7 +1968,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sm6350",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qnoc_driver);
diff --git a/drivers/interconnect/qcom/sm7150.c b/drivers/interconnect/qcom/sm7150.c
index d212a50e3cbb..ce4cf10590f7 100644
--- a/drivers/interconnect/qcom/sm7150.c
+++ b/drivers/interconnect/qcom/sm7150.c
@@ -1718,7 +1718,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sm7150",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/sm8250.c b/drivers/interconnect/qcom/sm8250.c
index 2b811b5cd216..535e271410e9 100644
--- a/drivers/interconnect/qcom/sm8250.c
+++ b/drivers/interconnect/qcom/sm8250.c
@@ -1980,7 +1980,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sm8250",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qnoc_driver);
diff --git a/drivers/interconnect/qcom/sm8350.c b/drivers/interconnect/qcom/sm8350.c
index d92c26bee595..4c18dfc04bb4 100644
--- a/drivers/interconnect/qcom/sm8350.c
+++ b/drivers/interconnect/qcom/sm8350.c
@@ -1796,7 +1796,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sm8350",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 module_platform_driver(qnoc_driver);
diff --git a/drivers/interconnect/qcom/sm8450.c b/drivers/interconnect/qcom/sm8450.c
index 54c860b16eb0..9b4262134a0c 100644
--- a/drivers/interconnect/qcom/sm8450.c
+++ b/drivers/interconnect/qcom/sm8450.c
@@ -1824,7 +1824,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sm8450",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/sm8550.c b/drivers/interconnect/qcom/sm8550.c
index 535097eab537..a2aa2ed61bbc 100644
--- a/drivers/interconnect/qcom/sm8550.c
+++ b/drivers/interconnect/qcom/sm8550.c
@@ -1593,7 +1593,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sm8550",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/sm8650.c b/drivers/interconnect/qcom/sm8650.c
index 1967475b9132..f14c609b6dcb 100644
--- a/drivers/interconnect/qcom/sm8650.c
+++ b/drivers/interconnect/qcom/sm8650.c
@@ -1937,7 +1937,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sm8650",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/sm8750.c b/drivers/interconnect/qcom/sm8750.c
index 1486c0b8f4c1..b862c992389c 100644
--- a/drivers/interconnect/qcom/sm8750.c
+++ b/drivers/interconnect/qcom/sm8750.c
@@ -1515,7 +1515,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-sm8750",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/qcom/x1e80100.c b/drivers/interconnect/qcom/x1e80100.c
index 2ba2823c7860..cdedeb477360 100644
--- a/drivers/interconnect/qcom/x1e80100.c
+++ b/drivers/interconnect/qcom/x1e80100.c
@@ -1904,7 +1904,6 @@ static struct platform_driver qnoc_driver = {
 	.driver = {
 		.name = "qnoc-x1e80100",
 		.of_match_table = qnoc_of_match,
-		.sync_state = icc_sync_state,
 	},
 };
 
diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect/samsung/exynos.c
index 9a4789fadac2..abaf93e6b9fc 100644
--- a/drivers/interconnect/samsung/exynos.c
+++ b/drivers/interconnect/samsung/exynos.c
@@ -183,7 +183,6 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 static struct platform_driver exynos_generic_icc_driver = {
 	.driver = {
 		.name = "exynos-generic-icc",
-		.sync_state = icc_sync_state,
 	},
 	.probe = exynos_generic_icc_probe,
 	.remove = exynos_generic_icc_remove,

-- 
2.56.1

