Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976539;
	b=xj7rrs+L11X/kfkZvlCJ1tSzxT5w5qQ3100Hu473CVNcA8oVu6SvqI4uA5CrF1dnHyaw
	 Ik0lBEpcYxb8QaYeJEY6EUpCqCF7mVa+pwyOB4Z9vrkL0sn5bqlIuRRUkyEjjPKDr9u01
	 4ET/ve5IEILOqNlI2ygY+5hXEyWpgiPMLan/QrJ80fWJ1XDptBsvVW9GGJ3OYkl6PB6nG
	 dn1Z5BEb/lZLQzXbnSlpQtAADVjBuW7G4aZeVlEbVYK4fJGJjo8p7fWF7fqgumaGNKJ2a
	 Z5gRMnINecsIORIvuocaO1Mm55sycGvHJs5NKPKyBfkBy0htB1lH/ke5vH1gSB1P2UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
	b=q7XWN1xZK6MhY/3Mq/ApnmDILUsIixuFGVeSTPsEcidPzCGOO9pSgF+ZAnIzqCvZPzvt
	 CCzAw3km3ROUIY6v6fTw4LBRb7UNdilTw64FXu7WYB7WG+8uXgAtyKPKsdauwHZApO5qX
	 fwDxFhWDau6PVlfhPHx8zA/oit+WNWNs4TDMAFTDZGtgGJ4cJVfwH6W+lGwVIy7oe7cvr
	 BEtm0IfQ6s/JRqwvLMa8zdGnqLcsqW3/m+Sa8Bx3y0OXPdYmUW+l54Fpb2sy+nV9bRzYs
	 3fdnevM+XXEj5NKymxbejkpzIb0r8Bp/UJMa7ui15B2e+t4Qqfd51Yxo6aE9tVC3aLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGWqYr5n;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD37606A333
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 21:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD37606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGWqYr5n
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ee4098b973so771132f8f.2
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 13:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976537; x=1798581337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
        b=VGWqYr5nzr2ogNSuNxBPztowiTPFPPF8nCSbc87GleKCm6v6bx4QwY6cWwLxanM3ow
         VkK2aKugQq0NTyuTu+XVfa1rl75dCD0UIr5iuch3PFcgoSlSgFQr6EsS1K7MQB818mar
         GurH/HTZU1kJGlk5xdZlNRWyX6kDpAFCAQ4S6ijD/MtSC6yhPAGASg77xQn63Hfg3Pey
         kcv1jWHvWvo/WsnW6SQC+dMhoogXtG++O1HTRTP63H5CiBxrbIW2SNDvr6SyyM3qaK4a
         CF4SIULjRFJdFTagjxw4J+tAm/nf7eK/V/Olop1qG6ZlubRifWGHRsSTtWSnV1fIWWlk
         EBJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976537; x=1798581337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
        b=EtV01X+xRChvV2DXrSMZ1pU8ymCIVzN9vWnWZEJBg2XITxu481QrP5DFAsNsd30dBB
         AegNHS+gxMWTgXWoAm9e8nSvKcLsmU07j9hrkni6dFVi50ufhMXA4tFRSc2HB7FS4imj
         DEH3yE+iJNybrI8N6bdA7zJea+vvjpa0jm8utPU3OkclYLwQTQH7a0l4kZW0eKYPe1UP
         miRErB5tYAN6FGqmUrOFHzInrX4TBs/+6/aX2X3afdJSOgOY3sUGpTJhkCDDTjGLDUc6
         osRFKJI2/Y9imtO3C+YNkekUPfK9b/08O/rKhXUSAUzlnHKiKKgROByDvplR3xVjqe/p
         dwRA==
X-Forwarded-Encrypted: i=1; AL+hErEVywPtYmBZJ8Pr291nrPxoOt+4S3KaIHd3svofjW9tllMm/izrRGq2Ma6cfTtoPAXKTSQZRCHbqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5+0xAvlP1WcjFjXfveVW184vK2sUtjtWtf5KaOCS53pCP48QY
	B/5HFXMa/I1BgcKXXjPr3RRY59RHvmkixheqIfKAgL+KRbQ0pKHeT+Q=
