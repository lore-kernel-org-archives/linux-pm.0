Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173763;
	b=JGvIToGIAWhq6UdoInWeDkgGLMBvLqu+9Nrc+ZSDUrjkdi0Giz+yo/bGcXUX/8DNbBEk
	 2gFKT8Cs/sQ/vYU47Fy5JCwu9QW21doaxR81FLQOamweDEu65S7/t+dC3EpeRKeVwAtNm
	 bvrcn2UhN61KvmLBF1lP+uGNXk9DAIwQdXTjZIkiOo61W3FX0ChMNPJfhwC4QWQ4IHewx
	 obcJcIGlM9/8/LbTOS4LVfVHtHkchLqdKwsRyIrSRGISVDb4w3xgPdY/CGxwelcqQGo+C
	 cD2FyusJmYp4nqCvklk4458vuN5EfsroZrS1pUCncEQmSz8EKCMly02G8qZKjRqHsIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DF9PhqqIbMKCfzWxyiKaAYadrwNHfBbnemg6Q4fs6/c=;
	b=rfDFNYcjPII8mLaRXu8tdhg6ZMzZflWFMHmoufa3/fd12r+bZkggZi9z8/SUbCbP2w2N
	 awwOZ5qhgaJf3JyoXsfkhpsDHWaUGNKXxSbKlOH4gNbetOf0h/+wfo6gWRY6sjFxlBSQD
	 t7On2afn4soa0tTgFCbicNULJOydNmIoeWyGNgv2+3VJtkbpdDa4CeYH2/KDLfWHPfAaD
	 rt/3UscT1A5+9FCMBeZG8SQMf0ml9gUqEZ8x73XNR/CXrEH8toT0p2/mKuhrjRXrJ9CYT
	 W/HRB/x5fyms1AUwl+DnHe3znyfn6xLlqOE0+2g76bzJZkcd8RlElc+r2VwgqowC9AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ec7FT5Gt;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D98606A31A
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 04:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ec7FT5Gt
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38af265f23cso6748389eec.1
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 20:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798173757; x=1798778557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DF9PhqqIbMKCfzWxyiKaAYadrwNHfBbnemg6Q4fs6/c=;
        b=ec7FT5Gt5kDW08pAXHQ+2mX1vplgYm5GN+DdxACiIJ+RlOYuHptwaXl1cj+lmG60mG
         L9fuJ1wV9n95wwRl5qWams14ECpItU6PUtGINEdoZ+IFnyV50MXBaCSWA69gth/QSxaD
         LqZDq4/kEOkXtkAYnuKJRqmr3GEWbtwiMKrig2kx38jdDB9sIo0UgkVLi9cvIJLWOHmW
         4pOnRRop6GnllNPOpHzxI/zSXKPFKCJ0smECrtHQ59Vx7/8GymUFLYCYD3fv8ggl/PEs
         6eovHpXkdbX9A8adjkzVVCWSqdJBUKPgIcb/qxtPJp93FHkFupci/16CoOueX+DhOzEi
         vKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173757; x=1798778557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DF9PhqqIbMKCfzWxyiKaAYadrwNHfBbnemg6Q4fs6/c=;
        b=o9zs73wwz/QnZG4SOmPrpZ0kV2fzOBJEYbiplSI8A8t40K9HCT70MkcQJ5SqqpoG+b
         xEfKWQbQuA1zB1qkJ4D9L6hQDSYBVeIQFCJo5YN8tBjEwZZLD1xSENdW8cGuV3x19qrh
         vDgWLO3PoDtoB0zaL47VZ6kzbXQujDsfIOVm7H0SUoNp/peZToEQh5kF41G+8QxF3bEC
         UwlVZj3VzeYnjOLDF20R0fw1UOrJH8G5pgubT3hSnZU4MPc9nBFn9Fl3W3qkDQKZ1h/P
         PIzF7MbeZE3IFUNhgylTIWS3XO0PeLFKCO/OhnZBh9qUiFkGGTe8X/Zp17hwyz6u3LHN
         hu5Q==
