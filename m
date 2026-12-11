Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980808;
	b=2ckaozoHP+NS9Sc7mYHwLqvO5T0k3vPCyoXbZ7Rwj5g8Gmh2WGXAa0EVEhDrH4OhRQ7u
	 onIe6q1cVSByKuAeKRFecNp6HOKSJZQ+X1oRZ2K1KkHZFLu7u2JGcsa0AQKlWDwfg7KNE
	 TIg06pYLvNz3M+jqMgMX+/tILqAaZUjXfVL73y4NRa/AJXPgF25nxrNjoSaYHs76ATwqy
	 tfTLF49ax2xGxLNU3p0gF4HG3GnIgokAmm2qAZz9HylcEjNn+zyNE90GFbOvwb9VDXEEH
	 Xb6l8gebWkpnzpM5AqWAhL1ANiWCfYe+Y4bgJfJ6rTV6n0CN15AlTGKn+X3F3BRq3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980808;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=MWVgV2+zkyHbdSBdwS4jKF3ZhM+qx/cngbAHnk1l3qE=;
	b=Ehxgb9AAJG0Tbr2+tk26mFXbIhOVhCO71msBSFMimKkyt+z8zKikopTvHs6bW1sT3qWa
	 GFDhcWXkpRD6hGB/8uVdCst73eF4LIYArQ4mI9LF8UzdFv+d//XA3Rcw+j5IJK5804PvL
	 TUjLeSCudCJcBCqhH5Lzc9fDyvQx6mxGaiUcnmQUwegK0RPCnF7h2gobBSDASC9NyakwZ
	 MR/cFQy1ct1s44IPpHbZZUtDannVSZBE/E7rDci/v29aaqpKrLZlnBPNkPqWXY/RvclsU
	 wOF3tlzfSabTQvYg1XzBl84DRqMfG4E7xCk2Zk3FVSfi4kCX79PGz2inWDlh5+KXYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=SDK2+ia2;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574A1606A32D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=SDK2+ia2
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70965a76e;
	Fri, 11 Dec 2026 17:20:04 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH 0/2] pmdomain: sunxi: Unregister power domains on removal
Date: Fri, 11 Dec 2026 17:20:01 +0800
Message-Id: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa264670a5e03a2kunm21f51c61b61c4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGRhLVksZQkIaQk0ZHRhLHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=SDK2+ia2I6H6fcPnbnghGJSZxARc2xRum96GSA9yVRRrk+15fLYwHCrXwSuoIsPR9Jy+ZH7XwMqmp3B+iCMwMIVim8AXBWxrgFSgknRGcWwDeCXtbxW4dg84nEPkMmmuu0hPQg+MBHjqHj5KHHwF1CW6ezsT2nYTSQ110etr1kM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=MWVgV2+zkyHbdSBdwS4jKF3ZhM+qx/cngbAHnk1l3qE=;
	h=date:mime-version:subject:message-id:from;

Remove the H6 and PCK-600 providers and their power domains before
releasing the controllers.

Guangshuo Li (2):
  pmdomain: sunxi: Unregister H6 PPU domains on driver removal
  pmdomain: sunxi: Unregister PCK-600 domains on driver removal

 drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c | 11 +++++++++++
 drivers/pmdomain/sunxi/sun55i-pck600.c      | 12 ++++++++++++
 2 files changed, 23 insertions(+)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
