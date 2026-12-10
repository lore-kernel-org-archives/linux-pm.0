Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918481;
	b=jIFnRLzeeO+Ao2G8xNW9me3h9XtS4Q/CdwLee4rJ9bov3/Ij6004rcueKpmJktmq+nj9
	 LbgtSkVkb4/1LmFP3lDqB9JgqGEl/j+bOnK8+47R8Vh8ENPMueiQDcI5Ord0twcDfzR70
	 CYF8R0ILWXdl67PqZ7ntyN8CaoIWtUHiNaB2/kq/1hr/V0YKHIuFJiNMjlM4dGePL4Wt+
	 J1naCkJVaKt0L9MlNFoj6EWs2Sff0NbhbIFKwvB2JK8T+V32CXXHyRlICJ6YPvHdpA77A
	 zaKBWM8roGd22RcsXxfTa+ZwdQB/Bl8kV+7A8LpbidyXX/wGRsgV9X3hGfWUPCwii5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918481;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=trUCJCz0LZkoo/rhG8zzER4GWiftFnHhG8xow3tZiME=;
	b=48OHPtW+rTriTPcxhmbzMItHwQMilmOJ+6AgtiPzaC85u0x725vk0P6x5HSzCbe7CEX/
	 Hm1tMdIZRAheFfZX0t9z3UCGycf+qJegFwqjkFkdTKoSFvb61l6zgvDGd4xLpGHhZzwBg
	 5BJw6kPsb/SKo9eeHE+cOuikMXXd2KzLTgecRYjM4tHfHHeo1XbWbUc549lx2L1qtuUke
	 qzbuLbU2vWiXlqXPRfD2KyRtKUEZ6fS8bjvagjyPbjghD8rypPjGxJcurvbDmC0Citu2f
	 +Sh1SAPTq3irjkoq8oXRXAAex+NTTdxBfZW28XtHCV1RJDSlqshqFGPEQ90QKIImNuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jOol3rQM;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3hVnMSPj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9324606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9324606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jOol3rQM;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3hVnMSPj
Date: Thu, 10 Dec 2026 16:01:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918479;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=trUCJCz0LZkoo/rhG8zzER4GWiftFnHhG8xow3tZiME=;
	b=jOol3rQMusNRZBefjVlJAXIPFb4zHBXSOSP5Q/AIgTXsO7SUrtNUISIUqydghtpJM8mu4b
	aFLCnXpgvGkzPhmo0hYL9aEa80az6eiGw98J0NK1cCzyi6cYFeLi57Gq8HMhmiNoHNA/4m
	Z8Xvd37A6t9cfjUoZuTK5kJqUvl3Mk6yMahhwas3pcrTRs+fLi8QGxGRodyhLKyYpP1yaY
	ZbgZUUrUfqnHaS3IFMlMeIgM9DaMj7fLn8jmdMavJmabQ5+I87QZPulpaQkPb+rOFalJQI
	MQhw/8LFk11TPqZAM9bZKoZvf2rEkfpFV6kd6kCJ79ySeqDRSUbZx6ntCQ6TOw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918479;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=trUCJCz0LZkoo/rhG8zzER4GWiftFnHhG8xow3tZiME=;
	b=3hVnMSPjss9/EEzmSnR5RDUUK841BwxQAU6vBt1w4lkvpbpOozrGNmAlEbP+448y6feLKL
	lSv0UnQQ7WQIdZDw==
From: "thermal-bot for Nhat-Trieu Huynh-Pham" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: hibernate: exclude unusable free
 pages from image preallocation
Cc: "Nhat-Trieu Huynh-Pham" <trieu2.huynh@lge.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261116084201.30092-1-trieu2.huynh@lge.com>
References: <20261116084201.30092-1-trieu2.huynh@lge.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691847773.3153827.632798272936307143.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     7005136399e1848b6295b95a960bab486641c6aa
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//7005136399e1848b6295b95a960bab486641c6aa
Author:        Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
AuthorDate:    Mon, 16 Nov 2026 17:42:01 +09:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 18:47:36 +01:00

PM: hibernate: exclude unusable free pages from image preallocation

hibernate_preallocate_memory() derives the number of page frames to
preallocate for the image from the per-zone NR_FREE_PAGES counters.  Those
counters count every free pageblock regardless of its migratetype,
including MIGRATE_HIGHATOMIC and MIGRATE_CMA pageblocks. Such pages are
free from the buddy allocator's point of view, but they cannot be used by
the order-0, non-movable, non-reserve GFP_KERNEL allocations with which the
image is preallocated (GFP_IMAGE =3D GFP_KERNEL|__GFP_NOWARN).

(*) Reported free vs usable free:

