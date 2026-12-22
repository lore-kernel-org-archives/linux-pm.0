Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941517;
	b=WgX95oF8vEcMGVq7KE7/tZ0n02DoNVdB3Ky+gBWJlPBE58mMqI3es4O2WNqmyp9kYgE6
	 rA0eRI9vcFdDg3zq+AZF89S5465FCjemYKvc7rW4sA2Tx+dxKa5AqlFoC5BmgTRBJKjcP
	 FhCmCXA0fGlQJnbfdB7XeMvkiU2m1QRjvcxLOj5JyYpPsIP4usQfv2Ebe8s5vYM9qOB5n
	 nxF0rzfVAGbhdQpxQRxzktfVbKyO+k5WEbBFQEqONXxVjCLeMyewJcBE/HlK2XFAniQ5/
	 01rf3fl9Gd6NA4vHcIy+YrVeoajBw8FV/cZ+7bgstEUxXyCuwHXF/fptIqVFczc8CFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
	b=tlaaF9N5WLNq7xx913r3GGlzc/DcebEAKQpm/MIbyDj89Yg0FHfU12AaNl7dNrNv4nZn
	 a7x6dJyxD1OK6JXyaK9KwWZ3op0POIFFn3dSUvYncYhoZ1GFAXwN5NwXiLVhp+lAcuq+7
	 JqqcXNV+WlFopb768M9nwOCvy/aSsHHMIYvB3PVZlMywfVqtu+XiHD/ug24u1MB/5uEqv
	 llttY6b59Z0Vi2MGZ1ypKt5V4dJ9amPu/nJObuXxfH7l21gB0eH/PZYjUQF3RYzQ5BMSZ
	 4DHFCCkNQvOTFOKd6OEHyH1ir+d3Z475nSVkuI8EDlmOT1/PyocUyGu1kcPdFc1j5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5LakoMn;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10474606A334
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 12:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10474606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5LakoMn
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso493691b3a.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 04:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941515; x=1798546315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
        b=o5LakoMn+w8eCDcLE0Ldhv0WsMsK9rV7/8EYUwF7ZlT8LmToFz421f3XOzPsK/ZaCR
         UeFNSHSj7XIUKFfJXrIJH7lmOYbf7SLLoBbr9ZwR/Se4MPBmXBJjGu4lyQENBTcMnG8Y
         KFiwrjdyuoH+sHYHQr+Gru4a759Zkl3ElXPRRjY55Xj7nPlRiim+mrIzPSnZk/12+aDa
         c1bHw19VmbkFeB2iFFNwwnIGGjkOOOKThyNqlqjzDvlbEMhw0afDaqPlTsiP7NJl6LT8
         QqrF65NLxGi78oBv+6ZwvifyKqMkC/pQ7jFVQ/yeoiaEQKHt5MwC40co+xcFY70ImTW5
         xNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941515; x=1798546315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
        b=MmvHZWzGvT/vySjeDVAMI4Hd6hZpMXVBZU5MwpnpmL+k+q5+MROOflWe2FZIhg6nUc
         OA9UjNU/0gwUISk2qMd2eH23ssSWkbDbzKsVruN+Sq7hfuyYcR9+nuAeEqctI68rHAN7
         SMcsNFz0paehG2/U5uPu5xrFredc+5Lhs+13Q1mxsObNdNI4g8PlxLt0q5dg+TZR0LeS
         E/4PILg/XZOsiJUt5KtrcwkLhJxjykvrhNaqNuvq0KeTEEeVFRsMhosZQHLiPzRU8cZ/
         BISz5WXDxEYoXiOhZlDsXiopTby8gKotlgN7IV3gdYJyIDs8/CUwhhzDFOgC6F5HkxSE
         Xe6Q==
X-Forwarded-Encrypted: i=1; AL+hErHQwjFfoIULDkAUVzrWJ7sLz7BmfpoiCq4Bugv1mwADA2qIKu7tH+bRF9q5B/XuD1YxqH3epTVX5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHh0clLUp/7dXefyTjt0RkcQbIPAC3OfxpyqByNgOrwDoKoDj07
	ATwON827hCxBYu4bUBv0RITEiMV3TMuWc1YXNx50tx0MbPA4v40BDXI4
