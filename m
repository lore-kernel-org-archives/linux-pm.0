Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045588;
	b=r2/rdBzy/smSY6e1u0Tun/+qCIYip974FG9nsCPNwtm6zVuY7r/NGSnb4Oddeu3sGdwW
	 PqIIAiNq4d59NfI34Nb50R5d61htEMsVxuzok0X+l7Zsg9AP28d6kNUkVJldvOYrfMWdl
	 1b3aC9nJHqXkvF/6DroHDLLF5GWWkMfeV1X9sTaG8b6N3CktkqrZAfDwCUIS1mdnK6q9g
	 wZZ1A1XjhulBrjur2vNNxg4caHYobjCSaDsccG6OVEk5dJwUF9moOAg+Ni29cHwccjTLI
	 QRv6urobcxEwrowyOKTJnL6cvpljhpB3pcEOjB674ZLO6HpnNccT+jfDX321kNzUVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045588;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=kisvvAv8zfPr62eimfH6MmxtDD16HcUqaMThIhns2f0=;
	b=BC+dVW6ryOptYh9Ve8E8JRPinXtTVI3P6Q3Q751fiCC9VXKtSQj3CLzn0ssfVG4qxGIi
	 LqwB+ZIvOODDZL7PxTsp+7z4I9gYg74NIk5QTe/7qc2R/G8RSzZCiPpWUA+FqAt5Yl1a8
	 AlzPy5hlEIpxZ/UNCKt2+OeNUTpiW14GueiSWck2ROB2VzPvgf+ieiJw06WTIatB99KKn
	 X8oZRgfdXDAzECLHjAIRctHL1CopghaQrW5HvpzUzrKoE5U3NHzPbnBjJWwuQ/BHMQNZu
	 1rV2elPT+if8ZMQMZ0a2StMZElrnBX2a6cHzOY3HLlGtE9rCsZsy8wbaC6lKN0iM0BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mJ28AHDO;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9097606A31C;
	Mon, 30 Nov 2026 13:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9097606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mJ28AHDO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ki
	svvAv8zfPr62eimfH6MmxtDD16HcUqaMThIhns2f0=; b=mJ28AHDO7p4E/Y32PZ
	9CuziDfl8vQTEev1ICAlvfDJ9qlZxOTgHUSCDM70RWRTiPoIOxAjHCTB+/nYZLJD
	8vR/x+78JUeQ6qGrRGOmVr4g+mwJ0iO6Lk5jp0Ddjguk7vhh18/rNk8d2gOoPVDD
	//Nuh3BWGk9lf5YnOVAKJNDhk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXXyvkeg1rVDubLQ--.38796S2;
	Mon, 30 Nov 2026 21:32:21 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: cw00.choi@samsung.com
Cc: myungjoo.ham@samsung.com,
	kyungmin.park@samsung.com,
	krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] PM / devfreq: exynos-ppmu: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:32:18 +0800
Message-ID: <20261130133218.85221-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wDXXyvkeg1rVDubLQ--.38796S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CryUZr4UXF47ArWUXFy7Wrg_yoW8GF1xpF
	42ka4Fyr97G3yjv3WUZFWxZFy5Awn29rWjkF1xuws09F95ZF9xWa4ktFWUWasIyr4kJr1U
	t34q9as3AFyUArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU5HUhUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gX1vmsNeuVSugAA3x

exynos-ppmu.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but DEVFREQ_EVENT_EXYNOS_PPMU does not
select REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 2a3ea6478912 ("PM / devfreq: exynos-ppmu: Use the regmap interface to handle the registers")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/devfreq/event/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/devfreq/event/Kconfig b/drivers/devfreq/event/Kconfig
index 8788253..1d7c05d 100644
--- a/drivers/devfreq/event/Kconfig
+++ b/drivers/devfreq/event/Kconfig
@@ -27,6 +27,7 @@ config DEVFREQ_EVENT_EXYNOS_PPMU
 	tristate "Exynos PPMU (Platform Performance Monitoring Unit) DEVFREQ event Driver"
 	depends on ARCH_EXYNOS || COMPILE_TEST
 	select PM_OPP
+	select REGMAP_MMIO
 	help
 	  This add the devfreq-event driver for Exynos SoC. It provides PPMU
 	  (Platform Performance Monitoring Unit) counters to estimate the

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

