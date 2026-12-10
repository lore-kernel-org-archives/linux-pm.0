Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918485;
	b=qlFwFo+QKeTP5jGxqGSf/KWT3oPVJ/LZnd81/kt0cHAoORbg6sAR3PHZJZebXBsDoFk+
	 CY46uDNZaWFGeqnqQyiSQSNhmsedudaTrWhCNMceu4RiNLTP+TLzMr0hiKQVYVlD7kMT8
	 JIXbEHWYdvQ/oJyG1ccQk10I4ZkuXu5HlOB0d4gOu5MD2Glmkx9tsPi2L8XjDPd220v6x
	 PBOtTbV9CWVdLXQ8FEQW5Zd4VMaJsMRnPg5ZsseZnUF6zD3yG28UrLFViXKW0BBR0969R
	 ApijYLJ4MZxSPJP18KDD4s02yuKP2mcEE6DHZRIW1ETXBJLvczLVbyuclC0UFj+46ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918485;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=k33hsVPmGMbj5LFkBdq55PDZG5c8G2It1X1vhMjDuoI=;
	b=1r5/myndqfNheNvCsEOKCZNuyiqnoYUsvoBu68h9mokhO85tP5CQKtsnDeKkUNzLCWof
	 NYelIJwOxIYlxyrL28Qc7UrxWmkGHVAmiIqD2o9eEesCKw/K9TRYxCfa9uB0XWbOMdYCn
	 dC6nQSQ+4R6lNQa6L+sbJlWbHL/DdLpch7tWauyhqLrrSMJPvu399WU3R7qcE8yIFVuhY
	 rDeFwFNro2XvZjLlKlNy9gIUCxRGaEZ+JjnabXlp2WX3NhGTUklo/quD5Pclub8wZkps4
	 wroc5527LPPTOXbggiu6b5kPkLRpjGlvdDtwJfCqElDVu6w4L3Da1oCeRo9WoxpSeJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=u+fAa4bi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lEG2dYxG;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941A3606A68D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941A3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=u+fAa4bi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lEG2dYxG
Date: Thu, 10 Dec 2026 16:01:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918483;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k33hsVPmGMbj5LFkBdq55PDZG5c8G2It1X1vhMjDuoI=;
	b=u+fAa4biAPn6xUSDnEa6uVzk/96sAxOrVCH44LwtZLDxxzXuPXULUxzrDmtvMjiMXqMOis
	kyPwc3rWwcUken+OWDwIjOQiNP7JlA4nbGnK++q2FGITev2zJ1yBpE2lif4/Wugegt51XX
	G7JaiG8Rpy6d+Dnmgpxwnxe3vGpLkKnTOlSnGxYSWDcJWRW2ma1sT8ovAqDKyRk9Ih9Yt7
	k/t24Oz/1jnFWjKPWtOOXhPccNyyZJb53MCDRuUtz7tJxM4PtbDdTp5QdXzGftJaD5pr4G
	Tg/sZ3DIdoggVEeVotkrIZrh+dMnHMbe86tfGbGMOG3GC8j9SBgkONwptxw80g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918483;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k33hsVPmGMbj5LFkBdq55PDZG5c8G2It1X1vhMjDuoI=;
	b=lEG2dYxG1O9+TxvYM/jXE3p7Xb18ZGTfJ7aW4D2xEGtk5f665AytC+EKzBMLQePbMS1GIE
	C54XNnOpWZf5N0CA==
From: "thermal-bot for Xiong Xin" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: hibernate: do not free the image in
 place while restore I/O is in flight
Cc: Xiong Xin <xiongxin@kylinos.cn>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261116034619.36218-3-xiongxin@kylinos.cn>
References: <20261116034619.36218-3-xiongxin@kylinos.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691848113.3153827.15489488447239053202.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     cd9d27923e1663a87c862072f436e1be81cc0296
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//cd9d27923e1663a87c862072f436e1be81cc0296
Author:        Xiong Xin <xiongxin@kylinos.cn>
AuthorDate:    Mon, 16 Nov 2026 11:46:17 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 18:39:16 +01:00

PM: hibernate: do not free the image in place while restore I/O is in flight

snapshot_write_next() calls swsusp_free() to release all snapshot pages
when one of its internal allocations fails, in prepare_image(),
get_buffer() or get_highmem_page_buffer().  At that point read bios
submitted by load_image() or load_compressed_image() may still be in
flight: the bios do not take page references, so nothing prevents the
freed pages from being handed out again while the device is still
writing the image data into them.

Drop the in-place releases and let the error paths of
load_image_and_restore() and hibernate() free the image, after
swsusp_read() has drained the batch.

Fixes: 343df3c79c62 ("suspend: simplify block I/O handling")
Signed-off-by: Xiong Xin <xiongxin@kylinos.cn>
Link: https://patch.msgid.link/20261116034619.36218-3-xiongxin@kylinos.cn
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 kernel/power/snapshot.c |  9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e..cbe0516 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -2520,10 +2520,8 @@ static void *get_highmem_page_buffer(struct page *page,
 	 * use a "safe" page frame to store the loaded page.
 	 */
 	pbe =3D chain_alloc(ca, sizeof(struct highmem_pbe));
-	if (!pbe) {
-		swsusp_free();
+	if (!pbe)
 		return ERR_PTR(-ENOMEM);
-	}
 	pbe->orig_page =3D page;
 	if (safe_highmem_pages > 0) {
 		struct page *tmp;
@@ -2702,7 +2700,6 @@ static int prepare_image(struct memory_bitmap *new_bm, =
struct memory_bitmap *bm,
 	return 0;
=20
  Free:
-	swsusp_free();
 	return error;
 }
=20
@@ -2737,10 +2734,8 @@ static void *get_buffer(struct memory_bitmap *bm, stru=
ct chain_allocator *ca)
 	 * use a "safe" page frame to store the loaded page.
 	 */
 	pbe =3D chain_alloc(ca, sizeof(struct pbe));
-	if (!pbe) {
-		swsusp_free();
+	if (!pbe)
 		return ERR_PTR(-ENOMEM);
-	}
 	pbe->orig_address =3D page_address(page);
 	pbe->address =3D __get_safe_page(ca->gfp_mask);
 	if (!pbe->address)
