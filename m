Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664016;
	b=StOoIeRJTwk8PMD4CRMFLKQEqHOUm+SGM/UpUPT+5bJuSmOT2vjFthzBUPVSLvH8TEVr
	 Ndf7gOqE+20Xa0SKKvbTu+waseHCWD1lnyOYfOy3gGFFIAyArrCQkacjXzZWLmn2ifATQ
	 ZHlskPGc0k+cj3Q+sYHnliBC/8a/mY/JNX9zUllnhr/8OQIITar8zMYXFvonWjr5RluCb
	 qxdxdh6IK6xMfxJcVpITXxoW6q3HzmjtPt1lLNXqBvQ/znLCOcQxMePDURlnVYqrxPep4
	 O8pGcTXWYPnwN+9AQsxQqcwQ2XIBUeOhxE1PpvaDd10tILKvQ4yJcGs0VSU6IEwGFNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ovLWpbbzzpPfGLdrtN3PbU+GdyJSfsGQIHizv3Uv4cg=;
	b=wI32C7dK0pf8d1V134z6giXD9V8SS0mkFgcVo5vvgJr9rKb1WoO24mFS69f276g4NST7
	 BOP1xtnTvEKotbhNo33fLkRsZ2UDnJ3rSWEcXS424FfY2WLdCaynARQki9gUAwv0Yv0uF
	 FhDbq9iJkks7l7EGWrWx2y+O5SxNDb0cHyutGn2Df8IiFo5cFqz0ZBO/SEGpR8KBlCvGq
	 itMyk5mYYz7PMbmblNMiJE/30t0Pw65GlkfalJYsk7K8Ru7RI07ODrNWi0J3BBpm+B5WI
	 PkcydxjyZk1cnAIHPcw0hYbBu2mvVYCSwuXtGhy6RhZ6eji6CvCLBbDY6QfH7LVV6nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFu6E5hJ;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFBB606A33B
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFBB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFu6E5hJ
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04fab527eso32439435ad.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664015; x=1797268815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ovLWpbbzzpPfGLdrtN3PbU+GdyJSfsGQIHizv3Uv4cg=;
        b=pFu6E5hJmgaeK993Qh0dqHfONlw0Bfwv5zIqdgLFmBFUMwGpDi3O9dydNMKj723u9D
         H9+N0Q55SRjQzwangk3hMN0atPi4oQYBe6bQnT5cbdQvhj775X0yLDnQjRkLXICezIh+
         lvzVDOfGlv5jYK9QfxT+qzgBitdE4FvnYFpunHRERdlAsh38Zz5yf7P+AgtexxqCKY4V
         Qh8MrESRYuWMJaMC04Dpt1NRaaTB+w/X2kXu9w3xlVtBqsmEd9c21+AyRo3PXZ8tL3Qx
         B8UAiIShvGHEToUzUCCOvbnCJRYoq+udpkZE4LlFS439y2tVcPcDJMqsOpIh3oE1zJuk
         TU/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664015; x=1797268815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ovLWpbbzzpPfGLdrtN3PbU+GdyJSfsGQIHizv3Uv4cg=;
        b=gqysIA0TiE+gBYrKlOAZEcvL3YaJDks2xeEIzgiU0/l6KbVDBIzSJs73RScdTE5qSq
         5rl0RyIGlyT1s/yoTSf2nIlAg9abtv8w34tcLLqhAyln/Tjr0xU38T1qsUAs9+Y9HT1v
         Nu9SQhrggNvh/3SLCHzoXdeY4q9sBna4n+lI1Ox6//bdodivdKcEZdSmYpl7XZz+8q4w
         +i6L436jsYEqMd1DNFtOcIPBNcsJee/K8RMMd1J2bq5P5VdN0RED1052ZG3DZVP9Apfq
         XjOxLFJzZjnZLcnEVayD36Upu5Nu7itcEDHaC/6fmv3mHu0J9z5cVuFEbMRkd9qu1ifR
         u5sw==
X-Gm-Message-State: AB4q+uET/L1RhQTEcNrSH7aVNWrZqCzfhZ3svUIiXrY/I8oirz37AnBy
	IUyeH7hoBML6tdr0xQWSfSxzZZD1Lm6HQgnKP17mSM1vFWkbsYbW5Ia+
X-Gm-Gg: AZFdTZeMRjpg5Z2nq67vP2eV2LzxDwXWMLKrEDYfuLplTlSQ6v0TK87cDZL0eXHcQ53
	oF77o2B5IChsOIzZX3n0tljMQx2kGgQIDiNL5zNMjPNT2wzk1PqM+4S0pnLU1G255FF2UaX/0Ej
	Az+slNYWb1EW0OrxK53vwidB+m2EKHm9gIkw60Az1JrIM8cUQv4590iC1oehM4n8uMo88o8Afpn
	nsupU4x4NGsrEoi0uCmFzhQ29iNgfTrYzvVhfX233H6Jcy+Kj/Htd8b5CSxR22fYXHy8SsM83jf
	4X9C7+TVEwzQ9/p/BFwaRKreKd+PC8mFj+WdPIX3SIdvVQPeRi7yyAwphKWsBb6L323IrE2NSvR
	irm6TfpYwgWkIBfv/ZJuI1V3tg5xRLRNn6sCPIpiV4uDvSB1Tmz2cHwcv86PHRA/2/B6XVjjC9r
	0m/r18DbvnrttQnpd/DglaXY+vId34bU5zel3f8iNNIXjexX5nuEy0+UjJnid9uoGOkhTEBZMPu
	TvoTPVTUaWG2uNWpZKjC72gzsQZR1E9ORWqChO6jW5Wf+qkIu7zm3tUnY4uaD3O12dj7vllcUqi
	nJBcfhbbtP1y8PsMTeni5CqK/rRz0Bm1yN5XmsisS4+BHV+q2d4j0ys+/FsSVG/Z41V4XqQlyr7
	r7U8HZET6vKRUDxjWmuCEB6yNMCtBDiWgObZwQsE/+Ts=
X-Received: by 2002:a17:902:e80d:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f1ba1dcd50mr122040445ad.45.1796664015224;
        Mon, 07 Dec 2026 09:20:15 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c186sm53300535ad.31.2026.12.07.09.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:20:14 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: [PATCH] usb: xhci: Fix runtime PM usage counter leak in port bandwidth debugfs
Date: Tue,  8 Dec 2026 01:20:10 +0800
Message-Id: <20261207172010.59643-1-s921975628@gmail.com>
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/usb/host/xhci-debugfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/xhci-debugfs.c b/drivers/usb/host/xhci-debugfs.c
index 2aa01d99f23df..1fe8387882f64 100644
--- a/drivers/usb/host/xhci-debugfs.c
+++ b/drivers/usb/host/xhci-debugfs.c
@@ -679,7 +679,7 @@ static int xhci_port_bw_show(struct xhci_hcd *xhci, u8 dev_speed,
 	struct usb_hcd			*hcd = xhci_to_hcd(xhci);
 	struct device			*dev = hcd->self.controller;
 
-	ret = pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0)
 		return ret;
 
-- 
2.34.1

