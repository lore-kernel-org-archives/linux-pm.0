Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941521;
	b=2NW+soKJyhF9zjAPNncmVpJ3hBfq1Jr0E3pZHENqofd0jnOFX6afZzFX/yPgcOP2M5zY
	 AnNwP6gtW1JEAv3tGOjTSyxRWs6frJsa/9tW6p+zJsOgX0PCmYD3Glnz9Pi1c+X+SRgOS
	 4XT0FBhUvqSVqtCp4wqgpxUI3Dz6XGQsx7wACqinKXxTdDhR3i6JcHRmPNxfbjz4au4gE
	 cXynv9/cJkf2MXbmGO0+LCGFY3xQhyBevG6gy8ypb1AS3BhqkAh68U8cVE9vxvmdKe+MD
	 opZ5qI2hETrqbgUm2RRFwFkM9X9S3Wq2v1Egzpw2XoJY6xLgQSmk6N06cnM+mOF482g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
	b=LLmW2TTj1zGENUB+8adaH6qqBPoPVBrUzxDzJONSnfPcD3m9dqBNvgCH/WJNp05R4SXA
	 3r5Be0EusyP6idc8P3m/MIU8WtTBwpeSchEDm4Oe5iJRdxF8fjbm/sCharVu2QmMmfj0y
	 hsgl3TZKHZPhQRoRcBKG2GZJ6LcN+0GU1jQ/DB2IArM4fRGDArktaEhfPFqkFCf/QBJJn
	 lFaIuvajyVDOfeYs0f/3usSMVvfY7v0Q6jr58o2FmWdXdjsvJ9pdMuqT5zq3Hcf8J8LSE
	 fNkqVguqgjPBuO6G9DGvL1oiYlRfQ6pl+rLoGbDaaZ38qEjfcuRR7cojo5oiEzcKRVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6qtj6m;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF34606A339
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 12:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF34606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6qtj6m
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so368166b3a.2
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 04:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941520; x=1798546320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
        b=NP6qtj6md1f5aOoSfr8NLRT1QKKPwlK8LFaGLU7l8+jA7McTuo4SM/C4FtKyUetMiF
         MOY0LdvnJlw1zawCa97/PS5GJGUkplTwKMX0/XVYqvmLPNbNw+ThkCVqepdACu4axrG7
         IIM4ZUBPgqVe7dZpz9wKtPmW1dyECjG7h+Z5RZD8CPqkdui2fbQrh0B7p/T0tCPilCG9
         wOuEaXOPUAeRuenRucLYauBG28lLTe1g19N8NGsdbxjZ9Cxswb4eLc9TBeYk9LsLSZ5X
         QurMyHvuh3bNusjuD1EpjRlsAbc0DCSMd6BqBpgsT7pf9GEXX8rPNwpcy2hLjr24slR0
         Gf1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941520; x=1798546320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
        b=PtMAZzQzbl4kN0t+ouADAuR6vfKmMVvQWtMmdxE9hAvASR0oijsl26aT9ISOCOPYAU
         gcFMuBpPaB6unEcp/AbluCGSGQNtTT19LjIbKCwJuqwyN/sZa7OcKbH3jyYXPnktW2ap
         zXpXfxKJZrw5tfIJNJZ8NxEi1olNEx4K4e4JH2eDEROaGf8CQsic4zq4B/24zsZO1lFO
         s+FISXkRYhDu7CSQb+PBnnXHcGVozCFXc/clRt+PEaldXHbqK2fhEVl+Qmb9uk3LgsK2
         snADhEPW69CIMJqVTSC1rwmWJmxw8OIoNASfBJ6dACXkeYwqP/FKgH3+AYWcr8SHekIo
         xjQg==
X-Forwarded-Encrypted: i=1; AL+hErFo3s2JusyD+G+aXR2hpgejClZWuEJNFbxzwyRU2D8QyF3bCK5dOzFhOhary8Z4RxhAUmRSVc2Qow==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMoZM3H91SVzM0HjA32GH/hKy130gnPHMFWXq+4Ki9UgPGmlZr
	px5uG1YRS6KiT+wNPOOD6UawQbtwrlpd1UCuuacFTw4NeqZBARs7oAF3
X-Gm-Gg: AZFdTZc+1lb/XAj884Rsrwr+Zfml0E5vhEqHalKieoFCeGD3502+4gPxRSczsvruOHj
	AhpZBVp9TM58e/XZQkHMNgEdw763TWW/0HbyrNCAK2O15F0vHPQR1P9AelIc8ZCHvPCugrgtY1F
	YuDgGCe5sW3WmFHhddCd1dSzb1g+rWwCdcUF6xbGqIvMhY566o/62yV2YrWNVd62D1mYXZsxzv2
	V5U6jt3zKSSSGWCa5hTpicGn7WCaTt1L/6LgV5gXVJFw38F5SI9PE2fgb9anFmHXMLNuixy4Oq/
	uQfymXtDty1DK8b1EpdN0ryYc/n0m3ZtLVT+Cverta+qBYo/ILhpAJrYqRJCGasMcdBtPu/UkEn
	n01yp0nzJAqCdrynD9yAiHD/vIqqi7YIb+iMbO+2K65lndbv75YWgWHKJ8js8WIdbleuWLiVDqe
	hRUsW4451UOCaYlnJywzvB0AI8w8aeHiY/taOwEqJRbi7JNTC46DwsPi/1eMH2obctTYqaCDlUd
	EHYBuf53D3gGZ0l+MunLzt2Hfqa0+XtcIyXgx+pZJpTePIa/U6vV+nzKpsgr8tYd6HKr900fGzb
	dGuSyVIMEdbvjo/5XscAPZagIsrfmtSV1HF84hQj5GFKZQ5V+Zb+irJJfdTzYuEvaNLb0iN/U+X
	Y1hZenvoGz6OsKvd4mfso
