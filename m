Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798453795;
	b=N1xyTwvnTCRU1uqNgddwJZVRtIeLOs54+gtm4+Ndm75xkKZ4Q4qAWasbuYfdnzht5TcD
	 9hF1HKSFVDYOmM9ryp5SAVhzuy37A6hcZMXdO+xci/YZHHZW9T4SoDbolFh0hkM5a5YLZ
	 AB3bGAyHIO86Db4C6svZ64wrXFgfJuMKxYlzKdpkid/SCKLQi/6JKA8S0ZFZBhrQqUrd6
	 8tzAPrKSoBIPYgWCrp9PADCYZ5XpBggR6yaqnxnl5loKVUo6++vc6D0LhAJA4GGan+Ivi
	 M8o6yL4akAPpBUpvkYyMCgLJMXKMEQRXEZihbJ7mi9D/v6E0Z+d6iegXDNJCiFlgp0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gQfeZ70BxNAULSY1kscKGz1b6VJ2EtE0fg69akZtVbk=;
	b=2QK2CfoJEDH1odrqphBUQ9RpY3kuBj9UWjrHPJbDThMJdw8eBGCi1E01SNQb0BqWDOr9
	 Epn1xbVbGPrxmm5gnLGYXn1BLnAsXMaLEB39Hz1xJc+p/VgNEU32S6JwAYXOaeLYF0U8k
	 /OMufMPtydQgiAMCUsJyioHijIXqgjbDZw1MF13r1+RmgWdufM5IzW7lieoYbJaO5Ajzt
	 w4eBRkQbj8yJwrMXCwXTxf108smnZwVf9Lh0QJQFlM/Qh/+mm/eWLmrlhl1s0e6jvaAkH
	 iHME86T1jrDxNTF1QiPuS8RR3lvUdF1N4kH8v7K/XCSlArcwb0DtGGCc3vFjUEHIrow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3Luz3o1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04A7606A31F
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 10:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F04A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3Luz3o1
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9266a65edb5so22740506d6.2
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 02:29:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798453794; cv=none;
        d=google.com; s=arc-20260327;
        b=gF14W1SzZ1Y+MsXmS4ihhT8tlLWzn87S3FrH2kXiQRgZB5ZCIQY2GuHcLJhMgWWuGN
         3wjBoeCUDn2LvW9A+RvjHHQXAxvs4Omk61LUi2aDLJ8bzZA4P+sYeR7TqegtsXsYXfqb
         TQCZ1ezToArDSDj+dNodaK3S8erSWwiWUcnUOiQTHTzRbqTR6fAO6ZxVVl49/dCFMtUR
         DLmFqPM55S/dHcCeA7m5E5HtaWzDSZ6adqMPEXNT8UY9U4Gkk/lAB1NrGZ1vzFLRhHVY
         f2YvAgC4/WtGMQre9GBEx0kvIOaTx+NUocD+0UkTDLCZdH/NjSjnWLmev/3cXigSflxG
         iSUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gQfeZ70BxNAULSY1kscKGz1b6VJ2EtE0fg69akZtVbk=;
        fh=21T62FR5kukeKOKIS9/Eh/bif/YMJ5Yv6Amk3iAy8bg=;
        b=ReeI9JSQg7nB+k1nSCCaTyeeAsVUt2MT/Ex8Gvq7+NkI1vHVDX9va2K+PoUVPvzlqn
         uul7tINdgf+0gFq3h/nhrhpC5s+GsLW/j6io4tK3W9uKhuE6bnpzeTZlObmLQv2+3KoH
         1sjjRHwemUHP2qPXbGJcnQi+2QNKTYO7Luu8J9Xw11iwYb956hnHMr8+r2l1a3qJmpVc
         TiTEOgooc7chx3gxnUGHTIOiyoP7RSQVNVSjdeD4Dp8U2TItVyXe+R+um5K1oP3dBsD8
         02D3wOMsxaLTA+dJZ9dZSo9Xz18BFtUtc1aTgYe7JcZ7XWEsz/eJgx1kQL8lzN7cNnpa
         yuGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453794; x=1799058594; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQfeZ70BxNAULSY1kscKGz1b6VJ2EtE0fg69akZtVbk=;
        b=v3Luz3o1keDC0+A2xoCHft9nT8fMnPpqcgSOiwLQnC4qMvBENwlH3u+ChS4R2cj7BV
         WR3JWWVG4RWMjF6emNpPnzYQwXyzgAiYmOjU4kmeDT1wvR7YmsCHTHAY+YX1zxqZ7e9Y
         x0O6GkLhD5P+RY/li+oCdqvoGJ/zYALirahcFciXi5Y38AIrFOB52dXo5PfbJ5U8vRA+
         4Wa3lYE9DLQYLZ/W6/YYzj3ZqUl7ae0FZQWHuOmwj9TowXKUXmFM0wS4CFQ3g4P1tsV8
         xsTCFQJ/ztF57HmAVbF8T8mqT/5+JJmMwbFX5yHci99W532dnqETa5e6cJObiRccV4a3
         QXvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453794; x=1799058594;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gQfeZ70BxNAULSY1kscKGz1b6VJ2EtE0fg69akZtVbk=;
        b=0IOKdP+R0Mkl58osq5MP8UMmqXu3Erh4JjNhTqTUDwzJ0RvSfW/yQYK4dtiQwc+pGE
         UjA2kCp5fWyvoS3b9R1RBXVyGipVNqREZgz8fnx/C32qglo49w88dv2C00xI+xEPGgQ9
         Pw6+OqByL/B1+XDJxyoFPgMBGbV12IICXcH/P8V4aQdPuDVLBbt6LxV8lTU43qoTYUIy
         i3mHsuJP8lmK7EIxw+Il8b2GUazittDYf5CShIv2UUNE8ldJeAMaZ9iTASK39Uv0PhNT
         7tT8PPJOyTXoijLgxOm6CQhcDEXm3Sr/8ZbS9IcZ6WAHCp5ELwGiVBOj0oOrDTF5WtzR
         laiQ==
