Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875345;
	b=3XGWSi1MT3fSiDRr6ikN4SqFavKTw+AZvPtLvz2/PQH61grz4h3kcGNdlABss4bgOPpi
	 5oOYHdTev8V0oMXzR2fYkvbD+G5VJ3PeJ8q6OQDUW0dk4bgCHi84hXXTx3hzndrwkV9tc
	 gCWLzCBmmZdlgZbPSRCYVNBboNCpwlkxUKq8+PKej3NSxigypKIVHzgBRtuA7g1fkd3p3
	 SkX192LmhqbOPZNAryVwuPGBMOebY/SMCZIwz91isohHdaAkOnbW8YR/i1Zg60YjduWDX
	 tcUdILzhJZTapRmc9gCV4LmAVJTEzZMs0luKqd+JHacRH2oDiTSwRPe5CcoY52DI5eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
	b=1JeWM36iv0OHlocJJWp96uojgFcaUH3r4r+3GRgA0DYKIH/aTqQltYGiw4h84iGMMKI+
	 3nTY8lg2Nd1/1NnK0gpXweer+sT+29LxBjVLy2bz8Ujs+rV6fdE8J3kGNT6Y5aKj3kOCb
	 iU7U34Am5Pc9+LvSzT6nogztxifhXcA9ek4jjCidoayftz9Som5mQZ2DV3tRW1i4J4j+Q
	 degpZvAFBJo046uwITs0TWXTALGtfj0LqVyQCs/15aR0TmKJ6dPfijnBhDJ56pmQcgCYC
	 4m7VrQSkMREOwa5c/Z+WmbdtcNu6JWBDQaLVRyD87uuGGT29DOookuE0X0MpHdoN/OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=bO3K5ANZ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B3B606A687
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 07:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B3B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=bO3K5ANZ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38abd922fc3so14807665eec.0
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 23:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875344; x=1799480144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
        b=bO3K5ANZlJRgw+i52/fqJ2i+qpG6QiQJPiFg2NMJTIFT1PmeN8WJ1tfChI7yMSu1o4
         EvwFZvto17hwPhPO5tyUnWk6q3FnJ8HDnfT5C/HyV7lEUWNdkn9ff9bvVYTGYwbsm+qF
         4RwtrSe8sRAYD8cZ54Z0DUpe3Ga4V22IdAXvV8B5NWcAuXJ2MnjybZ4ulygsu392/r2P
         Pt7+vz5b0VbuzbKKEpX1bHhgaJxYrUvIjR8QUhS4zkJ7gYQoASy6Vql3SJfg3biauqNH
         xjmer5b1EMcJlr+Ozg0I39BxZUhBADhLQoOoGmuH5E0xUI/bvMRqMvCRO7p3J4C8MJy8
         SyVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875344; x=1799480144;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
        b=WJjZaSLMueaKA5D7CX3edWhp8ArLYaC9lHKj1syEpGms7HmuaYyOnhP1nDUqj+IhNO
         JFzqDIY999BX2NGsBdXbvU2LfWrOy382LSwx35SX+BLT39j5bBzj1OxsBtd/YLRGkPzV
         ZXru1W5ObSxh1890zQR+J/9dI0XbhRE5XqCuMxGM328Ugk4ykke6uJ6YIXQZDHigGV6t
         Mcc2dTNzbZC6B93kBKRL8Up04MFtOmxK1pPMw5WWUK7B67IH9gwTLupEW+pwVWinHs8H
         ETakK49tJ1dsL0jfL4mF2/Slrn4VeiMpeSM6H90opZ65F4Fo4tp6vuwRPEBFV3ILN8qj
         xRvg==
X-Forwarded-Encrypted: i=1; AL+hErGhjYebT/pPWhefCXwl2x/6QczOHaMFG7qX6VMEEOQccfNCvhMZSD1u0QIgW5l/bCdYWRnQ4xqHfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVKaJ5K51LUAIgct6mzuZDFtNB9YRNfYqmZAfTVeu1tnZFrfjR
	JI4pe9R+dqQ/4meF7SgHMvUvwF2/vIoIZX8QJJ67i4dKp1Bm5npmSLre6yKpsESJwek=
