Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796239491;
	b=40yGMpwzgpgPhwbCI4jXF1fjQS8C5HkaW/o3zlZe7Yh6BkaHupn37OWsPx8jrWDJS5qB
	 GVODtJQzkaVjVpOnjzQ0+ueoY9G7JWpBlT5igkyAHbnPf5oazbJ7F3ykuabFqbYKex7RD
	 8PapbdwDoiGr+jN7PNPDK7DLwvXJg2ejhKBOmtPm42NtzOYes9U/uTzPGClUGGtxrDENx
	 FIKi6KhrpXddbJPR4N/BTFHQ1uN0JPFgC8QuCmXluzUm3o0t8Ybk9/daXbhZEZlGUpcNI
	 ia6DmAebAMud+MR2Phzd/7xbGNlp0QmueaqnyAt6GpkeTtfoRTwHcQFAQ7eus8MGHJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kgv0bjIOJ8CUK/rPqbz11QDIfnlKGvsE7doIG+YM+xQ=;
	b=ZGf47xImQOkaaQkYy0bTcgtbGgUJV0leEvyrZaSIhUKB+il9MHWEa0b+b1t8UWXjFISE
	 kJy0QdXAWDrwmeij5sbQxDEY0vhXhoxnXrkqZxikYC2FceaPAk0yNrz5IpZwe/XcarLE+
	 QhItCnikganvlW4vL9723gVHORcTNOrkElXgaCUFgfu2MwaRlRfkW70Qfr5KEM/t3uW0L
	 rZPGwlwuEoVpc34c8R5CVebKCoCej1Yjb8GLJCa0HXO3KRTq6CMOq0xMYh9AMGDF49t1M
	 kNPwD0OQcFVVHzw2fppEB1SNcQ9QMdAkWtq3P9IvYfR/nw77jg+BCMr9tqvvVF3rWTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oOrKU4uq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307D6606A32C
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 19:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307D6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oOrKU4uq
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so9068200f8f.3
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 11:24:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796239489; cv=none;
        d=google.com; s=arc-20260327;
        b=k40VqyqmZMqLEU8wcl/G7dk64S1JJ66OLBQBEs489GQEMhXMkVBSkoLhGrnWUu1/Go
         9XrV9t6Ir9zX5Slikj6/5GugOj2z7qu7vVzk/Mx88nMW/AYNX6B+f1q1+/xWUGNgwZsR
         xi9x7vRNPgl0y9uWZW0nri1394OsMexmrkQmGIW7GcA0fYuIeacMn83j0wp4+h3SfGhq
         b0+W6sWNC4unUb7VSxOb4o10FiXeK7NNRSKc+aBggyFv5VGXgOcXNACXnsOgrE2qWOaR
         Nwz9vCNF510JGyJF/ccSDwcBf3WFBmoy5KDf/cOvWh3KS/k8S55kP3TDnDg+8lU6dbF4
         KFRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kgv0bjIOJ8CUK/rPqbz11QDIfnlKGvsE7doIG+YM+xQ=;
        fh=pVoIcpz8VHsppSb4+x5/BIJVsS2gTVQdnzSc9ydvTCQ=;
        b=drkJlDW5RQpgJ2F91wQQE9JTizAnPz2lCwWD1m9JSmji7NRCXbib+Nrkyc2jI5C4rJ
         QdbMIHDJn6Wp0N2KuLrJFIOPf40JAocp++hgj5TstrqRxuLfqNecb/gxKKoIIeYb9lgD
         dj9rwZvNteVdzNre9IGJdp5P+/zLG5OvdA/pzelL00ffDgQMBRdHdPRfz9vAIrjLNKHw
         T+gfnMpOSYR0T8Z++101nXmcsamAdyN2yPUaUZGnYWiIJs6jX3Kt2FQRIv0V7woJKLei
         CJwharllQtXjhMnZ3yQNfycrEvVahRVn0fd3iAKsKHt3PCQg+26DWi9I1pML5ORACg0l
         m7Lw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796239489; x=1796844289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kgv0bjIOJ8CUK/rPqbz11QDIfnlKGvsE7doIG+YM+xQ=;
        b=oOrKU4uq1QiApxF3ObsoUI97NEpBXJIlHBnGDVIlYiks4vIBg0xZ0AGDYUwwPQuskt
         bSWN2ZoZnsAXwpyvkU+C6R2Ln8PnsCidlzwaJpLhjPYMc+MTugTRdBlE9u7nvYkYQyft
         oIXDKJ0RCnTl6Q+10qSD9YvY7fwf3R6TC0P/xn4rTLEy5A6W4ULr7+Bhrc2iA6nNyYb3
         UTW9KDJPdpCmhOCG7TSFvb5H6PtrRzo3wYVgRcYOLXy0V4tWQb2YOtlRct8WfsLY/rNV
         +ygdoRMDWcaa4k3BOzuTbVEhIYobvUPZBbxK01NwVK+Wxh7YS0IcW/wgadOR1Nsp9pgF
         61sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239489; x=1796844289;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kgv0bjIOJ8CUK/rPqbz11QDIfnlKGvsE7doIG+YM+xQ=;
        b=jbWyQaLqnCBiyom77V/zf7vtM+UOsmAjN4UqcrrBeQO9jXXoJk2tcuOY3zs601vNE5
         Piu+I/REx2+H/jfyGtDhQR+d6eVBs3iZ4S3Q9sfVSHbAgW8j8cf8NAVFglllcm+sxiae
         L1e4d1TDW9vg69NFFmpK3gcSW/IPmybHClgI5tPBtkyiET67s7JMgg/pOTDq9y+OvhSQ
         wNdgaczwL/U3aoyuYCTtill8b1ToICYyzpEKSNB7ODm9W5EOT1G5I3xlrJAFaYK9Loc7
         WPwssyj7Y6ixPkALARqoUvBz2Pp2xJNnO0b0c6nWtEO5tD6AmYRa9/0pF5hw7gnb/LU/
         Ny2w==
