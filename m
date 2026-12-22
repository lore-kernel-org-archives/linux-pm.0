Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941525;
	b=Zht/oba5Z85LoQJ+l3OEHtS6LENGM/Yc68XmjAtR7k7PloVIgE4Cmf7TVmMZ5zxl73Cg
	 ng78+xumnJGGj3/X6hIMDeHZCfiLofp2PoVvDs4azlao1YDjfHBYcRc0s1BKZjK8kfsWp
	 YLlsL64iljQzIvPNpiZcjF3LrTDC5NMwPIJFcEO8yZZMQ75b3X2W4E3/XSvezBZjVHQHk
	 WzQPwBrn3B14rH/LERu7/yPeyUcRN6iMV2gly11uB+O5kumwaGPNQHEiNMc/WB3yBd1Mc
	 kjVXdf0uyN/IvjxAVE3CnBV3jpCT/WPW6R6oGjGu9C16mm7DZ7vmisAziCflfEvKuPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
	b=NmjZTTgbF7YYahGB59MNNR2LQ346fVavHzEUIUtcx7NQTy/+HUnc0Crg39PwCGqiQn/p
	 yd7nWrfJGLZ3+//6SMzEy/a5IApoLvAKs4BWKodjLV81s3z+Pi5qMUNx7EBo+bIFU7Je1
	 E7kfKNuTNmgIPfLIWL5ihAo9TM+qI0fzHMkUKvjCTjLjAXNl2OXk0KgifvY5F95rfHzYb
	 9HN7MdV7MtFNSTwJN7WRMnZWf69AfFDzedk6+iB92I6ZFhNZgHZVWAnFVIIW+TXlYWZVC
	 3VHfD4EF10YrT3TLzV+B5g2/t044QGw5Cl8U0Y0xMtMvjiISlIKzrYD8DGYiHnwWD2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVqjoRZE;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F189606A333
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 12:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F189606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVqjoRZE
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so331705b3a.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 04:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941524; x=1798546324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
        b=SVqjoRZEiGuc39ke1vSae3oqi9z7rZ/WdnKEjUDJ3e4ENqonX+oTA7eISH71WTm4n9
         uGHryd/1DF16WcvvGLMbykxiX2rGcNE1OX7IJZXSjsybj5JW004zbHk4GQ9aCuAJKepy
         z+oV/J3aZjUTjnt5LevFwbqCs6KPrp/a7+mH5rJy2tfiXra7utnumCMVUhW7w5YFxpZB
         JU3PjfWFOw1qAuj0wofWnw5CZaSXHqQ9V/FbZnDa4TqNTN3FwMFVrQmiVlw7IClStRu5
         6dH9ufzxPyrlBvx9J1Ef0xKJJ72hkbUm/lXgi14zHttdQGcEmbtWp2n6KR3QGjiqsgtZ
         XEbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941524; x=1798546324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
        b=ZRZSIUrSdCsC8gqnotBIVml9YpLf6h7RlmupjkimXmrpzSjwlF2n1qd54g+W53n2HZ
         o1m0HiIkzvls3u4EYwcjPzA+vSUwpeNJwxXky5YqYsFyb9jJgX1B1WaT2sycXaSeCJdn
         6FovZ/v+RgTJsjf0NtEMQey251gSRMgctVbPADYtl/u2eQa7+aWLYh+mRKqOGmoggJlq
         BsFx3zEL8Fgc/SRjBqt71pYkU5NjtaWqsT3ifnd+T9lQkWh4vZNVoPzuUop6DOeOeiRk
         NlEbAUNyp5y4AqUqEzPsCnF34qWy/h216Hu5D8iOxDWEkfxn8DqitA3A94C/W9E00VyJ
         JRYA==
X-Forwarded-Encrypted: i=1; AL+hErE0M8gzVqYMB71CJFJuNehZCgdhDUdzgilulGCcIHdYsZqk1vOghdJmY/u6rD255pUGlTRTUOqr3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEH9y/XjMo5tq3WNcfL/0oK27120LpxfpfYmmEXPbFhjzQlSpBf
	Jgi+KFu7+VfoqNE/Ybb+HXfpXO7xbfvGkNsJSL+fL4mg19DYwPeTVDRGVOlwHPu+
X-Gm-Gg: AZFdTZfAqaxMN0PaRzUvasOIqZRXpwntKH8tjBODReINmQQTDgBjt9miNiwsFjrbNWa
	W91XGaNW7HvM7xPor/sj60NTG2rgmvI8/S2zQQwBOjhaxUPEZAK7R6KDTPWfTG5M/kEU+jR6Ahn
	h6yfHzHa+TVymYqgyDRD3MvHobVrLz+ROTjmE2cqsH08JdjE0KVy6e1D8FAe5QwxHV+adoOhTQf
	mC0Mdjqn6VQySo++1l1irPTsFGrwd/29asVnQhiG9T0a9sF9cagJnkOwsnxYwnB46AkH3d/ghay
	KYVyN62VG02t8Xm9W+B6nWlY9sphyDFSjjoplrleZ+Af+WozomOB65U8WbuIOOSlkbKyrlfwYW0
	UWTP9AMjIQDLF/WH3TOYkzLg3eD1IRTnJrg9Qkl1AJdmNdWsx0V/aYOem6+UiovemrDrr26t4M0
	pMVFsnXwulo1rvPHJC0/xr/E7jYytIFtDnCJx4TvWYxCoa9Ju0iIZcGKmL63X8++lfHEAsFQOWD
	4yMteEAQgBbZrOmDMeUypl9xCoTYXi+3idpd/AzHzH8zluLk2DiDNZvZn/+9VZlgdemnmHwPJaX
	+dxQadVoH8NPVv9uaxGpYgSKvjvWx/mNkBKtdnAXIdXhGmlgWMzg+sRXH7ziEK4lI1aR8wpEcZb
	SoqCB9LUaTRkHdMVRe+9A
X-Received: by 2002:a05:6a00:99e:b0:8e4:c8c5:df06 with SMTP id d2e1a72fcca58-8f274d8acc2mr1734006b3a.43.1797941524422;
        Tue, 22 Dec 2026 04:12:04 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:12:03 -0800 (PST)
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
Subject: [RFC PATCH 2/2] mm/swap: skip non-persistent block devices for hibernation
Date: Tue, 22 Dec 2026 20:11:46 +0800
Message-ID: <20261222121146.209419-3-wujianyue000@gmail.com>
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

RAM-backed block devices such as zram and brd provide a valid
struct block_device, so hibernation currently treats them as eligible
swap targets.

If a non-persistent swap device is selected automatically when resume=
is not set, or selected explicitly through resume= or
SNAPSHOT_SET_SWAP_AREA, hibernation writes the snapshot image into RAM.
The write can fail under memory pressure, or appear to succeed and power
off while losing the image on power loss.

Skip swap areas backed by bdev_non_persistent() devices in
find_first_swap() and __find_hibernation_swap_type(). Active
non-persistent swap devices such as zram remain usable as normal swap
while the hibernation image is written to a persistent block swap
device.

Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 mm/swapfile.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 29a53951b628..0cf40c6bae93 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2300,7 +2300,8 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) ||
+		    (sis->bdev && bdev_non_persistent(sis->bdev)))
 			continue;
 
 		if (device == sis->bdev->bd_dev) {
@@ -2487,7 +2488,8 @@ int find_first_swap(dev_t *device)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) ||
+		    (sis->bdev && bdev_non_persistent(sis->bdev)))
 			continue;
 		*device = sis->bdev->bd_dev;
 		spin_unlock(&swap_lock);
-- 
2.43.0

