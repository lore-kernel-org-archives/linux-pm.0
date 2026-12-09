Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823791;
	b=k73nXJH+OpSgV3BWJOGbZ6SyPrdUUSlSkBY6Hedz/9saerIo7ZL+wE+ai01cre26EgQo
	 Y3+L03S0jZtQAKhObTBjN5lEWn2LUceoUfaYUH3U0VKshsIcLckUWXlw95I1puXgTn99x
	 ePDjI+eW8PlI54PPVoaQL5BM0Ii/LMkt78YBlI3Bo+SRyOJtB8q0cbrAxTrn3UFq+UMdm
	 xGGzbq7f/MK/43j7ewmRpA+Oajd5lqtwdi9jo1tvkbWXbdLMILLILXOVop5AgeaWfkYzg
	 ftd3HqVWdqAiBe5hzlIXPwK+NAHiE0I72F4i5mdM2dR7xOqKxTiJwQzdnktx7E4KS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SpjyZEkIcXSlyMETfqDB9FzqoCo/1w9oTxY1vVlWc9k=;
	b=HngJ4GBTiGnFuFgMlr+P7F++T3zhtScIA+7qaZ098pJ16GpPUXXiGipTurfUtE+BM84X
	 32w6zcVpLuMx8Dnx7pGG4CYRY0qKNWlFLQ3KORqDn49aXAoGoJPmWGTygsI6FytKRRRj/
	 edN+voJRvTp9YiAlcmvtwzXZHuVDtaWhMwkuKB3U5KsA2C0hMLMUrQ/H2McHMsvxhj5aA
	 B2/eTd6syE54KvqWmbjh7yx7h4g5r6UqJXkrsg90pqcznhLoatAHC61FUjZolxMKEBc1s
	 /7968UsHETf5X9oWVdRt5AGytUlPIIqDNxjY4jedF/3bJJC9rJByFIlEjqSINTIb7bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggMECTIk;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7878606A681
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7878606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggMECTIk
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso408112a91.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 05:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823790; x=1797428590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SpjyZEkIcXSlyMETfqDB9FzqoCo/1w9oTxY1vVlWc9k=;
        b=ggMECTIkgU0AGrIAjhtt4+hyqx/ZegzVZv4A2iaRxS+6nj0KUA3fTLvNFlKEgmle6l
         YwUkLZo60jw5zp8hbbS2ZWMzUr1MNmjObWpNq0YMUR2sEvebiscOjaYOaOyEplMxUT5c
         4WNQYEMmVDXHRohqIuaGJbIKJ5rU2HM8o0+nIVTGB+9epzhQVxjeyKzT8LFGvPmDvDSC
         cq48fTJ3f9cUeL6f/nyoOaABYg8txLtRv5JQtw9+XZDMGMNQM4W6skDgSV1oYVcVpKcJ
         4aQQjEJGj2rmxfso1eTOWSkMd+Nh3ZA82kBK39HNnkfsrlHIfJ4ODv3tMDFRN9uqtE1+
         kz1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823790; x=1797428590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SpjyZEkIcXSlyMETfqDB9FzqoCo/1w9oTxY1vVlWc9k=;
        b=tGfs2RG+ZzIjUQEK0cT63P2NtVI0wOAeBMzWdxBs7JyISff0JOFwnTjo/CT157Ru4G
         1/yS4qDnnB8BCp0HBwwZ2epSC/72W9Yw4wxroTWRdub0xUdpHGjgsUuudHaRJ8Qw6IzN
         arsk357IrKb6tcTS6l3+4H+/DEY+942BPKH9ewopyuc2AdPBudcdUGnmqrUcUTAmjkpB
         B/rXFxVk8RURcAfE8Lsa7RsFEWjjez/BsrYpCtQ4pvXaKB78Qtm+ArqlHfz7hpNP5mlU
         siTR7u08R61v8bYAVFHzCD1JURw7B+BBdVXAvnC5py+7ztwrjeUZHAdPE8IhjQjndP/v
         xbGA==
X-Forwarded-Encrypted: i=1; AL+hErGWnnkUXkiXA9sQcZgeHGsuY57olpm8deX4IqgLc4p4fILic4j7gk1Ec0xWw8Qpl+O6e1hLgwrhGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpB6oUQ09qNJOvQ3HZc/oZ7Ddbj3Ip1YzVFde3ABeyYA4/UoRQ
	KY23uG6tWWBE8zTM2fHd6OrU2u9sbjYPmCoEusdeWWFnryMI++ZSvH1lxpdwLrD1VxI=
X-Gm-Gg: AZFdTZcMs/0zt0Y+d4H7HjRZ47LmNVFPg7lV1YKKf6oASu/PSOSg7DNhJh4+PuAtlrW
	Yg+88PfToz5Vg5WANha1de1V9edOJQ80lhHjo3GIKmGX6YDHzMuqPK5PoN/cYDJwwd3T34zL2mU
	vK7v39YLvOaAN6V4j2Imn87ubshGvUCY/0znwaErwrrR9m36ESNqDDXzfzynPxAJYi8ox6ml04N
	gdT/h3N+cALpULc0VsigSf/yp0++ChaY4kRDO9lSXfq6fAEwJLX2bAUaEzbJFKZLhfyqoMZlDSY
	lnfzIUk+dZ/ZxcWVPw8EKTGWrUrFBNTHRJjn5qb2evg381uVP+BikqBpQ6NWNN32MhL4td67hUS
	e0sovI9Us9eoCXKkUeSxjH38Pkyb7xROyAzJGnzmddatb50Mfat3jQXdeNzxtFrK6L0N7Za3tn7
	Z1+9nRm9G04RyLEwSQrSsDdRg5tBglkLuL8N6pYNhwieWECe6OLYdH0y1+03+EZR+Okpi3wGdxQ
	qJlrVfC1scTtW2/N1iLGDSiwaw7awhxdLiZM7Pb/qIkwiseNtJcu7PRHogLMsQ+EMdGyXdzq0HX
	s2fCkzgfJ/sM36k99wvmftW6MSkUhLj9k0W5H20uuGVHsGUI+ax72w/jJmmN7UFnoEElSM4CxuL
	0Qzx/Ou+M+No7oN+yOvcV+rMcRcI9/ZDi8gz5KVlj+Qc=
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr3218460a91.31.1796823789858;
        Wed, 09 Dec 2026 05:43:09 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:09 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Han Xu <han.xu@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	imx@lists.linux.dev
Subject: [PATCH 1/3] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
Date: Wed,  9 Dec 2026 21:42:47 +0800
Message-Id: <20261209134249.28957-2-s921975628@gmail.com>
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths.

 drivers/spi/spi-nxp-fspi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
index 66cb58f95fdb1..814b4feefc8e6 100644
--- a/drivers/spi/spi-nxp-fspi.c
+++ b/drivers/spi/spi-nxp-fspi.c
@@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
 
 	guard(mutex)(&f->lock);
 
-	err = pm_runtime_get_sync(f->dev);
+	err = pm_runtime_resume_and_get(f->dev);
 	if (err < 0) {
 		dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
 		return err;
-- 
2.34.1

