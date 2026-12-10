Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916098;
	b=uuESFpZAKiHOV5QcolyW85RgH6QE/8RdCOS5mjRpRFemwDsb6SUVby+c265yTp8GAId8
	 BYYpo3/qVZpp08nPzJfHV4U3ak4CRPt+A7DazcmDZwRZbma20O1yXNRbJIBLoReAv4eUx
	 SJ3lcLxUbS0DoIpfIn/M0mnQHtjtCMulNEWluHTA71hbGi6XisvkuDWywOxFGqEXiHA+k
	 4x+qxXrIPc4iBe991eDWET5NfkguNEeRUuJfNrtbRhYY23/+uQ3ZEu/vXrFeVU1ps5W7Q
	 QA47Q3aOtF3o2n4JbtxBLmdVp/aZivMHrAoFbJFvxRVRqmINPtrs8fC3x22oiA4N63w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916098;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=+vD1YDkeljXJEPHNwwHeA8YhIU/whfoD42opZ/lTr7k=;
	b=1kTSgTcavM1jH8Ecq+84U1bqKpp75qo9TLQy/V5D/ypVpjHPPQkr1CFkCkoRQ7ECLqGA
	 MPZOAtqnMMdXQT9u5XNtIYO/8xVRob0ZnjMVbBt9wBX8JgQI7VYopprQqsQ/lNtq1jXWt
	 +xDd8oqc7t9StBRDG1gLr7KDsC0w8se1bwHoFxRDoJRxO30f88kiXMHnEfuRjzePwx3g/
	 8m0ve+VGM5YwOYan03jMxHXCipA1lRWnDBHrU6U8c3IGB1ZU6MIw+EvD03tNM2NbRRTFf
	 zEH/M+F86RfXpveDcsCgzn05bjfJX972B7WUa887/5Ol6gaOj3KEV1z750K0fYhq+KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LytB1BTZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=36eYenzF;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA94606A327;
	Thu, 10 Dec 2026 15:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA94606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=LytB1BTZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=36eYenzF
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796916095;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+vD1YDkeljXJEPHNwwHeA8YhIU/whfoD42opZ/lTr7k=;
	b=LytB1BTZ2KVx+dh8tz1DibI1hlhog9j0ks79lDPDRLeLZnN/Kj05W6VxSX4h4H9bVkxI1x
	j/BIq/J1KtaCDHaBHPynpqMR9pxkT9JidwWHEy8ABeeKQU8vfEmJt8bHa6P6ScmZn/st3T
	IqcdLyUa2QT75scE2sgmoH/kcUYiUTDgISCpImGe5SwE2GFv+ENKNLFNaw9h7ywyyMirEE
	sf4bW8tfo901+1CWy863f/b8JL/P/vhVsRwHSd50iV9g7KbtfbVsMxKNpqtAMYq6tw/gT0
	6DJrpqnUV5T3K0b7kWujhdz83nm7VNyXzT2lJFI11hwLm/krc33KP7dWRk7PLg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796916095;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+vD1YDkeljXJEPHNwwHeA8YhIU/whfoD42opZ/lTr7k=;
	b=36eYenzFr1rrGvsxqHhEa1qgoaJx3OYXZDv3i7kudoG0gEunnFp5z64j/Cjn9CQJcJlj32
	vR6T379jyZc0HJBQ==
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: Petr Mladek <pmladek@suse.com>, Steven Rostedt <rostedt@goodmis.org>,
 cix-kernel-upstream@cixtech.com, Sergey Senozhatsky
 <senozhatsky@chromium.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>, Cristian Marussi
 <cristian.marussi@arm.com>, printk@lists.linux.dev,
 linux-pm@vger.kernel.org, arm-scmi@vger.kernel.org,
 linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] printk/nbcon: IRQ-side console flushing causes SCMI
 timeouts during resume
In-Reply-To: <axp768dsfhNBI0vf@ubuntu>
References: <axkojoXFqfR6LI0f@ubuntu> <874iclzceu.fsf@jogness.linutronix.de>
 <axp768dsfhNBI0vf@ubuntu>
