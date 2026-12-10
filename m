Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903613;
	b=sCsN+jfVQ4iNo93WdXojMn6RwOETKqhk03Finb1Q0fuckWON2Y3Es4DBJtN5eWT9MBMB
	 KA2/x+0PirTAZ7bCtCpHR016kvGpvaihl9enGOoZCqdn9Ih/7rcHr6Ma7BdxYq2c/p0xZ
	 0zvukhnSsgeyRa8fPbQrC1OzwAtCqtOtHUcPzwrrSWAFqcd0MxXtRKzoXe8TFtYDRNtUP
	 o1s8x4V7K5VYRkyrHM+5Yb5TUgRvHkW1szCqGm8/h5GGT1+FEolYBKh/0SYHt6w921E9r
	 7MOFjQzumI4lksiOfXwNEjmBZ0Xj+rG7iVjaWZrw/AbjcmAh/AM21UaZprCsMwYG3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903613;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Qjwgvz8luZDQDoBwRehCGl2TtIG1D2hcgKIDamkqMbI=;
	b=QGNyPX09LHmu8PIsaIfzifnllTvtB7GglKxO4blSml9VOV9wbCAe3khRE0GoqQOYHqcm
	 fwwyyNhLc96jSHh3H5Z3pXdPXrZEmJiGnhwFFSnbz6Sof4IxzHm8jedCBePzmuLScPzf2
	 R8J13xwAfcoPPmk293vvseKafc7zGu7QrS20FF7I/QYwLSB7yoEDDwu/iICCn7NEkTxTS
	 zXhqG2CGylUSFxjtsjg+Sh3HnbcEH2RS0QnRpL2NR5Holy8CN84L0rOTDjdZwmHoOWjBp
	 fHHY/mR+e9ZcWlC8m4epd8DLSNmD2kBslm93D43RSy/BlR3gaZVF4t1vdSKbP4ulTpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GShiCS0b;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0732D606A6BC
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0732D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GShiCS0b
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70757bc51;
	Thu, 10 Dec 2026 19:53:29 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	florian.fainelli@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	duje@dujemihanovic.xyz,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org
Subject: [PATCH 0/3] pmdomain: Remove OF providers before tearing down domains
Date: Thu, 10 Dec 2026 19:53:14 +0800
Message-Id: <20261210115317.122486-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa25fcd247503a2kunmb2d49cbf8063d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGEJNVk5KTE0YHxpKGEkYS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=GShiCS0bJaQ74JrCCW0KJ5vQNRfjmzwK2GB3FVWdnybz8+pfmfX/JbEh56Di4yOros81hfTHorPvo3UXIRqHVQD4bUnly8/JIgpL0MArkC9LLxKzFPszzELT9KAgNsq6rVGjI7+S3P3pm67oWX7Msii/QX0tcdUdZ3+A4p7DqCU=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Qjwgvz8luZDQDoBwRehCGl2TtIG1D2hcgKIDamkqMbI=;
	h=date:mime-version:subject:message-id:from;

Remove the OF providers for Apple PMGR, BCM2835 and PXA1908 while
their domain data is still valid.

Guangshuo Li (3):
  pmdomain: apple: Unregister the PMGR power domain on unbind
  pmdomain: bcm: Unregister BCM2835 power domains on removal
  pmdomain: marvell: Unregister the PXA1908 provider on removal

 drivers/pmdomain/apple/pmgr-pwrstate.c        | 27 ++++++++++--------
 drivers/pmdomain/bcm/bcm2835-power.c          | 28 ++++++++++++++-----
 .../marvell/pxa1908-power-controller.c        | 16 +++++++++--
 3 files changed, 50 insertions(+), 21 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
