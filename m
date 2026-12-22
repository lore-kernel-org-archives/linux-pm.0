Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942329;
	b=mvjaCSfLYH/lm8O+c1HVNhM71MUMuycvqeFDPVO4eZ8BC9hJEKSuR6+o6wEtDicnQMmL
	 3Fu0chW61CSWZxy7DlIwUw86AMDzUvdkaHDRyLxwH8TQFNet8fHvHH0PBokK1GbXpSDxl
	 7HiFaaYYErL7j71C3nUOgrq6KpLO1be47gN0IIxjHpEJ/kx8+ErqVT6rjhF9QC+z0TlaU
	 8LVlDgRga8fLOM0JPXZ0Tt0kMmLB0RKOPinE0TEsk/I5TmlFe2plPhwlIWWo5J+YUVQP3
	 eIK4hD20N7tO8OTf5Xu/9CGaMNfKTNnhLDsK9sOu11yE0BEp0Vjzt913XfprfgQjf7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942329;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=znNOHCDbEfsxcHc0jhdffqR351/2vJ41nyfwlZHm8wo=;
	b=3AvEJdeqS+S8objP4MyccrchjzpqYwtjoF76ry4++EL3p66QTNiBXY7gKSlR10T1egda
	 QNINn2m7NfEK/vBFpoWZS7FsjfQn5RkvvSLKjOwfBvbG6gv/+9s77jsoqevNsnrvVPMMy
	 vaw+bXRD1t4KY0svesD/YCfPWPbcEVEXtcbRrVn/8mjjbxl3DkHADq5QDYYBeiq5H7YTB
	 7S7Fm/p66rgtCZ+Klqc5ni3WYEPkExy16kZ3t2o06s4PyNAvWPCooBSg7kChQDpcPT1aA
	 4Sayh05na3wNKXYf29SkI9RVCTyilN+1ERO+CnxGY/yOGhcfBw8g55dOEng2q4zjf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EAeYC4jS;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F867606A683;
	Tue, 22 Dec 2026 12:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F867606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EAeYC4jS
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d932123;
	Tue, 22 Dec 2026 20:25:24 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org,
	sre@kernel.org
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 3/4] power: supply: 88pm860x_battery: Bind managed IRQs to the battery device
Date: Tue, 22 Dec 2026 20:25:18 +0800
Message-ID: <20261222122519.1097131-4-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222122519.1097131-1-liguangshuo@mail.sdu.edu.cn>
References: <20261222122519.1097131-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa29db6ac6903a1kunme6171a6e14109d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSUlNVh8eTExKTB1DQkJKSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	1NVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=EAeYC4jSfnEbUkP7YkCd307Zn6V4a5GC6zG+lR5tOzKTslNPVEomRpUeJGgIvW52rQzlby/VUF9Uul4+AxVrM2b3WMgkD9Shx08zRfxGTLRyQlNzBc1J45nonKJiwflXWItSewxU1ergCxUy+o6yIFWrlB9n+8844ofY9l+JDHw=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=znNOHCDbEfsxcHc0jhdffqR351/2vJ41nyfwlZHm8wo=;
	h=date:mime-version:subject:message-id:from;

pm860x_battery_probe() allocates struct pm860x_battery_info with
devm_kzalloc(&pdev->dev, ...), but registers both threaded interrupts on
the parent MFD device (chip->dev) with info as dev_id.

Unbinding the battery platform driver frees info while leaving both IRQ
handlers registered on chip->dev until the parent MFD device unbinds,
exposing a dangling dev_id pointer and preventing mfd_remove_devices()
from releasing the child's interrupts before parent IRQ teardown.

Attach both devm_request_threaded_irq() calls to info->dev, matching the
other 88pm860x subdrivers.

Fixes: 2a9123f185ca ("88pm860x_battery: Convert to using managed resources")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Split out from the 88pm860x MFD patch into a standalone preparatory
  fix.

 drivers/power/supply/88pm860x_battery.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/88pm860x_battery.c b/drivers/power/supply/88pm860x_battery.c
index daf14a208798..046d72a15d63 100644
--- a/drivers/power/supply/88pm860x_battery.c
+++ b/drivers/power/supply/88pm860x_battery.c
@@ -956,13 +956,13 @@ static int pm860x_battery_probe(struct platform_device *pdev)
 		return PTR_ERR(info->battery);
 	info->battery->dev.parent = &pdev->dev;
 
-	ret = devm_request_threaded_irq(chip->dev, info->irq_cc, NULL,
+	ret = devm_request_threaded_irq(info->dev, info->irq_cc, NULL,
 					pm860x_coulomb_handler, IRQF_ONESHOT,
 					"coulomb", info);
 	if (ret < 0)
 		return ret;
 
-	ret = devm_request_threaded_irq(chip->dev, info->irq_batt, NULL,
+	ret = devm_request_threaded_irq(info->dev, info->irq_batt, NULL,
 					pm860x_batt_handler,
 					IRQF_ONESHOT, "battery", info);
 	if (ret < 0)
-- 
2.43.0