X-Received: by 2002:a05:6a00:408e:b0:8ef:5962:8c4e with SMTP id d2e1a72fcca58-8f2749f6572mr1474913b3a.0.1797941519828;
        Tue, 22 Dec 2026 04:11:59 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:11:59 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] block: add BLK_FEAT_NON_PERSISTENT feature flag
Date: Tue, 22 Dec 2026 20:11:45 +0800
Message-ID: <20261222121146.209419-2-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222121146.209419-1-wujianyue000@gmail.com>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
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

Block subsystems such as hibernation need to distinguish block devices
whose backing storage does not survive power loss from persistent
devices. BLK_FEAT_SYNCHRONOUS cannot be reused for this purpose because
persistent NVDIMM devices such as pmem and btt also set it.

Add BLK_FEAT_NON_PERSISTENT to queue_limits.features and a
bdev_non_persistent() helper to identify block devices whose data is
lost across power loss. Include it in BLK_FEAT_INHERIT_MASK so stacked
devices such as dm-crypt on top of a non-persistent device inherit the
property.

Set BLK_FEAT_NON_PERSISTENT on the RAM-backed and virtual drivers zram,
brd, and null_blk.

Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 drivers/block/brd.c           |  3 ++-
 drivers/block/null_blk/main.c |  1 +
 drivers/block/zram/zram_drv.c |  3 ++-
 include/linux/blkdev.h        | 10 +++++++++-
 4 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/block/brd.c b/drivers/block/brd.c
index 00cc8122068f..92b6b14f3486 100644
--- a/drivers/block/brd.c
+++ b/drivers/block/brd.c
@@ -310,7 +310,8 @@ static int brd_alloc(int i)
 		.max_discard_segments	= 1,
 		.discard_granularity	= PAGE_SIZE,
 		.features		= BLK_FEAT_SYNCHRONOUS |
-					  BLK_FEAT_NOWAIT,
+					  BLK_FEAT_NOWAIT |
+					  BLK_FEAT_NON_PERSISTENT,
 	};
 
 	brd = brd_find_or_alloc_device(i);
diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..725303c84abd 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1968,6 +1968,7 @@ static int null_add_dev(struct nullb_device *dev)
 		.physical_block_size	= dev->blocksize,
 		.max_hw_sectors		= dev->max_sectors,
 		.dma_alignment		= 1,
+		.features		= BLK_FEAT_NON_PERSISTENT,
 	};
 
 	struct nullb *nullb;
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6e1d25f51da6..b2c8bf80e445 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -3137,7 +3137,8 @@ static int zram_add(void)
 		.max_write_zeroes_sectors	= UINT_MAX,
 #endif
 		.features			= BLK_FEAT_STABLE_WRITES |
-						  BLK_FEAT_SYNCHRONOUS,
+						  BLK_FEAT_SYNCHRONOUS |
+						  BLK_FEAT_NON_PERSISTENT,
 	};
 	struct zram *zram;
 	int ret, device_id, cpu;
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..2d9388679e1d 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -360,13 +360,16 @@ typedef unsigned int __bitwise blk_features_t;
 #define BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE \
 	((__force blk_features_t)(1u << 15))
 
+/* device does not retain data across power loss */
+#define BLK_FEAT_NON_PERSISTENT		((__force blk_features_t)(1u << 16))
+
 /*
  * Flags automatically inherited when stacking limits.
  */
 #define BLK_FEAT_INHERIT_MASK \
 	(BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA | BLK_FEAT_ROTATIONAL | \
 	 BLK_FEAT_STABLE_WRITES | BLK_FEAT_ZONED | \
-	 BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE)
+	 BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE | BLK_FEAT_NON_PERSISTENT)
 
 /* internal flags in queue_limits.flags */
 typedef unsigned int __bitwise blk_flags_t;
@@ -1400,6 +1403,11 @@ static inline bool bdev_synchronous(struct block_device *bdev)
 	return bdev->bd_disk->queue->limits.features & BLK_FEAT_SYNCHRONOUS;
 }
 
+static inline bool bdev_non_persistent(struct block_device *bdev)
+{
+	return bdev->bd_disk->queue->limits.features & BLK_FEAT_NON_PERSISTENT;
+}
+
 static inline bool bdev_has_integrity_csum(struct block_device *bdev)
 {
 	struct queue_limits *lim = bdev_limits(bdev);
-- 
2.43.0

