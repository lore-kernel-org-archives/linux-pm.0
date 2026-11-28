Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894301;
	b=M+cEwaL8v3fzYl2CpiuKou+fmWBS3JZ7/2NAd29kt3a89WyTygnsaavYmnKzjMtq8dzU
	 xHdxiH3tXxVpjLy7OLK/LFAAzljDiYZE0ol3cuHSbNpAniQgqnwsSSfPv28eNArqruKBI
	 1w21Q/K2O/717xCQuMEHFIYKUGvPso6P6AfCDUjGcCAJLY9jpdbPeKbtLjI3r0knsObZ5
	 0oJbRdXQKQME7kWsoUNK1DSvydrGpFB7+cYH7kH+aVvzKWghSUBnp7WXdR3BWPbQ7/lY3
	 KTvGWLK0rv/J96vS5c3LwgpWAoeMoAB6hNqGcYe70+6XIPSfifOWHDVvCUoX70l0x1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894301;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0rDVF0nKfloByERnyDUF76UVykYJBs/neWY0BpnY5q0=;
	b=kKla+WFyCsmX289/5gTaFGt0K9cfzBebXkfPLcxVfE7eZAvu1pjGp2zlx+rtnmLwFCmH
	 kmkdF+dWqH+aZL2t6sBLAbrkqMorllvODZh/8bODYHr36uyOOuPTiihAkucAs0jKpKjLZ
	 yf7WweOK2Sx73IXFUWRXjK3gqMLmuYat+vO053vd6ir4hCcXxVbchb9iCL6/9F5CUdNCz
	 XuxxGTHt9cEk1YaMOJJ5VoHMwP1ONTWbl1fwv3bxZJlZ9LMHHvxnBcW8H9bBIShlY6sTT
	 Xxy/7cC6xO6lUWEAV1zzxehF4Wo4QRxWtEEY+AFjO8etG7tXbHm6vM1DtbepY7Du2pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.53
Received: from lgeamrelo13.lge.com (lgeamrelo13.lge.com [156.147.23.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA999606A324
	for <linux-pm@vger.kernel.org>; Sat, 28 Nov 2026 19:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA999606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgeamrelo02.lge.com) (156.147.1.126)
	by 156.147.23.53 with ESMTP; 29 Nov 2026 04:31:31 +0900
X-Original-SENDERIP: 156.147.1.126
X-Original-MAILFROM: trieu2.huynh@lge.com
Received: from unknown (HELO trieu2-huynh-trieuhpn-ubuntu24.bee-live.svc.cluster.local) (10.159.39.62)
	by 156.147.1.126 with ESMTP; 29 Nov 2026 04:31:31 +0900
X-Original-SENDERIP: 10.159.39.62
X-Original-MAILFROM: trieu2.huynh@lge.com
From: Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
Subject: [RFC PATCH 1/6] PM: hibernate: factor out zone_usable_free_pages()
Date: Sun, 29 Nov 2026 04:31:22 +0900
Message-ID: <20261128193127.16638-2-trieu2.huynh@lge.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128193127.16638-1-trieu2.huynh@lge.com>
References: <20261128193127.16638-1-trieu2.huynh@lge.com>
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

hibernate_preallocate_memory() computes the order-0 non-movable usable
free pages in a zone by excluding MIGRATE_HIGHATOMIC and free CMA
pageblocks (with vmstat underflow clamping).  Extract this calculation
into zone_usable_free_pages() so the upcoming compress-on-copy
preallocation fallback can share the same accounting without duplicating
it.

No functional change.

Signed-off-by: Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
---
 kernel/power/snapshot.c | 53 +++++++++++++++++++++++------------------
 1 file changed, 30 insertions(+), 23 deletions(-)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index 867fcaf8d032..d06a52a7566b 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1799,6 +1799,32 @@ static unsigned long minimum_image_size(unsigned long saveable)
 	return saveable <= size ? 0 : saveable - size;
 }
 
+static unsigned long zone_usable_free_pages(struct zone *zone)
+{
+	unsigned long free, unusable;
+
+	/*
+	 * Pages reserved for high-order atomic allocations
+	 * (MIGRATE_HIGHATOMIC) and free CMA pages cannot be used by
+	 * the order-0 non-movable GFP_KERNEL allocations that
+	 * preallocate the image, so do not count them as available.
+	 * This mirrors __zone_watermark_unusable_free().
+	 */
+	free = zone_page_state(zone, NR_FREE_PAGES);
+	unusable = READ_ONCE(zone->nr_free_highatomic);
+#ifdef CONFIG_CMA
+	unusable += zone_page_state(zone, NR_FREE_CMA_PAGES);
+#endif
+	/*
+	 * free is a per-CPU vmstat approximation and is not
+	 * sampled atomically with unusable, so free - unusable
+	 * can transiently underflow.  Clamp unusable to free.
+	 */
+	unusable = min(unusable, free);
+
+	return free - unusable;
+}
+
 /**
  * hibernate_preallocate_memory - Preallocate memory for hibernation image.
  *
@@ -1867,33 +1893,14 @@ int hibernate_preallocate_memory(void)
 	highmem = save_highmem;
 	size = 0;
 	for_each_populated_zone(zone) {
-		unsigned long free, unusable;
+		unsigned long free;
 
 		size += snapshot_additional_pages(zone);
-
-		/*
-		 * Pages reserved for high-order atomic allocations
-		 * (MIGRATE_HIGHATOMIC) and free CMA pages cannot be used by
-		 * the order-0 non-movable GFP_KERNEL allocations that
-		 * preallocate the image, so do not count them as available.
-		 * This mirrors __zone_watermark_unusable_free().
-		 */
-		free = zone_page_state(zone, NR_FREE_PAGES);
-		unusable = READ_ONCE(zone->nr_free_highatomic);
-#ifdef CONFIG_CMA
-		unusable += zone_page_state(zone, NR_FREE_CMA_PAGES);
-#endif
-		/*
-		 * free is a per-CPU vmstat approximation and is not
-		 * sampled atomically with unusable, so free - unusable
-		 * can transiently underflow.  Clamp unusable to free.
-		 */
-		unusable = min(unusable, free);
-
+		free = zone_usable_free_pages(zone);
 		if (is_highmem(zone))
-			highmem += free - unusable;
+			highmem += free;
 		else
-			count += free - unusable;
+			count += free;
 	}
 	avail_normal = count;
 	count += highmem;
-- 
2.43.0

