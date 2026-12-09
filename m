Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821492;
	b=eVXjPbzy2MY5HSvMpVSGi3W1IWMsDF0naHqwODhpr9VlHhm/M4pqtyWiXai/aljjz4Qf
	 HJskpLjXsmxK01fK3gXiaEybnYCVc2zc0w6D1TmoDnbmm63/RXf3ggUUwBCgtlKnGJTM9
	 QThAOhfVTuaJi4QvNBkLAbh0mzXyrzprmgpPnvSrraKqInpMRV1KDLhQ0McgkecML0iyq
	 ACh1GU8osqeH2BkJllROpTLaeHrTivSLYa5p/Js6aqduwIt2VsVWUSMT/cXgqXZwLtr6A
	 esby7TTLhBLQxq4Vbmu5N4gUp7B3ARevnDQI2AiDmHLwJI7s2LqzhMbIpNSwIjYdF6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821492;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=rFZqlz5AVDhz8BI1c6ORvSX3NWsLFkCRPlu3JQWm7BE=;
	b=pq3DUwUEJZi3JoDTcvDrGox9XZ3bk4dlDZf0K9w6EV8iZjHlkUUeHclDwqjZtdxdPJqk
	 cYTLniANArPq04MReaE0qHcI6jeT47GQBMkAPkw2uF6dRhcnK3YqsliieI5L1Ocqr1L35
	 JgaWFgxsnCaCBJmjt4Gk/ITrB70M786kqsLnDivkwf9OhrbmTywFaBhgCrI7GcC5FttC3
	 OO6Ao2RzHMWOPTjghg/15GG4YXmWJARDdrCBiJokiR4bbBoyhj5OG7fi5QQi3YaE52w63
	 vUt4KRlRumBhbxVCiOYchocYJ5iieKor5NY0pgEXkKzgBmgYL6X7TraDTB7n2ptxUwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A9Egck5g;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588B2606A32F
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A9Egck5g
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7051213b7;
	Wed, 9 Dec 2026 21:04:40 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev,
	sre@kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 0/3] mfd: Release PMIC IRQ domains on teardown
Date: Wed,  9 Dec 2026 21:04:36 +0800
Message-ID: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25ae7f55703a1kunme981c2a548c9f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkkaVk9ITRhPTxhKGEtLQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=A9Egck5g9zWM6mjDFVD4QJlzyypQwyQVObUN33QNBjk6ZZWLi40nYMJj/lzjAu/B2jthE3Tw8e3kjTzHP7bwEmxcaiCBrcyeLZsWFTLEQuFDu0AP9ODkYovow61CPqVJCJvfZbiPlO0auR6d/weZHtGj6xjy8A/TbKDjuUdE/cE=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=rFZqlz5AVDhz8BI1c6ORvSX3NWsLFkCRPlu3JQWm7BE=;
	h=date:mime-version:subject:message-id:from;

The MAX8925, MAX8998 and 88PM860x drivers can leave IRQ domains
registered after the chip data is released. Dispose of the mappings
before removing each domain. The 88PM860x change also ties the
battery IRQs to the child device so they are freed before teardown.

I built the affected objects for arm64 with W=1. No hardware testing.

Guangshuo Li (3):
  mfd: max8925: Release the IRQ domain on probe failure and removal
  mfd: max8998: Remove the IRQ domain on probe failure
  mfd: 88pm860x: Release the PM8607 IRQ domain on removal

 drivers/mfd/88pm860x-core.c             | 22 ++++++++++++++---
 drivers/mfd/max8925-core.c              | 33 +++++++++++++++++--------
 drivers/mfd/max8925-i2c.c               | 18 ++++++++++----
 drivers/mfd/max8998-irq.c               | 22 ++++++++++++++---
 drivers/mfd/max8998.c                   |  5 +++-
 drivers/power/supply/88pm860x_battery.c |  4 +--
 include/linux/mfd/88pm860x.h            |  1 +
 include/linux/mfd/max8925.h             |  1 +
 8 files changed, 82 insertions(+), 24 deletions(-)


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
