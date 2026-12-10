Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885343;
	b=T2Zd/Qik/Igyzt6w6YQYgovuKs757Sm4tRoM9jHyN+kaifCACFha3QFRT552kdMDGHS0
	 qy7CK8ZgZFVazFCkyvuKgP1acIFQNYXQj1LUuXPn+EQcKaeV4WhNNVxUxjNoUwXEhdIGE
	 Cig8KATayjz0pgLA/AiSEksiwTX7+vMEQHXhwup+J7ovwaFp7jHmbGXLyMvlFtCHEM1u0
	 Nz3ESp+caenh26BWtgi94B6fjr6X/NZM+OoVFfNW+csTQ2qWW9IksimZlHlHG1/FRN9aK
	 PYzMs4nCyRSmxgi6yh/Y03XtLO6O6WgQtvej8cG/fO41Go6LL7PAl/MYmAfG5uTr+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885343;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=DW5sRZCZTF96jVNIkWY/PLViqoSm6d6xH9/bniQ3sG8=;
	b=qSx27jLCYWPBDw35KQGLYsbl3Mu4KNTJFHrVNFk7nY7LVZnAMG79fpO5ihU79NcwQGBL
	 Yj5HljEXQgjsr/Nu/g9HX8Cdy6pyqQUtQI/T42sMfvuFEhaADcIBH3YJZZbAqsmZO4CNc
	 ZYBqVvKZHTBDBQ1ksD8jY73ibcux1AJzokKvmBl7Jpm+ZWHSwyPov5QEbl6vCsqHZbJA2
	 nJxTzoPW/ieYS5KoBRShOjYb4JKUMeJHOZd7oIzGMtRvDCFR1Rl846+hVkoF8vrW0hzic
	 jLY5z08XsWoSUvn1stUF5SAbMZraR0eprnStBp7TXfukcrDfR64YtfxKNxjc0ouniyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=ei9rCCCS;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B08606A31D;
	Thu, 10 Dec 2026 06:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=ei9rCCCS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796885445;
	bh=DW5sRZCZTF96jVNIkWY/PLViqoSm6d6xH9/bniQ3sG8=;
	h=Date:From:To:Cc:Subject:From;
	b=ei9rCCCSQbYXGhko81mPmJd3yl5lvVEcOsaewYbZ8cHV5tRYJcGdM3D20lf/DXVV4
	 jiow8l5OV1L4i/glE4jUun5tqFQomYbFvMdh1LD1Q3rfozYLUbVYknvbfIRySFBihh
	 Tx0gElkaApK9kyvNh4/attS/V3KMA/8s/8jA6GX1jhJ3xiJN6ODy4W7tQSbMAvNTau
	 7lSSbtxmsxR/bDhQOjAXdoK6K1T0jbxGXskYl3LtSQnGkoeckNzoO1Kc0x/QHCof0a
	 s7yTNEhtKeJTd04CFmbUdZghfSOMYU4XwLQoj3JL3VYmIu26cGhuExocnnC2XFXCT1
	 39D/8ysOnVdKQ==
Date: Thu, 10 Dec 2026 14:48:48 +0800
From: Jelly Jia <jelly.jia@cixtech.com>
To: Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>
Cc: Steven Rostedt <rostedt@goodmis.org>, cix-kernel-upstream@cixtech.com,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>, printk@lists.linux.dev,
	linux-pm@vger.kernel.org, arm-scmi@vger.kernel.org,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] printk/nbcon: IRQ-side console flushing causes SCMI timeouts
 during resume
Message-ID: <axkojoXFqfR6LI0f@ubuntu>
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

Hi,

We encounter SCMI clock request timeouts during suspend-to-RAM resume
on CIX Sky1 arm64 with a PL011 nbcon console at 115200 bps. The kernel
is vendor Linux 6.18.50 with both of these upstream fixes backported,
and the issue still reproduces:

  d5d399efff65 printk/nbcon: Release nbcon consoles ownership in atomic flush after each emitted record
  9bd18e1262c0 printk/nbcon: Restore IRQ in atomic flush after each emitted record

The issue occurs with console suspension disabled and verbose PM logs:

  echo N > /sys/module/printk/parameters/console_suspend
  echo 1 > /sys/power/pm_debug_messages
  echo 1 > /sys/power/pm_print_times
  echo "7 7 7 7" > /proc/sys/kernel/printk

