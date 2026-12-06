Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523335;
	b=biqnP90AXjt6lqDjuZAffqo4q/OpK6E5o2M9qE0hGBbex5RiR4+dj6LqLxA7xtReVOIg
	 fYwm+dpYS8AWUA9kkaSYgnaSjKSKxm27R3iJxl7lh7uUVPLZf4B2lX9MqOZ84579cipNE
	 Dzn0SEgnZNsfxwEhUYpj5DRNrIdyVHrqMCVUMNgQ3cljto04h2omEfpq/li09K80+rteb
	 OVRxSu7eLbw4MA7S2OQiWSqqVCE70GjPX7MbPEC+LJCD7MbliMBVRMsGpj3H96Ujv6GDM
	 yB1tVIMqy8sFNztibK3vmgx8671q6Cy1IT78emhbfrLuUyXR5qDTcubdNDbvtCmzN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
	b=e7TicuApYQgUFjVK2Ab5cj2nTQY3YKWmFdDL3zpbNq7jVV0UkM5LAu2TMWnpj1gjbFTi
	 i5VmJhZ+YSAglHa4yxLDdT6wOq7PSsjZcBCRm/KU/fzubLlS2ToodNTcLZd7VlcmYnU7E
	 sCbVDxzEWUFWflFwLYKuNs0g4hPZyK52VZCg/gWsWT6rUykQX+4RSnP3wN4D7/xC28Hqe
	 ZtJD+0IvVua28uxdvBN/j1QHnp9g7i0u6QNrvAFAcRzQ3ct8rh8bXFdjCTBjXs4spxfEv
	 lxyJzwfEaN17xqP1kTsbpWAdRL0XQ5GwazdHFMBXX+tn/ZxcJUcU9y0mgsq8zYs+8jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7BuU2TY;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A750606A332
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 02:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A750606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7BuU2TY
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38190551625so2680728eec.1
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 18:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523334; x=1797128134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=l7BuU2TY8aC0xOjIS+s06rmOq5cmWSEaxri+WiQHr59634S+b1BIc5ADxLRNmQu9HZ
         GWByi6Y6laH7P0aRHOxcx0vJr0iBzxi5BktnMlVAA/jftEnWuKGjyKWJPNe9gOYHkzG7
         CAik/OwBZN16HIWPo1KHszUOCf71SHKsVyd4IVq7+dgl7j+3zvbEdxLn3TuAVgbDAZ+p
         Hm+pfOfrtJ8UyP3YRC5d71nYNQYvVPb/qAXWv8v3XvtffWNWqTooUfe8bkYWJxfI5d7S
         aWBJqOxCgBbHIi5P6vKX3V3/y3sb08cGAAsmV71Xlsn8qVGPIpe7Nb0IgHAKTr+yBVf4
         8QyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523334; x=1797128134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=T0F0XywLpzNJEDKjXNtSv1WNXrLaE5qMsaCnuC6yZAP8OwUeoIWM3+Bqu9pZD04jqo
         VeWnPFnjQaBlFUdMP0BqUCUC0r/OEZu/FtsGowaAoATD59eu3zY4p3IcjOFvciWPCzk+
         s9tG4TXTD2gP+JWAXXqekPLMHOw3tqJ9UW20pTv8xt+N4V44GmsvOVWL9DFH7tVUv8/i
         YSWkliU7dktrAJK/lE3P9lEj1lJoMwTXh3sJkwExVe65OLzP3pf73wScx032dpUP0eGr
         AiPbWeNIPOERE02njKemS7NHxZrbOlUXOKB2meDgNISaMYGb59u1TMXz51U6SyZrnU++
         Q57g==
X-Forwarded-Encrypted: i=1; AL+hErFRg6EYXkdGlLFEFkrHXLlYHmjyuefvlVxZuYwH58wyGrLljLkfaw9f3Buzrxjjm2Q3BXe+TW+QDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEPB1Z0qsQf3KdSBx+tbF763cSDCLgTYSYd+5PBX+4UZ4VnGIz3
	I8NRX1NxV5t45Lyqy24RqLBDhvx9cMTtmoVCRqisMUiTYWM9BjHySms=
X-Gm-Gg: AZFdTZeN+WWqATVVjx3x8cqCkAQLBMXGv/ce1UW5mwEPyjuoBIyZcOinzQTPpCJU8Fx
	N7jYR2B1UjY+tn0iUJLrVWV5gs+O7HJYwdR+Dodj6u9WoMWPfmdTW2r5WAKqzeUmr9BRqWxFJ5U
	5jNiIRZniMYIqIINOrq+Jo2RxmunqpXpWO3EBAeJz3pjMdy3g5R3KIlSrBjZv0X3BP2BMQKTIe+
	wUMrMQxK1nqloM4x4Y6bEFvxSL4yvazUYXbMxBCx22dcghTWuVceykF5B9c2yo0C9MZ5TT+Ev2Z
	Lx9nl4CaTp/ln0HSkRRQ78XUjPVtJGJbYx+g1fOF6sJyEybv+pV5LnFRVWU7dh5bnBfRUsY7qz3
	vBexZeaotoPoHhE7K3noijxwvED35/vuvbQbBdWIXJF1lkMBoL1FTGCbMI4rXLS/KKdTicxh3xW
	F00q2l+YTWIfbXbewipZOmILeET4Pg2TTp8YfNi45dGvC5xn6FdufjPmZ+DDvk38KWiy5zfSPiW
	D16jBeDdIyEj23UkC9msE21lw23ArospAQ6Nbj9jAG+dc88SjLOubkrgPE2VgayaeBZAyc7LXEz
	XY3S5Usv0fYlq3mlBi4puDe7L60eYBORuJWtVjzr6bZxjC3dCuAZ3rIc/anoO6s=
X-Received: by 2002:a05:7300:ac82:b0:386:b621:d8ec with SMTP id 5a478bee46e88-3875218f90fmr8161032eec.19.1796523334091;
        Sat, 05 Dec 2026 18:15:34 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([117.99.50.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm28483047eec.0.2026.12.05.18.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:15:33 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: linusw@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	jic23@kernel.org,
	lenb@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Sat,  5 Dec 2026 21:15:22 -0500
Message-ID: <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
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

> I see there is a precedent for free-fall and shock detection being reported
> like this in the ADXL372 driver.
> 
> Still I'm a bit confused: is it *crystal clear* to a userspace consumer what is
> going on here?
> 
> Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
> and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
> that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
> IIO_MOD_X_OR_Y_OR_Z?
> 
> (Really a Jonathan question but I wanna raise it, perhaps existing
> drivers like ADXL372 would need to be changed because two wrongs
> don't make one right.)
> 
> The orientation thingy I don't fully understand, we usually deduce orientation
> from gravity and a mount matrix translating it such that you can see what
> way is "down".
> 
> Yours,
> Linus Walleij

I did some variations of what you're suggesting in the previous version of the driver:

https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev@gmail.com/

But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of custom interrupts, so I removed it.

And as for your orientation question, I can't really tell you because I don't know either.
The names were taken directly from the macOS driver,
and when testing I wasn't able to get an orientation interrupt at all,
so I can't really tell what it means.
