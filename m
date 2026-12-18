Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612098;
	b=3RaxVWfw0xTv7VoRGsuaqAe3dcDce8m6cUwMf1gzA1AXUxd1oF4b9BN3k3R1anhJaCoC
	 yXbu7E4RQgnmRq1e2rOnRD32UBkxb2KiKPZ5Oslz0e/nkV2OWaNdVgQFXYDK1och906TM
	 G0NePNp/F1ENOXhSFqn3DDE4tv0xOWUW6bk/Da3Lvg1dIrDEREWiM7DoVzsYQJMdKZIFt
	 NwTFp1UO085Zi41ugRkPusBefv4M8NtaiwiNpyWJjeprxMSuP84A6t2kpw2ZtVOADsjGS
	 tk4taj2CEurgSLedB2f4MmI8NQnCDVizcifho4PbtiJHmrCOMWoN28fVArblo5zCjzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
	b=mY4Yq0vuGA8j3GqdnjfmXFHseCn7+KN1IQu0+/8H3OWst8Icp3HLvLvGgH7aVtYyqS65
	 XqJjYHPWlQxpQW6g+xzoOkYb1FeSQ9rvcpURi0XzKKtZlszy5QyXUg31VKaCVBfFtr6sS
	 wNmiwi9vGp3JVsKz2m5QTWlaRxkGcC1p9ERY3AqHuxW2POQc/8+3kjyjkuhQEpqNb8HC9
	 BvpkQN+Oek5AvaRzGt/1oljUWlef4xPwAWB6pS6Fro5bGpb5/MucYtF3JkGgnO/ctO+lh
	 i8o9x7XjM0jGEVLOhNXTxHQaW85eqScclT6mEgFlIBElxv1EHd7b5YVFqtFhAGtjlNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4atkbMz;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61210606A687
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 16:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61210606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4atkbMz
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f53ed6114dso7173695ad.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 08:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612098; x=1798216898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
        b=r4atkbMz6S+JXQkxxIc7uSlEo2qRYP1MAd4EDtQXjD7+O0A0dPtx4p41Ga2MmgpJio
         tGgAnOc2Qq0KtRiqvxHWB54DXAq8RCbwc/og+8nolsmeW5HvYEpKZjRAqOH83qXnk7qf
         UZuzs4vKFL/U6nlwthePNscEI+55xPGPFRMF1W2pmpvsTIdtBfO5LQvMjy8eEnVqKc6G
         xCukmCU1+5YyaSTSeX0ulmUnJz33Fh2vrjUcZh0PbgonIYK5zHe3QkyqvaS+ys9aTyhg
         vBoV1QKGr7N3R/tIM92TySn91Wpkhop+UVFkziflIXqEn3hse/qh/0bq0qRp+vEE4Z16
         jdpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612098; x=1798216898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
        b=2kFAzOXGGNcLN0awvtgYn9r4MAD0X1NaDI/jwXRRioZ3o96lLlcw4EjfRX1uZNDYev
         GpOn/2krLlEITpX+p9DAnI0TTP0D8EUJEK1lsRsUB31SsuWOdOjTpKbW5BmrkKYboD1Z
         YsOTiTL4fuKFwT3VzZ3QCtYnpzMpzHolLZjCU24bpTchP4NRbkr4yxm20XjB5Z788/bp
         IpLDZY6r7E5jtB/UKfliZm//7RcZjekpQG4HAEx5RYfMh2znLr9u3LqK0I+eIkxQ2DAH
         f1jHsUPzo9f3caDdZFEMNqmdSr/ip8ajGVXTpY5m7th8WBLmcCFL9u/LxVKTq89QuoQ+
         knvA==
X-Forwarded-Encrypted: i=1; AL+hErHi+kFZaDSPFXQIC5/IoLH2v+QaWsZ+SwWpfw/SNf9A4JYq+bUFtpaL4zgH3o1qtESy1lD7fswycw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1cKuBPVyUm6EaQ8ItK4UgqYjHatAa5JjeelsOzzIgv6MViDLY
	lDFrzHRDuEW53DsB4uH36fjXhJgdoeLYjbR9J/n4z7xcZhVj+yd9OOGV
