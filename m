Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256980;
	b=bTgZyNqQ6yBq5BSpTuNhdimVkE8GN6rdgaBYX/bTD5YVWXTsa5IUZePp6W+GxPJl29zX
	 9cjjf0tkdbqht2heFY9r1wLvI4vbXPpnnKcEAVfQgmUZHtUDTP+391zKKSb/dWUXktrpo
	 Zg5dJ9I1V9ABygPFkEEeWhokBEwjJhetfPuGh636PSeLZ3IP1xHRNM6yPoAcvXV1tFj1S
	 n2Zj+/11tqHPeZ9/3xOWMcV3FUL+tuJwxGWXfrc1g6Wm53A3KWxgV4xztfT09q/q2Ys/J
	 SsGRIUboB43ZovHN7uA6GYhwwoF3fXsDfE1LAt2OW6dRIsiHbBDJN7Mc/hGakKRblHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256980;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-Mailer:
	 X-Mutt-Fcc;
	bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
	b=lw3ApvxFsgqQi8/GPewWzNPfozP5CeJGQdkrISKzWoMrrCkYVUPyXnO2no/XA/ntN302
	 /JIESZPnzeXz6VgiZVl5HpWdkNzGQaUsVTY2CWRDyA9m56zSjRVG51yUQitfwXJj7yj/u
	 uSuW6KCZsB0I+zzFPZ4VspOTfrSqRTy7nsE5cotlhMLCS5XqFuT/ADvy4t6hvrIZw/7tj
	 D4in3bUUhCljTi0dTduWPWSi38/PFA3r4mV0ElDw/QWePVQky/eWuCjqM9T29GWP0MuCR
	 p7JkYDtrANFCN8VV8NSreRiwsHjhkykSruZfgafeLtN10NDifpP7VmKv3HHUwga4LmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIv5GNQ6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RAe9Q2Mq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F695606A32F
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F695606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OIv5GNQ6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RAe9Q2Mq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256978;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
	b=OIv5GNQ6gmEa30zx3W1DTS0nc/T3Q72/6T45XZfRB85C0ZHs7IiUhY5+dI4mFBZwpH89qr
	u2W2Gx6yMu6ksuIeN7i1rh+3RyfQuTH4BO39Q9WCUJeNKj33Bq3tWPirytjuYGY53Zyiij
	lFf/wZf7ecB9M/odnOm5jz1fUnwy0Jo=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-185-LIsesq4MMMG3FUrhKDpLdw-1; Mon, 14 Dec 2026 14:02:56 +0000
X-MC-Unique: LIsesq4MMMG3FUrhKDpLdw-1
X-Mimecast-MFC-AGG-ID: LIsesq4MMMG3FUrhKDpLdw_1797256975
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so24370525e9.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256975; x=1797861775; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
        b=RAe9Q2Mqw5gC0vFfiwCxOnOT+YrNmnVh9T3z2ZKgnv3Izy0L1rAjMgwfOmUc4/aR7n
         Onwwd/Al7MIRuttMlFRaL4YSy+ewxfKOAO3YpE1tuCbrgp5fcmGLZxooDsB9yB9xk6zA
         TbJrKvJK7Qcwlp/tlTOQPYl/QcrvsrtPlOPkYmlVfHlCbPx4lcYjJJJWTc5fXcvPuHJB
         qRM54nB4rICMDZhf+Uy21+8CiZ6FbFuHmyz+fxXxb8/MR7M5CtgAKqYKvLy36rqgC53+
         TJw/Tped98Ous6bC4te5sVWST3/9uHNuLwyZLa39Mfw63seXeRGgZ1DBcgUzj5l+UcZ8
         6lCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256975; x=1797861775;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZfytlPydjaH098Pt+Ix7UOG2nRnqAqR2gmn5uAYEz0g=;
        b=j7u2qI1p/uVfu3A0syxIHW3l4F5hH5llMV4vIZFkkwiXCp0vSseGp70hv62/BFl5Y9
         8NOWmKJW/kybpyDnQO+YBn7qUMNv9pBDFjroIxXXG65QG2ek5Y10lGvdRvUmNEtPH7Il
         TQhTxMhZX5V5mf6+Kyia3+J12ThfGwTH4JS3ckRgcA09QGiyl7vwzVWB5Ch4OHwBhejL
         XmopFMp4obOVUeabQEIbY0NkH45FJf91HCr6Xu692UtXfpgjO6a5DHUSL5Bh1nJl75ZL
         6Gst9vzN6Ok8RMMY2xnKnefq7hvar38H/0SUxWYHaBMHmq3W/oI85G3VxNM7itH3Qu+h
         62Rg==
