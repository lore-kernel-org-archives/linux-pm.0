Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823802;
	b=G/z/znTISWlgsxRO4dtL/32laJAdnWVkEufkjYPW+1gDOHzqQZOfabWSU80vMjTV5NHU
	 bnIsSndFhFRX8rBDXZe1zmo5mugF1damFsHHT+eau7xCJpl+5joubWAu5o8CKFIRUxSHm
	 fQEyk/2bFgfg6hn8rLy0cHAfNdPfo+HUU3DGZxjMJvNByQtdB4zhTvaG7/6Hxvi4/luXs
	 jTCPdv/1Chg8WjLs6fimAfcZ2Z23i0SYijoR9H68ej1dGqeyIY011fq2f4x6y+WQJ+ca1
	 Kbeo4ArA9jWE8X/pCfCxs4lRUmmSA/bMOn3K5Q/KlmDqRM3ZrB2Pq2Xr2radTOQQtlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=;
	b=wTt+YBRhXAi2AIUC+Q7YvH8ufVF/ceJL+QkOEgyI2Ncs7RDlvubYRT8GIFxWV7jSivPS
	 Ge1vPI9oOrbs7NyaLiWtDYtpogksIHNRbbWBzYSqF/RDb3wj51gRRhutDNjg6bb3DHtTQ
	 IMLJPOc+AWq41uiJ0E7RQ4e3StPIujgu2LNJEnEzRJK+Q3itLlNI9cjf7/uO9fUtHI1EP
	 n3TVSyKcTdnRbBHOqpOG2eLOeFFD01qgyPpW+MgEtRCLXo3xYWpnR/hoirrjuJltKpX8f
	 +V80AVyzgB7B9t0BYN3Aail33l66jk3Vn9bcfyXhVZiH3JIc47W8/nmBM5ypc9iekkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSZjo9oe;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19E6606A330
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19E6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSZjo9oe
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1134181b3a.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 05:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823801; x=1797428601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=;
        b=mSZjo9oeDMiGar3T1RQqPM0e1KPmpG3eSedSoecwxuA8lo39goeQjeSymMpU7FyxWW
         H0lolychMA8ivlYDhd7qjRa+OsRluTBsPu+9cBqbDjOOebjr9VRZa2kYnTFIixWXdNRF
         yK0iZWp+lCPU6/eqMiGOYK2VsSEF9F3Gx4ITU/vrsrHDC8y6TiolJFeh+1vlQScTv+0Q
         ZRbKdy7VWgnB+MV9q9HR2Lmt6c/kq3wspnV2XGr1BSlS8Pi09spwN2PfcmOv64OrydsS
         o6LAk3m0i9KaJd+FWrazqC7u/SkmL7wnJrnmIWV9JlsooDQLCXQa7GGw4eSgKnjkWPDz
         46mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823801; x=1797428601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=atNmt3CBEFmzkUldXes7gCukY9bLHXTjO4GcIhDdQpg=;
        b=vMpZJGV2mh5M4+TCwCQEi23Fo7V6Gs+YgfsAUn4pz9ML3B+c9WAHEb+jaRIWybgrUL
         +3ZkfJAKXaX2cgKn8XdcQv0+mu61W4B/puuFiBtLR2GLhGB2zaBcG0KxIIhQnIpE8qhk
         7flqzoG7mKYtQ52dtM0gMugydMqFhlxiJz9GI+t7yQ+Er/sAml3wDkEBwMfHRwatMBn6
         kjSfUvZ9MN90/8DM8To7+kFbs8AaBNzNjneBSACazMjbCUfiazXzD9VZhnQskrfvrYTZ
         Dlja9Ga/vg3oacsSCMzSV13upsVSWmXaJSlOM401onUN+5FfifPuBJgdbcjPf4dzZIEk
         Mckw==
X-Forwarded-Encrypted: i=1; AL+hErHCYRxo+KSRum1iHpNuGKY/XPcMG0i6ecvqWHKAB5sJ+OE6A6PpkfKWb0cSaxMcSfLsVm3MjbLAyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Epr5zbwnyYjamFnrnXFS6bkqWluwqSeVGX8B+aLjr2pKbPim
	R5LmQX8a12xc6bKz/+g3pLCDJetGZvbm7iAX828E599CEcTKgfG+Hz1txYABgj2q
X-Gm-Gg: AZFdTZekXKDlAZy1mzxQVy3VkxdYXHlMaKL2QqI2EyCA5YdYafssz0M6rwdu/RhfIOw
	iBBypFeRHsWqC+5hTLtk00xrkLalNbJx4viQ8osxdi5NF5nZY2/QHzqeJ6Ak0uBRbXQ84TrI0JU
	NwwTHOgY+GHYKWd27GT6SdBe3VNBt2CKPBMiKAxuQblcxCdcJ5Fw2mbwnyBA4x5npn+gfKkRjMR
	MM2W8R6JNVo+eENqkm0jXuo09hzOZyz8pRqG1a0y+st6cFzU2gnlqMAsgkWBEsqk+Pbv0RDKaoJ
	M5DGlIiJU3LoJYnhZPurFQE8f9IvnyaibdezHz/EjTOQMH+Hr9R/qn0Z9EFCqjIF9ZUu+lNQ6WX
	A9gWpWKQuaJiNSdUAVI/PZLrvH1uTOuuYjQXmtSawde671ECM5NbovQhRnH64H+m5ohWiEqI0S3
	MmGQQT8l83oY+xD+WXufact7ofdielL3HIjpXMOKAepDT3Md3sn1xvAsgYSl1VOHVGoAfurZEWj
	fwQLDnhjcN6byDj5BmQq2INF+RcmKb0KTVCHISGN529RgJcZ3xy5An6jrw0lVAAeZLBW1EIbUUM
	wXMtcDh+jIXbq2PazVpqruRrRyJ5Kyk+M2wcFnPFASwEetnVqWFvA0trYjRVw2iGDiCT3KgucNF
	bMo2msJqacBQVi1QdypKH1D11QoNd3cAfJUy5r+SrBNk=
