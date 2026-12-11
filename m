Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986268;
	b=u0Fo8fGEKp789mDF0XIN+FSvLESG14Zs2LmM33go6oJI06MlngrnAbChy5NKANAjsP5R
	 OPcPAAJWJDhxCv5Rc7f2caA2J9Kg0wCPmuDYPhI+WwGMDC3HaEWKa29gJnfObE/WUamcd
	 qz+2Kr6C1lSqxWKVHpUVsvSKQljuUgdT/Ua6OT16mjuMp6IAfHKdY0zVR+bxc3kvjDF3N
	 Nn07X5kkCG9YBweN5inK6K8tjatFH24SUZ3BmHU4dgPlyfGmiPxOA0kL5DFjg53p3Xr8h
	 eLHyar00xepej54G9DqCr226FBjODPniM59/qg9P+mbDSiUG/BrW0GKeg3ea4XwTdLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986268;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=SyRUgdAseFvQYY6YRpyMABcs2hVciKwMS9zJqw63CrM=;
	b=XiWQN9XN+zlE5zxNdOto2RMbVhHUMtZ1STmK+jY1Lf7li4OLIVaS0jS06vKAtaKBXJ34
	 DbdzqVJovfCkQMe8AEhNmD0/0xUsKvgZisEt/8oMI03IiCKZIigmc5jrpKMx7RbKnONsN
	 ZECM+bswK7SHyJnK0sPVeVO1mo2VL8vmsIiVfOSuSY7Abf/uEyR3dJH7hECoG4gRSujtj
	 U7+F/j7ytvcdt4pdyiJtFXlEUKmVwi+6ui8rTG/u3OXWUoMxD1/SIqwf3TPK4sepwvFxZ
	 xbwQyyAOPUzt7zfQgQiEsHZ1sDolnm9t2Mh02L9m81U5Ai72XLnypwZE8XfNk8smK/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y5xNz5LK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZAj3J3Cn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F97C606A31D;
	Fri, 11 Dec 2026 10:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F97C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y5xNz5LK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZAj3J3Cn
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796986265;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SyRUgdAseFvQYY6YRpyMABcs2hVciKwMS9zJqw63CrM=;
	b=Y5xNz5LKGB2KhbCAnhc5LmesTg71yHfTYi8K0csaZvA2AVwKNAnaruypSF+tknaNcfi3xn
	KJMP2EpzYJo1f/A1DgwmFFumrqNaWDPMvnWHNxuG+os3kWxVIYCHZO3aKhcm9yzaSGW+v7
	6zJUcYpl2nSGuW0/kmCfFSdDsI1No6s3zn3TdrnBtynqAP78cfDVkV5nt6Dw9bkZoKCRS5
	PNCPoiQRrjixrMoYOPCuY6mkGkpc4pKe351DfXPENoWmUnB/BrTzRHizyI6VpY49JXY8s2
	9KwuicUo4sniP5s6NXrnAAp+h8PhjLlAXCm1nHnlJjP//CnPHGGiBJ1oBfW4kg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796986265;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=SyRUgdAseFvQYY6YRpyMABcs2hVciKwMS9zJqw63CrM=;
	b=ZAj3J3CnoZNsCeNp9DS1o0jFhuZeNummkngSgQixsAPhcmJfTB9t7VDcwq/UEfZlyaE9JG
	j/PXodkSTW8iI0AQ==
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
In-Reply-To: <axvL4679AYEnExLU@ubuntu>
References: <axkojoXFqfR6LI0f@ubuntu> <874iclzceu.fsf@jogness.linutronix.de>
 <axp768dsfhNBI0vf@ubuntu> <87y09xxitd.fsf@jogness.linutronix.de>
 <axuZ4Axpj/f2TeIc@ubuntu> <87qzfow5ra.fsf@jogness.linutronix.de>
 <axvL4679AYEnExLU@ubuntu>
Date: Fri, 11 Dec 2026 11:57:05 +0106
Message-ID: <87ld5ww0o6.fsf@jogness.linutronix.de>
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

On 2026-12-11, Jelly Jia <jelly.jia@cixtech.com> wrote:
> Could we instead defer ordinary nbcon output only from interrupt or
> already IRQ-disabled callers in this deep STR window, while allowing
> IRQ-enabled tasks to print and restore IRQs between records? We would
> keep the existing syscore and fault-diagnostic policies, including
> emergency backlog flushing.

OK, how about this (untested) hack? You still need no_console_suspend.

For anyone that might be following this discussion, I am simply trying
to isolate what is actually desired. I think this can be a useful
debugging use case and with our upcoming flush policy flags, we can
likely do a proper implementation.

John

diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 85fbf1801cbe0..1d63cbffb8352 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -200,7 +200,7 @@ static inline void printk_get_console_flush_type(struct console_flush_type *ft)
 		if (have_nbcon_console && !have_boot_console) {
 			if (printk_kthreads_running && !console_irqwork_blocked)
 				ft->nbcon_offload = true;
-			else
+			else if (!irqs_disabled())
 				ft->nbcon_atomic = true;
 		}
 
