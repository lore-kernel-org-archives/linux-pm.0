Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577386;
	b=TZroSAknK9gkUJtfddUn0ATAy0KLeHKIfr2XTQwPjKlJeCKgg2qZC+ocmaYzi+mQoTQ6
	 ZyeiSga6KsML8vQxqEWUxHD8/pfJAcAU0UQVjxyWzGTdPztcHuPsyGyDFY2zWlqbtckET
	 mLHLIfdCepuKnYJla7uQA7XCKWDYFGmnIF0IzRj0oVgRSWCb8MqBLRsVNOCf04nmsTfzF
	 oHlS/8Hk1LC3TxAjG1RHudS4etiKySEYYzlzhLBDufBbYIqYDSLfhSMLDeiYhBJc2Tx00
	 KIQSvNQcvhuZO7uCEEWcRS7XXX/ZQNIfBfbX5GWldF+5fdF5SmhiK0U7zblC0wKJwVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2GQU2sWxnR8YTrQfcV096QYreuZZcof/uXedoPsR0NU=;
	b=JZH5Xi5Fy+gZwsal1sdlBbm8bUgv6d6CMz/+E36QLPgmBFZ8zIs54QSW3n8x6nisvJM6
	 POL/zjYDaKyG0G49T8ijT+Fm53DFm0JMhHqteBLiS95F8ADr0KY+7aS7YZRHoIQlHjrhH
	 jAHKHDUlQjtW24LwtOBEyzExEkTHNkVNepeX60DEf7a6NVS+ebRxOC6z7d/BXUu9aW4e3
	 BsdX3Itxc+YXUkauzg2PyBA9kP02/Mfuzrq3GrshTSYBXA7DKesSbQPjCCeF4GL5QgRz/
	 jgpHI64HtaVN+UmnPhK7xWPudhMrS44rT4DdQ7FyMouFP3Ba+MQa70yLwVcaklZybGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gULqAcb+;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1E4606A31F
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 20:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gULqAcb+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so39221565e9.3
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577384; x=1799182184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GQU2sWxnR8YTrQfcV096QYreuZZcof/uXedoPsR0NU=;
        b=gULqAcb+/9eX2JVWgKQc0l+DJzSEMKWW7yRvoDsn/5EGTX9GJmCYFTs/Kms9sqlhYz
         TBshgfJP7IbTUEmSJ+X5FtuimjCgQnLieZbRKRqERZs58zd0Q1EsqLjfKEJ6pxM0rKfY
         BM4YQRFoEvkL31M9OGL6tkdNivS+DicXcIASajb589MSwMaLsJae49U5BuKtvmhTWJWF
         XZWQVbmjKBUppZ25k799CBAXQVaZAxhrk+lBs2V5kEFI+icXNbO1Zq4/fUPf/d3xmots
         wJeZ38wXqPxqFSVNN9O9xHStL2pCPxd77UKsmDOvbMvAEHGLQy/lsjqf2jpbvYdUfSJp
         xkgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577384; x=1799182184;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GQU2sWxnR8YTrQfcV096QYreuZZcof/uXedoPsR0NU=;
        b=GDgLKKYTZB9wNDn/38xvsSkFPldQhOrU0h7/Ctv7JMRjt3N8cvFtlG6iisM4IrQb+i
         wJLTU/gAzJAxD8HTrmViAxJG+aHErX9mwjW10is/j0QDDl7dDAzY7cCCagJcrIs7fulp
         M9f+k4QhRf86ak4bJCfNrrRv5CVNgkVzXKoMERZHs3G44moICuuiZwJSbCYiBgy1poDJ
         l4Ieaj1cwXlhJcth4gG/1ta5cVYUkHZ+lF15ZhXijWH5P8XX75iFd+WtxmnJfDeD4AYv
         P6q6OBy/DOpQ1p0SCgHWG/byI2k3Mv963kX753E8KvliwhN8e6tgr4GhVsJImK5kRf+f
         SquQ==
X-Forwarded-Encrypted: i=1; AL+hErEGwZreJ9Kk2g1GVzVP2ttFLAXC1bXkNQ8T0U5eLi0zGzKp3D5TZ3MQ+gqv9KS2XYKkBsv9SVZjKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF+tTwhGuqZC/xFRDTKtUivJPRIy9r2Zk80GY80mWp4PI5xe6SG
	+MBueefGN4dRcgCbKn10y/NrISLPJz2tF8CGLjSjJNUYuf4Hsc89QCzl