X-Forwarded-Encrypted: i=1; AL+hErG9N5ZaeBQ8lafF37uUUBxL20WX4LZ5b1k11wZEXFVXfeU4OOi2Nn+iI4TOGOGpaOkq9lJUa21wQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxZiiU5MnqgqfzjZRD8XJB/5FJJiZzOp6eMIj25psHvM3yQy8P
	7FSSyBlx8cU3dfCp35bxrUlngGaBdPzfY5r9RGADDJa9MsR8Fqmh0j5JnL+l/XDwVz2Gg8HLW7S
	Jwogg7+q5LWqgZQMptFfusXg0hdiHbbE=
X-Gm-Gg: AZFdTZftKyfgOnNA48GG/apfB540xRJPC+6y4kNlfSE7frCWYhWvXZWysmxXpsqxeAG
	S0VjONmG/VpM6kU4Hw14wjb2zIhO7V3u0K+NFLgyPAyqLUZ/7+toPpDSGKIL3B6hJj6VKrO1tZO
	E1H9KCv6rx9PnOWVSvXRW82/FePXjwHrVReBxPQgkjbf/lUrsAkzgN1cc2i7LJ08q2sqTVxBoJZ
	QixzZmmp3EPdVJ6Bti+9MDG6HaBIoFJVRei5KoVQ1lfs5P8Mnknke5xUQIBd23ygWpCEfrdggBn
	AmAkLNC1fFflfbXGtODSp8kbaQmyjXfX6VVxSYbBK4jjwzYzSwS7Op4D5yPcYQY0J3vKnr8x7q6
	8Zra4TohckAMUuA2I/4h+DVDHOz0pOUyKnvWhDQaZ4R+D89aEQlRc93k5H8A=
X-Received: by 2002:ad4:5ce7:0:b0:924:9696:fffb with SMTP id
 6a1803df08f44-9249fd8ffa4mr388966016d6.44.1798453793937; Mon, 28 Dec 2026
 02:29:53 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228101136.44877-1-qapkyy3@gmail.com>
In-Reply-To: <20261228101136.44877-1-qapkyy3@gmail.com>
From: Qy Qapky <qapkyy3@gmail.com>
Date: Mon, 28 Dec 2026 17:29:41 +0700
X-Gm-Features: Aa3M54pftXfsFeeFMLzDt6CiGL62jBu9f8M1VsPKZllIomfF1wR3AJOjmIZ1_-4
Message-ID: <CAA3hxsM=3SuBQ40FF3iiZW6PBcv1a31Kj9x=U4vJ-q-AcTnpJg@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86: acer-wmi-battery: Add battery
 calibration and ANV16-71 support
To: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>, Jelle van der Waa <jelle@vdwaa.nl>, platform-driver-x86@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026, 17:29Mulky Fauzan <qapkyy3@gmail.com> wrote:
> Expose POWER_SUPPLY_PROP_CALIBRATE on health mode devices whose firmware
> reports calibration support, and document it in sysfs-class-power.

Please disregard v2. It only contains the changes on top of v1 and does
not apply. I will send a v3 with both squashed into one patch.
