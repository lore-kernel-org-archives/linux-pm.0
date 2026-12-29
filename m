Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565562;
	b=LH5h2EsG1kRmFU4f5bVN4nrWfjX9M0yq99HPma+8vaXfFho2YiMKB2Yr4V88ycVYJACT
	 5KL+bwl3y8qsbdA1B1mnJXtDAzPmv757MDet36dcF0+56YRpJcbq3XCi9fU/5wuaLzEfk
	 Ufp6IBlIkAoOFj3CCY5okD5BaRzI1ip8YIcaaqVGCF3CtJ/eRuHppOu88HpGSYWQFpajX
	 S5W4DZEL0Yn34q1ysEWo/JrKsQic6MyO53iAorilxGrcbMvZk2TceUQD+qlx9vNB0VDsx
	 YW5O8p7qxv8aLWeybgTvQMA9nqMljkN/4eM+5bqRRlCLpnpFPLG/5MtfKXbqjB/s19g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JlKubFFsS13VDvPKgIo//LOGRSTk1DvA8G5TKL8BSvg=;
	b=I6Xrohox7QGC5mUhwppBW6MZhhCKKTXyCnHRDbu+jhVQTMFSNt5nDr0KHtsia4Sp2dYo
	 A0VEtezFSFOZ5i0bBi/CCx2Xb5cAUTEuGgZ2PbppqUUHo3KvseHS3eTiU+lo7LlT+6EW0
	 Pd9jRTF2X766M31IqIGC6XZJUlpa6m+WmQ5zsDEVMQ8rGiAh2iW1NIwMBes7cXvolw9qk
	 frruzA0kjSgpVhzdHs0z4KOVzt4yJjyc5GBulCNN/N/Md8yrvhubB37eEartdvzISRRiI
	 veWF3SigsoOcRPNQA77/O3JB3qneE/fPhIFsytuNYBFYEimTQVeBgGLy65A93qBEu9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=cih2CMVL;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1919606A31F
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1919606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=cih2CMVL
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so3651527f8f.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798565560; x=1799170360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JlKubFFsS13VDvPKgIo//LOGRSTk1DvA8G5TKL8BSvg=;
        b=cih2CMVLPM/c9TcuQ0WuWaSFbfvUCSSblRn0/TFrK3Feafo9PIJg3mg0tLKnquqf3Z
         +0QBi+zUq3Z7HT0Q+qVnZd5ZFbLRWbOA4BVhA8PjoOxr95SCyBKXXu9RBvLay566AZsg
         DWcTyHt004z4uG3z7ekGPl8BmdMi3f0AWmfFs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565560; x=1799170360;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JlKubFFsS13VDvPKgIo//LOGRSTk1DvA8G5TKL8BSvg=;
        b=vNdch3zjOVZSeRsJEmMayCwa/0WxRMy1BHlmD9eame1uoAPmE8dEBdeHyiSu3PSkhj
         Ol6j5sSmg8ydP1f3g3xgZY6y94oepa4LM1rfT/qv3PDekUCdPJ/5BbYsHtQShF7+Rmu3
         Qpfb4iK1dvGhOU8E6tiUXzw47mc4BEdAVtBObhddGbkzhfknZs40nKLa+HsdjmQ1LOVz
         wriZYEln6iXHttePdtbqRfMIpG1j7IO9DH87mXGYVx1PgU/J43d6ACo5h2hiBoZEbl/b
         5F3SC3lQOAzDboz8BdHQFHuoqHqxW4Ygdn/ZgPpEfN6izZ/3nttMBjDM7YOjVCEPRna7
         fEqg==
X-Forwarded-Encrypted: i=1; AL+hErHYdqHMwDYB42XT3RGrgM45g9OiocxdBprlhOH8bpwAh1EnJf+c8ipDRSdI9NweKK29+vSXAmV6ZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMF5F52nl8Y4nvNteUOQy/aw0aLDYwoViYCVa5OaSQAKaMGaC4
	OgB1+dp1Qjvxz9v9JtjJGRPITmW5zGPmj2nV5GhD/JTs9QBFhzZ4c+TpL6C5KctWjLs=
X-Gm-Gg: AZFdTZfcFocOun9ttlSD5uS9Hw8W8+Ls0QMoy3EJ5lD588O3yNeTu5kxx8T5+nOcary
	ZuCDyF9eyuoeGv4ZIUNqDqm6Wpi+GxX5gOqL+5rb5IZd9Oa0opUTq1BuQGV/TX3xI/tDpqjBMcu
	xRjaTSwisl7mdOvrqsMg9njxVFLHhzfAFVj5Sq2aMUcT7+NHw2QaCMd+R5FSohh7SitTrdIRebI
	xA6P8XJF8ADYfVDQ27Btz9fuBJa8F4q4zobjca77/qPUbqUkBBIMoFWVieLf7787kYCzYbPfOzQ
	oeoaKQrH2xAuOK09vwzmtT30JS2LdTS7E7mQwGAf+5U/LjDiDAvG9JPRQHcygQOp6I8gBf/RR1Z
	jgZfaAYSAcXVnvbkx2/rxrBvdh+Cbj1kO2484l4AbusGgfr92wpNX7qJFVv/SBYNonoSLfd/boT
	0m6Ys1FhdSRuYlM5hrPtloJolZyo17IoUa/aGZK3SY3WXbe5XaqLkCwnN+AAYxJd8b+VadEznfJ
	zwP2iuMVgvqKN9xYYC/0SPccVE4NyUoRKqtZmib2N3KFprOsAjvx++YFjf0j19ShlHeGQ/AKHcI
	vN2O/Bc5ReSbFRzK4RmuAOgT9KfnpSH77HWuETGLQp26FPPs7dK1aHjBpQPhj275vCp/f+hI7T2
	QoCu+XOxwAty5a6Uf7hmtvBXjqylvHDCZJh8YCUP5WqVB8As7gBCdMfuftoCc9rq6IgllHWGRHI
	PSlm1PjmgGX3eBAgCJN1vE79J3LkHdgcealx4rQPzUDnZqdP6b7tnxAcRsl6ZCc+0IZQ==
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr387243335e9.0.1798565560108;
        Tue, 29 Dec 2026 09:32:40 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm66924770f8f.9.2026.12.29.09.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:32:39 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Lucas Stach <l.stach@pengutronix.de>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Vitor Soares <vitor.soares@toradex.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 1/2] pmdomain: imx8m-blk-ctrl: Run the power notifier for boot-on domains
Date: Tue, 29 Dec 2026 18:32:31 +0100
Message-ID: <20261229173236.457952-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

The power notifier of the blk-ctrl runs when the bus domain is powered
up. A bus domain left on by the bootloader is not powered up at probe,
so what the notifier sets up is missing until the domain goes through
a power cycle.

Run the notifier at probe when a domain is found on.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- New patch. Without it the panic hurry levels of LCDIF and ISI are not
  set on the i.MX8MP when the display is left on by the bootloader

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 4f961dd74c09..e1990adb05a1 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -470,6 +470,10 @@ static int imx8m_blk_ctrl_probe(struct platform_device *pdev)
 			goto cleanup_pds;
 	}
 
+	/* The bus domain was already on, so the power notifier did not run */
+	if (boot_on)
+		bc_data->power_notifier_fn(&bc->power_nb, GENPD_NOTIFY_ON, NULL);
+
 	ret = of_genpd_add_provider_onecell(dev->of_node, &bc->onecell_data);
 	if (ret) {
 		dev_err_probe(dev, ret, "failed to add power domain provider\n");
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
branch: imx8mp-media-boot-on

-- 
2.43.0

