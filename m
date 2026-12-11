Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970986;
	b=RPxi/t2a0FuCJXmBykFsXihc7GqC0pzNYL3peiSWE5iqBSXltYyRb2fnZtmhEFMvc/cA
	 MO8ST+0L1e79rJuh8u4YMtR2AobqWOoWxrSgp/3HaTKHwYbvRtA8I84a2gVpLRDjpvSY4
	 9dlTsCoDCchdCdhaKTPeS07iAjkKyK6A63Jjm5TTJDNWhRtFmz1shQu5A6zvQDWV6bu/I
	 ZnAadCFRnHWDRPgWUZjL2aw4m+m5NcZkffe/9PUWdqTce4Va5GO0qFmXPVs3YYQkwjC8o
	 aJqLxGorvfWaIqwvTPgAL7XzwpoRyRDsHpSfycTCRIKbo+SH4QyxaDVzZkhaxV1iowQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970986;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UZhlcCCzY5lREEIVUqLtTVatCn4tAsjDp+K8W0Pi2IM=;
	b=tcaGV7o6yLWBaxPlQ4LHFrKyuRzxb0gNNpfJ2HStxk0t1TVzC5wXTSCu7qiZn0FKssTF
	 vxQb/9OdDKl8zgwVs6XuAlMyeiZO8R9SDAIljk+TQGlERWdMBL4MWOkAOf8A4aHAYB0Z4
	 aqiscb3ZKl/0zeX6sFWpZxh2ELgeKdElS9TaVIThUOcvQcoD770qZWI4pxFrMrIHmmHmk
	 30ZtbRKlxNzpVzhwuPAPmmPUqAblNkRhYkZUgexhJqSRbUf6tKkGggTGMMmpVvsB7ftle
	 6FOqeMBrQ+/9iBrliojuLw1RVTaYz5bbnnaUyhyXLSxNJmBVGKRUGQvTvwR4rs+whZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=bvT4t7nV;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD6D606A31A;
	Fri, 11 Dec 2026 06:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=bvT4t7nV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796971094;
	bh=UZhlcCCzY5lREEIVUqLtTVatCn4tAsjDp+K8W0Pi2IM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bvT4t7nVX0KkX8YAYl3L2cXrU24GMKiLGk9adVKA5M5sLfTgWiIx25+mpCiTjZSV1
	 WDa2fZvvpKwHQsgiLzRpOHR/bTkLBogD7nKncKTQ+PVTt8IehpMXetExuY6jNUP0/z
	 DfhqKx37yZH7KzQHOssVkm+EGPlUuu3T89iGV9yPuZTLPwpYoz1SK+74cbXfU0j6ap
	 sBGNhX6+V56ACg7TRCgodkbycQLIjoWXYKsKzlaSCzEVAuDd3atjQ9mlGLCKCguaab
	 dN6omuzmjSgzZDJwLG8jCkbuxitfEO+Nq6PO5BoHwZUGGNpjaBh7npiJRYcADYtg6t
	 1nOpo26cxJehg==
Date: Fri, 11 Dec 2026 14:36:16 +0800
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
Message-ID: <axuZ4Axpj/f2TeIc@ubuntu>
References: <axkojoXFqfR6LI0f@ubuntu>
 <874iclzceu.fsf@jogness.linutronix.de>
 <axp768dsfhNBI0vf@ubuntu>
 <87y09xxitd.fsf@jogness.linutronix.de>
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
In-Reply-To: <87y09xxitd.fsf@jogness.linutronix.de>

Hi John,

Thank you for the explanation and the suggested patch. Agreed that
recorded messages suffice for timing analysis of successful STR cycles.
We still need the console to retain a diagnostic trail if STR hangs
before normal console output resumes.

On Thu, 10 Dec 2026, John Ogness wrote:
> ... only disable the IRQ for
> the serial driver.

In our failure, printk runs inside a GPIO hardirq and under
wakeup_irq_lock in pm_system_irq_wakeup(), with IRQs already disabled.
The saved I-bit=0 in our original report describes the interrupted task,
not that handler. Skipping nbcon's local_irq_save() would leave this
state unchanged, so the pending SCMI interrupt would still be blocked
while the handler drains the console backlog.

> Is this the kind of thing you are expecting or am I missing the point?

Our thought is to defer normal-priority nbcon output from interrupt and
IRQ-disabled callers while console irq_work is blocked during deep STR
with no_console_suspend. An IRQ-enabled task or console resume could
print the buffered messages later, while fault diagnostics retain their
existing behavior. We accept delayed serial output for those ordinary
messages.

Would this be a feasible way to handle the reported failure, or is there
an existing mechanism or a better approach you would recommend?

Thanks,
Jelly Jia
