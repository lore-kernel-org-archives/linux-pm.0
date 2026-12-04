Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344194;
	b=exZ1ir7G68SwBR9gIYbU4uXt6V8lEppyo8XujkmYprMOjUsWgv9dQRy1CD0PItrPERg4
	 YpiF85480NhZXIDvRFwTOJiCut7LlqbhgOcmEyl42OwBHlFiCmtD4NyfmzT2eGvi9B2/f
	 /AeXaIZ8xvkV4GvfmFrsPfBwQJcgXXm3Rfb3EEBUNF+1eR3JgY4TD+QcCF+pwxLRk76Hu
	 MzIg8uUUGKIf60A13beL9rRKOd9b9IbawxPeuRgAESgmT0XguHnSHYucVdJRIlVkC2Qfv
	 dAHDc80WHHzFeYeQrlbTZC+3gJazyG0suHyRJeXD5JIpXPIdWb2PxiCqekpPKaKYf4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eyd44JoduYlAowZcH2lYJrlvGP36dBJbZRtgr7hS0zU=;
	b=VqlJaeSQs4Bt+RTeVZ8C4P0/kRSNlFtlCVx4tNGigFaFAT+g5vFUHxK731dRiYqBYt9R
	 LPul+IumJg01Spkss9zaopT5E2FNbO8n3TIwFfYVqlDNXrpecJLEUHzY79QvboPH9FCq0
	 0h+DLfPwE90aBMbcSjD2St5KXPh9g8nN5udaZlcuw9L6Ct4Dxgfj+2aL5l7lBLs4EeYCU
	 Jrtj1Wqq0nh900/YCzP08mUbKfuGaCBhII9qPsCi4CRTkS94YBA/eHZCssFOUKqHPqGKA
	 kM06Vvj56xAUWZplfumSgyvjda4+spsiehZTexeKdLqNVuPQvpT9h8lyByTqzJBcAuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=MIM9aPNn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4B1606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 00:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=MIM9aPNn
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91e7fc8265aso4781666d6.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 16:29:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796344193; cv=none;
        d=google.com; s=arc-20260327;
        b=sdUKBmqMdefNC8bUR/rWQIJYnPRx56Sgfa12DB3WClYvNdd9B5sy44FWhXfzrAha8X
         nAlXHpM+NdxSIuPbc0DfYlim+lpkVjeDj13QAcZnAVDx6N7Fy3sO2Lshx7yCyAf7gLF6
         a5Axvv/1lTz7t+SZudcmFlvP16HWaeW4O8TzSy1jfmIvd9QUSGodh+jWZezJmWIoZ+Yb
         xUZK4QqBy8SCVKnD/O2Q7z7tKncM9jw0RVND7XKZwhpMAKXlrTIb8Ymd9M52MwmrOpoX
         vOTcfkswGwlzFjD8eqVJkUTo1CUnMH+iGJuh5ug3ffUeOPbKDznpcA45RkIbyeVFsyZt
         Nn0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eyd44JoduYlAowZcH2lYJrlvGP36dBJbZRtgr7hS0zU=;
        fh=Vt3YZ/4/71Xd7+nX/4MOhnjJpbSK4Ru09ooBVS32jvU=;
        b=LnfA8w10Ct5EbybAjvBXa7B8Vpcgpg2Ey8YkgB0GirCS+VFP7bauoouo5Z7h+WEhcv
         TT2LgYbqNgkie1qmjdo8e10Nh/YIF8uNXlwvgOV8EuYFLN/oeVHpFIinFZmnNiqJebkc
         UMgFDnNRNpjoMw6EPmyvgRdG7eET0ccnvuVOnpSwuXIyigjk35xnGNGbblyTdDEuzbhs
         831BVfwmjtmb5ECgTWqZH+Kx4Gdgtx7zYp3a43GsKScdckRrRXSQFYBex7m+UFTtGj6k
         ALAeodm+aGbhnSF4g0fMo4IoesQcpDpmrqQRDY72t8DMQ/ommst8Zu9QqifEZJOFi471
         duRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796344193; x=1796948993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eyd44JoduYlAowZcH2lYJrlvGP36dBJbZRtgr7hS0zU=;
        b=MIM9aPNn5piPanhF1BEJRePwqR5yLBKMZr1bjXGKiW24G14OKU/TUjvIMLcuw4RmnR
         IqEZ3ykAUe6P3Rxdaaczuw6j9RUKY23LrkZsC0j8cG3/02QzHuUMgRc9FJ5xTfBpeHCA
         x1ZKQ0GImuH9RDQykijK83ecDKZNRUeugmnRoefrevHqvrwZ+OujyPqTW5hNvpx0K5VT
         m6cjTD1+XAGHr5OfOg718pMUx9H9lqTIqMJQ38xmF46Mur0qyXU5s+3N2SaU5kkeimwk
         QkFmE2EHQVigor+8yy9qLabdrzqbblnnDbxziPb8zfFtOL6lhWCkOkbqQcFz6GhAnIXH
         1ecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344193; x=1796948993;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyd44JoduYlAowZcH2lYJrlvGP36dBJbZRtgr7hS0zU=;
        b=u6x9JetC7ySiW/gbI0PC92/OR6Rm2tzhXGReWl/Fd4BW5UyH6ZyTp41CNN7vEl6Gch
         tLPl1UsfV+xr8Nqb13YnBM9w8OIOLTKBmqBULZ9yxr6ifG5ZVM3NtNQ3GG3+WXHah9H5
         KaD76qyqWQRriu6BGZBO30tXmfzCto+sLONdB4Mg8Z/q5C1DBEWQY4J8zkJ3ZSuqd9bo
         G/4iwuvfDQXwK10Cyg4au98vCulz8QKDq2J8neuJUykjhkzN1+5ibB3Z7KBzEehdb+u5
         +cp4+fqEZQp5Vwy9Vvt6WVS2JE0La/A5P0rC9PhzbsW9COjYNgXSw2j6EQJWS3LFUtRZ
         ju9g==
