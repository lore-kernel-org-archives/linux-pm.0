Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894563;
	b=euJzb6eyXY+SdxVdlWZ7LDYQJImAqRn5cpkYNLHyqfwJE83k5YVUJbF3skhyoHZlOJij
	 mGMlym7kv8Ru1EhWSbaUzRJhwBt/3Rrmr1+GdQSZeK3D7Jurm86p8abahVFcJJjw2wGlO
	 bSbLD1O/YAM2rahBm5+LzV8aP1y/GJqpXUwGHDAMFG3dGhjWivnGrsFy52oqEiloElyEW
	 Vw6HS8Q+CCxMcqArdVj3UfVwq2nKBzayzgLXqucYCldmywrLhLFSoudO1fSgH2mYZKnkg
	 cl/9LtWikcSZ9vH2U1j3EDr0aIjT+7doE+nRyz7M0NZSAGpwckvvgNa+RjpvMdm474Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894563;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xIZdYMXG1Df2eTUBA0+wKkbXWuccbkiMesBncoBj6aU=;
	b=5K5CZW+zpUdysTtyI2Si5u7UVelbIGSs7LFWWbrjFGsOhxrcyhgzROiYrhf9BtA6Vqg/
	 0f3tYEuh7rSt05gD7xURZDLkYocd2ubOON7me4GLz6CIhHfQVUBTspZH+2dyoSanJ1a2B
	 51kTWkfPKFfva1OwMSwiNdnOVJ1ygoAw/9O6tDzx2gt7zYgQe8PU/ByRzScKuVXHt6ilR
	 lCKrdKT7TLzSlbJnUK5bGjnakhYZgDbHrVjHoDQa7EaPM02NwY2SIV0WRHg6hOxsuAfYR
	 pcqsKUVsN3TGsPCb8Ovs5mgrigN4KCn/ynoZaw7o8iEQyVwrMSfYF1PDp4y2Pv92KyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P7BHSceX;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503A1606A31F;
	Sat,  2 Jan 2027 12:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 503A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P7BHSceX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=xI
	ZdYMXG1Df2eTUBA0+wKkbXWuccbkiMesBncoBj6aU=; b=P7BHSceXOAp9YCbYGg
	wzPv3wE2rjoy9x+cnA2EBviI7VXPUOvYwDfUaDAZMRdQwhjWXoB+35tPxT+6HLFg
	W9A7Ekr5Q5nAYuXuVFMiQQjU0rACdWr0QWswhADXTUDz2oK2NTQc9VO5rh3fWKbB
	tVZctwSQJtDy8qWsRWDFlrlxw=
Received: from rog (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgAXQTWi8zhrhmhHPg--.6204S2;
	Sat, 02 Jan 2027 20:54:59 +0800 (CST)
From: Wenpeng He <zeknes@163.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>
Cc: Andrey Konovalov <andreyknvl@gmail.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Alexander Potapenko <glider@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kasan-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	syzbot+461576769f21a04b4bc0@syzkaller.appspotmail.com
Subject: [PATCH] PM: hibernate: reset KASAN tags when copying snapshot pages
Date: Sat,  2 Jan 2027 20:54:51 +0800
Message-ID: <20270102125451.2187134-1-zeknes@163.com>
X-Mailer: git-send-email 2.98.0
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
X-CM-TRANSID:PigvCgAXQTWi8zhrhmhHPg--.6204S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw1xtr1UCFW8JFW8Jry5Jwb_yoW8tw4rpF
	Z3AFWUGrWYyF18tFs2qF1qkry7Xas5Ga1UJrWay3yru34ayrn0vw1q9ryqvry8urWIyayU
	JF4avrWYvan8JwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j02NtUUUUU=
X-CM-SenderInfo: x2hn0vrv6rljoofrz/xtbC7QMOiWs486ObAwAA3y

Under CONFIG_KASAN_HW_TAGS (arm64 MTE), KASAN_SANITIZE_snapshot.o := n
only suppresses compiler instrumentation and does not disable hardware
tag checking. During swsusp_save(), safe_copy_page() passes
page_address(s_page) to do_copy_page(). For slab or sub-page tagged pages,
page_address(s_page) carries the page tag while individual granules in the
page carry per-object or KASAN_TAG_INVALID (0xfe) tags, triggering a
hardware tag check fault ("KASAN: invalid-access Read in swsusp_save").

Similarly, during resume get_buffer() stores page_address(page) in
pbe->orig_address, which architecture resume code writes directly when
restoring pages that overlap live kernel memory.

Reset the KASAN pointer tags with kasan_reset_tag() in do_copy_page() and
when populating pbe->orig_address so raw hibernation page copies bypass
per-object tag checks.

Fixes: 94ab5b61ee16 ("kasan, arm64: enable CONFIG_KASAN_HW_TAGS")
Reported-by: syzbot+461576769f21a04b4bc0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=461576769f21a04b4bc0
Signed-off-by: Wenpeng He <zeknes@163.com>
---
 kernel/power/snapshot.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index 69e526319f2..c47a023bb6d 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -31,6 +31,7 @@
 #include <linux/compiler.h>
 #include <linux/ktime.h>
 #include <linux/set_memory.h>
+#include <linux/kasan.h>
 #include <linux/kfence.h>
 
 #include <linux/uaccess.h>
@@ -1420,6 +1421,8 @@ static inline bool do_copy_page(long *dst, long *src)
 	long z = 0;
 	int n;
 
+	dst = kasan_reset_tag(dst);
+	src = kasan_reset_tag(src);
 	for (n = PAGE_SIZE / sizeof(long); n; n--) {
 		z |= *src;
 		*dst++ = *src++;
@@ -2769,7 +2772,7 @@ static void *get_buffer(struct memory_bitmap *bm, struct chain_allocator *ca)
 	pbe = chain_alloc(ca, sizeof(struct pbe));
 	if (!pbe)
 		return ERR_PTR(-ENOMEM);
-	pbe->orig_address = page_address(page);
+	pbe->orig_address = kasan_reset_tag(page_address(page));
 	pbe->address = __get_safe_page(ca->gfp_mask);
 	if (!pbe->address)
 		return ERR_PTR(-ENOMEM);
-- 
2.98.0