X-Forwarded-Encrypted: i=1; AL+hErGbpamY34DBkJD6Q61G6j6I3TlEYzatrnTvdeyMArCviQhsGZBVTyrZRMZREPNnyNHEAm1bSpaqlA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/O4Hzyx9i2CDhWCKcozeY0+lNw1unWWBGonBvZqmSbbR37T2sf
	VSmAQZ6/bgj2g50ZpvqalyD/V0UeNmfGokRPZY6b/PoOppC/Oy2cpxTGs7nx83Mtlj22IwD58PM
	b7DEh3tGx7fZxh0T/W0FDy7NreOanHRrLdVzYFNY=
X-Gm-Gg: AZFdTZeDfPMtcn8DJPrDUPVNDL/xxDXW1qOCnwooYiGujBIsZR7Mjvgjf0l6hVUQOir
	4yIqHpbcHenDgg9joIktbbVa82eIrpaZJ0arYyuG1DvBRWO8pSeIXbVBquvNN5z7x6doLSThjQ7
	wa1VFPbF9PhWjcGlkWIuwnfnFpfbuBBqIUh93vkKS+9VwY3/BPUtqmug8bYqv7I/4ShewQqYdCw
	+bJBeg8cHQEcy2ZvcK7ZNQl1CUKjxWCiWdGuvccY9+T+Q/j42MEHUB3awG0I6oZOunJ/FPSAHg2
	2IuVoxN9hZSob3Usuy679X/af2bY+DxwXyVMQtlaLQ+K6Ipt+zS99rDwR010av3uUuN5+Iixfyy
	/PsO7MPRg+1Jz9Y1+EVnKgKTWHZPrP9OAHm8qG+ccurwt0rjbONhj4nc2zTDpV5ZiKfHoVW0j42
	BgY9HNUqc8GlEV6/lDfIfSRQOQwjimvgJBQaM6Kmd1RA/lOq4uLTj5Sq2YOjkSdB8b7Ouhzk9wN
	HCmU56xh8MKwGBeR2sP+Q4Jte7npccUOYl5278Uis+p3NkqJnwJWg==
X-Received: by 2002:a05:6000:2283:b0:4af:e519:cccc with SMTP id
 ffacd0b85a97d-4b546663d5bmr62432616f8f.12.1796239489150; Wed, 02 Dec 2026
 11:24:49 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <20261201061304.2825419-8-wusamuel@google.com>
In-Reply-To: <20261201061304.2825419-8-wusamuel@google.com>
From: John Stultz <jstultz@google.com>
Date: Wed, 2 Dec 2026 11:24:37 -0800
X-Gm-Features: Aa3M54rNltCZaqbH4mKLZqZWJG2fscLGCvEzxau00qbar4nSAA4d9fCQnVbXBkI
Message-ID: <CANDhNCqfZGSZjEHvU9mHLtK6JRLhyT4ROE_qjv6rNAjM=xbjqA@mail.gmail.com>
Subject: Re: [PATCH 2/4] alarmtimer: Extract alarmtimer_get_next_delta() helper
To: Samuel Wu <wusamuel@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:13=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
>
> Add a small helper, alarmtimer_get_next_delta(), that does the lookup of
> the soonest alarm, and returns the delta time to it. Additionally, use
> KTIME_MAX instead of 0 as the sentinel value which means "no alarm queued=
",
> so expiries of 0 delta can be handled.
>
> Behaviorally, this means that a delta of exactly 0 returned with no RTC
> alarm set. Now, it returns -EBUSY.
>
> Signed-off-by: Samuel Wu <wusamuel@google.com>

Looks ok to me.

Acked-by: John Stultz <jstultz@google.com>
