Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045316;
	b=h42Sp6ZzP0KTfEmSKS8lINEUAFmgTtxp4yUZCQ7GDjjDdxasg8tLxO6Hzx5qG76hX/Ew
	 zRHMbY8TJnmAWBWSKl0O1Lz98qnsKlT79tpsvIkV91xnzJfGHD/2gy5lPsyWJwWwO7FDw
	 LCX8K9Cern6waKTVNBjba7/BCcZLqyuuop11mPmsWXS5yvKyK0vqkA+zoObMhUB8SCuMt
	 d6f+cBq1IRz3Os8gKbqvY7NpMm2+nQQTcnHVHOjsMmYMkfNC+K2luExztZGjcVnFJfZ78
	 2TT+7h5of0x6sly0bNcidVldtBu4Q5iF6sccPOuZfg8utYFu+OFy0LZ92tzFz7PwGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=L2aTWh/yZ9amG3aMB25AMGmbah+D53mJCPXE7NntLT4=;
	b=L6GbH36fADlruKDCPw5jSvJ36VziMaPObYUxuZJ1S2qfy79Z/5Ncvbt5F0YJ2sGivpmO
	 k1T7dStVGxiR2nI3Y/NI8lOsErFr8gsA2bb64pmRjnxvAxJFNjEgvzStV7w3qgVByrvrT
	 IkpsFE0SWx6zo4AThpjOMBlgyrlSZAe7poKTDEsTwMeHIU/wY4RjR/MAiM30PQSocqfSQ
	 Na8kboLuF/eqpepn751ht3kjQe5Ihhlx5KrTUa6bVGeHRloELA5zzU9bCEw3OFmazBCih
	 Kc/9WzqMAcZ/0ab4g4XT9mqsmk2vVj9RR8Kn/cg4DpkjVgJgq4YjVl8ra/B6YHD20Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IT0D54hS;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FB0606A325;
	Mon, 30 Nov 2026 13:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0FB0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IT0D54hS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=L2
	aTWh/yZ9amG3aMB25AMGmbah+D53mJCPXE7NntLT4=; b=IT0D54hSrKtJ5+jr4/
	uzgK8p4dSbsUToLgfeXTtDGJRXximOnivfhn8OZqB7rEsBbKvd3AScN/k9XK5TB7
	0yzIrbEhfc78pp/Me80fHpWSZQgFyqZR29KXm2SLjmFBd4Op/WkJDkmsoH/9O9Zm
	LZzEub9Pnp0QBQOd8qd7dBVFk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnf33OeQ1rL8gSLg--.21796S2;
	Mon, 30 Nov 2026 21:27:43 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: rafael@kernel.org
Cc: daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	anarsoul@gmail.com,
	tiny.windzz@gmail.com,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] thermal: sun8i: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:27:41 +0800
Message-ID: <20261130132741.84221-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wDnf33OeQ1rL8gSLg--.21796S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr4rtw45CF48trWrJw15twb_yoWkuwbE9a
	9Yvr17Ja18ury2kF17ZFW8uwn2yan5ZF1fAa18t3s3A347ZF92gr4DuFyFq3y7Ja1UGF1q
	qrn3KF4Ivw17XjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUY0P5UUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RCweWsNedBQdwAA3c

sun8i_thermal.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SUN8I_THERMAL does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: dccc5c3b6f30 ("thermal/drivers/sun8i: Add thermal driver for H6/H5/H3/A64/A83T/R40")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/thermal/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/Kconfig b/drivers/thermal/Kconfig
index 810eecc..10c9d70 100644
--- a/drivers/thermal/Kconfig
+++ b/drivers/thermal/Kconfig
@@ -362,6 +362,7 @@ config SUN8I_THERMAL
 	depends on NVMEM
 	depends on OF
 	depends on RESET_CONTROLLER
+	select REGMAP_MMIO
 	help
 	  Support for the sun8i thermal sensor driver into the Linux thermal
 	  framework.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

