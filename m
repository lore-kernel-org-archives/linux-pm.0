Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903829;
	b=2qfFVEHO1L911N18bPvbQMhfa13hcnwHxCVuCZ4jVjLQJsGLT+hGx7Xi43fwgfnVenGQ
	 RAWfuXKLyb9TgcjosrhaFQAHqGkkGmQcqhAWdHZKfmPe1fJMMCwPxoswDL/fj9h4DgS39
	 c2VYj4N7V/+FHRXOoPd99w1Yg1JiaXb9BHaFhnN7nrhswuyJqMHy1EqFzCKxFU7lUW3gG
	 kImxaPTeBNcEGzuoLGVNd8uhFcY7CEDBXRu7z1p+9GVhWDzA5Ic1NTNHSWLO6gOUfNC6y
	 LwGddNtDN5UbiAcypAv116AxuUGaaAP7+akyOUpdj6Ncg0bzBjAo+g3QT/Id1BJ6KzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903829;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=OmNWAjR2VeXQPKP6tpAbXmjBuDfTAdWYP0JcISXn0jw=;
	b=aFzvPq7GXo8ZQtsyE+weS5keZ9LQc1F8KkOpISG+/cYxt53fRyrA8PWGPhtnfxW938vd
	 dz8g+PvHZMmac+gYMuzdKYIUIU5ZqB5MlnB/2+xI7LgMTUHKnxpK48ipb5T+3spR9Skh2
	 GCrATON2i/ajw7puQl6UeotGIzw69CAFi+AGlotUPCPVqNw7No+wxxTWAZgIBu7KXjAGM
	 /s3GoJrKEX+2N6MqyZ7U69UWocVTwT79y3Cef6+aO9IPq2oTwC3+xZVvMlWsyXlmfwusq
	 uFWw+PwTn+VXZAwHTxEC7q6oCRwHrFMbtO8NmEV+E712PqRLhMp68KsKic3WP2AwX7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Hn4hpUya;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=S1Aqe89j;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA12606A691
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA12606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Hn4hpUya;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=S1Aqe89j
Date: Thu, 10 Dec 2026 11:57:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903826;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OmNWAjR2VeXQPKP6tpAbXmjBuDfTAdWYP0JcISXn0jw=;
	b=Hn4hpUyaShBIQfvS1H8iPu/OIs2ZPMO/T+r9A+V80zDdScsElqvjKerxti5g5l6i3GwYrT
	wwATFGWjpvKJkoyWT/zAaGSGEgfNpQ15XnTMbvBy9Q5cSlJ9rDOdpTc21DOp1NKhYE8F8g
	MPHjsEokucnC/0X+syttWEZAkCRsFJ8GFKOZbCNPwj9+Lf3jM1OttxSMt5h64JjCVSkkbZ
	JcVV0EvV5YIn0m3EfFC9PjDJdrl9jookW7XSVZQT40w3BQbtv18Y+B13wuC50+HC8qrWw7
	DFlGvFKeTYvKZ9JxxyZHKzdXSpoPrMWG9MC/PDy9/3I9W3N0kReMwdNC1F1thQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903826;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OmNWAjR2VeXQPKP6tpAbXmjBuDfTAdWYP0JcISXn0jw=;
	b=S1Aqe89jXrg29phaKbo8wNlMfJC58KkKU1A8V0aF9/+KSMkyC3I/ELHekZGJPwgLhFsENZ
	lzJgPoI+TlCzD7Bw==
From: "thermal-bot for Pengpeng Hou" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] thermal/drivers/armada: Select REGMAP_MMIO
Cc: Pengpeng Hou <hppiscas@163.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>
In-Reply-To: <20261130130142.78229-1-hppiscas@163.com>
References: <20261130130142.78229-1-hppiscas@163.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690382439.2286038.14787783483461740504.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e083c9a8a78a603a310e6953f5b74db07e0af6e0
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e083c9a8a78a603a310e6953f5b74db07e0af6e0
Author:        Pengpeng Hou <hppiscas@163.com>
AuthorDate:    Mon, 30 Nov 2026 21:01:42 +08:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 16:49:31 +01:00

thermal/drivers/armada: Select REGMAP_MMIO

armada_thermal.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but ARMADA_THERMAL does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 3d4e51844a4e ("thermal: armada: convert driver to syscon register acce=
sses")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://patch.msgid.link/20261130130142.78229-1-hppiscas@163.com
---
 drivers/thermal/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/Kconfig b/drivers/thermal/Kconfig
index 10c9d70..1743621 100644
--- a/drivers/thermal/Kconfig
+++ b/drivers/thermal/Kconfig
@@ -414,6 +414,7 @@ config ARMADA_THERMAL
 	depends on ARCH_MVEBU || COMPILE_TEST
 	depends on HAS_IOMEM
 	depends on OF
+	select REGMAP_MMIO
 	help
 	  Enable this option if you want to have support for thermal management
 	  controller present in Marvell EBU Armada SoCs (370,375,XP,38x,7K,8K).
