Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740783;
	b=VTpezk9tg8wIB/OGDfOgOaO89B4Se4oZ9S2OQZbmpBro428Y5TA4QAVXQwspPqS888Wm
	 sVYxUxxc7UKvNJ94h7h/SehJRe0R4uzEu0iAGFxyGlePbwWcTPivsYOZlTAiijGih8F0G
	 GjAn4JyEe39188Yky6vjLxzdVxpbVFHIEspgmbxyA+LN6F6a1CP/Mtn1aa2WwKqSfNaJ3
	 wUBEba/z8yG86EqofNCm6t3jX+wr0I1XlsqKw9VLMvz9uK0aDe52PqtQvG0EZ+vnx4vdv
	 a6bfZUwRYvG8OU7qNVVpwXtD7URP9E9+UHrIH/DPCmfuggnm76Ij9euSAYOPxCs/fkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740783;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=y0GAxLE3DdjRnljLS4p2qDdVY8xiQ56IKX9OMRC5i40=;
	b=W4scEfs0FyXIHmwR3DrGJI8PIgUUEsnrD8FDawRw6ok1by4GKtMTNeAXL6EwKSUPafSH
	 5sDuRYf2abH9vGqQy4KdPAJtVBsbZ/x1zztixI1PajjPvofiMkEwN/fV1giGtKWTUGCnf
	 gEcWErTYHkyV/ZkAaKASKLZLVDdz/3CaCLkM88RDnb5Rt9gSAOdXlnovaHLFzmatgPaPQ
	 u1Lm0MdNxMRNaXKE5ieiS1Nkt0dTTTt+zQWOAogAI5NMudI32kEv+27CF7OBWKwM6e+Lv
	 tazm4jM1fgI3iHqiQe3scz/CteLog183qnwg0ejcVcBA5gQTEPfXlqp2zIjcu8GdciA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=aJIkjwoF;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6D2606A31F;
	Thu, 31 Dec 2026 18:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A6D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=aJIkjwoF
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B0A981D80015;
	Thu, 31 Dec 2026 19:12:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1798740774; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=y0GAxLE3DdjRnljLS4p2qDdVY8xiQ56IKX9OMRC5i40=;
	b=aJIkjwoFwA32a8zLWmzpUCui3igtlGBlv07pWSA7WxGfOOUQbLegwzrCA39cm98QYx0CMV
	Ch+fOTCJqmSMhSjD9SxwYxi760NioS9OKkZu2ltod+kZMJIvMaC0Xi0TAGJnZxUiWQv5B3
	+1uTljD7jvubLKRjlXxhKuc/sSHon/uzxMIAeMTELH49XZeffBJ52QgAae5xI0qr+9NsLo
	8uwI2LR8byKyemAQvyMuojZSyeCXWHoJdyH/nkjyQPETOU5EvSy2j4UVeq1ZVfGaRX+9Gk
	a4MGOCqk8sL6Eie8bdacNvkjmO0AFVcPu1lYcU26xmxKISMF8/+DouFUM3a1ng==
From: yoxcu <mick@yoxcu.de>
To: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>
Cc: Michael Auer <mick@yoxcu.de>,
	Sebastian Reichel <sre@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] power: supply: bq27xxx: retry a failed register read once
Date: Thu, 31 Dec 2026 19:12:46 +0100
Message-ID: <20261231181249.2228302-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220124235.ltozjuspsesmc2ep@pali>
References: <20261121204137.848173-1-mick@yoxcu.de> <20261121204137.848173-3-mick@yoxcu.de> <20261122120341.runjq4rjjgvob5y6@pali> <20261122201650.1155371-1-mick@yoxcu.de> <20261220120940.2488152-1-mick@yoxcu.de> <20261220124235.ltozjuspsesmc2ep@pali>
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
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

From: Michael Auer <mick@yoxcu.de>

Hi Pali,

On Sun, Dec 20, 2026 at 01:42:35PM +0100, Pali Rohár wrote:
> You could also try measure how long it take normal read in average and
> how it takes the successful one immediately after resume.

I traced all I2C transfers to the gauge for about 66 hours, with the
retry patch applied: 2621 resumes, 99500 register reads.

                                      median    p95      max
  first read after resume             2.4 ms    4.2 ms    6.2 ms
  first read after > 0.5 s idle       3.8 ms    8.6 ms   16.7 ms
  reads directly after another read   1.2 ms    2.9 ms   11.3 ms

So a successful first read after resume is not slower than other reads
after an idle time. I see no sign of a slow wakeup there.

Two reads failed, both with -ENXIO, and both were the first read after
a resume, 32 and 35 ms after it. The retry was sent 11 ms after the
failure and worked both times. No other read failed.

> Do you have any access to vendor datasheets or erratas?

Only the public bq27541-G1 datasheet (SLUSAL6D). It has no errata. It
says that a sleeping gauge holds the clock low, for up to 8 ms, and it
does not mention a NAK in that case. So I do not know the cause yet,
and it may also be on the bus side. I have not asked TI.

> I think that it is better to set delay in resume hook, maybe with some
> repeated reads instead of normal sleep, so we could finish the resume
> hook when we know that device is up

That fits these numbers. For v2 I would drop the retry from
bq27xxx_read() and read the flags in the resume hook until the gauge
answers, a few times with 10 ms in between, before the update is
queued. In the normal case this costs one read. Is that what you had
in mind?

Thanks,
Michael
