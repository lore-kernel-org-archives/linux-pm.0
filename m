Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945669;
	b=md8x7pcg2qj/MTcGI+Qd3XjDJAXhH+Et1WNJ1pwf0hxISv/3Ed9hiBzWo2NMbsKXHquV
	 9Ey+Stfrbcj3EK3X9yIqZ4cwrxjdhNQdZVqolRswsp9pOaE2fQhljwiLpuJqtz4BHxk5P
	 yOWcHsBWQEIcWTp0I08xlwshIVL1IQKf172PWnh7Fe02XONExr9Mpxi0bu3XsgagpNDt+
	 KU4djReHQhB1utHTAnDjPbMis+rUftzAqOQN09/nDVZQjzIj9F/BjQOh36D+y/4AcmbhU
	 fmXPuRcy2C0PHzynXF0gGbm+Re2tAJo2QuueVdxfaDyh+9XS6/yUHw+hNSHzGfjnw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945669;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=EU9lsFXxDXXxRSZ2t+5obxow1QlPWRFScrIeswkLC8A=;
	b=W9R4B2iAIiRwUMtzvav1qQ16bkn1h6W79s+xQp9s0lFBonQJlmxOb7SGLEkduLY/rG9Z
	 ejBjGlmi6H9+EVNZqZGTZOkYAQRDmbYqyZKsdgDbVrjRZWIQDVfcEwXoa0/pmumljZ+76
	 jeN5njsI4c3nuES72xZrsjO5Sj2/baqg7PzHQN+ZFtfxhWJ4w1zx3s4hFMXeyssj6fV+q
	 AjPwvOjDKBSPjbrYwNnB3MZxDDwAyCy/idebIMYwc/qZX1djxATW4iMdNz0Tv3vB2NgPG
	 Gkr6m+/SdIhJoAzBRaUnXSamELp3xMLPM9VqrRVSG33cC51V8B0zOFJwlD8qBVYl5oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=f3BULYPu;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89D3606A323
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 09:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89D3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=f3BULYPu
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f99;
	Sun, 29 Nov 2026 17:47:45 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: sre@kernel.org,
	nikita.shubin@maquefel.me,
	arnd@arndb.de,
	vkoul@kernel.org,
	linux@roeck-us.net,
	alexandre.belloni@bootlin.com,
	fkan@apm.com
Cc: linux-pm@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH 0/4] power: reset: Unregister restart handlers on removal
Date: Sun, 29 Nov 2026 17:47:40 +0800
Message-Id: <20261129094744.1691778-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa226b4126803a2kunm4cd5e46d3ff27b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkoYVk1NGBhCS0lISEgaT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=f3BULYPudnZNQB34FTf/95FQZkM1ymipAEFSTIwrq/DJ4zcUtGuDoKrIikHSvVToFEPbA8IO6zm+YwTkVryykGFWPADUp6TMojrGQXiRmeFJgLW4DmQ0M6QR+jJ+zGzQCp4osi0fzleQ8FM1Q9pzoiZUW/y8u6SaOAQeQ93OUG4=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=EU9lsFXxDXXxRSZ2t+5obxow1QlPWRFScrIeswkLC8A=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Pair restart handler registration with teardown in the EP93xx,
HiSilicon, Ocelot and syscon-reboot drivers.

Tian Xuechen (4):
  power: reset: ep93xx: Unregister the restart handler on removal
  power: reset: hisi: Unregister the restart handler on unbind
  power: reset: ocelot: Unregister the restart handler on removal
  power: reset: syscon-reboot: Unregister the restart handler on removal

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
