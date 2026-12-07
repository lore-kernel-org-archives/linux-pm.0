Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664005;
	b=ESKcI3i8E2wvaiKk95ZLIxJh3H5z7hQsRIGp1ZsNwqu3Kq5IgrzdF31DUDVh7gl7dc/H
	 jC6co9QFrVX0AYPY0I+Mm+U72OhqkMGLw7Rj/JLhaQBR1SUCqi92VPd8iO7FbAf42e/Cs
	 8b/dJa2/Pe0pYU0GQCXswYWVhlw8LfGlKJqjZt9dmtfXQa2ClNhNKdlw+yzXSMaEdGMxG
	 QDvUQWrzHrFHWT/Ver07qPFXYk2F9pNZTLHuFGIO6UK/ztLRxBA91qv6zOhaIYX770WYI
	 8J1ylwy7sSttJMaHAyIVBsxWLxy5efHtcEiKd8XYoU6lT90jx4zdDvvNKSyeeyL0B+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZiogmC5tOv6UNj88xIPr9xlGD+sWjlAwlDz/PD4C3ws=;
	b=aj0buhvA/NgAKYweJG9WNSOF7w1aLrsHx5TMH8ww0gbmrFaJU5DE+GcO/1SbwQvAwCFS
	 qHqxqfPooD2Cpux+uixgWaH5fF6peYbAlBCHwfB54HI2O3x3NAP7AUTtEf0hg4sEBxHrM
	 qz0tNjtfZBULRWdTYy2wcTmcxiqKaVgmIEUYfKU737EN0S7xHnkQVXg/7jIYtBOpuxqwb
	 X3MMut56H5bG9kVwJcx+eMsgjxHI0WgYrE9lDwZanbCdNFSClblVzRRv+i/Ue3BfR4ypR
	 w/hApP4RUo0Sf1nv000J3wLgUFor3UNGjvIb8dZ5nEkv02NdGRR+3IWj9TbT4gZdMNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBtgOCgm;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89C6606A33B
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89C6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBtgOCgm
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2207721a91.2
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664003; x=1797268803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiogmC5tOv6UNj88xIPr9xlGD+sWjlAwlDz/PD4C3ws=;
        b=yBtgOCgmdgi8XUG6CJZ0cJm/xAimGftsYYaZr6rGslHZtgLAiHBmm2xorTaHlw7fXz
         5BBwGSk7xxpT3Klch8u1cam7ybNfNb5wrvTVOYP+CGg/N+HNYKoQxUfLVFXNAaRew4Z+
         OkHDf5+TK5DFlEfyLsyFL3B50TeA1E/c2NTlUO2tRlk8Kkp9tNNKy1dTLooOgwV4sSxT
         n6pKgiPRyVWVS1g56Y19j/JbLBU298TIcGu0c4GqEL+Cabax3twutJvu7u3oOg68ouqq
         83UnS787fiPNEJYr4cN4keKIcOgBmuPzlL7k1GXICwJgpqIkIDpLi3XYKRgvZPBPDRRI
         JZHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664003; x=1797268803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiogmC5tOv6UNj88xIPr9xlGD+sWjlAwlDz/PD4C3ws=;
        b=pHr80D2BspQoMY2T723vutloAFtfXIUYa42hf8cCSfQfyt8hESDb41OLGXa98YXSqb
         TjfE6BJa2oQLJcCAp+l3gD3rGIbCaSaQDX2Ycn04ZOA8gZ673Gpy0+mH/uo6oHBBhKfK
         4LZdlGlNYaVoTTT15berz6+dGai9PY4FH8JZthc0PyXiWlkmeqpREM6ky10ADTcBvU88
         p7QxoEgLY+GNN7xE+BTLvjHM6cOwNz4qry8Gc24ItQTkruPzW/SL20ekEHyAtalwqCa0
         h1mlAdWryqQO2ChvrKU50XbQLiidlokUjivK7Id57Kf963KqZ++1SPufJx5+UrwCZst4
         RqkA==
X-Gm-Message-State: AB4q+uFBYFb1Z64Kr6vJXKd4eJaligj63zmHqHQFO3SyUjrkei9QnkBm
	cfNC+rl6QsnaPCiCsTFNCP4uPctQl8S42Wk8VCU1oVCiZnga+ZftfqNT
X-Gm-Gg: AZFdTZdWcfBx95uUUiLzbRhTiChzIHy7CCd1JJm3QA9I/tPoT+B7Fi4z3qM0eYM4Pkp
	X9zcj1H/r4z4b1BqHGmlazDdeJ7vMpV+9Bas9qYp+cnb8POHhubK3Asap62zHR4Jn2XBBZhQQoa
	VRx0Lq2+abusdioIljb1KI9AMim2f1aHdEA3MVw0wdL7ZU2OPRkjWCIKygg+gS+z5yNanLyQKVY
	uwUYJS7uPhQlmgMcDUdBKavPmTx6hbSEEHu+yCtOpiiiUi63gU0XB+K2zAe7SiY9FulLF76AILv
	5efustcpk8Y+r3KrRicti8syO/XFhB1E8qSy4rTC0KFsiD1wSUokZpcnkZxtU7s1FJvP0KCwnF6
	3mwVRU4Sc0pI4BgFX0M058vh1NQW49dOQfS3Zj9c/k8CB6YtRaVdAS827/XCgW2/ZVxJLgwoJ2F
	v9teaWPv8Lyobo1mjC9OoblWhk1SfVEsNWOc8TX4cHWUaZgPtv1H9fPvwbi5L0rty/LEwASsQ0Q
	KPyCAZfqu26aE0qBR4VvSeVhD5+qVUbTf+ej/UstEXrw66RHV4W6O4+HUNajp3DwE0TQ9Igjghx
	ZiLYNIsXMNkPeSPH50RtDZdsIM6WY+K6goFwgdMk3kT9OqEHgeDSW2m8YVPdUoZURhz9r7BUxsk
	Ze7IaDVKe0W29VhDPIwDdqXyx3SVow9AhkGta4ULQFmM=
X-Received: by 2002:a17:90b:2b8f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b5e0653b5fmr10155159a91.17.1796664002812;
        Mon, 07 Dec 2026 09:20:02 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54d15sm157168a91.16.2026.12.07.09.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:20:02 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-pm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org
Subject: [PATCH] remoteproc: wkup_m3: Fix runtime PM usage counter leak in probe
Date: Tue,  8 Dec 2026 01:19:42 +0800
Message-Id: <20261207171942.59500-1-s921975628@gmail.com>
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

 drivers/remoteproc/wkup_m3_rproc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/wkup_m3_rproc.c b/drivers/remoteproc/wkup_m3_rproc.c
index 2d5bfbefcacc5..82c7311b499a2 100644
--- a/drivers/remoteproc/wkup_m3_rproc.c
+++ b/drivers/remoteproc/wkup_m3_rproc.c
@@ -158,9 +158,9 @@ static int wkup_m3_rproc_probe(struct platform_device *pdev)
 	ret = devm_pm_runtime_enable(dev);
 	if (ret < 0)
 		return dev_err_probe(dev, ret, "Failed to enable runtime PM\n");
-	ret = pm_runtime_get_sync(&pdev->dev);
+	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0)
-		return dev_err_probe(dev, ret, "pm_runtime_get_sync() failed\n");
+		return dev_err_probe(dev, ret, "pm_runtime_resume_and_get() failed\n");
 	ret = devm_add_action_or_reset(dev, wkup_m3_rproc_pm_runtime_put, dev);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to add disable pm devm action\n");
-- 
2.34.1