Date: Thu, 10 Dec 2026 16:27:34 +0106
Message-ID: <87y09xxitd.fsf@jogness.linutronix.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-10, Jelly Jia <jelly.jia@cixtech.com> wrote:
> We need no_console_suspend to keep the console available while debugging
> STR problems. We enable PM logging to observe callback timings and
> wakeup information throughout suspend and resume, including the stages
> before normal console output is restored.

But no_console_suspend is only interesting if you are trying to debug a
hang during the suspend/resume process. If you can successfully
suspend/resume, you are better off investigating the timing without
no_console_suspend. All printk's are still logged and timestamped. They
are just not sychronously output. In fact, you can use loglevel=0 and
just look at the recorded timings with dmesg.

>> Are you trying to debug a particular suspend problem?
>
> Yes. We are investigating problems encountered during STR testing on
> this platform. The reported SCMI timeout shows that the diagnostic
> output can itself introduce an additional failure: printk in a wakeup
> IRQ handler drains the console backlog with IRQs disabled, delaying
> SCMI response interrupt handling. This interferes with our debugging
> and makes it difficult to distinguish the original STR problem from
> failures introduced by console logging.

Yes, it will certainly interfere. Synchronous printing focusses on
message printing reliability. That is why I am suggesting not to use
synchronous serial console output to debug your timing problem during
suspend.

If I understand you correctly, you want the IRQ disabling in
__nbcon_atomic_flush_pending_con[0] to instead only disable the IRQ for
the serial driver. Although technically possible, there is nothing in
place that could provide this functionality.

Below I have a horrible (untested) hack that should accomplish this. But
it will only work if the pl011 is the _only_ nbcon driver you have
registered.

Is this the kind of thing you are expecting or am I missing the point?

John Ogness

[0] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/kernel/printk/nbcon.c?h=v7.4-rc6#n1583

diff --git a/drivers/tty/serial/amba-pl011.c b/drivers/tty/serial/amba-pl011.c
index c5e3b120060f9..339555e993167 100644
--- a/drivers/tty/serial/amba-pl011.c
+++ b/drivers/tty/serial/amba-pl011.c
@@ -3131,6 +3131,10 @@ static int pl011_suspend(struct device *dev)
 	if (console_suspend_enabled && uap->port.suspended &&
 	    uart_console_registered(&uap->port))
 		clk_disable_unprepare(uap->clk);
+	else if (uart_console_registered(&uap->port)) {
+		pl011_write(0, uap, REG_IMSC);
+		pl011_write(0xffff, uap, REG_ICR);
+	}
 
 	return 0;
 }
@@ -3151,6 +3155,8 @@ static int pl011_resume(struct device *dev)
 		ret = clk_prepare_enable(uap->clk);
 		if (ret)
 			return ret;
+	} else if (uart_console_registered(&uap->port)) {
+		pl011_write(uap->im, uap, REG_IMSC);
 	}
 
 	ret = uart_resume_port(&amba_reg, &uap->port);
diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 5f8afaca88665..150868e713b23 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -1565,6 +1565,7 @@ static int __nbcon_atomic_flush_pending_con(struct console *con, u64 stop_seq)
 {
 	struct nbcon_write_context wctxt = { };
 	struct nbcon_context *ctxt = &ACCESS_PRIVATE(&wctxt, ctxt);
+	unsigned long flags;
 	int err = 0;
 
 	ctxt->console			= con;
@@ -1580,7 +1581,11 @@ static int __nbcon_atomic_flush_pending_con(struct console *con, u64 stop_seq)
 		 * and then calling into a driver that will deadlock trying
 		 * to acquire console ownership.
 		 */
-		scoped_guard(irqsave) {
+
+		/* HACK: For suspend, rely on drivers to have disabled their interrupts. */
+		if (!console_irqwork_blocked)
+			local_irq_save(flags);
+
 			if (!nbcon_context_try_acquire(ctxt, false))
 				return -EPERM;
 
@@ -1593,7 +1598,9 @@ static int __nbcon_atomic_flush_pending_con(struct console *con, u64 stop_seq)
 				return -EAGAIN;
 
 			nbcon_context_release(ctxt);
-		}
+
+		if (!console_irqwork_blocked)
+			local_irq_restore(flags);
 
 		if (!ctxt->backlog) {
 			/* Are there reserved but not yet finalized records? */
