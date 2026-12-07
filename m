Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663907;
	b=e3kLzZPdPYcBIeZvz70br/TemtDuR4umjB1WjfVey3o54r/Kj9NZgZqyfiQCa7/l5RHj
	 ruv/J4ZbWkckc+rE1z1sethWJ3Wg/Lixr2llORtx8hIfhobzb4xnbMjwY5m8imWgtKovL
	 oKKJgxX9Cep5XkcKFqvrOUPGiQGUp83iBZhbOjzzst26smGDn4dZ4swtQNIwbxoJEIePv
	 zJtB98c7QwOJkp37MZyHJIaLQeRpq8787S5AFe0On21WWVxqPT279tZEV6jRbgkshi47G
	 38EG86Lfz3KGU6OvadCZcH+iDIg8zMyc8QjTx0BVnlrXVyxN0wmo7sxS1dqv/ytOeqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=U3emBp6wPr+bmOBFlMlXagVY+yRfKnbG128e2JZDG1Y=;
	b=t/Jj+/Yx0RIyMYl3HVc+IeWl9mIkpeGyfaDknV2LgCHXLlXx2e7FmbngL+sjje95r3+a
	 dRw6JXOrdEWs8HkQWVRBIIysMWiiEx38ikBesmgJQQE9eb86jG8U4VcEC2hgHEzLpWOnN
	 XN9NzAS3C+rozM1u8A8BL9yBHioQPq9A+VXG0O3zSWNnQmWQPWN1N1pybp/03n5vLEWUm
	 Ek6BXdI4b9IgP7yy44bCARm42iwNeKsn6R51o6m1zRfYs8NrfZFPe1yLdi6hHNTDFUopZ
	 H7UvwGx1zkFk/vIPOf8UJwF1HjDiRdE60qKRzr7hIw1m3Rzlv0J2DZzauOrSeHVJHxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNJAA8Sg;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E72D606A31F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E72D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNJAA8Sg
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so699483b3a.2
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663906; x=1797268706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U3emBp6wPr+bmOBFlMlXagVY+yRfKnbG128e2JZDG1Y=;
        b=pNJAA8SgxDvKb9FJE9K7dWHxudfpqp9d2hhiocNA3NGDjxY9Xe/A8h8k4B8Kn53elh
         h1c9WYJPtW6vyr+25LBqfIY5qbAt2WJvJAknnQt38kB8H1UnpY1NaeRiWfjyKCuruM1F
         NUvPekQ+qP9ewqg36v7+ROiPR4h0MoaPGeV+cxPkX/j6Fi4qY8uEzuQ9+Sg3oDk40t6m
         lkrkISNuYAR8vq5yaL9GJfduBRcP5O/VhoWDA32T0BqZupOSfdS/nk3GdYXl6fMQhTUF
         EqNgIMBOVR/sFCfX5nTSh0Qkjc4OprDJcy+DXHzFi+jQJGoDof5gNzLfi0WHWdhvKM0T
         pMAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663906; x=1797268706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U3emBp6wPr+bmOBFlMlXagVY+yRfKnbG128e2JZDG1Y=;
        b=JWAT/PCdPhDEFZXDqAZvPh7qM5G38SwOmI8sbpn9YVY5VBxZPQYRElKdUBFW8LO/3m
         W7Kep7ES9cKRA29RyMmLULmVWIeuy4nAwZ/+VCk7BatKDk8mp/WnF+piDcd4Xwe8ZrfY
         J71BUNE5OzqHCyoS6IRvhIC8YwBZJb8MOBu6InnkhhhXOgx6qHoH82oYPZO3omy8BzWt
         fRHXei7ngV8BKwQ1VKUPO+eS4R/pTKd+mqQFsIxRuWjeLIy0rrymtNJymYS/BNsqXbcx
         Of2HnbeiVCG+LE1/3QAqzFbPpDkfkLJjiImfXNCuCSQi2/PA8gVtehDlrU9EbK8dqbWp
         ZwYg==
X-Gm-Message-State: APuU4Z+lJU+kNlfP8E7Rm78a/KANk3UJCkb9yC8V4411jHL8rfhtVpef
	5D62CldHpmTEucenMlaQ/6XIuGxmtbOgXu/JMx3jbSt7ydN6GH6SoitPAdG8yAc1
X-Gm-Gg: AZFdTZeYfzgybCh3YmiAC8VtZ4mKU7kwjmmiCwCP2whfjx1f4LIl84wj5P+96V03h7u
	xV7OSsQT1Jph7BnHRystokIIAWeU7YG44lN0sP6rjfrtmAbccvmH0Ic7XOr+eAncgjsmI4s4XNC
	Fwn9MLasKzSY2M0JOCQpGyMyBd0YTT2zGmN/4VjbA+aYjA1BMGR8KUStp0tYFaF9gKSo9NBJ6gW
	BKGQu36F5xKj0VyE6cY/ka6wW6INIwKSpwcZzQWJhngrFlcDyrpujATpqgJQ1Yxb174X+gkCkv+
	OZSB7ikgNl9q2KCtbHX00EKl0m/Uw6yKan9lvegPt60Cq3UBT+FUzQjykQHlwwE5PvkhgK5HXWo
	GtEC2cL1YnIwWMKv05Yznrn8nzkokNGRfH/SFnGp6JkjaGm2g9YKvveljtWp6D76lS+ujFaffUl
	qcvffA+JODGZPljqnPH/CgB7MoBryByqfc/N6GZ2NVFWtE24XNZ++rIK3Squke6WAJzdAV5Ke1z
	vbKzH1n2e4IUW29afeNsE8pYvD2WkeAyeHlfKdNrqtaxKPGmL6yfrRYHAu9L4OkT6Si7aKC3q+B
	w+jTKPZo2GUAPj147BZJo+ZUY1vuEvUJ2izOLfBz8JsVvNs6k6YQq58ZZhAqSezZsfSj124tGvI
	ColMQID3nJUayum9x1ULsEzzG3gC3zbKcg1KUytsscJs=
X-Received: by 2002:a05:6a00:929d:b0:8e1:c350:dc87 with SMTP id d2e1a72fcca58-8e1c350ded5mr3532559b3a.55.1796663905730;
        Mon, 07 Dec 2026 09:18:25 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm6326554b3a.30.2026.12.07.09.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:18:25 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: qcom: bam_dma: Fix runtime PM usage counter leak
Date: Tue,  8 Dec 2026 01:17:40 +0800
Message-Id: <20261207171741.58862-1-s921975628@gmail.com>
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

 drivers/dma/qcom/bam_dma.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b..20fa16dfe76f0 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -602,7 +602,7 @@ static void bam_free_chan(struct dma_chan *chan)
 	u32 val;
 	int ret;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return;
 
@@ -795,7 +795,7 @@ static int bam_pause(struct dma_chan *chan)
 	struct bam_device *bdev = bchan->bdev;
 	int ret;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return ret;
 
@@ -820,7 +820,7 @@ static int bam_resume(struct dma_chan *chan)
 	struct bam_device *bdev = bchan->bdev;
 	int ret;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return ret;
 
@@ -926,7 +926,7 @@ static irqreturn_t bam_dma_irq(int irq, void *data)
 	if (srcs & P_IRQ)
 		tasklet_schedule(&bdev->task);
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return IRQ_NONE;
 
@@ -1042,7 +1042,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 	if (!vd)
 		return;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return;
 
-- 
2.34.1

