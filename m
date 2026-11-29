Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962428;
	b=sZ66LslbzBxFBAnLT9eH5vIBFY8xUsK2tr1O8tz8JUzxrVvLDLtNmVKgAFlGxZUtZYJ8
	 GSMs1KQuVVvRmLgyffm0Ty6MHF4SNzfv0LXaXNCp2bVQyHvkEM7wbHuFCdm4m9sDB59qV
	 wVtgMClhsDrQtQ24KB4IsgndWxYKD6dyU4JJeOtFtTHngR4iIclgEGlYFnM+50Hgmwfur
	 9gGHBX/Lnmj6uQTUkh/Br/Oh6rzzRk7F51LoCIJa13T/4bY+lTKJHPu+2Wp0VrvYO21Mi
	 lAuJqStNuctg24Jb9f8mc9jNNUuowIbej1FOVWDxu719ncaN/nXEwfAkjgFSAKzDymQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962428;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=43tyGHAK6bA2o+6dVlNfY/LeRZneuwusuU8XYRvV1wQ=;
	b=DA0LU9LXPnUwuro0Z5Ey3jYrLSEViRHPrRqdm6YmGd8uK3e/aTynexoVM4z5nYBd08wt
	 EDZv3cL0YSM/+8R7tCZAOIf/2nci4A859eaitkbj9ieVoOJ2X4M1h6WdFVFlQav71YjzP
	 mKjPcqx10XcDdR/aickU1+GWkecwWBmf4fCHzyVeDU58degrLxW8uDR5POx1L4ZLXGFg4
	 +LEkcPtWm3Hm2DcNgqbrCnIAJ5BRzxRRBeB4zNgG5akqmvMcvwkiBNacs3mCn2R5e9Td1
	 lW3wv3MBG2N5Spe44mH3rHVof9n7y3xgRZrVgm2c610KCMatDXAiX8IR+KFc3r6s2OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=mZAunU5y;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D97606A31C;
	Sun, 29 Nov 2026 14:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D97606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=mZAunU5y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795962422; bh=43tyGHAK6bA2o+6dVlNfY/LeRZneuwusuU8XYRvV1wQ=;
	h=From:Date:Subject:To:Cc;
	b=mZAunU5yniLuHthzsChYIbzthox5hnqypIhj5mD1DPLX7On/r7L+GPWBB4iz2Vyqa
	 gWgAXzayO4vvp+mVYJD4+MErCWgxWr+WHtbybbih7etHse3r+XT8WZKBkfsuvK9x/J
	 Z4dANabrrVxL+3VU3kv/C2lSyNOHTB4Pywc5T79Q=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795962358t12pi4idf
Message-ID: <tencent_1232B47EAD6812F24557C6090AF0E457A805@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3Jua13au3AC8/iiqwpjOfJQEIoaEvP9kxv0qbSu0UednZa0AcSFGv
	 pXSJ4q47lBJtbzfK50X5zk182Jcc4c5V8MpwRsH6fBHN1tR64g8p4SLqp6Wy1ey1MdJ69rZC/hSV
	 nlr0PNS4dQRFyYOFlbo9hq9jiiXeY8AEPqj0XRBM8YSyrXqjMNxCMJNWl8j+pTpEeGGO56x+kifv
	 IppNxQPmTtTgxgSFzvb21iq0Q8YHxzyy0mAFzgngoyiGceSXOphEXfWKIyl1LaCJfub+BS7LZM6W
	 5ysaNycuLkIBZMVlgCnXi4W6vrBMDWJ7lecrc7ZDSCSOkXenSeOBjKdGqcnzWXHr0JD5VmwTYMDL
	 b5g2taoDNeyfk/Z5dbg7FT4d9RYeyJtcbUie6Zb7f7rPVb35ziK1d9rxHZjsmm3GDMqysP3gt7zN
	 Wi+1tFXH5nl2n8INldyU1mI8azKb0fZKeV4lIWlwhuhdUdlMoFj8LPHNzkAMAMr9udzVKtC4Itj/
	 j/sbv/sLYgHVYCkCNyBlSXHG3CfMme3pCOn8Bv8YOuce8XEAIot2ZEYb3J5tgmUymwB76AuAPUS6
	 p+b+nlInyMKNGpivMP0eKa8I4SgDg/SXJ6H2/W3718QIVXWWUh9TAs1GH4Fj/emN6BJv3p3hW3qn
	 wqwIsVuWU67yJ40AnVYiOekR//9G1a4riGP6KZYHaFMUiq/qpYuc+nxO49PB700AKUwrdVYULyq1
	 4nSKwoyQoB3JSk/V5gavMyz95QW0PQz9FZ0+uz8vELbKRfSIGrSpk7CGpsjw4W3ToVsyrhE2tt0S
	 tL3Rn60+8TamuSullUP2SLOjtmjNEzzuhVqHiSiLOw7loz+2a2N1GtTmAfyU4xL64ga4EqifvXX7
	 DYToSkfiKtbX0wL43SNT+z5AjcXYIZhEvY+qEgJp0zwleGKv7IekdSd8eXWJ/mZOf32N7TS3p4kl
	 aQubhn59vU8UJiu8nTjBzJ6NHyipWdsxmY8iCTYaVj0KIz9jGpR7z2PZyqYhJXdlGQGLIiTGoUnv
	 OuRQydyGQNR4g3+cXIKvwJ/uc7hA1hTPWIYUyhXd2UOljDv06fXzqiEvZ/7cSh1FHRX3X0n75z3o
	 kaHfze
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 17:02:36 +0400
Subject: [PATCH] thermal: rcar: handle runtime resume failures during probe
To: Niklas =?utf-8?q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <8372d095231a1a122af6.1.20261129142558938441@1298662399.qq.com>

rcar_thermal_probe() ignores the synchronous runtime resume result and
continues to sensor MMIO and thermal-zone registration after the PM core
reports failure.

Use pm_runtime_resume_and_get(), which retains a usage reference only
after a successful resume. On failure, disable runtime PM and return the
original error before hardware initialization.

Fixes: 51d45d25948b ("thermal: rcar: add pm_runtime_xxx() support")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/thermal/renesas/rcar_thermal.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb61..c6535b9cdd0fe 100644
--- a/drivers/thermal/renesas/rcar_thermal.c
+++ b/drivers/thermal/renesas/rcar_thermal.c
@@ -414,7 +414,11 @@ static int rcar_thermal_probe(struct platform_device *pdev)
 	common->dev = dev;
 
 	pm_runtime_enable(dev);
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret) {
+		pm_runtime_disable(dev);
+		return ret;
+	}
 
 	for (i = 0; i < chip->nirqs; i++) {
 		int irq;
-- 
2.34.1

