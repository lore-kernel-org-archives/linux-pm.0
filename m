Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124170;
	b=WrC9rvNchM2I4oIP4hTNUl56IWGPsHIBs9qzKAdQ9qnABWQrCoaVriVzOftX0lw6gt2M
	 JGgU83hc8Nb97EmRqoyvurbGJlwgaKAfDo3udIj2B+0DEL3iz5iIsC/54puesqZa94on+
	 S6RTl5xXCTed3/gPKjs8hy4nIRgfgBE6+IknhGkAXphEewhOcjEhW/MfT/HJNAehzhhfg
	 K6UPW5nHbKEmLqwYbZEzJYBDA91ez/IGXS2j3o9afrxENO1ZeM67AyiNgazvKgNSCgWMV
	 Pw97f4EPcRZB0T61h3/JgFFPMBS+eI9SdMMv1bzZmWsNEplr4BF2gn5CboerZAbexsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
	b=D3NCAyti0GzspbruC6bF9PT+yV/ll7pVZunAxa2b1ByGbJ1OJXplReHvvVvZ5g5+Dl9p
	 GnM+fbZ9wt9mp8+iTq+EHTMaxBz5au8eWKG/Ov41MGsesaNjGJTVF6swLHB8ZqJGWbgVp
	 GpPGRz4HpnM3OArlgHPQTcY+BIB/eWl/vjodkFG4oupQq+BWc5boaNMRp5eXaT/Kd57bD
	 IMfzZhqnr7qyHZiqqCL7vQyITgr3xf0qiN0Hhgy4dUzHa9Q+L+iK66uZsJNFdhDoYTtiD
	 dLlzkvRTTXJvdZXqAsHE0TwtodWZuml2eDMgKM0XK/rJIa4fZrtfV1NNqHmRZ/bAlkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8U7ZgZd;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0DB606A336
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 11:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0DB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8U7ZgZd
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso8098641b3a.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 03:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124169; x=1796728969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
        b=f8U7ZgZdJ5ZIogmHiT7Vsfu375oQOz8hkoDWDfgWIoTMaX+lMDSOwXUFOuTbD7vO32
         T1Nlop3zcS8Q3vxixx0k9U6VkR1yhpx90Jw8rxV2vn3k83gntVepjhUqxIjZTQKM0LHN
         GftGDnAkdhilZpcEshRVph6IirUFFXiFID/+xJBXXpmK/SCgd+jpYfvoYsQgtsZYN+C9
         qQqJyk02vyUxqbe4tLt7366Z6ZaCwfOKJSOIkewn+bMBtJnC4lEBZ6c4R2mnl8V+ob7u
         6OQgh3r+ri47sjzOIw0s8ygZsAsnc0kXD0VbqqlzCysLWhOdjvtFx0KldVdkXK+nQ6N/
         wY0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124169; x=1796728969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IXumSL88Sx8RdmDvBpFU97S/hecCuCd+0Ag3o/KSBU=;
        b=MCgFOVJaW772gtrdKONHrU8b2eU7vOQmXl6Wl4Z58E+1oMc091MTyKnfxsYd0FwPsX
         shOwnzAyywGpEl++vus9mH1y3toDPsHJse15+8kcXyQjm8SbNXAxeVNWIFaNmrRCD1PQ
         eLV7ea43cKtHqGpKfTi1N8pmWUWPIkvVSJqqvi86uN4z1RbTBn/rPM5HhjExv6OG8+Vh
         IRjo3U7BlOIL8wotf2a6yNUIjdVeCW98BFuwlMM0KvtVaqDPxO3uHyrbHRMOeR2zms99
         NNOhmsguQE2yhv8tX5QyEyZTdiWjBjqHMfBH1z119LBae5uYHOMA4abNowBoUTHxESBt
         imXQ==
X-Forwarded-Encrypted: i=1; AL+hErHz0G8q+2RMT3CxlzSb8wVpzNfXam4ppJ11m8vmEBOcvoShMDeNLNtMAtvtdojcmW4uDtuL6sSjhw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+hTJqsSBD8wOlFVw8MsOdZRusxjUk9IituMJC4wU/CAFU5hH+3
	ldAMbpQCZcVK/ymYrGJ4rXijJhSXzUgb/Vg/MK2qQekpWeDEYiC1TYw=
X-Gm-Gg: AZFdTZcVvse7X1GJseJRVcrlasXT351OMC8CUc7yOvZr5M1H4uQIP3bafybBwL8SkYQ
	orTRlWnu+7/5n/NU5QdR3hJF7vWXLMJjy2IbgH+xiTiYdPcwDcvhP23e2JhiU49uammR6NXTmcJ
	2Q4aahKs6wZKg1oO73bY8OiBern2rFHCtyTNacd2SB0RgCn1n4wYQBnZ7MEBonHT/oTfgdblJ4v
	6g6h8IQav2MMLH8o0Sm0PWHLSRoFXqIZ5iZTZWMHTCRdijVcgNBW4kLESX0bMNC/dXSUa/P4agq
	ICdOEFObhutG2PpSOHOtQoZ/zTTM87/p+LrI6/VWAk5k299VIDab6wEBjYEwslnlza7yzRxU800
	BgdEeRWIfWw4d1eBYcm5G66hVhDEg2rwfeKhSbpDeVkkNmoNDpq15JberjmH+ZakIC0zazTBBNo
	6YetqcyACLOXLU75Eyqj4fythe6oowYz339GUOTzTRtqElzdRHc0VpODPYg8A8MrEWOL5rFzbwd
	3Iiyoqy4xJMXubv6wQBnAsFuKDx9XtQUsaKf0qELkJTJnQ3d8DBRXCZIOJ8sXyS1+a2wDxAC4Fq
	e4M4JGsirNvyPfyLfW61Boztnag7ps0d7OPtI3iLWsXrc+MtmyqsDxM0qe8rxyKPDge2
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id d2e1a72fcca58-8c87cf2acefmr38855169b3a.51.1796124169415;
        Tue, 01 Dec 2026 03:22:49 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285b60csm19739721b3a.9.2026.12.01.03.22.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 03:22:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Georgi Djakov <djakov@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] interconnect: imx: Hold a device reference for main NoC QoS
Date: Tue,  1 Dec 2026 19:22:42 +0800
Message-ID: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
X-Mailer: git-send-email 2.50.1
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

imx_icc_node_destroy() drops the device reference held in qos_dev. For
nodes found by of_find_device_by_node(), the lookup supplies that
reference. For the main NoC node, imx_icc_node_init_qos() stores the
provider device without taking a reference. Removing the provider then
drops a reference belonging to another owner.

Take a reference to the provider device when assigning it to qos_dev so
that both paths own the reference released at teardown.

Tool use: Codex helped prepare the commit message and check the diff
against the interconnect tree.

Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/interconnect/imx/imx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
index 9511f80cf041..f930a947a622 100644
--- a/drivers/interconnect/imx/imx.c
+++ b/drivers/interconnect/imx/imx.c
@@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
 	struct platform_device *pdev;
 
 	if (adj->main_noc) {
-		node_data->qos_dev = dev;
+		node_data->qos_dev = get_device(dev);
 		dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
 			node->name, node->id);
 	} else {