The mm subsystem already accounts for this in
__zone_watermark_unusable_free() [1]. For order-0 GFP_KERNEL neither
ALLOC_RESERVES nor ALLOC_CMA is set, so the allocator subtracts the free
high-order atomic [2], and the free CMA pages from the free count before
checking the watermarks. The hibernation preallocation, however, computes
its target from the unadjusted NR_FREE_PAGES value, so it asks for about
half of the unusable pages more than the allocator can deliver.  On arm64
(no CONFIG_HIGHMEM) the highmem fallback in the failure path is a no-op,
hence even a small shortfall aborts hibernation, see [4] for example.

(*) Why those pages are not usable by GFP_KERNEL:

(**) CMA is reserved for movable allocations, so GFP_KERNEL has no
ALLOC_CMA, and MIGRATE_CMA is not in the unmovable fallback list. Free
CMA pages are therefore never handed to these allocations.

(**) The high-order atomic reserve is only handed out to atomic,
order > 0, __GFP_HIGH allocations (ALLOC_HIGHATOMIC), which GFP_KERNEL
order-0 is not. These pages can be unreserved under memory pressure [3],
but only all but one pageblock per zone and only after an allocation has
already failed, so counting them as available still overestimates what
the preallocation can obtain without failing first. Excluding them is
conservative.

(*) Consequence of not excluding the unusable pages:

With M =3D managed, S =3D saveable, F =3D free, U =3D highatomic + CMA and
R =3D reclaimable, count =3D S + F - totalreserve and alloc is about
count / 2, while the allocator can actually provide about (F - U) + R
pages. The shortfall is therefore inflated by exactly U compared with
the usable memory.

>From [4], with U =3D 11430 unusable free pages (5120 highatomic + 6310 CMA),
the preallocation target is inflated by about U / 2 =3D 5715 pages, while
the allocator ends up 1247 pages short and hibernation is aborted even
though the system is able to create the image.

(*) What changes after excluding the unusable pages:

Subtract U from the per-zone free accounting used to compute count and
avail_normal. Then count' =3D count - U and, since max_size is roughly
count / 2, max_size' =3D max_size - U / 2 and alloc' =3D alloc - U / 2.
max_size' remains well above minimum_image_size() in practice, so the
resulting image is effectively unchanged while hibernation no longer
aborts unnecessarily.

References
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[1] commit f27ce0e14088 ("page_alloc: consider highatomic reserve in watermar=
k fast")
[2] commit c928807f6f6b ("mm/page_alloc: keep track of free highatomic")
[3] commit ac3f3b0a5551 ("mm: page_alloc: unreserve highatomic page blocks be=
fore oom")
[4] Example of an abort:
    Mem-Info:
     free:344621 free_pcp:931 free_cma:6310
    DMA32 free:973864kB reserved_highatomic:8192KB free_cma:25240kB
    Normal free:404620kB reserved_highatomic:12288KB free_cma:0kB
    PM: hibernation: Image allocation is 1247 pages short

Signed-off-by: Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
Link: https://patch.msgid.link/20261116084201.30092-1-trieu2.huynh@lge.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 kernel/power/snapshot.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index cbe0516..867fcaf 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1867,11 +1867,33 @@ int hibernate_preallocate_memory(void)
 	highmem =3D save_highmem;
 	size =3D 0;
 	for_each_populated_zone(zone) {
+		unsigned long free, unusable;
+
 		size +=3D snapshot_additional_pages(zone);
+
+		/*
+		 * Pages reserved for high-order atomic allocations
+		 * (MIGRATE_HIGHATOMIC) and free CMA pages cannot be used by
+		 * the order-0 non-movable GFP_KERNEL allocations that
+		 * preallocate the image, so do not count them as available.
+		 * This mirrors __zone_watermark_unusable_free().
+		 */
+		free =3D zone_page_state(zone, NR_FREE_PAGES);
+		unusable =3D READ_ONCE(zone->nr_free_highatomic);
+#ifdef CONFIG_CMA
+		unusable +=3D zone_page_state(zone, NR_FREE_CMA_PAGES);
+#endif
+		/*
+		 * free is a per-CPU vmstat approximation and is not
+		 * sampled atomically with unusable, so free - unusable
+		 * can transiently underflow.  Clamp unusable to free.
+		 */
+		unusable =3D min(unusable, free);
+
 		if (is_highmem(zone))
-			highmem +=3D zone_page_state(zone, NR_FREE_PAGES);
+			highmem +=3D free - unusable;
 		else
-			count +=3D zone_page_state(zone, NR_FREE_PAGES);
+			count +=3D free - unusable;
 	}
 	avail_normal =3D count;
 	count +=3D highmem;
