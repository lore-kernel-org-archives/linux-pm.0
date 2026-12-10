Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918483;
	b=eFxXZ7Z2dpVyw7CMNAIaauSNJmo8WArjNUiRoU03ebSLTlSbmE6zTN1uLjIbaQ7Z+Fvw
	 YXoIMOfRburjXRbKP5nA5KEukQo5W1J7OsIVbQ6pqZpGVw6EHjbS4yl0zxvSgG9ozNMKD
	 0keMt0h3rAkT3BBA3zLeLaudXXj+Lq6n1pA2xDhQAus36REnlaPneWZLkfgKQ7/ja+YTN
	 0x1J4ap4nQZlOdYt9rcWeCfAmHVn8YowPY/HQAsgrRXcHvElH3nHFxi52DbUVpKIIRZDt
	 ETfsk5nfI298Bn7bfEKesP7ipQrZyBvhbaikpXmvahonN0bfjyIrWsDENC+4l8HW/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918483;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=GM1PAPshG+ceuSvyyqJpjBHuNbioKHyYZKfE9KXkg9o=;
	b=T6XkHFnnml3vPkEjiRwsqK4tU1Bd0ymWsmvg6cfiGVps8G2qayg6qgU/lvO9Q0M7igsA
	 nkyMJ8iBpx73LNHHyW3R3j6NVoGDGBqXmC6fHFr5RCnQ0D/KCcFr4KfDGvUqH0gi/S91Q
	 IYgqIXpcOa+IYPFsupQPVgDJm1OPq3FkZebMdDiTrqYC60bSbCh5SZmY+7Nz6p5AArRkY
	 jnKFtR4JrkzOdplTySrcxhSjHMo8ZxXEkBJ7mnnc3azx4AgxsdVrPzmNRyuMJr3Ash4Sq
	 VEVQkBgVoIqAvl91M5b/pZlwOKUuN2UADQVqOPgVKzS1u6y15ILVdZUUJrSz0Z2EoDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XI1l0r0W;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iIebXcJE;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD42606A684
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD42606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XI1l0r0W;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iIebXcJE
Date: Thu, 10 Dec 2026 16:01:19 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918481;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GM1PAPshG+ceuSvyyqJpjBHuNbioKHyYZKfE9KXkg9o=;
	b=XI1l0r0WkgUfn3j5FzvOXFUllFSokGBdRKTSnVKR3SL+DtzCiu/jebpiDfs2VzNBxRvLyK
	HbwAiQIAp0uC71G+RByEXmoM3gxtC/sjjTSS+4DtLpMhT9BrrqWd/exnbfoei0KdpQJdcg
	oQIcm4uGFCbB70XMlmydWL7Emm1dzbcfzrEddixoFjzMmKe1h12gve5hhJ6dSJ3Diy2fNT
	LVTUS1idXneUjamAHxTusG1QtAop0Hxus54vuwdlfhDccWyDCNXObZicl5WeqA/DzjqaLD
	wCBAcabXLkzMMoaINzBr1iKPOWnZbwe4gdzqvx8mXhNpTJoJ2dsRlMy9YDZAog==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918481;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GM1PAPshG+ceuSvyyqJpjBHuNbioKHyYZKfE9KXkg9o=;
	b=iIebXcJEOv4/1UmySdITijIUTrYQ1zV2wkfy7qVGCBvfMSriv6T8KQ+mow8uZ9Rys8M7km
	U7LFWL7oFblOyQCQ==
From: "thermal-bot for Xiong Xin" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: hibernate: flush icache for
 restored pages from task context
Cc: Sashiko <sashiko-bot@kernel.org>, Riwen Lu <luriwen@kylinos.cn>,
 Xiong Xin <xiongxin@kylinos.cn>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261116034619.36218-5-xiongxin@kylinos.cn>
References: <20261116034619.36218-5-xiongxin@kylinos.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691847946.3153827.9110272087909115043.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     f69bc59a69de7e4d58a189d4f33b7a0e5ba58dca
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//f69bc59a69de7e4d58a189d4f33b7a0e5ba58dca
Author:        Xiong Xin <xiongxin@kylinos.cn>
AuthorDate:    Mon, 16 Nov 2026 11:46:19 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 18:39:16 +01:00

PM: hibernate: flush icache for restored pages from task context

