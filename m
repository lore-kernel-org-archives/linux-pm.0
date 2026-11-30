Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043748;
	b=m/Hvz8QT6xI54ALvld3Tw48iViu/N1Qms673CuAinh49LJuxPA07J9tA128KKFpOquFl
	 WOA4rJqDtmZPTbM/JHDzZpHJIBwFfdzOd6xE2U0gV4JJi9+uvlYHsgP4VUQPsEbSq0NiI
	 Eh6MCzv+jrwm9szEivOPBabnWVRAHwyiRoVJ75Zm6D+mMHZ84IQw52vl5kdReNygrWglN
	 Stp0eMDVDGkACnTk5ixhZKdigzNInGpsVM29xEheM6CwjI1lMx6+/uvgDzPDRX6MtUyBQ
	 vO2+iyml0e/0nMjRK40SC1KB0ugmZkYL+Uj+Q5Lr6SxG9HSKkHr3nHCQXDwhYbVmLbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043748;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZZHaDlzceW0KZls+nZE023rWzhX3erl85+ZVzLfpv6I=;
	b=B+Yo+GL2i7qc9Opjl8M2f+Zr2NRnd2ImVOrX80jcXlvFosviwnrz6lPSKpHn0zAkqJRw
	 QhmeGOE4XM6mSQFjJjYLJ+9a8sSeGzEQEIPVWrzlEOXwMriATc2+pIX3qEudI1lpjnq69
	 OqMvq5Yt1Hs7FSa+kUgaQhPw0Q/3P09O/3d4BP3UJxM3SYEkuhQIVWGFdpOSb9BgtjBDj
	 dqWV3hSxsjQRNp/yzJkb24oEBXFgQ3XEL/f687owhVY431r6RdhJRkkH7h00K1e3z35kK
	 Qw/X8L9K1kQM5dzTEK4Im53G/epVtNYLP0JfnfYg/+rvqrP7csiiXp12IkH9tgM9bRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CwlqpMhL;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C32606A31C;
	Mon, 30 Nov 2026 13:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C32606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CwlqpMhL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZZ
	HaDlzceW0KZls+nZE023rWzhX3erl85+ZVzLfpv6I=; b=CwlqpMhLISb/+nb1H9
	zHfzqMoxizzlf0bK+BrxIOGXVNfx7TMBl1VgyMQhCDNoD4WfYGckBhgHPcc9UgPz
	BUMZCRTYYeJ1ibtSJw3K6HiNu+EJ+Rm+UwZasmc3km/Qp0F3KYhHyrzroXLRR1+3
	IV7pWGOBrO4tI/vWfuhCXDIBo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wC3lBC4cw1rUxRoLQ--.59315S2;
	Mon, 30 Nov 2026 21:01:44 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: rafael@kernel.org
Cc: daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	miquel.raynal@bootlin.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] thermal: armada: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:01:42 +0800
Message-ID: <20261130130142.78229-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wC3lBC4cw1rUxRoLQ--.59315S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Jr4UGw4ktr4rZF4xCr1rWFg_yoW8JrWfpa
	9Fg348Arn7GFWFya1jyFy7WFW8Can2gFW2vFn7G3Z09F15AFySk34Fqay7Xa4Yyr4kCr1Y
	y34q93WfZryDArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRaLvdUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hgp8WsNc7gSKgAA37

armada_thermal.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but ARMADA_THERMAL does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 3d4e51844a4e ("thermal: armada: convert driver to syscon register accesses")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/thermal/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/Kconfig b/drivers/thermal/Kconfig
index 810eecc..eb0fe42 100644
--- a/drivers/thermal/Kconfig
+++ b/drivers/thermal/Kconfig
@@ -413,6 +413,7 @@ config ARMADA_THERMAL
 	depends on ARCH_MVEBU || COMPILE_TEST
 	depends on HAS_IOMEM
 	depends on OF
+	select REGMAP_MMIO
 	help
 	  Enable this option if you want to have support for thermal management
 	  controller present in Marvell EBU Armada SoCs (370,375,XP,38x,7K,8K).

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

