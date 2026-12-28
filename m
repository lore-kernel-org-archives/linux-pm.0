Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468120;
	b=av5TSSrQWtyPwysh7jFi/ZxL6rT/6VcGHsAHhKysRxOFaAXrInmc/vrTIYDmlSMV1Z+g
	 IpyDEhXSwY7sHSv/42nolxOIzUPpJY4oDM2xmrqrz56KgR7oxiObjLQtjGmcjv7nGR6NI
	 r07D/+jdc6EwexMlKj90qbMYyjnEXyOr4LKToRmd/c5wKcgc4ZHQaErAps1PgR8F0/uWE
	 SVP+yFhvVtEKWt+64WoaaDYsLMud6Z1gm0u5dfIxDQNyGOvy8K2tidZqorwAQ28FgztqU
	 uorBq5TzUwvFSEsasFPwNEdeWjIxZB/OTVeHLnIwJLBFbvqqA02cOwcBGEMM/95ewFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468120;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-Rspamd-Queue-Id;
	bh=3R0X6OXTvLai3RpeivkVvuSE7CDDSs6TEXzbB9Sk8bI=;
	b=uwrwqPHlMIc9m2zxacMLIuZhvKLaVrLJLLpKm4BQe5miCwZgqp+n00vlrLcJ6kRV+cuU
	 FGqN3WoWSpTCAPsRIZ+UeQCdp+yb6O0l9KCANtEsc96woCPUZ/iKB+nuzrtkfuJtGNzI/
	 TqEz3+TLRgY4hlkpLFBlpoRfiDYDD3aIgNVkP24QQHcdCBKTtDX+Zzh5LKXf0HRLCghVV
	 OTpDPl0yFVs5lyQekE2RXA/nURZKcbc7RcSS0EQKETKZV8b3pdfIiCIL+7iPIBJaCr0tY
	 ILNuL1d1G+yAJfPAs5IiH2lxT30yFdH1wyqXG+FA+eNEe4EC/ec5F2sEchNzVA2IyWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hsal.es;
	spf=pass smtp.mailfrom=hsal.es;
	dkim=pass header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=j45pL50e;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E26E606A698;
	Mon, 28 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E26E606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hsal.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hsal.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=j45pL50e
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jydxH3ngRz8vMq;
	Mon, 28 Dec 2026 15:28:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hsal.es; s=MBO0001;
	t=1798468115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3R0X6OXTvLai3RpeivkVvuSE7CDDSs6TEXzbB9Sk8bI=;
	b=j45pL50e1jt2lt91xf7lPYrilTiwSBhskHbKbbxeNzu9GgfDMENp7gXI/FWAWNZkQ3Ak+F
	sumnvNdfGcbxxNi0fERvQBEafIfUWPiO97uEfcdN10DOIrqacsebtRt3ij+RODAStN7KS4
	RV+HS2/7bmrG2KV7h4pE2eDXTI8ChvrjOHiT4BqQp3iUdcu+NQHNQQP4I3SbnhwwfVmOgV
	Z2DoSrdEKgLY8x26SZucrRtaZOTDQWLA+tRbTUl2+i8mZY5bNGmS+HQm2Qq/2SrwTlMp3s
	f71PyWKarcha4iYe0Et6ht0rxUi9bds6HH6aRNfd5u6BlANYbSp6Vbwwg5kNEg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of hugo@hsal.es designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=hugo@hsal.es
Date: Mon, 28 Dec 2026 14:28:31 +0000 (WET)
From: Hugo Sales <hugo@hsal.es>
To: Oleksii Voronov <alex0plays007@gmail.com>, rafael@kernel.org
Cc: lenb@kernel.org, pavel@kernel.org, gregkh@linuxfoundation.org,
	dakr@kernel.org, johan@kernel.org, xujiakai24@mails.ucas.ac.cn,
	sashal@kernel.org, mdawid@gmail.com, flo@geekplace.eu,
	matthew.leach@collabora.com, linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-ID: <2096760396.105968.1798468111162@app.mailbox.org>
In-Reply-To: <179789462207.15228.13611865095687990943@gmail.com>
References: <179789462207.15228.13611865095687990943@gmail.com>
Subject: Re: [PATCH] PM: sleep: Fix deadlock on devices added after
 dpm_prepare()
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
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-Rspamd-Queue-Id: 4jydxH3ngRz8vMq

On Tue, Dec 22, 2026 at 01:10:22AM +0200, Oleksii Voronov wrote:
> I could not get a stack trace of the blocked task, so the place where it
> blocks is derived from the code and from the effect of the patch.

I hit the same deadlock on 7.4 with s2idle, on a laptop whose PCIe
hotplug slot changed while it was suspending. This is the task that
suspends the hotplug port, waiting for the new device, with line numbers
from v7.4:

  wait_for_completion (kernel/sched/completion.c:153)
  dpm_wait_fn (drivers/base/power/main.c:269)
  device_for_each_child (drivers/base/core.c:4107)
  dpm_wait_for_subordinate (drivers/base/power/main.c:360)
  device_suspend_noirq (drivers/base/power/main.c:1528)
  dpm_noirq_suspend_devices (drivers/base/power/main.c:1642)
  dpm_suspend_noirq (drivers/base/power/main.c:1686)
  suspend_devices_and_enter (kernel/power/suspend.c:537)

It blocks in the noirq phase instead of the late one, because the device
was added while its parent was already in dpm_suspend()

I tested your patch with pm_test set to "platform" and a test module that
adds a child device from its parent's suspend callback, like pciehp did on
my laptop. The child had async suspend enabled, as PCI devices do,
because otherwise the parent wouldn't wait for it. 7.4 hangs on the first
suspend. With the patch, both suspends I tried finish

Separately, what do you think of also adding a WARN_ONCE() on the waiting
side, and not blocking there, when suspend is about to wait for a child or
consumer that isn't prepared and isn't completed? Nothing reports this
hang today

It would also catch a case that I think this patch doesn't cover. libata 
links the scsi_device to its port in ata_scsi_sdev_init(), before the device 
is added. If the scan overlaps a suspend and then fails, device_pm_add()
never runs for that scsi_device, and nothing completes it. With your patch
applied, I got dpm_suspend_late() to hang that way, but only by holding
the INQUIRY for 12 seconds from a test module. I haven't seen it happen
without that

That shouldn't hold up this fix. I have the warning as a separate patch on
top of yours and can send it, and the test modules, if you want them

Reviewed-by: Hugo Sales <hugo@hsal.es>
Tested-by: Hugo Sales <hugo@hsal.es>