With `hibernate=3Dnocompress`, load_image() submits read bios asynchronously
and hib_end_io() completes them from hardirq/softirq context.  The
commit f6cf0545ec69 ("PM / Hibernate: Call flush_icache_range() on pages
restored in-place") calls flush_icache_range() there, which on ARM64 ends
kick_all_cpus_sync() and so triggers

    WARN_ON_ONCE(!in_task());

in smp_call_function(), as in_task() is always false in interrupt context.

Only the nocompress path is affected: load_compressed_image() flushes from
the decompression kthread, in task context.

Defer the flush to task context.  hib_end_io() now only records the
restored page on a per-batch list (page->lru is free to use, as safe
in-place pages are on no LRU).  Once hib_wait_io() returns to load_image(),
hib_flush_icache_pages() walks the list and flushes each page, preserving
the asynchronous batched I/O throughput.

Fixes: f6cf0545ec69 ("PM / Hibernate: Call flush_icache_range() on pages rest=
ored in-place")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260926032416.467937-1-xiongxin%40kylin=
os.cn
Acked-by: Riwen Lu <luriwen@kylinos.cn>
Signed-off-by: Xiong Xin <xiongxin@kylinos.cn>
Link: https://patch.msgid.link/20261116034619.36218-5-xiongxin@kylinos.cn
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 kernel/power/swap.c | 49 +++++++++++++++++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/kernel/power/swap.c b/kernel/power/swap.c
index 63dc6ff..7e43731 100644
--- a/kernel/power/swap.c
+++ b/kernel/power/swap.c
@@ -23,6 +23,7 @@
 #include <linux/swap.h>
 #include <linux/swapops.h>
 #include <linux/pm.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 #include <linux/cpumask.h>
@@ -223,6 +224,8 @@ struct hib_bio_batch {
 	wait_queue_head_t	wait;
 	blk_status_t		error;
 	struct blk_plug		plug;
+	struct list_head	icache_pages;
+	spinlock_t		icache_lock;
 };
=20
 static void hib_init_batch(struct hib_bio_batch *hb)
@@ -230,6 +233,8 @@ static void hib_init_batch(struct hib_bio_batch *hb)
 	atomic_set(&hb->count, 0);
 	init_waitqueue_head(&hb->wait);
 	hb->error =3D BLK_STS_OK;
+	INIT_LIST_HEAD(&hb->icache_pages);
+	spin_lock_init(&hb->icache_lock);
 	blk_start_plug(&hb->plug);
 }
=20
@@ -242,6 +247,7 @@ static void hib_end_io(struct bio *bio)
 {
 	struct hib_bio_batch *hb =3D bio->bi_private;
 	struct page *page =3D bio_first_page_all(bio);
+	unsigned long flags;
=20
 	if (bio->bi_status) {
 		pr_alert("Read-error on swap-device (%u:%u:%Lu)\n",
@@ -249,11 +255,19 @@ static void hib_end_io(struct bio *bio)
 			 (unsigned long long)bio->bi_iter.bi_sector);
 	}
=20
-	if (bio_data_dir(bio) =3D=3D WRITE)
+	if (bio_data_dir(bio) =3D=3D WRITE) {
 		put_page(page);
-	else if (clean_pages_on_read)
-		flush_icache_range((unsigned long)page_address(page),
-				   (unsigned long)page_address(page) + PAGE_SIZE);
+	} else if (clean_pages_on_read) {
+		/*
+		 * Stash the page on the batch list, load_image()
+		 * will flush it once hib_wait_io() has returned to task
+		 * context. The page is neither on an LRU nor in the page
+		 * cache, so its lru member is free to use as link node.
+		 */
+		spin_lock_irqsave(&hb->icache_lock, flags);
+		list_add(&page->lru, &hb->icache_pages);
+		spin_unlock_irqrestore(&hb->icache_lock, flags);
+	}
=20
 	if (bio->bi_status && !hb->error)
 		hb->error =3D bio->bi_status;
@@ -296,6 +310,24 @@ static int hib_wait_io(struct hib_bio_batch *hb)
 }
=20
 /*
+ * Flush the icache for pages restored since the last hib_wait_io().
+ * Must be called from task context (after hib_wait_io() returned): all
+ * bios of the batch have completed, so the icache_pages list is no longer
+ * touched by hib_end_io() and can be walked without the lock.
+ */
+static void hib_flush_icache_pages(struct hib_bio_batch *hb)
+{
+	struct page *page, *tmp;
+
+	list_for_each_entry_safe(page, tmp, &hb->icache_pages, lru) {
+		list_del_init(&page->lru);
+		flush_icache_range((unsigned long)page_address(page),
+				   (unsigned long)page_address(page) + PAGE_SIZE);
+		cond_resched();
+	}
+}
+
+/*
  * Saving part
  */
=20
@@ -1116,10 +1148,12 @@ static int load_image(struct swap_map_handle *handle,
 		ret =3D swap_read_page(handle, data_of(*snapshot), &hb);
 		if (ret)
 			break;
-		if (snapshot->sync_read)
+		if (snapshot->sync_read) {
 			ret =3D hib_wait_io(&hb);
-		if (ret)
-			break;
+			if (ret)
+				break;
+			hib_flush_icache_pages(&hb);
+		}
 		if (!(nr_pages % m))
 			pr_info("Image loading progress: %3d%%\n",
 				nr_pages / m * 10);
@@ -1134,6 +1168,7 @@ static int load_image(struct swap_map_handle *handle,
 	if (!ret)
 		ret =3D err2;
 	if (!ret) {
+		hib_flush_icache_pages(&hb);
 		pr_info("Image loading done\n");
 		ret =3D snapshot_write_finalize(snapshot);
 		if (!ret && !snapshot_image_loaded(snapshot))
