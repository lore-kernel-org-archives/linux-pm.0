Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152268;
	b=LtJAIfzfyf+BXPeIOhE4BZZ0c2Se7eSfGN21t+ac/rgO3xc0ncqOx1ZdYQNjnz0ep6/G
	 jqCwbvHc+ysGPLka/QmSF85pKfUpFGVkYUjHgUVAbYQ+fDbC5cu6UXqgXRrhQB+8/aQBp
	 ao0c+O83d0Djk8S9MvmysxNVSaIXJTaUqArQ2tzkKcvCozWA5SDsksaAnWdt7tnKaGN8s
	 cO6hBhHH2oohTe1M/MQISAhKcohATku0IpPDZV9Puvaore20CNAHZ8N3BKxz0pMhMIv5K
	 y73Kcofm9Tl8J4tN8oJ100zyd42PsKhYn4cHPHuiOTxKuJ6G3D45uBo8E8NaAPBOD6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o0aB4IO84+/nxvP03gBByuZTpAPqKY0E72ADGrO9ssU=;
	b=LPTIgItRmCxNdqreg8Mnz3JskJqpBSHjvYjfFXtq7aBcABoK1/Qu4Z++VUOHFZqcW99I
	 VfYmMe4O6njYJuhjuXwe12NpQXRPcRe6iUQoXmFUJZ1HbcjtTfUtdiSaTCu1jH0fX37QY
	 W/jpmxfd6rOTCt91g655FoPizVTQY0cVZWQNYtlJdG1Obh+rxqppoqKLzP8rZpgF413yX
	 xJH3LMxUP1TMBVJflqSG4u7Wm8lntET9MKcVhiP5JflFdPJD/CzSy4BF+ukuldGcHbfx1
	 0JEQdkMq9sFjS9n2+FNZTGlc23ajlPzSQiTBWDZ/xLXG8ZYQf9+LaE4C9qOTs4ZdJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0F6xklz;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B028B606A32C
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 08:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B028B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0F6xklz
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f06ff94acfso11376425ad.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 00:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797152267; x=1797757067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0aB4IO84+/nxvP03gBByuZTpAPqKY0E72ADGrO9ssU=;
        b=I0F6xklz4QtrrHQQSQrVPM8+ptg7dIYBwYTfiRTM2BnlNBkojfpQV6CPwPKr1E5u/a
         1FaGhv2qiOiBW/kFwv1wMPgAXFEc5K9XsXTJCB8hYzPSs7AB6kAsCeSzqL28o7j+T+9p
         QeuOPQjUpSxI41UwXk0tkqxbi2WVDVf1URY57U3Bcvud4E02jukZamib+ht98gkPkc8L
         7byCTDmGmrq0nT6kYMMmOc4jWk029S8DVMdh34tD6CDU6wePyX8Ua4pwpD8G/3rE8269
         5Pn2GHMJ81q3axnerPwva1cg4i+KvrD8sI5n2wESn3MbmbUxloCAWECH/MhepC3tGS27
         tF9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152267; x=1797757067;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o0aB4IO84+/nxvP03gBByuZTpAPqKY0E72ADGrO9ssU=;
        b=WbmVUQr9dqXJSi/MCK70VRUeTtgYzQE4KULjDTeh3EF2N+c138TAZsogo4DfCuNtPW
         rmdelyizIs7afwMGVLAWnXAfyXHPobb4Gxx6y8QQjR+fJ307P7CMcMZCnhtKbMmkh1gD
         gF+9Fq/M8tWxFQu22pFSILs7T1LoU/HnGsGgFYJjsSTQ2lNuF2hVy+ANk0xTIDYRLaM/
         VZBeMXLY8TBihx+ZTgi7dzX89XV70eaaugNJRtRAjcbLi/ddj4fZxd4Yj39XYRr9qDgm
         tWISX01pTPPd23GN7xAbltIs4bZyq/v80r+pCeR3TltYJgge0t993lKzSCsHUb4Jcid4
         yAvw==
X-Forwarded-Encrypted: i=1; AL+hErFWgaVBbwAHbzadCWTEwZgDl35EUpTfudpv8IsXNEuW/0JQxvFIpD/hoPRhWG2hNXL3+FHEN9P8Hg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZI3xPzq9tZFfGhb1hnrbgxrctsG6T8+aR1j1zSgRCkiwXaMKK
	3MYL+sZLQsidasSqc4DuXAEKAJScVW9nFYYFpxcMZAyiuAa1lWjrQSQi
