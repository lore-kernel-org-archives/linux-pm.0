Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903829;
	b=FFdJuhgJIYU2ewQzPi2gEl6stTBb9SpPKmUH6d5Dgz1gJD6pEJTJ5J4m0txriuBjxpvx
	 SfYxzJ4jgsXIojHHbqVPrg/r9XiE85qHickpVfpjOKa07FnPAWCPcbenRhmv5XTxaTBdO
	 /NvtOHlbTjGbKrxnji+R7zfEI/Jqc0fzQLP3kuDZVgEcxA439mskCBI8gCEU11qSf8sA0
	 NVgYJYO5YsYQ1vfGxw9pQ6pKac/oXGv4lWq9tvS05N7JTbd6vxdXOig/cNLa3oVoGeTcy
	 EU+F66gHfGKATyl+WRjpCW7kqyQeEkH5WimqdyiY40jRhtAptb0fdnDIBJWtmbS29+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903829;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=kkFYTewkR7xXSCWcSc3hY1AUcR8jdT+5tYAlLkP4xek=;
	b=gwMJr12mJ7fDuYedk5B8FXCKTcxz8AOcnSfComzmffcOaQfg0B/emXap96POpVNhT/vz
	 KnRaShC+LeJYfGUn5/BVvVrDyq5irRiVjiqHoJyfCZ76FYatDvFzOT20f7n1J06fuuScd
	 D5NcUeS7eo+J9pj+YvmdAWKZ5T4AGiyp7UzYP3lOqYTVnebqS//S+JHHjXOij+jO2lWF4
	 rZnhkLGGcpUzLdQ9PZRUs4o4vu8nsx6X4FonPh4qXYVuBOeKY/goOT0jDrlo955JhEabK
	 BzvxTAmbZG9YXWWZVZec4NA0237p7e3eTeHqRb/NWwBXj3foAZU2qH4EHJVfDCGTqMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="D3I/znzK";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="7zXK/36u";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFBC606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=D3I/znzK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7zXK/36u
Date: Thu, 10 Dec 2026 11:57:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903827;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kkFYTewkR7xXSCWcSc3hY1AUcR8jdT+5tYAlLkP4xek=;
	b=D3I/znzKLK6JsQRhbfNxvmblSCF9pEGc5BPHIYrXEcY/GbH66pFQSXgYW6Dcn2B07yX4sO
	k4KkcUlKKUNQJk0A9II2tvdKLMjLaWsB0Y3iiARXxqYvHZ84g8Vy8OEKS88Ya/8Fvy3V0u
	QE0zLt9HhH6am7XUZjbWzkFi5gLv5fYXVw2bYHTBtk+CHg3SseXW0PO/mlWG4oCmO8RGsg
	LEMQJYFxVTep2SnXnPK2OXbBHHywlSOU66e92m5IjBPeK+8GqfzkH1otFkizANl9PBaPOp
	DGn9hI9YDmDXdIz8Me7MGvYE14LhfABFLXGtxcaSvdGkkd2wN4qi3+5yAAoLEg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903827;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kkFYTewkR7xXSCWcSc3hY1AUcR8jdT+5tYAlLkP4xek=;
	b=7zXK/36ur83gpTmtMYInMm2FNMtPGFrodGZSbOf/A5g3GmlcyfFla5fhYtgihslpd0zuhu
	YevIEOlny0MJN5Ag==
From: "thermal-bot for Pengpeng Hou" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] thermal/drivers/qcom/tsens: Select REGMAP_MMIO
Cc: Pengpeng Hou <hppiscas@163.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130131553.81434-1-hppiscas@163.com>
References: <20261130131553.81434-1-hppiscas@163.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690382606.2286038.6872336759327236929.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     7ccb99fcad59c2f29d0a68c00301674e12fbbd03
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//7ccb99fcad59c2f29d0a68c00301674e12fbbd03
Author:        Pengpeng Hou <hppiscas@163.com>
AuthorDate:    Mon, 30 Nov 2026 21:15:53 +08:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 16:48:41 +01:00

thermal/drivers/qcom/tsens: Select REGMAP_MMIO

tsens.c initializes an MMIO regmap using devm_regmap_init_mmio(),
but QCOM_TSENS does not select REGMAP_MMIO. The driver can therefore
be enabled without the required register-transport implementation
and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 9066073c6c27 ("thermal: qcom: tsens: Add a skeletal TSENS drivers")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261130131553.81434-1-hppiscas@163.com
---
 drivers/thermal/qcom/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/qcom/Kconfig b/drivers/thermal/qcom/Kconfig
index a8cf7e2..2b9a7bd 100644
--- a/drivers/thermal/qcom/Kconfig
+++ b/drivers/thermal/qcom/Kconfig
@@ -3,6 +3,7 @@ config QCOM_TSENS
 	tristate "Qualcomm TSENS Temperature Alarm"
 	depends on NVMEM_QCOM_QFPROM
 	depends on ARCH_QCOM || COMPILE_TEST
+	select REGMAP_MMIO
 	help
 	  This enables the thermal sysfs driver for the TSENS device. It shows
 	  up in Sysfs as a thermal zone with multiple trip points. Disabling the