X-Gm-Gg: AZFdTZeVTXZoOhwQIKLFMYWtkVH4tiDgNLajnO5mgEsCbFkQutzohQAkjsy/AX83rn+
	nGKZY/uItT/+wLtWUxOixsY6LAg/TDl+H+LTE6k2Gh6TKjsMxf8ywrSjtCiqTKMi49Vh4EnR/Q2
	Og05TNY+laJ3uDYviQi3lacGAsEz3UB5xBg5C/ZdXNoh+eEr5hy3VIrb3Kem4czgXeUAdkfastR
	TdI7zBFHUaboh7PpdZWgGdQ3APAaP9Nnk8xy14IC4+C2kn65t2F4eiJ2zfIjqLn09XJ90z6RFaT
	hc2BSdx/LKKaAvWFVYCTGrBERULaQ76ip8uLEN9ZKW+SbQ+BXFdUDT7PMvAjve4oGEPE5I6X+D+
	Mq7kjP8wzJHB0s7zhTX22pEO7qArknEGOtpYGoAaBhkEQbeUJB2Mgn46bQnD1jpPGrYfI4pXV3s
	AzLK6NylW2GI4AwXzu8m2600wuryiiqtz6Cgi+L7u90HvdBUyooIbNYYGmWA1AfF8ShqaJcmcL0
	KGacDdMNvOgTgk5uVD4/dx5BV1gLCPqQgSh32xSwH11KBHckOaRGcWmiSIv21z1Vb6ISoW5TVYO
	6nhZrksw7u3VlijeiTB+lp4XREGIWWPyEJuLJQaQCQ6vzX7bK5AsoUm/A6hKyWTTyeKEvT7Dvo2
	hpoS1
X-Received: by 2002:a17:902:ccc2:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f56b6c08aamr25094485ad.64.1797612097561;
        Fri, 18 Dec 2026 08:41:37 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f525716aa9sm73442825ad.40.2026.12.18.08.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:41:37 -0800 (PST)
From: l1za0.sec@gmail.com
To: s.nawrocki@samsung.com,
	a.swigon@samsung.com,
	djakov@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	johan+linaro@kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] interconnect: exynos: register QoS request before adding node
Date: Sat, 19 Dec 2026 00:41:28 +0800
Message-Id: <20261218164128.4065204-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

icc_node_add() can invoke the provider's set callback to synchronize the
initial bandwidth. The Exynos callback updates priv->qos_req, but the
request is currently registered only after the node is added. This makes
the update fail and triggers a warning about an inactive PM QoS request
when the provider is probed.

Register the request before adding the node. If registration fails,
destroy the newly created node directly, since it has not yet been added
to the provider. Keep the existing cleanup for failures after node
registration.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM QoS error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/interconnect/samsung/exynos.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect/samsung/exynos.c
index 00c81b7..107f5a9 100644
--- a/drivers/interconnect/samsung/exynos.c
+++ b/drivers/interconnect/samsung/exynos.c
@@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 		priv->bus_clk_ratio = EXYNOS_ICC_DEFAULT_BUS_CLK_RATIO;
 
 	icc_node->data = priv;
-	icc_node_add(icc_node, provider);
 
 	/*
 	 * Register a PM QoS request for the parent (devfreq) device.
@@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 	ret = dev_pm_qos_add_request(bus_dev, &priv->qos_req,
 				     DEV_PM_QOS_MIN_FREQUENCY, 0);
 	if (ret < 0)
-		goto err_node_del;
+		goto err_node_destroy;
+
+	icc_node_add(icc_node, provider);
 
 	icc_parent_node = exynos_icc_get_parent(bus_dev->of_node);
 	if (IS_ERR(icc_parent_node)) {
@@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 
 err_pmqos_del:
 	dev_pm_qos_remove_request(&priv->qos_req);
-err_node_del:
 	icc_nodes_remove(provider);
+	return ret;
 
+err_node_destroy:
+	icc_node_destroy(pdev->id);
 	return ret;
 }
 
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