X-Gm-Gg: AZFdTZeGbLwrzjXMajwyzQfvl9OVkJttYZw+ERmAWnnmc1ut03Pyv4TMj0bbGdqnkfO
	wUfuA7ZZJigXLwd3iGkvKP9yaqKi3Apq0UOlvl/0MQ6ILedo+6fYQUvpnlCbQRBDKvFWk4gEwbf
	TmcwaRlZztO+wd7swnFou6QvMW/xpoPQL/rgtoTzfmMsxb01kXGKDhIlRZBE7d6lwvBFXGWIV8c
	P0/CgMrpLSCEcYkHoImLHgSxXnPGtdgnGRQmZK1fG5BlWnW6v3/AbhypEHyTi0PiM58kmLtdcRa
	yXM129gQOuEAZaSJrmtx+srPAlToPMCCnqIy7hva8akuijxscbbkUlpm05I9eWKsjVuJoDbtp+p
	aj67v/CLZcYdg1+eIvQXmUwm/mkjQ31OYNb2YgQLWvtcQhbkjwiZY16MoP32HzRHa8ZYewKwBU0
	UZjO6WwStjGQLRUeRLG7QiTtGnBFbEsDS+TVTVPmS55JOQLGBUsxx4fz87A/B6qD13U4BKnw/dB
	NO6cMXFyf56bFTbhxDJ7joQ8zU8thS6K5EtaWOceBAqC0Dd/xn8qjGXkXBhD1dzkM3mhpJcuScY
	4fUZNIGRb6GKjvDEPfwZ0j7n0enfjKBToSIWxREqrKLongqrt0JwwlW+e3/RwS7YP/X5Zys/o0V
	zVu1+1/K8tlRubVdnKKKNhbzS3fzdRqhTDkgoxaT5562yx5Nw1Rd0lV3iQHSbOzKkHEI8/I8XS0
	ACgDTO40k9A34pozx6
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id 5b1f17b1804b1-4bdd20f7be9mr352004845e9.3.1798577383822;
        Tue, 29 Dec 2026 12:49:43 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm756496475e9.15.2026.12.29.12.49.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:49:43 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	rafael@kernel.org
Cc: mark.rutland@arm.com,
	pavel@kernel.org,
	lenb@kernel.org,
	james.morse@arm.com,
	ardb@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: [PATCH] PM: hibernate: arm64: Refuse an image that doesn't fit the memory map
Date: Tue, 29 Dec 2026 21:49:25 +0100
Message-ID: <20261229204925.124019-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The firmware may reserve different pages in the boot that restores a
hibernation image than in the boot that created it. On arm64 those pages
are NOMAP and absent from the linear map, but the restore code only checks
the kernel version and the amount of memory. If the image has data for one
of those pages, the final copy in swsusp_arch_resume() faults. At that
point the devices are stopped and exceptions are masked, so the machine
hangs with a black screen.

On a Surface Pro 11 (X1E80100) a 4 MB EFI reserved region moves when a USB
drive is plugged in at power on. An image saved without the drive and
resumed with it had 2 pages out of 788429 inside that region. They held the
EFI memory attributes and memreserve tables of the saved kernel.

Ard Biesheuvel described this case, USB drive included, when arm64
hibernation was being reviewed in 2016 [1]:

  The only thing that does need to happen is validating that the memory
  map still matches our expectations, by comparing the hibernated version
  to the memory map supplied by the current boot.

x86 compares a checksum of the whole e820 table. Here a region can move
without touching any page of the image, so check the pages of the image
instead. Do it in prepare_image(), before loading the data and before
stopping any device. If a page can't be mapped, refuse the image and boot
normally. The saved session is lost, but the machine doesn't hang:

  Image mismatch: memory map (1024 pages in 0x45000000-0x453fffff)
  Failed to load image, recovering.
  resume failed (-1)

Written with the help of an AI coding assistant (Claude).

Link: https://lore.kernel.org/all/CAKv+Gu-3iATexGcGCdqvvWsEya64iMpLKcDhSh-d70MfmV3ZwA@mail.gmail.com/ [1]
Fixes: 82869ac57b5d ("arm64: kernel: Add support for hibernate/suspend-to-disk")
Signed-off-by: Ramón Jesús Miranda <ramonjesusmiranda@gmail.com>
---
The log above is from QEMU (virt, 512 MB) on master ec4bfec84a86. The boot
that resumes gets a device tree with an extra 4 MB no-map region in memory
that the image uses. Without this patch it hangs after "Suspending
console(s)", 2 of 2 times. With it the image is refused and the machine
boots, 2 of 2 times. With an unchanged memory map the image is restored in
both cases.