The following snapshot is from 2026-11-26 16:16:03, running
6.18.50-cix-build-generic #261125 (built November 25). An SCMI clock
request on CPU5 timed out at 326 ms against its 300 ms limit:

  Interrupted PC: __nbcon_atomic_flush_pending_con+0xc0/0x134
  Saved SPSR: 0x61400009, saved I-bit=0 (IRQs enabled)
  GPIO parent INTID404: ACTIVE, 317 ms since its recorded entry
  SCMI response INTID395: enabled=1, pending=1, active=0, routed to CPU0
  PM response ready at the snapshot: chfree=1, cherror=0

Captured CPU0 per-CPU IRQ-stack unwind (ichain, dispatch to deepest
frame; original frame indices, stack offsets and symbol offsets):

  ichain[0] (+0x3fd0): call_on_irq_stack+0x30/0x48   <- entered via call_on_irq_stack(): fp links back to the task-stack switch frame
  ichain[1] (+0x3fc0): gic_handle_irq+0x58/0x260
  ichain[2] (+0x3fb0): generic_handle_domain_irq+0x1c/0x28
  ichain[3] (+0x3f70): handle_irq_desc+0x40/0x58
  ichain[4] (+0x3f60): cdns_gpio_irq_handler+0xa0/0x138
  ichain[5] (+0x3f50): generic_handle_domain_irq+0x1c/0x28
  ichain[6] (+0x3f20): handle_irq_desc+0x40/0x58
  ichain[7] (+0x3f00): handle_level_irq+0x54/0x17c
  ichain[8] (+0x3ee0): irq_can_handle_pm+0xa4/0xf0
  ichain[9] (+0x3eb0): irq_pm_handle_wakeup+0x44/0x54
  ichain[10] (+0x3e10): pm_system_irq_wakeup+0xe0/0xec
  ichain[11] (+0x3de0): _printk+0x5c/0x84
  ichain[12] (+0x3db0): vprintk+0x28/0x34
  ichain[13] (+0x3d30): vprintk_default+0x38/0x44
  ichain[14] (+0x3d20): vprintk_emit+0x1c8/0x2bc
  ichain[15] (+0x3cc0): nbcon_atomic_flush_pending+0x20/0x2c
  ichain[16] (+0x3c50): __nbcon_atomic_flush_pending+0x144/0x154
  ichain[17] (+0x3be0): __nbcon_atomic_flush_pending_con+0xac/0x134
  ichain[18] (+0x3b00): nbcon_emit_next_record+0xc8/0x29c
  ichain[19] (+0x3a70): printk_get_next_message+0x218/0x224
  ichain[20] (+0x3a40): record_print_text+0x64/0x1a4
  ichain[21] (+0x39b0): info_print_prefix+0xc4/0xf0
  ichain[22] (+0x3920): sprintf+0x60/0x88
  ichain[23] (+0x38a0): vsnprintf+0x20c/0x59c

At T0 the active chain was formatting a record in vsnprintf(). These
UART output frames were only in the unordered raw stack scan (iraw),
not the active ichain:

  iraw[+0x3b88] pl011_console_write_atomic+0x84/0x174
  iraw[+0x3b78] uart_console_write+0x50/0x6c

This captured the IRQ handler inside printk record formatting, rather
than in PL011's fr_busy wait loop.

Thus the task was interrupted with IRQs enabled, consistent with the
per-record IRQ restore fix. The wakeup IRQ then entered printk and
atomic console flushing with IRQs disabled. Its handler had not finished
at the timeout snapshot, leaving the SCMI response interrupt pending
on the same CPU.

During PM, console_suspend_all() sets console_irqwork_blocked even with
no_console_suspend, so normal nbcon output falls back to atomic flushing.
The IRQ-side pm_pr_dbg() can flush the existing console backlog, not
just its own message. Restoring IRQ flags between records restores the
IRQ-disabled state of this hardirq caller.

Other CPUs also generate PM logs through async_resume_noirq(). With
!ft.nbcon_offload, nbcon_atomic_flush_pending_con() can take goto again
to flush newly appended records as well. At 115200 bps, 8N1, a roughly
90-byte line takes about 8 ms on the wire; about 40 such lines already
exceed 300 ms. Repeatedly picking up new records can extend this further.

Code inspection shows the same relevant PM blocking, flush-selection
and retry logic in current mainline: console_irqwork_blocked,
printk_get_console_flush_type(), and nbcon_atomic_flush_pending_con().

Is this normal-priority PM case already known? What is the recommended
way to avoid draining the console backlog from hardirq callers while
retaining no_console_suspend?

Thanks,
Jelly.Jia
