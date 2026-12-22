Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955794;
	b=renIstNfloNQu8EGRg05+XW1EI1SfKRiTBQN+znDKaior2mS74UWYRV3gQyRfQP9RJ+d
	 yBJ8VLcDgFmaZXc+YXQO+MBvVkumThmKjVuDd2kF5kqgIsavpNDddkfLFTzKP7vtIX6DZ
	 oQARsZC9Fv3dtlNclYnFJb09p7YAmgl+U7u9e3YMxUcLTZBqoo/8rBPVno+E5ocpzKE3X
	 8gh2TgoWrl4v6140sfBxPoQqOEqRtIiQRZ0rNITC0KBw+++voF+TK92VlG1YG+XzeGQQT
	 yIpbCYBnBlrQoiqKANc6WE2jwyUwDlDzGU/ypeZc4vdXikK7WeVAXlHQBgPhOg07fhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
	b=dQ0vQAQwTYqkkql2Pd76jsIVHiNtjI1hlbCkE/w9OzYqinkey3NmS5F7K79kKZEHWit4
	 HDBpWG28Qfv9hjTgpdow9Rokufql1JNJ+tOA6cQ82KYfNByGXrwP7geRzmHtqzL0FrCDK
	 J5wiBfYfHQaC4DF+swVBYbZmTCG5hDzvy9es5Bl/2Vb/ACyOl+Yw/30T/IzL9WvQr/ScS
	 u/Yt8KHLFVgzChdDR2LxqZr6x+964RndGYB/w+EsZixdBXmg455EG1/S6IYySRufIo+/J
	 SCJbh9c3LuYsEBBZxLlimZY6bGOX1LNVGNdjTWLD3zBazivnlDovUIY3F3Fib+pWFCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jL1favyx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.131