X-Gm-Gg: AZFdTZdOiDxqchVbfeM5T0ZkMW5Etakj/Mfc7BtBGP8EdD/f5RbfiO7wr4z6Ac4SKmm
	dNIVU/873tGTpyaXvQcm7nY3t3GFy1eXvD9rn3hBQ7fvS+GuN60A1J+Mhl0qA6aep76F6Dr7oxC
	Aq3Q9kbbipHi3CMaYLF/FGEaQNmWx80JEY6QRgKNAav8l9PfZ2FbFMEAkuwdQ/8jWyIFohArtXI
	UnsXeEKyXTUnbAJFUgjLzzSnABk+DsXPYz4pDuxGdC5+GbbD8LsrieoJcJBYjhYPNplgG+eykwd
	9va1P5kimleWsAH8em7MHXFM/oVxXZbnycXOKiEbtJWHSUUJADm8LNwGKmxfprrHVAFiDoTFz4s
	JcakiImRJrsbbxB0e+3UJo6Ze3/Ku+v48tyuKjXU3v9Dm5WfIirZ+czh4g/HomGob34woq+VDmS
	jFbWvQzrz/3Q8NcvN6JSLw7EubrEmI+3x4TUaGNQqay1xuJTLGhnOWC+NYwd1aTBuzrGNwWx32Z
	L+i5D6uEU2Bf6uIW/QP0Qy2GmegN4UWBR5Gjq/RQYUgYTlg34sfJBsMET2senbdM9ODuen140I0
	s8IEtPmDD8fJ4SjUkf/2IctaiBT4IgK+NAvXUr7Y+F0y1Deeb/Y9La16Z+8iFviy3CnnfEy5tXm
	8eAty80LxtyJScu8Wr0F+k0i26IubC18WrNOOMqD/xjrDWYjHBHd13EkGQak/VGRHOLYqBkTPxV
	NNBqI6o2tXZGvH5Q0=
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr47944649eec.11.1798875344175;
        Fri, 01 Jan 2027 23:35:44 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:43 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-pm@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 1/2] mm: Let an architecture provide kernel_page_present() on its own
Date: Sat,  2 Jan 2027 18:35:25 +1100
Message-ID: <20270102073526.32191-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270102073526.32191-1-8@tle.id.au>
References: <20270102073526.32191-1-8@tle.id.au>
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

kernel_page_present() tells the hibernation snapshot whether a page can
be read through the direct map. An architecture can only provide it by
selecting ARCH_HAS_SET_DIRECT_MAP; without that it is a stub that
returns true.

KFENCE takes pages out of the direct map on architectures that do not
have ARCH_HAS_SET_DIRECT_MAP, and the snapshot then reads them, faults,
and gets a KFENCE report for each. Selecting the option for that brings
in more than the answer to the question: vm_reset_perms() starts to
call set_direct_map_invalid_noflush() and
set_direct_map_default_noflush(), and SECRETMEM gets built.

Let an architecture define kernel_page_present() without the option,
the way can_set_direct_map() can be overridden with it.

The comment at safe_copy_page() said that the stub is what is used
without CONFIG_DEBUG_PAGEALLOC, which has not been so for a while; say
what decides it now.

hibernate_map_page() maps a page that is not present with
debug_pagealloc_map_pages() when the option is not selected, which does
nothing unless debug_pagealloc is on. So an architecture that does this
must only report pages as not present that the snapshot does not copy,
which is the case for reserved pages. Say so where the stub is.

Only an architecture with ARCH_HAS_SET_MEMORY can do it, since that is
what has asm/set_memory.h included.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 include/linux/set_memory.h | 9 +++++++++
 kernel/power/snapshot.c    | 6 +++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..37bfda7aed47 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -134,10 +134,19 @@ static inline int set_direct_map_default_noflush(struct page *page,
 	return 0;
 }
 
+/*
+ * An architecture that takes pages out of the direct map without
+ * ARCH_HAS_SET_DIRECT_MAP, for KFENCE for example, can provide this. The
+ * hibernation snapshot cannot map a page for it then, so the pages that it
+ * reports as not present must be ones that the snapshot does not copy, such
+ * as reserved pages.
+ */
+#ifndef kernel_page_present
 static inline bool kernel_page_present(struct page *page)
 {
 	return true;
 }
+#endif
 #else /* CONFIG_ARCH_HAS_SET_DIRECT_MAP */
 /*
  * Some architectures, e.g. ARM64 can disable direct map modifications at
diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2e..a34466f3cad4 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1444,9 +1444,9 @@ static inline bool do_copy_page(long *dst, long *src)
  * safe_copy_page - Copy a page in a safe way.
  *
  * Check if the page we are going to copy is marked as present in the kernel
- * page tables. This always is the case if CONFIG_DEBUG_PAGEALLOC or
- * CONFIG_ARCH_HAS_SET_DIRECT_MAP is not set. In that case kernel_page_present()
- * always returns 'true'. Returns true if the page was entirely composed of
+ * page tables. kernel_page_present() always returns 'true' unless
+ * CONFIG_ARCH_HAS_SET_DIRECT_MAP is set or the architecture provides its
+ * own. Returns true if the page was entirely composed of
  * zeros, otherwise it will return false.
  */
 static bool safe_copy_page(void *dst, struct page *s_page)
-- 
2.98.0

