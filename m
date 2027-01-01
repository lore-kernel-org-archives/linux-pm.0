Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790303;
	b=lF46XmpbMKCY6H7wzozKBSWFGg59y9XSgkG99kmxtOHNudi1TwkB9IuWojQkkmATyRNd
	 ub4B1qcLZqUAbXP4y6JXB/KkHYv4v6HgPYnGTPH5pwEippGSOgJVrSXTbWhtyXTQe8fl8
	 NdSALnVScsAWFbU7cy2naoG1C8AmX9dvSA1JNlQqSNTvH8Ue79OS0/egJfgrb8GkOcnJS
	 WiIgGx3zkjo6vX9zu4ehmpMDGZ0OwFlNtXJYWT8tXbSRzpmK+3CylaaZD1edH2Q1P38ER
	 CbV46qiGCF4A0QqQPZ/6HbPHcEAGPOHon3xRvrjvYHmCNR51kLv4438xTJNk5KMA1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DXicSdA6Jee0weQnAYRsDj3XQ2IvbxyxVYdDHb5PNrM=;
	b=VhvnpNnwNAUrQeYsmecjcoAx4w8YO/DJgA01Al5fZgwvmsfSGHpp4GBU4TFEoaeIJgn7
	 Oli09jKNC7PNzw6PP/nzFQ4Y96TvSVVjr3uZwqmjx29cuAunFg6PfbyCbNzszeT4c20AF
	 rtCvRANtUtR2FeVevWBw/NjfnBPabSU5fXPGdxoylvZSonHMxhRwEch6Y8teG3ddgdHao
	 OFlrB7flZF8PWJUtHWXmvUwj1JuYJQm516NqyZ9Dw0hY0DE7+ReZ/fxORzfdcNjJxO7RK
	 Cj06JUzfFujd0z6aRSSkkfWcy8WjINOo1sg4jO8vYeNWW+a/TpE8HUtTRxlkI4w73/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iu6ACGn4;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9FF606A31F
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 07:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iu6ACGn4
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3cf7885586aso861481fa.2
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 23:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790302; x=1799395102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DXicSdA6Jee0weQnAYRsDj3XQ2IvbxyxVYdDHb5PNrM=;
        b=Iu6ACGn4Cj+sI2wr5KbLsZVrvSdzmvsCdXRrs5mSYqmFHHcariigbU+NrgUFdCHSxy
         tol+PR1S8Pgm5flY69SfYI0r0noFVgu0pBvF7ZvYWOnh4m3duVG730Of0XAif7seWe4p
         27feVUwOnsbqcOG3TigDKMwXBE9xubv8ueb/y5rDvFaHMTVQqNofL+asO2tXO/JGuRa0
         NsYocg1G/X8qLZPKpyd6ezqhIqY/x0/gWX6eyfy67+K6IbdV/ki2Eaii725Q7SeKM25+
         /D2MO1hBKFAtD+NKbNzS42RNapeJcx+LfEm9RNe2ZjDM6lpLul2gVwsxEpROdJil70mv
         SlOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790302; x=1799395102;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DXicSdA6Jee0weQnAYRsDj3XQ2IvbxyxVYdDHb5PNrM=;
        b=osndnx2iwCqSgfFVwy/mYfokcAbPdfmQUQFSc/TX/gkiUWclvD064w5qMO6enpjwZO
         D7ufS7/bAWszPk93yyw9+Ik2FjxuBDavPFzllorYNCTfwv1tA8TcB1+gQqE+LopDdhme
         LJOsh0hFvB2g6BwbFdTDtS32SjC6Tj+ym0qOz1Z3Tux6bDLfAlrHD+zJ27WlYTVDzWDl
         vVpnzLE8ALH32Y+ul3xF1Kx7pEKRjwmD10iHVHGXfMwY23CPkz0M4xqHGPEwx48SUHj2
         OIaV5Ws8FaAAz5K3+vxySXr0/V7NeOGEB42oAYyc9zSnmZPQ03qCBopweIJNvwVp4GRM
         U6xA==
X-Forwarded-Encrypted: i=1; AL+hErGw3KHEUEkUF4sDRLnrOiJbMJGrC3HpDJ4cfhJIjHXRzgAI79VH+LYwfbnP2RIDFg4cXFoRKYTEFg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGniYVuts/+UredDQSTTzl3dBDTwxFY6yjWZ5w0GZBimD9JMv9s
	wlObGg4POe6JOSVzG785rjrF4rppQz4HuU01CH6sFiNZVapKlQmY1hRv