On the Surface Pro 11, running 7.4 with other local patches, an earlier
version of this patch with the same check refused the image once and the
machine booted. This version runs there too, but it has not refused any
image: a separate local change keeps the moving region out of the image.
Only one laptop and one USB drive model were tested. On x86 kernel/power/
was only compile-tested.

 arch/arm64/kernel/hibernate.c |  9 +++++++++
 include/linux/suspend.h       |  1 +
 kernel/power/snapshot.c       | 37 +++++++++++++++++++++++++++++++++++
 3 files changed, 47 insertions(+)

diff --git a/arch/arm64/kernel/hibernate.c b/arch/arm64/kernel/hibernate.c
index 8c39863d2..1d1f2a903 100644
--- a/arch/arm64/kernel/hibernate.c
+++ b/arch/arm64/kernel/hibernate.c
@@ -344,6 +344,15 @@ static void swsusp_mte_restore_tags(void)
 
 #endif	/* CONFIG_ARM64_MTE */
 
+/*
+ * swsusp_arch_resume() copies the image through a copy of the linear map, which
+ * leaves out what the firmware reserves in this boot (memblock NOMAP).
+ */
+bool arch_hibernation_pfn_mappable(unsigned long pfn)
+{
+	return pfn_is_map_memory(pfn);
+}
+
 int swsusp_arch_suspend(void)
 {
 	int ret = 0;
diff --git a/include/linux/suspend.h b/include/linux/suspend.h
index 10d69f476..1cce4552e 100644
--- a/include/linux/suspend.h
+++ b/include/linux/suspend.h
@@ -402,6 +402,7 @@ int hibernate_resume_nonboot_cpu_disable(void);
 int arch_hibernation_header_save(void *addr, unsigned int max_size);
 int arch_hibernation_header_restore(void *addr);
 bool arch_hibernation_available(void);
+bool arch_hibernation_pfn_mappable(unsigned long pfn);
 
 #else /* CONFIG_HIBERNATION */
 static inline void register_nosave_region(unsigned long b, unsigned long e) {}
diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50..18c7e0774 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -2595,6 +2595,39 @@ static inline int last_highmem_page_copied(void) { return 1; }
 static inline void free_highmem_data(void) {}
 #endif /* CONFIG_HIGHMEM */
 
+__weak bool arch_hibernation_pfn_mappable(unsigned long pfn)
+{
+	return true;
+}
+
+/*
+ * The firmware memory map may differ from the one of the hibernated kernel, for
+ * example with a USB drive plugged in at power on. Restoring a page that cannot
+ * be mapped now would fault in the final copy, with no way to report it: refuse
+ * the image instead.
+ */
+static int check_image_pages_mappable(struct memory_bitmap *bm)
+{
+	unsigned long pfn, first = 0, last = 0, bad = 0;
+
+	memory_bm_position_reset(bm);
+	for (pfn = memory_bm_next_pfn(bm); pfn != BM_END_OF_MAP;
+	     pfn = memory_bm_next_pfn(bm)) {
+		if (arch_hibernation_pfn_mappable(pfn))
+			continue;
+		if (!bad++)
+			first = pfn;
+		last = pfn;
+	}
+	memory_bm_position_reset(bm);
+	if (!bad)
+		return 0;
+
+	pr_err("Image mismatch: memory map (%lu pages in %#llx-%#llx)\n", bad,
+	       (u64)PFN_PHYS(first), (u64)PFN_PHYS(last + 1) - 1);
+	return -EPERM;
+}
+
 #define PBES_PER_LINKED_PAGE	(LINKED_PAGE_DATA_SIZE / sizeof(struct pbe))
 
 /**
@@ -2628,6 +2661,10 @@ static int prepare_image(struct memory_bitmap *new_bm, struct memory_bitmap *bm,
 	free_image_page(buffer, PG_UNSAFE_CLEAR);
 	buffer = NULL;
 
+	error = check_image_pages_mappable(bm);
+	if (error)
+		return error;
+
 	nr_highmem = count_highmem_image_pages(bm);
 	mark_unsafe_pages(bm);
 
-- 
2.43.0

