Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903898;
	b=eX652tXhZWJnC0uM/2dIkT7rktYv9+rnW1LV5ukJKc1A5wP2hLhHWep0ERNxgp4qgEtS
	 s+t6M0V2LxPhwEoqFoQ4gTAADaVuo84P7soDqCz/P/qnhbF8hma8VYMOHd70ddkNDQZvg
	 D6LusNFusvUqClKj3+axC0UzBbB0aHmSBDCCa801pWarTdj+eoZMDGVg4h1YgsQ4GDOLd
	 acDvzXJMGDtY0BXZjQSTTZlXw316gYgzvd6WjJfroySlXhxMZ9qXRkNMYZii0lrYvLqSd
	 2GrtxN+AP1EZ1oVV13DhkDQt6plzsr2s7cI0wzsiMYXAlvvi/vqBzUmdeUh8Pv7Jofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903898;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=DTxCf4KWvffMFk9iuLCPPdKMYmtBteRJjh9rl/Rfhb4=;
	b=W2VKYtmyFc6AoWxf7BL8OvUZ8PLWYFZ9EWj3Lx0JRJqy65BxYEgzw8HrUfIqLtX0H7Hw
	 FhSJMVOpZqUBhiGuS80HocbyZAulYyNGp0TVNTf8GYhDCrSM7uZzLU7HSHIQ0SpFfXgBw
	 9pWZ06xnJH4HwzJGCeTXMihhUeXVjoProKVdxO1nCCuGzmbKKl6nRCaxq4juZ4NGjUQI6
	 JWyF8vvVhiiNYcv6YEcAkqXYXOODN/FmbUUGPm6MjV84ixWL1qK7+3N76nq9zEEEQcofD
	 MxyDqYGewUG+/wgh3wtxX2AfQFrUiHJHhN/8GETclJBMeBaLVx4A8y1504E4Lw9Dw+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QJAyZm4h;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GCQk9rKW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A79606A681;
	Thu, 10 Dec 2026 11:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A79606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QJAyZm4h;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GCQk9rKW
Date: Thu, 10 Dec 2026 11:58:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903895;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DTxCf4KWvffMFk9iuLCPPdKMYmtBteRJjh9rl/Rfhb4=;
	b=QJAyZm4h1Wx5Uul8KqqvOEJExX2AlufPXzH+BjcujO3os+HHlHEE7bpB6LiykUoKwbWt9x
	CVdsOEK4xvlL3BFTitFWC2AiQ7mq1IQO3Hpe68kPedkDWa5OxF+uYKk8KvkpOWOCXoh2Z1
	1ACcYTGDvFZ4y6uwzrNPZmvUahLVgXXfpGegnua+RLPjj9SwnrfQE1wVVrB2EByJZHPpJd
	qnSnPn7xcHhI0+nBaVA6nNWnwPBpVFyMR8W25CKpOQg6C9hkG67oIm59pbcgP8i/m7Jcg3
	TJ8U31Qvtg0Fe8TAV49eMdrPfsngpZQrfMaPyRKbxySsH487/gHV4Av6dhvjrg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903895;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DTxCf4KWvffMFk9iuLCPPdKMYmtBteRJjh9rl/Rfhb4=;
	b=GCQk9rKWZJn5auRgE3RZuF7HW2nFLYOtZGbcD8/1ZpKD3tsCWZWIhCfjp8TqLCvfXvPvA8
	OYPNLL3oaldGDBAw==
From: "thermal-bot for Lee Jones" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: hfi: Pass byte size to
 alloc_pages_exact() and free_pages_exact()
Cc: stable@vger.kernel.org, Lee Jones <lee@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261203195529.3063246-2-lee@kernel.org>
References: <20261203195529.3063246-2-lee@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690389415.2286038.8826093612337391681.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e1b6fcb8ddf14115ead153671dc02e1e7027a64d
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e1b6fcb8ddf14115ead153671dc02e1e7027a64d
Author:        Lee Jones <lee@kernel.org>
AuthorDate:    Thu, 03 Dec 2026 19:54:12=20
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:43:00 +01:00

thermal: intel: hfi: Pass byte size to alloc_pages_exact() and free_pages_exa=
ct()

intel_hfi_online() passes hfi_features.nr_table_pages (a page count) to
alloc_pages_exact() and free_pages_exact() instead of the table size in
bytes.  When CPUID leaf 6 enumerates more than one HFI table page, only
a single page is allocated, allowing hardware writes via
MSR_IA32_HW_FEEDBACK_PTR to corrupt adjacent physical memory and
intel_hfi_process_event() to read out of bounds.

Convert the page count to bytes using hfi_features.nr_table_pages <<
PAGE_SHIFT, matching the local_table allocation.

Fixes: 2d74e6319abe ("thermal: intel: hfi: Handle CPU hotplug events")
Closes: https://sashiko.dev/#/bug/linux-213cb649-d604-43fc-b43b-8cb453a252d6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261203195529.3063246-2-lee@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/intel_hfi.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/intel_=
hfi.c
index 3273b8f..c15484c 100644
--- a/drivers/thermal/intel/intel_hfi.c
+++ b/drivers/thermal/intel/intel_hfi.c
@@ -456,7 +456,7 @@ void intel_hfi_online(unsigned int cpu)
 	 * even after having been reprogrammed. Keep using the same pages. Do
 	 * not free them.
 	 */
-	hfi_instance->hw_table =3D alloc_pages_exact(hfi_features.nr_table_pages,
+	hfi_instance->hw_table =3D alloc_pages_exact(hfi_features.nr_table_pages <<=
 PAGE_SHIFT,
 						   GFP_KERNEL | __GFP_ZERO);
 	if (!hfi_instance->hw_table)
 		goto unlock;
@@ -493,7 +493,8 @@ unlock:
 	return;
=20
 free_hw_table:
-	free_pages_exact(hfi_instance->hw_table, hfi_features.nr_table_pages);
+	free_pages_exact(hfi_instance->hw_table,
+			 hfi_features.nr_table_pages << PAGE_SHIFT);
 	goto unlock;
 }
=20
