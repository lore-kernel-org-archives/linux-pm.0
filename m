Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979064;
	b=B6kA2qt+bcukPu5QUytTN6MG1bkoBjJ0tBxEpTL5v61/HJHp8YDpzyNzqGS1we6Uy+ZR
	 cbX2rklqg+srtZvisBfWG8UZbQ6PMuP7C0nFKeV2xvza6oObHrJbzrjIyqtBJGGkcxIi3
	 gUb8me6T44BKntcrJVXM0obiPG+Fcu/F0gq1Rwkx4NRs3iz8oq1+2hXTk+U1aE9FFzKFF
	 5wQ4F95eoxMBXpMwhYAyC8x46ns+xxEe3nYEktZdZZD3/3+1qtmbbpPX4Sx9dveP2Xh02
	 Q091CweWYk9NjBPmFEvwOpiTpZ2DujeyEdA8FOzhODkAq9TuVvf8BW+yqfR3ozbbvUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979064;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ni7dafldh/tZQfXsy/wqGlFYi9/ztKgW9PJTAFYQKRs=;
	b=hGvLGSohA66COiMSbzGX3Wx1mN0Vmi7CLNsoaJH+WnkGvesxEVCkSzkSy4HuKufdy84p
	 X/jbj8PZE6sAZo3F0DfiEZcBjvcG27RXSDFrs9bx15Xse5qrLwypnyTh3AA3dXZPg9bd1
	 ybtITXh+c6BwKkeVMsdIZxsUzSzqogSBTX4rDL1XHYOD9G2ld3w3AejQqwEY3KNlokNn+
	 a5HQjiK8kHyPI/gY+VWtMzbJFOM0uScN58SkYIYHmmiJYb65jPzRndeGTLA0giCVY5W1L
	 gJ9anQ8AbAeR8kCMIEz+DKjg+IOUpevlkZUVtBtpcE87XZM1xs1bB7TlFW3EMswAgnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=ZnwZKSTN;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04A3606A31D;
	Fri, 11 Dec 2026 08:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=ZnwZKSTN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796979160;
	bh=Ni7dafldh/tZQfXsy/wqGlFYi9/ztKgW9PJTAFYQKRs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ZnwZKSTNRwh7HF0Y5hsxOMTU/1z8BQlwPAQY5HhE+McdfXynIGYBXX8pGf0bu0EGx
	 0iKPzV7MMz269skwbzKRuwe0Rvt1B3L6DZwzm9Wsjy8rpikiNOWeOxEwtYT/NAVMWy
	 0Bvu4CYS8RTzVaoS1gVAWPX58usndCbjAk1J/WvUJZ4mhrncQssUMY1a/WAbvS0ddU
	 Ilr31Sulbz4axdOasYEOE4uvPw2yY6s6Ij3RfWVNMz5bzM/P05NPgKZ+JxPShNH4IH
	 13uMjeagQ1ga3TV7/IcpQbEWXJFqPG6Cpfk0+z4tiJLtI2wmmd6ONAaFLQ1Z865BiQ
	 xBK2bH8lC4Www==
Date: Fri, 11 Dec 2026 16:50:41 +0800
From: Jelly Jia <jelly.jia@cixtech.com>
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: John Ogness <john.ogness@linutronix.de>, Petr Mladek <pmladek@suse.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	cix-kernel-upstream@cixtech.com,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>, printk@lists.linux.dev,
	linux-pm@vger.kernel.org, arm-scmi@vger.kernel.org,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] printk/nbcon: IRQ-side console flushing causes SCMI
 timeouts during resume
Message-ID: <axu5YQvZwGqTB/ef@ubuntu>
References: <axkojoXFqfR6LI0f@ubuntu>
 <874iclzceu.fsf@jogness.linutronix.de>
 <axp768dsfhNBI0vf@ubuntu>
 <87y09xxitd.fsf@jogness.linutronix.de>
 <axuZ4Axpj/f2TeIc@ubuntu>
 <axurDbZy_o9GOanX@pluto>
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
In-Reply-To: <axurDbZy_o9GOanX@pluto>

Hi Cristian,

On Fri, Dec 11, 2026 at 07:49:33AM +0000, Cristian Marussi wrote:
> cannot you simply raise the SCMI transport timeout in your
> test setup

Thanks for the suggestion. Yes, this is a debug setup, and we do not
intend to use these verbose logging settings in production. We need
console output to diagnose STR hangs before console resume, when we
cannot retrieve the buffered messages with dmesg.

The affected SCMI transport already uses a 300 ms timeout, and the
failure in our report occurred with that setting: the GPIO handler was
still active 317 ms after its recorded entry, with the SCMI response IRQ
pending on the same CPU.

Our concern is the duration of the continuous IRQ-off interval. A single
printk in that handler can drain the existing console backlog. At
115200 bps, 8N1, about 40 lines of roughly 90 bytes already take more
than 300 ms to transmit. With offloading unavailable, the "goto again"
loop can also pick up records added by other CPUs while flushing.
Restoring IRQ flags between records leaves this hardirq caller's IRQs
disabled. The flush loop therefore imposes no dependable time bound on
this interval as the backlog and concurrent logging change.

Raising the timeout to 1 or 2 seconds could also be insufficient for a
larger backlog. Increasing it further would delay detection of a
genuinely unresponsive SCMI service and could hide abnormal response
latencies. SCMI handles clock and reset operations on our platform, so
this matters even while debugging. Also, the IRQ-off interval delays
other maskable interrupts routed to that CPU, not just the SCMI
response. This makes it difficult to distinguish the STR failure under
investigation from additional failures caused by diagnostic printing.

We would like to keep the console available, but allow ordinary
IRQ-side nbcon messages to be buffered during the deep STR window and
printed later by an IRQ-enabled task or console resume. We accept that
those messages may appear later; fault diagnostics would retain their
existing printing policy.

Would this limited deferral be a reasonable approach, or is there a
better way to preserve useful console diagnostics without an IRQ
handler draining the backlog?

Thanks,
Jelly Jia
