Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748904;
	b=gDHGaVazW2XAutfoT2JRxuU9ekBZoOj6/nI8zupWDyo3jPF31kUpA7aYSl175s5sMasC
	 tCPSS8Hf+zLvnShIwpWufPSc3osuxQVkkX4Kctdl5kAEYmdDFgwmw8XCxmmaG9Vb9U0bW
	 nEUL5+LkikSa63NFT7lydMrbg9tUTAi6coTFnxhV4rSCNy8NEGuElg4d4RikDrr1H2wjW
	 dxWBoI7EC1ylB3U257njRpY8zXcKS2eHh9PJH5Vyk46GmTeoQNgm6zfobRRKKmpJM0cGE
	 wXw/shZGiV1be8h4jjDFFWoJTefJxGifcJmDHyihSNZc8VqbCoa4FK7viS7HC3k1Pyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
	b=xrAX5wAW5vsyijf+jOMX4QWvAQR5zLghYyLqJp7XrEJPYE+ok3VjMQdnfo2egfSdSXYl
	 pnYDBeTwMVE1xvtUXyAuXxeaUdhjcsnEbfA9Yn2oxT8zI1jXK2toSB9LHp3UAU1+YDkjm
	 S9CXZMUK+LkMQWJCZ2JN5tqxSq402FOMgCC/U16JTK+1H0cq0fdSUDvOquDFIz1INBrxs
	 i2coY9Kq5TytOp4FJN2QLMmtSq2uBxEi2CJ42Skra2WANeebqf1bAgL1jE76fs9VS+wYZ
	 OLCFM/GLHJahgpdezr7TxbENpec7gSRTvu2/cTJyEPQqsAhDIaW8PFbVVWnDo0LqvXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buoidEdJ;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3014B606A325
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 06:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3014B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buoidEdJ
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f066274caeso18371445ad.2
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 22:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797748903; x=1798353703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
        b=buoidEdJ2+iSqJCMuYWsmv5rSwOnU1Qj8QeDPBvjO+rk9VVH6cwthgjtLkTxk5T1lA
         03TfN/PZmyiXsVPPDet9+Ip3ZyW+tOReACgEOYadfLRS8kocLH62VV4UUeceWMegrN8X
         ILV2p3gO8+xXMRiS7tnC/CGkkdvnh+1SyoeflYdtPgCuqkt/MDplnrUHemZouUzr/7P3
         klquvSCmTV9DtL7G+GihUn4oQQMCB+GzlQ4ileDrD2f/CcfQOT8wzbnC/sQa71cOTis5
         GZEBIlGa21mIC/ECNepPbd3bVYBon7LIRSMuRGfhS+SdfFLVDg3LgNh989elljoRj29S
         IpMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797748903; x=1798353703;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
        b=V2c/mQ10bWQcqig2cvwaxCxqcjkYYlvNJiKXUjqu1gjfiZzxHLve1jS3CITYAQ7J4e
         3/4TNFA3RSP7WjWwvRJ8ywt50DRYcdxvybBy+nL7T8CNMX5yA9jlT/Mp5C3wjtHOMt7n
         Op2uAkND1jb41x9ZdLHHYhV9tl0l/dzhAAiKXRK7IWgoWhsN14n5TGwm/I8TcS0yb5fV
         D+1rXCSrDLUiPxSZlv/Bdvuiu/zMp7q9xcgp1iB14nihfjhZDUs/3iMK51m4Itd5V9oW
         k4VKz8tWF81TB38bRnM3yCAOBV7HalowrIFJxHd61tWYvYBxjJrHSs7A0+j6LQl1VuiP
         xbyQ==
X-Forwarded-Encrypted: i=1; AL+hErF7oWUXhsr7SME36ZGBJ7iXhAVLaMAY1q5myiVpmDBL3RceslkhBdTVs1inwS2rNGt//40hHJCZwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEP+gFZ0TCciy+MktIN/ZwSMnX2xPBLAI22oQvR+/QQxiZTdB3T
	ASqIAEqh/uFEYCxABYvV2yUCRVMnLzHTQnvCDGszupPtAZJj55V23Dra
