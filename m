Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823797;
	b=BvnA/BwttvoCWtpGjFITggTQUUMt/gjAChMUU05z0GV9zzBvValVeW2f5JlbSFiqUHKV
	 2aX1puJeaMLuw4RO3ClHbK4BuEmfdmJz8nrNf+v1S/1Y8hKxG6ENWGttfyVToIvaVOgFV
	 F2zGkCf+agGC7gycKixHgC1qM0QJ5Y49n3xeo7ayyW4EBogDwscFSvhEr+GccSiLaQmnB
	 U1mKj6MMo+yzHCFo53ebNx+eeP0wkIY7TiNkUYo3lG8UZr5QwwTCiFKU7GAxdwTm2S4aL
	 G5E5y6caprXx3THzlu02V6UB+++pxk/CBcMYB7AVaPUh6rKli1Otx3Qcyfjs8PLSouw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=;
	b=JC3PB+G7QfVuPNNamKUSySmkBJfFfQ8RSC3mWYORX64uq92jLPtbvBRNKTSZLgtNKTZc
	 wBTjKj/hmThRzGFs4HDi8bzKIOnDUsnQMsLtQ4Beehhd1rYDEEIXLjoN2TRPzwtcT+boU
	 eJt5WhNiYV1KovvwqxQb8BOQxWp609VA1fDc2rDdbQ6anIuj+y1JlPYogXYr6dfEqlEbG
	 0Ia4t//4369OCYsbHNipnST5nip2WTVjGqyzq8X1QgA+56jYXyHRRZEN7djnOVhZO2zO2
	 HnOfBin46tiiMcUiLgvfN6R/upoNhZMIueuv5IyR0hZ7KDn+yaSpdaJpBahmiXK6VGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLD59Cbk;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329FC606A334
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329FC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLD59Cbk
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso484750a12.2
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 05:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823795; x=1797428595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=;
        b=bLD59CbkdLr+LUYz3He7umy2MN8X1b/KYGSd3nWUhkeMWHrw5ZtY5dKI+THBbcIYYW
         3Oiv7y+kemcxMC6xcJncYiv9dvxJeR2q1Ntt6yMBzj/u2fHojVXK42e1nnjTlHquWTN1
         gWoumVswKWqnXnmJYVNvSray87ZKcgso+GTJmPO0qQXCrtTSopKnXLP6qRSdlE+yHvZ7
         AweAvf8iCqDThFZIq1efuUp96xnzayhvf6bIVDBWU5Ejai31y9V4Wn6IZ+OUMmN00+6B
         Ty0dsHDXR3vg3KnMNwFm/UUcZSJITECHKnHDtDLL0tBcH0fh98G2ZJWwrFkPxyLmu+Gy
         mdNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823795; x=1797428595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAmLkRxMDwlGd/wpcRsYwnOp04+4jYpnZpK00xgSnnE=;
        b=XtI063kkPStQ8Mb/GS2IrOzhE+z1nH/RPkHCUsmiqje3MKFCuDQ5YGEgbYjMqnid72
         dbTmIx70iie8agamh3alhULdC0QrYVUT9nz5AeK7e9V/mQeAWPjxSoUC3FfXkHTcXwue
         1JBEiFjfeqyr616XWAoA2Uvzerbe20J5h44eD/ovB3WMwkzbFj0oQoOCeehiiKUyqShZ
         kLbbr6blrqTQHR01R1RQzhXtkaG7YXlTfLrmr+bwnatb33Y34Sm/mkcbcX9R+Kk1mSqS
         5J6lZcKp1Em/E+Dys1GIMWkQaHZ5xuJU/k8mmfTivdYjsmukxteaD72e2AaH8CHK8LB0
         WbBA==
X-Forwarded-Encrypted: i=1; AL+hErGGwTiEHWf5UqasYDiGb/2HLGXHZ0riijesaxWFru6opdWdX47Ff01wbDpXg4dXNt81CegjiNbPKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRg3prpji4TWUz5rYRiP8C28urOjTJnbWsfav677wlD3nhhVZ5
	ZncwLgnTFA8FJRr4uspYg7oG8858HQtaHfqkSoeA95fvrHFldp7upn8R
