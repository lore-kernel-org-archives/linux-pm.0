Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834144;
	b=0jrmg7fVd8NhTFCXM9J8svziXT0vfVE/VXpqINCG4XjTtHkdcA8Fr1Cvnbn836/X7Yue
	 1YqPjOMH0twWXZjKhSQWbNUfuosdVPxt/NGoF1c5gGHRzMS1p0fmKbvrJvjWBO72/6Hhj
	 Za07+lqb88W/zjvhCI8A0U+hsfZhGPXegkr62KCxTLKFIUDwUh1NQEObzoNj9u+4b7ENc
	 wjpZk17lY0LGdw8KkdwXRepJci7RVBCXGlidxQ241B18E8Y2Jb7e2jhsYKtVyBBbrkBkq
	 o+m11sy1gjz+FmTMAsANy4Ey3diCeXwom/1ZwkTO2NR/bCYU6J+100MtlPVnWY/GLTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
	b=qXxdJYvn6pej8DQeFHVGcM55l/E5AdNeWqWXxZg7+m+ToRc7C4b/OzQhOLHYH0gOgeIq
	 sVjj5YG2TaEiICxmU4NhfMNReNHNq0PAzHqMRPL+5C5w5Cdy0ndRPJF/P7Oo8mtfxQM0Z
	 Qj08OKbohcd5QAuOFLCkSyTw3p6U51tIiw+/TxCqugvAtivlI9GNOieObNMdUjvt21nzB
	 kCb3cGim4vkBSL2YM02t7PXknRqtyli91voNVqeqiMNcEum3Rz4Y0qV2WOydUi/3hiGkR
	 27Ht3Sn3YuWeTe7rBEFZ9pDf4yyATWsb6Mx3mq7BUzmwSxFL8ypvQxXJ9aTpvMV8/rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eY5o/w14";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0932E606A684
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0932E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY5o/w14
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so24481405e9.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 22:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834142; x=1798438942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
        b=eY5o/w14sP0v+BYp9WxnblK/xq8stjo+iucN3rGsMHrFYkJV/fYXnsiufQO90BJMHq
         2uuOpNXjLAZ1kYzK7JlzS7ujkAMY/eWGT08nWjl1THEcGl8z810nUyoGqgFlpNa5aE2h
         9v7SRScdkN5gLSxvB5ooWYBD2GKfZJYKSHW47Vs9hjMHST6UAhTz1xQkwUHcmbme55/x
         tios4VbmM6xpJLOb/7eT98LorBn7BOTd1dcusuu5mPIbuG2BsXrCVNYjX/TGeFwrIFWt
         zfJ7oyk3/VBx5Of8a/sLv0hytAHq7d9iFZGDrfehUkx2GpZUvbvVwltLNThjq8W+GzDi
         /EaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834142; x=1798438942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
        b=LrPqJUeJjiDa61wO6qfRImDjOKmSKjvMSZRzL2FMn4fAWBod6gB3eEZYJt0b9se9a2
         x6TAt3Pglqa8FvvfygeHk0y2Jl9Qkra6rBLbZ1HakoFtyGauOpGXLKXypxtyjVxLasyQ
         Hg3i9VNsPi8260L3M+/Dx5z17oG3uqOd8lLf2z+H+q1QvKcWNhXXl4RAfeXQ2oTXC5zl
         u/HkKh2xSeWge224s+609xq1nQ/7EGO4yvjF3MGcibu39IOSj1Hsk6VRZK1/GGDoZGj5
         qmAP7R5nkwRuLHBbNIyJdctoFfAfscX1zopxUfeyYEdKWMZe565FrVlZ7j7ToxvTqEvd
         mFrA==
X-Forwarded-Encrypted: i=1; AL+hErFEPTJIxFCaK7bfxXRyUoOzjcMzsEmSgGMq368oOB+oz+B4Zv5yBv0pheZswuphXfK6szVEw6/ehQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvxf1R+Zz02VlQ046rH1fxEgr6C/ci79niuuBoeqhiHpDoK1yn
	T601yg67Kcqo3oUoeGdzluaEguxC76Qy81r/GYZ7yvPTXDL7uUTSEytz