X-Gm-Gg: AZFdTZdN5U+ev9wwwhvKorjYU5EvZRIyEAQtzv8qJn5nFVxdn9GLR6aaS60AEQ5EmGG
	Th0ux8E+O0LpqfadPc7CkdfFJRvv8IOu2AHEHJHYcBZiMFc1Q6Xt1EG44TuM+DJwwXtu2ddTPkV
	ivmG4vBHJzBVvLeXXaqKaVRqfN+Wh/5n+cdrCh1V5QfS+m4DIDaadSAfE4RDLWlgiVS/RfUgUzy
	D0LFrp0ZOQgcfiLMZ7ahePkBOjh60yRI2xfDfj2E0W0fTnrvFVSqBcoLJHh882TIAUzWisEqA3B
	DbHWwwfG5uyJHJyHjat4Kxx32bdqWg5rWVQPYNZlHSYc+U0i6POPtp9LERf6EpipZsMHmtOhlgE
	4Wv98w4tCFt8SZEWul3nGTKjypPf2pkX1pMn6QE0QZUpPreR9t41CR9qcoBuoxEdNuPEJARRZH9
	xEjAbQm8ES0GnOEhwCowDTb7T4LnnbNQGZ+ifaC4Ky7ER80iuRxEv7MBGYI6mYEWZdZ2r21Eqly
	NgtJC3BDwFcx6nZJNllqWguriWhcFRDq2O3bTwyJmj92xAR3grJ4/yPBSG/A4h3vTuq7SEw1Y9o
	EF2sBp11VWb2e3rE2tACwYNpPXkfvDvx6d1pI4WHgHKJrfClmDjYK5GvUulHMX37ViASQRt5AJw
	pGk/XZlkq++gQR18uhN/N9gw=
X-Received: by 2002:a17:903:2983:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f58f947332mr27433505ad.8.1797748903518;
        Sat, 19 Dec 2026 22:41:43 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([103.74.125.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm21584505ad.73.2026.12.19.22.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:41:41 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/swap: skip swap areas without a block device for hibernation
Date: Sun, 20 Dec 2026 14:41:06 +0800
Message-ID: <20261220064108.9457-1-wujianyue000@gmail.com>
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

Attempting to hibernate a system with an active swapfile on a network
filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
dereference.

Network-backed swapfiles have no underlying block device, so
claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
__find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
kernel, automatic hibernation crashes in find_first_swap() and
SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
the NFS swapfile precedes a valid block swap device:

  BUG: kernel NULL pointer dereference, address: 0000000000000034
  RIP: 0010:find_first_swap+0x64/0x80

  BUG: kernel NULL pointer dereference, address: 0000000000000034
  RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70

Skip active swap areas with sis->bdev == NULL in both lookup helpers.
Regular swapfiles on block-backed filesystems remain eligible because
their sis->bdev is non-NULL.

Verified with an in-kernel loopback NFSv4 swapfile:
- NFS swapfile only: automatic test_resume returns -ENODEV without oops.
- NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
  /dev/vda, and automatic test_resume skips the NFS swapfile and completes
  snapshot write and restore on /dev/vda.

Fixes: 21bd900572f3 ("mm: split swap_type_of")
Cc: stable@vger.kernel.org
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 mm/swapfile.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 697ee88f7010..b3dfe68d81f7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2308,7 +2308,7 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
 			continue;
 
 		if (device == sis->bdev->bd_dev) {
@@ -2495,7 +2495,7 @@ int find_first_swap(dev_t *device)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
 			continue;
 		*device = sis->bdev->bd_dev;
 		spin_unlock(&swap_lock);
-- 
2.43.0