X-Received: by 2002:a17:90b:52d0:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b86f319842mr2232573a91.9.1796823801016;
        Wed, 09 Dec 2026 05:43:21 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:20 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 3/3] spi: Handle runtime PM resume failures in setup
Date: Wed,  9 Dec 2026 21:42:49 +0800
Message-Id: <20261209134249.28957-4-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209134249.28957-1-s921975628@gmail.com>
References: <20261209134249.28957-1-s921975628@gmail.com>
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

These setup callbacks call pm_runtime_get_sync() without checking its
result and go on to access controller registers. If the resume fails,
the controller may be unclocked or unpowered, so the register accesses
are unreliable and setup still reports success.

Use pm_runtime_resume_and_get() and return the error instead, which
also leaves the usage counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/spi/spi-fsl-espi.c | 5 ++++-
 drivers/spi/spi-rockchip.c | 5 ++++-
 drivers/spi/spi-rspi.c     | 5 ++++-
 drivers/spi/spi-s3c64xx.c  | 5 ++++-
 4 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-fsl-espi.c b/drivers/spi/spi-fsl-espi.c
index 4ac8f9b067835..568c9ceb853f5 100644
--- a/drivers/spi/spi-fsl-espi.c
+++ b/drivers/spi/spi-fsl-espi.c
@@ -479,6 +479,7 @@ static int fsl_espi_setup(struct spi_device *spi)
 {
 	struct fsl_espi *espi;
 	u32 loop_mode;
+	int ret;
 	struct fsl_espi_cs *cs = spi_get_ctldata(spi);
 
 	if (!cs) {
@@ -490,7 +491,9 @@ static int fsl_espi_setup(struct spi_device *spi)
 
 	espi = spi_controller_get_devdata(spi->controller);
 
-	pm_runtime_get_sync(espi->dev);
+	ret = pm_runtime_resume_and_get(espi->dev);
+	if (ret < 0)
+		return ret;
 
 	cs->hw_mode = fsl_espi_read_reg(espi, ESPI_SPMODEx(spi_get_chipselect(spi, 0)));
 	/* mask out bits we are going to set */
diff --git a/drivers/spi/spi-rockchip.c b/drivers/spi/spi-rockchip.c
index 2cd2af3eb28fb..cfba4d712361b 100644
--- a/drivers/spi/spi-rockchip.c
+++ b/drivers/spi/spi-rockchip.c
@@ -809,13 +809,16 @@ static int rockchip_spi_setup(struct spi_device *spi)
 {
 	struct rockchip_spi *rs = spi_controller_get_devdata(spi->controller);
 	u32 cr0;
+	int ret;
 
 	if (!spi_get_csgpiod(spi, 0) && (spi->mode & SPI_CS_HIGH) && !rs->cs_high_supported) {
 		dev_warn(&spi->dev, "setup: non GPIO CS can't be active-high\n");
 		return -EINVAL;
 	}
 
-	pm_runtime_get_sync(rs->dev);
+	ret = pm_runtime_resume_and_get(rs->dev);
+	if (ret < 0)
+		return ret;
 
 	cr0 = readl_relaxed(rs->regs + ROCKCHIP_SPI_CTRLR0);
 
diff --git a/drivers/spi/spi-rspi.c b/drivers/spi/spi-rspi.c
index a1e5fae8563fd..a11170ca0c46a 100644
--- a/drivers/spi/spi-rspi.c
+++ b/drivers/spi/spi-rspi.c
@@ -945,11 +945,14 @@ static int rspi_setup(struct spi_device *spi)
 {
 	struct rspi_data *rspi = spi_controller_get_devdata(spi->controller);
 	u8 sslp;
+	int ret;
 
 	if (spi_get_csgpiod(spi, 0))
 		return 0;
 
-	pm_runtime_get_sync(&rspi->pdev->dev);
+	ret = pm_runtime_resume_and_get(&rspi->pdev->dev);
+	if (ret < 0)
+		return ret;
 	spin_lock_irq(&rspi->lock);
 
 	sslp = rspi_read8(rspi, RSPI_SSLP);
diff --git a/drivers/spi/spi-s3c64xx.c b/drivers/spi/spi-s3c64xx.c
index 46501ace39c3a..5946fa84a882d 100644
--- a/drivers/spi/spi-s3c64xx.c
+++ b/drivers/spi/spi-s3c64xx.c
@@ -1004,7 +1004,9 @@ static int s3c64xx_spi_setup(struct spi_device *spi)
 	if (!spi_get_ctldata(spi))
 		spi_set_ctldata(spi, cs);
 
-	pm_runtime_get_sync(&sdd->pdev->dev);
+	err = pm_runtime_resume_and_get(&sdd->pdev->dev);
+	if (err < 0)
+		goto free_cs;
 
 	div = sdd->port_conf->clk_div;
 
@@ -1054,6 +1056,7 @@ static int s3c64xx_spi_setup(struct spi_device *spi)
 	/* setup() returns with device de-selected */
 	s3c64xx_spi_set_cs(spi, false);
 
+free_cs:
 	spi_set_ctldata(spi, NULL);
 
 	/* This was dynamically allocated on the DT path */
-- 
2.34.1