X-Forwarded-Encrypted: i=1; AL+hErH3mVhItRWdLIYV2PMi/ak4BLW7XFG0BGr/7kbR5+YfzuhKKNcWApV6ORJ5ssQ6YaNJOoaWAhuGPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWR52o2GfzEi4OLVxe3i+AOMa2GD2Ipr0eS5nhJu3ItJFkQqox
	WilkTlRUaoym8NWhhH8uBgVg/OH40CIQnZubV9wOld+uzmm/vVCAbs6TJp9Bnlr0Yh4=
X-Gm-Gg: AZFdTZfnsxLNWrY9XINDkhnjF6U1QzwkCm37vGihHdtR2zPj1VV2MpGdmaoV+yiHhpy
	ZJUUk9RwkH6VPljdj/jbvzKxAs6LhCBGbFk/oYuF3JHn//EXNEWtlky/1XhblImJuYJeH6gyq+k
	H3duRdAzzDM25lqo43zOnEYelJa/SJwCtxhdlVwbHTjj31m5uibSbXpL6xEPhq1T9cu6guzwW5F
	4CJ7e26C+BxwIyC2NPyKNNoEVo3m0Kp+0X1p4SNPT3IFfl2yJA0jSaGiTzJBTbdLKV/vyR+XiZB
	KSpIYnHN2So9Bmda/8Gyu0k5euJwPfupHFu/zBq3GbpjWxOMXdK7LZPoCH54x6GmQZjuHEz+4oO
	7JvKWZsUbCFuV5az8fWx70ZnKVl509oCzPSiqkvXsIyOKoM97NCUKwa53r0XxoQXD0noWpgChG9
	924lXXXv1yzimEqUTzYUKkwEaiFG2DJXv/4ycKZYxX6+LFS20VW+9TMSQyDawSgMnCPF8cw7u2j
	nA6sZpOvKWrD2zgsYD4/CVW1rRq+GCbWpw1U+SFMRJbJlFnQz/556Ikxy+xPsBsBVYHfd6xemMk
	pTYfPGCSb8zPhGJH5KmsztgTbZEcgrK0pYxbGhnaRmNSG7Dv1RDueVwnslQ+Q7SX5LUNFS8WG28
	OhvWKcSf2FfP403qCk4NhjRn08Z9EMAmK9X/4TdZ/BizkB4k4tw==
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id 5a478bee46e88-38d013b2501mr13573271eec.17.1798173757178;
        Thu, 24 Dec 2026 20:42:37 -0800 (PST)
Received: from MacBookPro.lan (112-213-188-224.dyn.ip.vocus.au. [112.213.188.224])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm4345462eec.9.2026.12.24.20.42.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 20:42:36 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-pm@vger.kernel.org
Cc: Samuel Zhang <guoqing.zhang@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	amd-gfx@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [RFC PATCH] PM: hibernate: Resume devices when the image cannot be saved
Date: Fri, 25 Dec 2026 15:42:27 +1100
Message-ID: <20261225044227.50301-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225001229.42119-1-8@tle.id.au>
References: <20261225001229.42119-1-8@tle.id.au>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The automated review of this patch (sashiko, on amd-gfx) found problems
I had not: with only the main poweroff and restore phases run, drivers
that resume in ->restore_early() stay suspended (ccp), and drivers
whose ->thaw() already resumed the device get a second ->restore()
(vmwgfx). I checked both against v7.4 and they are right, so please
disregard this patch as posted.

That leaves option 3 from my note: an event issued before
thaw_processes() when the image will not be used, so that only a
driver that skipped the resume in ->thaw() does any work. For amdgpu
that could be a new PM notifier action handled next to the existing
PM_POST_HIBERNATION one.

Before I write that: would a new notifier action be acceptable, or is
there a preferred way for a driver to learn that the hibernation has
been abandoned while tasks are still frozen?

Trung