X-Forwarded-Encrypted: i=1; AL+hErHsjXycUksDJaz0MiJY18DMBk3B75dWObRLFJYlBxTwnui5W0kg9Un2sEM4vYhY1IVCyLTY4bG/Jg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+iJWLUu484GBNtL3BSxUxIpw5Fudili+VuhDW+y44ep4AS51Ba
	QwMgx/ScnkaTuigTnGQxBMG9rXjIUo1b+GYyrvWKEeiVXIjzgrcLYu0lwSzsMsOz8DAzcVIvg9V
	xPaOYgr7v2LibyfRj2oWPNmh8dJEdZRxe3bJ7I89fbA==
X-Gm-Gg: AZFdTZfec/gDljxuKEZR7nY6INK1nKZSUuYYFDpovBSEvHXNVrvEkED00c4gdINb1eA
	eJmWOR5y57J24+SovuMDWUPDn87p+WIhSTTUAqZ0CE/hL8eTuO9fAxycNbPkMl7tdZgRlrAttqA
	agQt2z/1TI/tMxWq5uVN6vh5f70jQZvXRNgJmbletqRYjRjLIB5s/ENBzaV6L7EKNfc7ySs36UJ
	8NESoR6b4jAz+W2sUg9HXiXDHBskT+MXZ1YqpMjrhSa2kqMwOkOxAL5QVZBnSyHAiyx3ihOaEPy
	GBFocjZEOaixAQbdYUvsBoa5H3iQSF58f7QjUyIRxW+Vw8F0RPd120CQPxmLhr083UMwn6F8j0a
	3fMYK6Fbhl0hmfj5SC8DVMfGYm7Zp1HFiqW2Bhouv9EaLGZlB+nxYSNBbCW6UfOKYiB0fow==
X-Received: by 2002:a05:6214:29ee:b0:921:d99b:d94a with SMTP id
 6a1803df08f44-921e2471a52mr6623216d6.44.1796344192792; Thu, 03 Dec 2026
 16:29:52 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796073594.git.pgovind2@uci.edu> <10e19c83b81a221cfe2f01b3756e530b9742bf84.1796073594.git.pgovind2@uci.edu>
 <3e112b82-0b41-4dac-b7fb-1d1d3b3e1530@oss.qualcomm.com>
In-Reply-To: <3e112b82-0b41-4dac-b7fb-1d1d3b3e1530@oss.qualcomm.com>
From: Priya Bala Govindasamy <pgovind2@uci.edu>
Date: Thu, 3 Dec 2026 16:29:42 -0800
X-Gm-Features: Aa3M54p5lrmccWE9SUI5FRklEbezEbH7cvcRA1Hd7hpCAVQZYCb3qDkbylQlinc
Message-ID: <CAPPBnEYQ1CUZ0A_OZyvMYAXj22OD1QydJYW5PDaYtPDoO=uPng@mail.gmail.com>
Subject: Re: [PATCH 1/1] rust: cpufreq: Add Send bound for Driver::PData
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: rafael@kernel.org, viresh.kumar@linaro.org, ojeda@kernel.org, 
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com, 
	sboyd@kernel.org, linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	ardalan@uci.edu, zhiyunq@cs.ucr.edu, dzueck@uci.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:54=E2=80=AFPM Zhongqiu Han
<zhongqiu.han@oss.qualcomm.com> wrote:

> I think Send alone isn't enough; PData also needs Sync.
>
> Sashiko also reported the same issue:
>
> https://urldefense.com/v3/__https://sashiko.dev/*/patchset/cover.17960735=
94.git.pgovind2*40uci.edu__;IyU!!CzAuKJ42GuquVTTmVmPViYEvSg!NRHSNtIWgZSRlR4=
skB8ADNss1JjnBhQG2rhiHUftMHchYTMSb7H4yw9XtgfPzl9VfJtUcZY75H69H_kjdpa7rcH7mt=
y1$
>
> Please take a look.

Hello,

Thanks for your reply. I will add the Sync bound in the v2 patch.

Best regards,
Priya