X-Gm-Gg: AZFdTZflEoBuzvhmKGsxTLNjOwX/oL06/z/s8BBrAfEFIr+cRMzUldl9z9+KczTgnfO
	Qv8de/JpbOd3spiGglu6ORIZ0fXilxzE/KTU3Csz1GRG/oqMPoZWfe5F1hGFS9xFDGaHopNgmTW
	NhgrQNs5fHHx1Wfo3PBfNXcfmUIVFU031LojCsTDdCOjbdSWtRDRDUepMmAPldScftBKLg9loci
	eqK0JQfOYG+HyjEpG6YIGUG+WABgySjxma+nUrq9yav5Xm+lxANKLahd2IMKQJhoSG1ldAfOHY2
	WDxDKBSUbrfLdc7auia0aJN2g9KhoCxrcf/aOqyLqV8NjHkpaew5qe5HO9eKdWR1Xp2RC9zG+Ri
	tc9uGnHBLAZ2oOqUtcrbN1J42t4ZJlYWmZc37caJMbLljqJ2XKDOmvs2mvtyOm6fjP94FFYBJEq
	dzUW3wAWTxneiNhjYXm1gqv571k8nTnnu29ZqlfzuOfUFvbmTEfT4I3/Hnp5/r0KYOWN5L5T9vO
	uJNA+MqDe4E33kZxYNTELGPGTU51gt0vodi2hAxY1Yrc+GYfkzOYzcPRmD7BLPAA3r0+ayMORB6
	idPjkicz4KwIilkHWQ/8qtKujONDnoUqDTRbY0A=
X-Received: by 2002:a17:90b:33ca:b0:3b8:a67d:914f with SMTP id 98e67ed59e1d1-3b8e06e5662mr2751828a91.43.1797152267063;
        Sun, 13 Dec 2026 00:57:47 -0800 (PST)
Received: from [58.206.202.11] ([104.28.215.69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4897a2sm10932676a91.7.2026.12.13.00.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:57:46 -0800 (PST)
From: Haoran Wang <haoranwangsec@gmail.com>
To: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, haoranwangsec@gmail.com
Subject: [PATCH v4] thermal/drivers/rcar_thermal: fail probe when no sensors are probed
Date: Sun, 13 Dec 2026 16:57:43 +0800
Message-ID: <179715226392.23336.3706446720418829392@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

From: Wang Haoran <haoranwangsec@gmail.com>
Date: Sun, 13 Dec 2026 16:50:31 +0800
Subject: [PATCH v4] thermal/drivers/rcar_thermal: fail probe when no sensors are probed

rcar_thermal_probe() returns success even when no sensor was probed,
leaving common->head empty. suspend and resume then call
list_first_entry() on the empty list, which returns a wild pointer into
struct rcar_thermal_common rather than NULL and crashes on every
suspend/resume cycle for a malformed DT node with no MEM resource.

Fail probe with -ENODEV when common->head is empty, and count the
sensors with list_count_nodes() instead of the loop variable.

This was found by static analysis and is compile-tested only.

Fixes: 1969d9dc2079e ("thermal: rcar_thermal: add r8a77995 support")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115018.3227372-1-lixicaicai@gmail.com
v2: completely rework the fix per Niklas Söderlund's review: fail probe
with -ENODEV when no sensors are probed instead of guarding
suspend/resume.
v3: check common->head with list_empty() and count the sensors with
list_count_nodes() instead of the loop variable.
v4: move the list_empty() check before the ENR register write, so the
registers are not poked when there are no sensors (Lukasz Luba).

 drivers/thermal/renesas/rcar_thermal.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb6..23d3d96c87eb 100644
--- a/drivers/thermal/renesas/rcar_thermal.c
+++ b/drivers/thermal/renesas/rcar_thermal.c
@@ -514,10 +514,16 @@ static int rcar_thermal_probe(struct platform_device *pdev)
 			enr_bits |= 3 << (i * 8);
 	}
 
+	if (list_empty(&common->head)) {
+		dev_err(dev, "no thermal sensor probed\n");
+		ret = -ENODEV;
+		goto error_unregister;
+	}
+
 	if (common->base && enr_bits)
 		rcar_thermal_common_write(common, ENR, enr_bits);
 
-	dev_info(dev, "%d sensor probed\n", i);
+	dev_info(dev, "%zu sensor probed\n", list_count_nodes(&common->head));
 
 	return 0;
 