Received: from mail-oo2-f3.google.com (mail-oo2-f3.google.com [74.125.231.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D129260A3809
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 16:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D129260A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jL1favyx
Received: by mail-oo2-f3.google.com with SMTP id 006d021491bc7-731620c118cso304069eaf.1
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 08:09:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955793; cv=none;
        d=google.com; s=arc-20260327;
        b=OJ9c8TDVkgMP8IL7X/Hj7hJMFof6+gmt44rcuOeh6LOW64JsENzOKSNXvqeORnexLL
         HUm8Ar9T/eFG1i8dTzypCb//DfG3NYxJyxooK4Yf9cxAFnxwLOzG2llYMehqI5PdOlWt
         S6d+W2Gz9JlZv9p41xN4rlEcYB1VnKwk27UiWxvhL5EI0KndNT3flf/UxcZB6UWWO7G2
         EW8FdQhMVfWr+OLX44w+uP43algbsEgvCoZVbQnUWEdLBN0mz7B0xX4mh7FxTTZgUq+h
         qBKWg7ANljZRB6mW7wSyo7qg/fXemIIVJsx1s10ZpYjiAWBBqI6iHo03CQrTCzDwY8mf
         MzEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        fh=2TLJavOfEPA2Dto/uGJoZjziqRFpVAXl1unRnm4yvXA=;
        b=oHiO1oj+XkggA4/B68QPq6EFPYb6hNON/82RDfdEQVFwnF+qE85qQkNeeHI1jfcQoP
         Qikx9ooJCDMU1bOKCCzGxX6g51B4IUKDGz0qt01YLCRxZOwEDdYIoFecN0vJ7coU4UhT
         8AAQvoSQoWsjBWycyK9sxOVKF3BAghRJ/tbSEJOCGgHVsQd+kMITv7CgDdMUowCDxQnW
         XsdXNT5qtGJ7nqwb2PAjdYB4HOlNECKUvvvpbeJ7GoFq2knIp/fOQRlrglWmfq2FyTy/
         poOnJ7co3Hbr5XTZBquQzyC+D8Ig8B7swjq182oSpeFcDOEpyhUO8Dft0Il5P6SWJ+iR
         G6ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955793; x=1798560593; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        b=jL1favyxueF4/FNVvK419Uy5Po/nHzg96ipN9Q3sB7YEH4Oscaw8kO3LXd1metwVGW
         LC5DXBA/gGLjYIM7/OiHcoHf9zWG76YbfDR2Mz4KAgZsVsG3s00Al2EA3vXn3OV0H1mH
         i/WEfrLLD7vHyVqKEl42jNP7+d7gXwrtjBJ8t5WHDMCfZtTDKuwLEVOBVX7GqXgMMc/+
         wTk9q+sosDZ8Lyu4fvzc8F3akGnIQiR26uVDb2H1VsTFXYkcScNCpRfmPFOsb1o03bHa
         WOhP7AghWjfFSiQjjje2e6EtpyI5U5xZRZkF5rCqysoQIGmV0Wz5x8AuG3aVTLWE7nn+
         0Uvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955793; x=1798560593;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5VIbs+yiUXyR9uHfKbvYbmWXDbSo8EZ2lC6A8jEHOWk=;
        b=AXkIXN5fLmMLzv1Vd6T49QaOtC59fZlkJ17Sl5nuZUJAjyJ73VsUaGHS6oN5vynhZS
         J0T1O41J/03xD8Ovp+5VS0suiFejq/HmXNVo8oUoaaUNzvXCFFfVu2fYxmowd0xgaUCX
         Zk4VR01hnxBuDYIvzbM7+6fjGzAveB4ba85C35S/Zpn0uBqpSi3O43wIp8EF/cd6ydqZ
         5hOU4DEkQRDbu/QfrcVNPxyi3tmDetDd8YfJXfLeLdAABJ7wOBYF3h/EtW+8sU8CMxJR
         MIvg637uE25W2TG5oG5/qfOGGdC/Z7xEKMlkmAejbzySL6Xk+BqlFWdov40VMgYcZiYm
         6iNg==
X-Forwarded-Encrypted: i=1; AL+hErGbttbMzsDd88SUKO7lAfmO54yCsOrV3oE4ucuvogPp7FnlneVmUOdzsQiPAoqbQMT5xQSWKAjK+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uElIJu9cWy2sjCTyXo5+Dz2xU3vruiLqS36kpBUTYolF15vfv+J
	Q2bGRH5sx0fv2kI6fEidmY21ZOZy1yNIs6Bu9fblsUWUaKotCr2+d3po3ZDM6c63HiUBJqgOL8t
	c2Yr7uTjjQSky+m3S8gPTuVGU5fv0Uww=
X-Gm-Gg: AZFdTZf+/tk2zwtgHfUsfVmAB9sS77KnSufNSVNbFAVlW1ZKs9J9vtg7c8ze+eESPhJ
	g+ZryE3s7ErGmLUyoPBhLkLjDzgsfDl/DuDYQqNZIGKT2um6kRQvixWTF5J4eDjtpPGYl5tdVeI
	sVbuNrprd2g4+8svVBZtNU8PhcxFjFN9/0csDdQRYCODHNLSd8vJnK7oUuCnSWBFaygAQDzz+6s
	HbufH5spRL0RZVjZHKvN/d7iGHKgpfZQ7Qck/Wp6HgTrlGfer2JyC3/zZD6qPZRjRo5TJrOKQ0k
	pQ95gPVaJH8Km8DpEEmo524eR+8nEah3wN7E9F1GPWN9QYlhH2IcIU+7sI9pHlc3ePovWpxHSyD
	czlt+2IAYdGCC03BPxM9OWVtR4b4sfkq/boPjSrlE+OkZ8GlJYFcHU3uM
X-Received: by 2002:a05:6820:2906:b0:71b:f012:5ad3 with SMTP id
 006d021491bc7-73ac6678cc0mr1931273eaf.54.1797955792878; Tue, 22 Dec 2026
 08:09:52 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:52 -0800
In-Reply-To: <1202461f-3e8a-456d-8103-5b5528aac203@kernel.org>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
 <20261220-power-supply-max77843-charger-v2-1-d84ae3806cad@gmail.com> <1202461f-3e8a-456d-8103-5b5528aac203@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:52 -0800
X-Gm-Features: Aa3M54qBwcvRw-u3JbJOP0GwFgHxWGTCT1PjTcoGZUg2TJDeHW7ouH4S356eOp4
Message-ID: <CANiBRxddOW7=VQ36Cbmonp5fzyBgCEPhf1VUNRufnHtKN8TXQg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: mfd: maxim,max77843: Describe the
 charger child
To: krzk@kernel.org
Cc: cw00.choi@samsung.com, sre@kernel.org, lee@kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> There are no resources here, so can't it be folded into the parent node?

Yes. The charger uses the PMIC regmap and has no separate firmware
resources. I removed the child binding and example in v3. The driver
uses the parent's firmware node.

In my held local v4 draft I dropped the dangling of_compatible
strings from both the charger and fuelgauge MFD cells (neither exists
in any in-tree DT or binding), so mfd_add_device() stops warning and
matches by platform name. I also fixed the MFD/MUIC teardown
lifetimes and aligned TO_MODE/HT_MODE status reporting with
max77693_charger.c. I'm holding v4 until discussion settles.

> For the record, the original work from 2015 was apparently never merged.

Thanks for pointing that out. I shouldn't have treated that proposal
as an existing binding.

Best regards,
Jiang Tianyou
