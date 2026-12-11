Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983797;
	b=YNumQKbMP3Q+FUQT9jEoHnwCOy3zQ5nzUVomHqpDvhgtE7wOiUkK0Ic2aSx+97P68j/8
	 qVn6Z2Zudfh0bMO2cMG0hkJL72FsHuL0jqcHpfZ/1Zmq6w+dgo0pE1RMgPJTpnCbFph4A
	 vZ/OMeJcTaR7ZSpNoaaup9C4+f4gXvEjzzJ89z6iTczGwbWpHTNcq/5ga3Yh2HxzoQYoL
	 DulBJlmHkprtxNb89vIGLL0ibd9WAUZiqYFK+z03qP/MTsGkDUHFme1HMyL3E6bKuBbty
	 wprQ640hwVO79QIwGZ/yvn2N1fuQmv4rhFnyzF9AZfOZ0Qq0DAjk165WrtF773/e5XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983797;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ycaLvZk88dCGxcaHieTJH0s7nlOJXn4NlCRrXSqeSwc=;
	b=PszP7aKImbsSKttub1pGLwPOavlnNhAZbxgN9YdbbRofpb77JwIckxQeFlrHRbOnlJ5i
	 uxtZjzBe7d/r//PD0duhKbEnKoVEev7lwzA14PYsdELxuhx0bvi1JKoe6KpCVjYUPqA8W
	 S94vWLtxG8dr95u8sOnpHNnPxCS0TxY6Zpwf4fvG9BvaUipE1p6lD6JIBOIceES4k/biH
	 LACMf/AXCefvdoiDh316+7tIaUWWOXWbbKNHECZACEvZ/e27HWvuRnR9w1zNhJNs4FVDZ
	 mhS0ssZclGh03uXboTwLUaGznrhsGDK/5I0Zo8cyGFcTDn6sDD8oF2Z7FOr9Gtym58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=NtamgTyJ;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C66A606A31D;
	Fri, 11 Dec 2026 10:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C66A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=NtamgTyJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796983904;
	bh=ycaLvZk88dCGxcaHieTJH0s7nlOJXn4NlCRrXSqeSwc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NtamgTyJomqYEFCbqQ/P0nXyfBoszt2f0EoxthfzUZypp5w6KGlCWqy1pUNqjqfkA
	 cF9nIoRGfGrjgRcgdq775UZwmIeViLNUbFRmrrWSV+yNPyTsyYK/NM3SWl3OI284r5
	 Ln0oxUtRTPXdn+lTfEv3wWHM8QkjTQ1AGRZ9MVOqr+NVOEwRlCoruWAlqV25YG2/Lf
	 yXQGaJqfiRgIHbWX4tUBt2jQ7pmohNepoA6Yr2cTGovUgG2Cxdrn2TtPpDviDbq15K
	 ZAGhovv7W52lgb4Zu8xSYcD0hCQLouF+Iqwfjl/Df6+YDcyN+HypF/w+VoUnuoMa8m
	 3/BRA30qlHheg==
Date: Fri, 11 Dec 2026 18:09:39 +0800
From: Jelly Jia <jelly.jia@cixtech.com>
To: John Ogness <john.ogness@linutronix.de>
Cc: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>,
	cix-kernel-upstream@cixtech.com,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>, printk@lists.linux.dev,
	linux-pm@vger.kernel.org, arm-scmi@vger.kernel.org,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] printk/nbcon: IRQ-side console flushing causes SCMI
 timeouts during resume
Message-ID: <axvL4679AYEnExLU@ubuntu>
References: <axkojoXFqfR6LI0f@ubuntu>
 <874iclzceu.fsf@jogness.linutronix.de>
 <axp768dsfhNBI0vf@ubuntu>
 <87y09xxitd.fsf@jogness.linutronix.de>
 <axuZ4Axpj/f2TeIc@ubuntu>
 <87qzfow5ra.fsf@jogness.linutronix.de>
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
In-Reply-To: <87qzfow5ra.fsf@jogness.linutronix.de>

Hi John,

On 2026-12-11, John Ogness wrote:
> but it will not
> atomic print in the normal state.

Thanks. Your change would suppress the reported atomic printing path.
There is one distinction about the output we still need for debugging.

The trigger is an ordinary pm_pr_dbg() in pm_system_irq_wakeup(), inside
a GPIO hardirq and under wakeup_irq_lock, with local IRQs already
disabled. During PM with no_console_suspend, blocked console irq_work
causes this normal wakeup message to take the NORMAL-priority atomic
fallback. Selected captured CPU0 IRQ-stack frames, outer to inner:

  cdns_gpio_irq_handler+0xa0/0x138
  handle_level_irq+0x54/0x17c
  irq_pm_handle_wakeup+0x44/0x54
  pm_system_irq_wakeup+0xe0/0xec
  vprintk_emit+0x1c8/0x2bc
  nbcon_atomic_flush_pending+0x20/0x2c
  __nbcon_atomic_flush_pending_con+0xac/0x134
  nbcon_emit_next_record+0xc8/0x29c

The GPIO IRQ was still active after 317 ms, with the SCMI response IRQ
pending on CPU0. Restoring IRQ flags between records keeps IRQs disabled
for this caller, so draining the backlog delays the response interrupt.

Your change also suppresses NORMAL-priority task-context atomic output.
If STR hangs before console_resume_all() without a WARN or panic, those
ordinary messages may never reach the serial console. We need that
diagnostic trail to investigate the hang.

Could we instead defer ordinary nbcon output only from interrupt or
already IRQ-disabled callers in this deep STR window, while allowing
IRQ-enabled tasks to print and restore IRQs between records? We would
keep the existing syscore and fault-diagnostic policies, including
emergency backlog flushing.

Thanks,
Jelly Jia