X-Gm-Gg: AZFdTZf80s3LtzAQZ1VaU7BNuQshFAO9MI5w5Hpl2Sp6mK22hUPAsJI98olrGD1PESp
	wI0L3B1EyVYWGuxS+Llt0/sjYWM1Y/cYqOjZWMyiqHGJ9mc2rU7+mj9MxJV4MDF6j/eXJx09rPO
	s+zmfBsZaFg9ObDgsDNzTuBPJy3R8mJUw1/2JfUpzQNgGQUhZhoedsGAFRyACBPwvsHT1ttVyi7
	tWA6OeVdEGe+AMrzqf7M6sVuaDO5Itd7Iym+7YQbtJ8Nbya56b/adQgJx6ByuthrWNFaKsviABe
	ntfQhJS5EYUMD8iEkAdv1/FdUhIgROcm27iRNZP5GKCDqKcUIlbWPMQcA40PwtCu+MrRj1dcpI7
	8t4q0PKdS0owyyj6O0KlRWWUEYA2vjB0BIOEbPQ4zXPfp5gpD6ASXRYpoiD2zwEuBN4x4xg2Rgo
	0OA1iH03223Pj5BTqsdhjGpbGuxadTF0dBVjmA6sBCPxBaULUgT15eG6TMcDOwMpIqrlzlDpqzx
	XijHI3/cx5iEE2UgqOZtfyF0pbmyVXOoaLGOdkehEU+p9S+zSlINlOcJL0VSD9xGe1AKQRk78Y5
	1phbUsDFDj8VK3z+l88Rr5Gb6BXvbXsDgwD2R2RNe+bJQSppcboPtduN7Dx4UVzcX7QxcnyfRDq
	WPxWfHi01+UydvJr3ayyZ
X-Received: by 2002:a05:6a00:4f89:b0:8e3:1dbe:2bc0 with SMTP id d2e1a72fcca58-8f274c6bd15mr1662521b3a.19.1797941515170;
        Tue, 22 Dec 2026 04:11:55 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:11:54 -0800 (PST)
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
Subject: [RFC PATCH 0/2] block, mm/swap: skip non-persistent block devices for hibernation
Date: Tue, 22 Dec 2026 20:11:44 +0800
Message-ID: <20261222121146.209419-1-wujianyue000@gmail.com>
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

This RFC series prevents hibernation from selecting non-persistent
block devices such as zram and brd as the hibernation image target. It
is based on akpm/mm-new (14b95caa9960).

Currently, find_first_swap() and __find_hibernation_swap_type() accept
any active swap area with a non-NULL sis->bdev. If a RAM-backed block
device such as zram is active before a persistent swap device (or is the
only active swap device), hibernation writes the snapshot image into
RAM. The write can fail under memory pressure, or finish and lose the
image after power off.

- Patch 1 adds BLK_FEAT_NON_PERSISTENT and bdev_non_persistent() in the
  block layer, inherits it across stacked devices, and sets it on zram,
  brd, and null_blk.
- Patch 2 skips bdev_non_persistent() swap areas in find_first_swap()
  and __find_hibernation_swap_type(). Active zram swap devices remain
  usable as normal swap while hibernation targets a persistent swap
  device.

Tested in QEMU with zram, brd, and virtio-blk (/dev/vda):
- zram only: automatic test_resume and SNAPSHOT_SET_SWAP_AREA both fail
  cleanly with -ENODEV.
- zram before /dev/vda: automatic test_resume skips zram0 (zram0 mm_stat
  unchanged) and writes/restores the image on /dev/vda.
- zram before /dev/vda: SNAPSHOT_SET_SWAP_AREA on /dev/vda succeeds.
- brd (/dev/ram0) only: automatic test_resume fails cleanly with
  -ENODEV.

Feedback is especially welcome on:
1. Whether BLK_FEAT_NON_PERSISTENT is the right block-layer abstraction
   for devices that lose data across power loss.
2. Whether explicit resume=/SNAPSHOT_SET_SWAP_AREA selection should also
   reject non-persistent devices, or only automatic find_first_swap()
   should skip them (e.g., for test_resume).

Jianyue Wu (2):
  block: add BLK_FEAT_NON_PERSISTENT feature flag
  mm/swap: skip non-persistent block devices for hibernation

 drivers/block/brd.c           |  3 ++-
 drivers/block/null_blk/main.c |  1 +
 drivers/block/zram/zram_drv.c |  3 ++-
 include/linux/blkdev.h        | 10 +++++++++-
 mm/swapfile.c                 |  6 ++++--
 5 files changed, 18 insertions(+), 5 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.43.0

