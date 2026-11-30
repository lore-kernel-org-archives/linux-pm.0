Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027278;
	b=EcmKL5a4Yxtvr0QblrHyWbuquNsEWZ8+Lv2T3IbI8rs25hvRTHdl5bcfn5C+ReUqi2YM
	 ZRPnstNCG2icN36Qs8hxARjGfaxzJXCqciVYW9ztkUFTjU29Ij4QWiTVkr+CkQFBUR1Fj
	 5sm80ggStuWOBrFKdF0JFe9zO0Xg72g1jbF8cJ5Is/xbfNE3nvYSpDGn4SfHhAV8EdAwm
	 8wlUYfAIwLajQ/ORBDFHTN/quqbs81V9bG67WkFOZET7ZPES3pZ8p3QscgGQJEVKGNY3E
	 HEHccAvs72GXnyd4x+eHpfljALXJV8tBYw3Y4vGeMFgIhiyUX38uvQXrnTsox6HVRtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027278;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=RJlCqtePH4/yB+9rKwih8B7RNKOM9ZexOR9/4YZX/u8=;
	b=oqNeZDWQQY/Z0rgp0fQZOrXBL4JcU9qlUslRLfwgqALA/oVyTXxCqMccC/CNiF/6dzgi
	 RmYtmj2CikE/inPyNIBvJ56FnDOt4N/9UxBRJpY5yEm1cgWCIs8JbA+HNj6h8kiQizcqo
	 kl0XrNJhGe27gwameEIe7nwQhb4Bfh8yoAIsRfuwhbFZrxgGroUsuN09EwJ+W3ZYd7Tm3
	 6riFdFc1SlVqQPL2rmIghXxXCBxPoHlQoSU7pMPfLwcbmM7db+zH77Ccpn1aNJqgwxcUM
	 lHclN08yzrSGgFsQ/NTZOqg7mlaF7Xg6KueF6HdB6TCTO+EyMUAEYmymatKJvZZli9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gBLT8gni;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757FA606A33C;
	Mon, 30 Nov 2026 08:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 757FA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gBLT8gni
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567bfb2c9;
	Mon, 30 Nov 2026 16:27:51 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	krzk@kernel.org,
	peter.griffin@linaro.org,
	t.figa@samsung.com,
	kgene.kim@samsung.com
Cc: alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	zhongqiu.han@oss.qualcomm.com
Subject: [PATCH v2 0/2] cpufreq: Add remove callbacks for s5pv210 and SPEAr
Date: Mon, 30 Nov 2026 16:27:49 +0800
Message-Id: <20261130082751.2183908-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa22b914a2003a2kunm582e8b6043820d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaS00fVkpITEkaHx1NH0xOSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=gBLT8gnisJDRlR//Wl31HtAN0x67TfRbOh386elD07rEipqgvygLnCvHFJGpu3OUJeJLKaJCN/B+Ktrf4sXRUGCKHYkwmjGOWI1ku4pjTYMho3JnIPpOqLSN+EKmWmkJzyu3YqGN6HiZDQwx4DDLAYF5+Hp1wkOT0r8ZuXtU5fo=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=RJlCqtePH4/yB+9rKwih8B7RNKOM9ZexOR9/4YZX/u8=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Clean up the cpufreq drivers and their resources when the S5PV210
and SPEAr platform devices are unbound.

Changes in v2:
- Rebase onto Viresh Kumar's cpufreq/arm/linux-next branch, as suggested
  by Zhongqiu Han.
- Drop S5PV210 probe-error changes already covered by 5850b6ad8f16
  ("cpufreq: s5pv210: Fix resource leaks on probe error paths").
- Keep the S5PV210 policy exit and platform removal cleanup.
- Leave the SPEAr patch unchanged.

Tian Xuechen (2):
  cpufreq: s5pv210: Release resources on platform removal
  cpufreq: spear: Add a platform remove callback

 drivers/cpufreq/s5pv210-cpufreq.c | 39 +++++++++++++++++++++++++------
 drivers/cpufreq/spear-cpufreq.c   |  8 +++++++
 2 files changed, 40 insertions(+), 7 deletions(-)


base-commit: 79ec5dc533d96b2bb56688e518dd2be520448d28