X-Gm-Gg: AZFdTZfKov5HLXsreZSd0oZnc6K/Q/PdOaqa4pCYdkXuHKJPI0RTc5VWZRniOi4pDU5
	o3xPVJKUfkGNKzWvC1E7q3tMfk8E02uH2B3ZkUDl7nQchEPhSii34tFObb3StjLKQBFvsGbgJko
	WD6TTEPyDtuQoc5Dyb96FsFy7lOkX64IjL3XLNxM9sON3hZM8ApnCRpUWt5q5GdVLcZycu6aFfN
	l4DnAOlxdN4m4rTFd6uwrgOkt3cDffH9yxSsuVAjv3JvIdkesHU92pwr+rkjx3GxIHjG/ETZkuN
	U2VW9Bz/CSFve1DnH0ok7/9CKGHQ9A1w804VRLvKmYjPj1ZPcM20jZ0niZB3nNpnVRVWgMCFAIb
	cXIGB0OUNbaTdadqYpCHiNbr6OHe5ok4uOq6HtW9JlTH2BJ01TofG4XonxCk+N4E/iFjjVBoJ+u
	lQM1jlRSCjNGU5K/jebv4XxjqItWCJqQkWyPAbugax14nw7SDHYb0hTpI8ngXEa7pPP2jbaiGX5
	gqSwH77MYoHHZ42QPusJ7/JucUH0AQqccOO7ztUnFiw+eAvu0BeeP5hR4ubYtXqfn1nKDZDyuqt
	YxhPdgTMpTreJ3cVNTBwgxxq5MAi/tdjUbysilQgfljRn/85MF9uSqVEii5+0k3qxkihjTtrq78
	YjnTn6nlvzCbttvxortMMw8efOQBTDh/TxlTCkzXe8Rzb8h6zMOO27eYKH/5Dg0nTbPjpDdqdFR
	Yqj2LhxRLkWta3Yt9yl6wBH4it/x/YjjU=
X-Received: by 2002:a05:6000:2003:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4f00dbfd842mr6776464f8f.18.1797976536979;
        Tue, 22 Dec 2026 13:55:36 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:beb0:f7f8:dfbd:609e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm5189479f8f.55.2026.12.22.13.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:36 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lukas Wunner <lukas@wunner.de>,
	Theo Andersen Carton <andersen.theo@gmail.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: skip the suspend state guard for a switcheroo-parked GPU
Date: Tue, 22 Dec 2026 22:55:29 +0100
Message-ID: <20261222215532.1231420-1-dnlbtz@gmail.com>
X-Mailer: git-send-email 2.43.0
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

amdgpu_pmops_suspend() refuses a suspend into another state than the
previous one. Since commit e6d737e50a16 ("drm/amd: Apply the suspend
state guard to dGPUs") it does so for every dGPU, also for one that
vga_switcheroo has powered off. On a MacBookPro14,3, with the Radeon Pro
560 switched off through apple-gmux and the panel on the Intel GPU, S3
fails after an s2idle in the same boot:

  amdgpu 0000:01:00.0: [drm] *ERROR* Unsupported suspend state 3
  amdgpu 0000:01:00.0: PM: pci_pm_suspend(): amdgpu_pmops_suspend [amdgpu] returns -22
  PM: Some devices failed to suspend, or early wake event detected

The guard is for a GPU whose S3 attempt failed: it does not come back
from an s2idle that follows. A parked GPU is neither suspended nor
resumed: amdgpu_device_prepare(), amdgpu_device_suspend() and
amdgpu_device_resume() return early on DRM_SWITCH_POWER_OFF, and so does
amdgpu_pmops_suspend_noirq() since commit eadb85cca111 ("drm/amdgpu:
skip the noirq suspend reset for a switcheroo-parked GPU").

Return early in amdgpu_pmops_suspend() too, before the guard. in_s0ix
and in_s3 stay clear, so amdgpu_pmops_resume() returns early as well.
last_suspend_state keeps its value: a GPU that is switched on again is
still guarded by the state it was last suspended for.

Tested on the MacBookPro14,3 with CachyOS's 7.4.0 and the Radeon
switched off: s2idle, S3, s2idle and S3 in one boot, all suspended and
resumed. Without the change the S3 after the first s2idle failed as
above.

Fixes: e6d737e50a16 ("drm/amd: Apply the suspend state guard to dGPUs")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
amdgpu_pmops_freeze() has the same gap: with the GPU switched off, its
reset fails with -EINVAL and the hibernation is aborted (seen on 7.3).
That is not part of this patch, I have not tested a fix for it yet.

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471fb..30d253caa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2665,6 +2665,13 @@ static int amdgpu_pmops_suspend(struct device *dev)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct amdgpu_device *adev = drm_to_adev(drm_dev);
 
+	/*
+	 * A GPU parked by vga_switcheroo is not suspended at all, so the
+	 * state guard below must not refuse the system suspend for it.
+	 */
+	if (drm_dev->switch_power_state == DRM_SWITCH_POWER_OFF)
+		return 0;
+
 #if IS_ENABLED(CONFIG_SUSPEND)
 	/*
 	 * Don't allow going deep first time followed by s2idle the next time.

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