X-Gm-Gg: AZFdTZcBtrxaYJOc1gNBtPE2pIlaoTJlePA+Xh6ggg89UbAdENRd22JgIt2QfxCUfVc
	7S63PWZuB6/TOrHyrDWfbdXyC1ZKqalZEzpQXCcpj0pbCz/LbQq1jWoptHhgZ5vAk+OSFhlKqJi
	mqfKSZH5Z5jAW6JJ/3zmrK6/+3WQ8spFEdagV8nD1wQVofJtcszqDpcvbmOpBmCsR0uegr62n5q
	lnzejigNDq/5dJqpaUolsQb/KIwGOdZVxIDhhIN93IW+E7f8F7sV5ii9SibA7iD1fsltFIE4MzT
	6k4w3dx/AqRIWy6lxwytlWq4hT8JbxSb86OWT8mDKZiyFzrHZP8bpy/fDqYz+qKhVLfDlcjIrI8
	BhsNVrAmvBoxr2ZCtoi1UnCE2io3SRehRq0TGjTwbiJ7KLwxlBaZEj3mu8Z9CE6+N/spxZSIGNT
	3pXoc51EMQNGP/9+5OUtFI1H4NPD6jxlP1SSvylSKSuvTPndQ5+ABEMOokLNB333PCWW5lY/PYX
	3WqjU77BrjCsGMG3/DGBSSy2Qu7sTnsOr9u/vy5Ak9c2GbWL4BwJy44REjrBbkaCxcDmsXRB1B4
	PvPKx2JGFZO2XuZQhK7H1nDO0Xvw3TARZhzcMFcaikrkkseYmemDQkECI9nIYstM6VxAKjce
X-Received: by 2002:a05:651c:a0c2:20b0:3b0:3707:1035 with SMTP id 38308e7fff4ca-3c254233829mr43244751fa.19.1798790301606;
        Thu, 31 Dec 2026 23:58:21 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:58:21 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Eduardo Valentin <edubezval@gmail.com>,
	Keerthy <j-keerthy@ti.com>,
	linux-pm@vger.kernel.org,
	linux-omap@vger.kernel.org
Subject: [PATCH] thermal: ti-soc-thermal: Fail probe when TSHUT IRQ setup fails
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.226-1-liu1298662399@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ti_bandgap_tshut_init() logs a failed TSHUT IRQ request but returns
success, leaving an OMAP4460 bandgap sensor without its shutdown
interrupt. A failed GPIO-to-IRQ mapping is also passed to request_irq()
instead of being returned to probe.

Return either error through the existing probe failure path. The
OMAP4460 PandaBoard-ES supplies the TSHUT GPIO and enables this path.

AI helped review and draft the changes. QEMU/KUnit exercised the helper
with an IRQ-core collision and a synthetic mapping error.

Fixes: 8feaf0ce1a04 ("staging: OMAP4+: thermal: introduce bandgap temperature sensor")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 omap2plus_defconfig object and PandaBoard-ES DTB;
QEMU/KUnit IRQ-core collision and synthetic GPIO mapping. No OMAP4 board
test.

diff --git a/drivers/thermal/ti-soc-thermal/ti-bandgap.c b/drivers/thermal/ti-soc-thermal/ti-bandgap.c
index 13b00bcc7472..3872d8c54e6b 100644
--- a/drivers/thermal/ti-soc-thermal/ti-bandgap.c
+++ b/drivers/thermal/ti-soc-thermal/ti-bandgap.c
@@ -759,15 +759,20 @@ int ti_bandgap_get_trend(struct ti_bandgap *bgp, int id, int *trend)
 static int ti_bandgap_tshut_init(struct ti_bandgap *bgp,
 				 struct platform_device *pdev)
 {
-	int status;
+	int irq, status;
 
-	status = request_irq(gpiod_to_irq(bgp->tshut_gpiod),
+	irq = gpiod_to_irq(bgp->tshut_gpiod);
+	if (irq < 0)
+		return dev_err_probe(bgp->dev, irq,
+				     "failed to map TSHUT GPIO to IRQ\n");
+
+	status = request_irq(irq,
 			     ti_bandgap_tshut_irq_handler,
 			     IRQF_TRIGGER_RISING, "tshut", NULL);
 	if (status)
 		dev_err(bgp->dev, "request irq failed for TSHUT");
 
-	return 0;
+	return status;
 }
 
 /**