X-Gm-Gg: AZFdTZd7SfLlyhomhVm7nXhLsV/GqUjwocsRy4XOGU25os3Qjm3/fgN59Mm+AVa5y4r
	grwHvRkq0SN/LBaCDFN7MzIrtAYop1+UgezOM/mxEkJ+fsCqxkfcfFGr2VuasMG2mxNtMO+3u9e
	V0Z+Lqj/0ieObt93IDgawyoQFtvfPqTungyUjoN5xA5f+02IUBnU/REFaNCRxYXiExzEbitplMp
	TZEiaSB55WbSp7K93LN+8TVu7H8plbExRVh0ed5OUg4+AXxO1Vwjj+T+FcLXsTwV+cxXNcsSu7G
	4u7gKCM0LVb+EwF44zdSutgsUSztWodIbUVsBDNs059fmCbkqrAnUxoVy+aRE6pH3ZgZSceAmGC
	EoBthuHKYbNDPhragPetu8N/ls3XgJ4ugihP5gWfPRJlnCmL/PHa2MazWl53o1qYcHStjm7zfOK
	bAsPseziihZS6t5hZztKGxDF7WPPqr3QdR8kZmvieNZNuo/E4mlmhWYhXWZGd37IxBMXyuWp6/+
	uCSLhuNCBwqDFB3+brAQ3lcKajHpZIbu6F4SLeCoTpnLcT9N6vxgVqLc97gp2erOLf8jglVBhpe
	e5yjeT2ltp96sM+Fz473/5yuvL4tXrYhKeFO6Y1KENA4rcOdzwG2siiFkwjhLsIFO8FcAHLYKDZ
	H8Hwh5kSIe1H0NXvvpFAG6HfslGAyfEoQ0wXKJTDcdaUtVgXIkdJaIhy+6FH7/Q==
X-Received: by 2002:a05:600c:3e15:b0:4bd:c0f3:c07d with SMTP id 5b1f17b1804b1-4bdc0f3c2eemr34759115e9.6.1797834142414;
        Sun, 20 Dec 2026 22:22:22 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:22 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 1/3] nvme-pci: allocate the host memory buffer with NOIO in the reset work
Date: Mon, 21 Dec 2026 06:22:01 +0000
Message-ID: <20261221062203.33513-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

nvme_reset_work() runs with the namespace queues frozen. If
nvme_setup_host_mem() has to allocate the buffer there, it does so with
GFP_KERNEL, and reclaim may start I/O to the controller being reset,
which then waits for the reset work.

Today the buffer is kept over a reset, so this needs the allocation to
have failed earlier. The next patch frees the buffer on hibernation,
which makes the allocation happen on every thaw and restore.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    New in v2. Found by the Sashiko review of v1 2/2.
    Compile tested on linux-next; the 7.3.9 backport ran with patch 2 for
    29 hibernate + restore cycles, a new 64 MiB buffer each time.

 drivers/nvme/host/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb..353e1acd95d2 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -22,6 +22,7 @@
 #include <linux/nodemask.h>
 #include <linux/once.h>
 #include <linux/pci.h>
+#include <linux/sched/mm.h>
 #include <linux/suspend.h>
 #include <linux/t10-pi.h>
 #include <linux/types.h>
@@ -3646,6 +3647,7 @@ static void nvme_reset_work(struct work_struct *work)
 	struct nvme_dev *dev =
 		container_of(work, struct nvme_dev, ctrl.reset_work);
 	bool was_suspend = !!(dev->ctrl.ctrl_config & NVME_CC_SHN_NORMAL);
+	unsigned int noio_flag;
 	int result;
 
 	if (nvme_ctrl_state(&dev->ctrl) != NVME_CTRL_RESETTING) {
@@ -3692,7 +3694,13 @@ static void nvme_reset_work(struct work_struct *work)
 
 	nvme_dbbuf_dma_alloc(dev);
 
+	/*
+	 * The namespace queues are still frozen: reclaim must not start I/O
+	 * to this controller if the host memory buffer has to be allocated.
+	 */
+	noio_flag = memalloc_noio_save();
 	result = nvme_setup_host_mem(dev);
+	memalloc_noio_restore(noio_flag);
 	if (result < 0)
 		goto out;
 
-- 
2.43.0