X-Forwarded-Encrypted: i=1; AL+hErHow+53WrN2RKH3uBKtZCmMerRkZmo1BvkNqjm3x6suOQgGPmy72Ube8oziHjk4CRn7NYIBhAxMmA==@vger.kernel.org
X-Gm-Message-State: APuU4Z94acAhe6PT0Bm+MHE06vhgo1N+azaZ/yrE5v0ORTLFwX7+96q1
	L2XnyqzaLm5Hh/CgS8LP0snCEOFZTMH9pVnM47fY5sboihOqI76J4WYHE0Ws3przBp6dPeyn4wc
	wAyxoOVOJnn0ZxMNoX45IABd9kV3HXNi2YoPX8wT46CnK7awKt3bqZVjzxp8C
X-Gm-Gg: AZFdTZeORd8OP57GtZTIXMGzFY36tMXqClBFqmnJUf17W5+IsLfGo72kpbT377wjbrt
	nGSlQcy2snAL4jlAFfIwm42NeI00C7fTfKBE8sUl8ZYuuQE5s19F6tKeBuzsaRRu2fY9vxsT3dD
	FqYHoN+xjQfsCkMI1XoCJO+FuNqNyco5foiUsgpKE9sNGVk938vUfqdQuzWomb0q8AVgvfCEG90
	aVP8QTME1wOqayl4elF4K3+rmToAO+x2EDrXNmRIxysF52r+mdsR/SHOWef29voPY9DZcbXV8Fn
	F6JYJz3amH/MyEJkk4NzAlyLBULcXjlQL1oszAdQ0Ce8iJLGYaVtnjCM5KqOZKBmecbclQ79VeS
	c/UwhOG2s9G0Az8JBihDEFL/ln/2+Xo1SEAJ5o0ixjg==
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr111596555e9.18.1797256974599;
        Mon, 14 Dec 2026 06:02:54 -0800 (PST)
X-Received: by 2002:a05:600c:4e08:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bc368921aamr111595805e9.18.1797256974134;
        Mon, 14 Dec 2026 06:02:54 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm843845e9.15.2026.12.14.06.02.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:02:53 -0800 (PST)
Date: Mon, 14 Dec 2026 09:02:48 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Jason Wang <jasowang@redhat.com>,
	Andrea Arcangeli <aarcange@redhat.com>, Dev Jain <dev.jain@arm.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Greg Ungerer <gerg@linux-m68k.org>,
	Gregory Price <gourry@gourry.net>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Magnus Lindholm <linmag7@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Miaohe Lin <linmiaohe@huawei.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, virtualization@lists.linux.dev,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Mel Gorman <mgorman@techsingularity.net>, linux-pm@vger.kernel.org
Subject: [PATCH v12 03/11] hibernation: clear PG_reported before saving image
Message-ID: <6bc7abf52926173ef5a085c2cac09fc99fe0cd4c.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

Free buddy pages are excluded from the hibernation image, but the struct
page entries containing their PG_reported flags are saved.  If
PG_reported is set, then after resume, page reporting will never report
these pages. But this is wrong: the restore kernel may have written to
these free pages while loading the image. So if we don't re-report,
the host will not know these are free.

Clear the flag on save.

Fixes: 36e66c554b5c ("mm: introduce Reported pages")
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Dan Williams <dan.j.williams@intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>
Cc: David Hildenbrand <david@redhat.com>
Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: Luiz Capitulino <lcapitulino@redhat.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Nitesh Narayan Lal <nitesh@redhat.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Pankaj Gupta <pagupta@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: Wei Wang <wei.w.wang@intel.com>
Cc: Yang Zhang <yang.zhang.wz@gmail.com>
Cc: wei qi <weiqi4@huawei.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
---
 kernel/power/snapshot.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2eb..2b32d882da5c4 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
 		list_for_each_entry(page, free_list, buddy_list) {
 			unsigned long i;
 
+			/*
+			 * Free page contents are not preserved across hibernation.
+			 */
+			ClearPageReported(page);
+
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
 				if (!--page_count) {
-- 
MST