X-Gm-Gg: AZFdTZdwiOPZcMNLGvG3Wzvl53ttcSwr13teMDe0JF8wrdkapAZn6svhfSKMiM5wWjd
	2WonvEDn1Mh9kSTE4K5B2ptauxOOsZ6Hom/sAai8RauTL2SoICioYeh9WgKGhZzGAFV2N3ddfMW
	8Pv9eA/du8ymUTeE9Wv6SZkWOVF9PRn1QQKinS9db2ZSN4hwUxgGe5MsOIbdWGW9jCYT9XTcuHM
	LaYpMZRP9MVjhfGWyv955SFUVfL7FDgN/lebp6Imb9KgMyj/sGFfBPpKNidC5svhaKOUmbjic57
	kYOT/R6Yk4cwHeTlHQFT2faH5fT9Zzn32qCCjhG854FSH/jIBfVF6JdlJJg597QIhzVAd/rDdA2
	aFfErn9u8sao53AjH4WMRrc3lk3GC6ACSHDUVKilalDmfeQMgkIavut+W5rYf61wAmts7JFZvqi
	KnjUeBUwxSkIa/WQux7eZ8Y7hINXZ/+q9eBuFsUR974So/bpD7whuTOI/TQz3gghpjyB+dEkH+v
	KqtLdkdXtmEUmrSrM7T2p3jZfg2RaYx4Flp2Tc7sPZ5/nDgveY42GzQj5uqOvHH+79E6PJ+qsl9
	xCggZhkfX039GN7Wb34oR31j0M2bmMXT6gznqxdo6t1c0vGz3iSzY5ibriYvd2HI+eUGjTiadx8
	+I4mE/uEqwxOdUuXtgrQBdUBc/h+Ki26Q1vb/2PaLAZw=
X-Received: by 2002:a17:90b:1a82:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b86f38735amr3308747a91.32.1796823795371;
        Wed, 09 Dec 2026 05:43:15 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:14 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 2/3] spi: Use pm_runtime_resume_and_get() to simplify error handling
Date: Wed,  9 Dec 2026 21:42:48 +0800
Message-Id: <20261209134249.28957-3-s921975628@gmail.com>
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

pm_runtime_resume_and_get() drops the usage counter itself when the
resume fails. Use it instead of pm_runtime_get_sync() followed by
pm_runtime_put_noidle() on the error path.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/spi/spi-rockchip-sfc.c | 12 ++++--------
 drivers/spi/spi.c              |  3 +--
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi-rockchip-sfc.c b/drivers/spi/spi-rockchip-sfc.c
index decec541d47cf..67f10668e48e8 100644
--- a/drivers/spi/spi-rockchip-sfc.c
+++ b/drivers/spi/spi-rockchip-sfc.c
@@ -529,11 +529,9 @@ static int rockchip_sfc_exec_mem_op(struct spi_mem *mem, const struct spi_mem_op
 	int ret;
 	u8 cs = spi_get_chipselect(mem->spi, 0);
 
-	ret = pm_runtime_get_sync(sfc->dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(sfc->dev);
+	ret = pm_runtime_resume_and_get(sfc->dev);
+	if (ret < 0)
 		return ret;
-	}
 
 	if (unlikely(op->max_freq != sfc->speed[cs]) &&
 	    !has_acpi_companion(sfc->dev)) {
@@ -803,11 +801,9 @@ static int rockchip_sfc_resume(struct device *dev)
 
 	pinctrl_pm_select_default_state(dev);
 
-	ret = pm_runtime_get_sync(dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
 		return ret;
-	}
 
 	rockchip_sfc_init(sfc);
 
diff --git a/drivers/spi/spi.c b/drivers/spi/spi.c
index 439ba043bcbf7..f23f0be2b999c 100644
--- a/drivers/spi/spi.c
+++ b/drivers/spi/spi.c
@@ -4346,9 +4346,8 @@ static int spi_set_cs_timing(struct spi_device *spi)
 
 	if (spi->controller->set_cs_timing && !spi_get_csgpiod(spi, 0)) {
 		if (spi->controller->auto_runtime_pm) {
-			status = pm_runtime_get_sync(parent);
+			status = pm_runtime_resume_and_get(parent);
 			if (status < 0) {
-				pm_runtime_put_noidle(parent);
 				dev_err(&spi->controller->dev, "Failed to power device: %d\n",
 					status);
 				return status;
-- 
2.34.1

