Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021789;
	b=zn8ALzXugOAZxVrL6306Dj0nYhC0ut5wC0K5X5vO7XQnZnw04zuBxxtsRrKTDlUK55w0
	 /dRYRojcfwNxm3L/dJUETAdK5bX01c0J8bK4t7ARrPHtEuXoNMFV1SkWq/xkkXEN5kQ20
	 vCnkJzVL33IUeKqWRZGRTZz11la/hKP/OCLE6cr4po6DzHFdhsXtp7HZ4G7vZVUjzdfNj
	 ncC4U+9oY5Ju3xilsaLI+vCSObNPQF7aSzuEqzTLYcscaL5Sx9kbxqDnt0HwC1VfRX0KU
	 cxVWvHabBXsEGvCyXxwUTDyDxWRYvs1EtQmJ5OJ9QQttfPaf7K2v5lCWcq3VSkt5lCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=QADLE/xTOgxUFYLwwP6oBnev+U5U6gM8SMTPoFgQNrs=;
	b=eXQdxQDKzaBRnkJTnAWLqHrrNehFHcxlC+U1J4wmXJyBq8slBAB9Xxfb9Y9T8GryCgCN
	 27A4Y7YOXsGEHqgpnKb4++J4iUA20pft/aB+gBUut7us1L9QlndlpXITupVaraD0CjJst
	 ZfK19GSFGehaANtZ5e7YKC+Hldi3o45/wXgXFtSaq2srJnrJCzQr0xD78Cubb3hHh1yG9
	 GLCFOgDNABGMSHUcWQDFgmOH257jZevNFiAt1WanmEI+XrQQoPZoGvVIX/yFQZs4QMWHC
	 BXn9n7OG9rzpw8VRP99q1ZH83ANa1zkIt33tIHS0h5KaPUcEpTBdU0Pr04UkH9wBrsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GJ2AtAbC;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF1C606A320
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 06:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFF1C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GJ2AtAbC
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so42266265e9.2
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 22:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796021787; x=1796626587; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QADLE/xTOgxUFYLwwP6oBnev+U5U6gM8SMTPoFgQNrs=;
        b=GJ2AtAbCMr+7LrrpDI/TLBS3mrCYZ8OWGgG520wX9S7Qx5WVJDxQv7ZFlM4CI+YQtV
         zgcUoi07AIrLQ8aw2OxR8aQgdpLETMAQIeHIvfXpfvk3/8bSityljcTVmgFJEwrKOUVo
         1EEtlh1n0jQmIzArIcLboWcmmmE0OPH0my6VFAxduykpQZwkru0vHyBnhaDrMrk4uF6J
         HtD3KiZCIu0Cp/+bmuAx2sPiNU7DktjKaxlscbmyAvBf1g1h5daZytmU5bvFghA1m7D0
         a8c5I5t4DdG3vixVQ3FnmjOanFjuxYgWnRaSwQkPDz1QVUa7ctjrZ6GGKNiZ2LyXY2gm
         Udwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021787; x=1796626587;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QADLE/xTOgxUFYLwwP6oBnev+U5U6gM8SMTPoFgQNrs=;
        b=NJwhQKIBOfrY+TjoiZATSlMCz5AWfE3XxS2MomX15ih1TLWE9luLQ9cqQZsvPYyBSr
         ukL1KXrlIdBrYR5X6hyggClSjBDhouCo4xc3EwKqkEI/p9QlFKHl0rM0JoXLUvnhcsZA
         g+w1K4p4KN0fUKfTlrTnzMedgvOJndtk4+LSozpBwDFFx8Rt3L1bwY3SPVBzwWBY/+1L
         CYTdbvHM8cBr3H5c2RUOySucNdLS/mpnrLKG3XUomeGObDQ96VLwRGh485wGRVlAL6qc
         wAIwcnAUg0wmESsgo3sDRM+1rpAV6Fgz2iR1lmn3n9X3zxFWc1GiRXLB01uVprkUjfhq
         NydA==
X-Gm-Message-State: APuU4Z/jJcgMewZKdFZvCf4IShS7SDUZRPMlDDbw82yH2tp0mmxgxTEX
	n8GBiT9IdTEfR9YOCxOLmllzpvlRj4NJE36nSPzuPxb9lSLkwQdBEbWntjNHr4yRLw6cskGH6Vm
	l1zSyKz8=
X-Gm-Gg: AZFdTZddEeB/78y4Azn6Gov6F8y70hZNJD8i3Okw44ssMIecI81R82ilTU5GWGcR6y5
	yyuYIayieDTZqLAwsQhAhhFAVxwD7RJOeNoL+arruqJciwVIcykmZ1VQjYr3kViAao2qiQa+ASf
	l8Z8XzjAalN9wlLv2IL6CzoQJVdcb+MpM8wte405SppzUEGThcmN69uv68uh8N7ng5IkgEyqQfZ
	Wp7rC0/J30wvRkV/rQKcbQtwAv60YjlAOe4mz2bBYI7WWUBmWeN5qLWg0qyxkcmRk4u/Cd9sWxV
	u8kRRqDQ8ypCahdY5q1Zpb3SukELEiSSgapSnNEiEFa+Anb8aDCmxcwQm559t/F1Lze9SnBKmGW
	PF3yltKEsym2zhFLblJowtk81h6bbi5GSGnU5zR39aZdN/95yjr+qaMZ4TKs8kMurmtqudsug1/
	TIORQhBDDwq1qA+icFjZY65rtpz2QvnrUZTGHYQBcUJ3KhyjNEqYJ+5nA0NSyoX0312sLbDmGHO
	RGVWy+DHiegKlRNn8DFuLE1b5rZ9hdGUhCGe+XthJQgdy8Rm+W2sLqTSGlSLxVmOjEC5s2ij3p/
	clU+d9mLAgDYd09/ycINnujaBzGNI1lfmA==
X-Received: by 2002:a05:600c:a115:b0:4bb:a5e1:7257 with SMTP id 5b1f17b1804b1-4bba5e19362mr248298425e9.33.1796021787236;
        Sun, 29 Nov 2026 22:56:27 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm601810065e9.2.2026.11.29.22.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:56:26 -0800 (PST)
Message-ID: <5a5bcabce1341b955a15dea5e8bfb86c77a50f7d.camel@linaro.org>
Subject: Re: [PATCH v2] power: supply: core: give each supply's epc_sem its
 own lockdep class
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Ryan Brue <ryanbrue.dev@gmail.com>, Sebastian Reichel <sre@kernel.org>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, Hang Nan
 <2122295973@qq.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 06:56:42 +0000
In-Reply-To: <20261129-power-supply-epc-lockdep-key-v2-1-0aeb53501340@gmail.com>
References: 
	<20261129-power-supply-epc-lockdep-key-v2-1-0aeb53501340@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-11-29 at 23:19 -0600, Ryan Brue wrote:
> Since commit 9f7f7a859451 ("power_supply: serialize property access with
> unregister"), power_supply_get_property() takes the target supply's
> epc_sem for read. Every supply's epc_sem is initialised at the same site,
> so they all share one lockdep class.
>=20
> A driver that reads another supply while holding a lock that its
> get_property() callback also takes is then reported as a circular
> dependency, even though the two semaphores belong to different supplies.
> sc27xx_fgu_get_property() does this with data->lock and the charger, and
> a fuel gauge driver in preparation did the same with its charger:
>=20
> =C2=A0 WARNING: possible circular locking dependency detected
> =C2=A0 kworker/2:1/60 is trying to acquire lock:
> =C2=A0=C2=A0 (mutex_#2){+.+.}-{4:4}, at: mt6397_battery_get_property+0x50=
/0x23c
> =C2=A0 but task is already holding lock:
> =C2=A0=C2=A0 (&psy->epc_sem){.+.+}-{4:4}, at: power_supply_get_property+0=
x34/0x80
>=20
> Lockdep then turns itself off for the rest of the boot.
>=20
> The shared class also makes a get_property() callback that reads another
> supply, for instance through power_supply_get_property_from_supplier(),
> report "possible recursive locking detected". max77759-charger does this
> with its TCPM supplier.
>=20
> Register a lockdep key for each supply, so that only a supply's own epc_s=
em
> is ordered against its own locks. Initialise epc_sem with __init_rwsem(),
> so that lockdep still names it &psy->epc_sem rather than after the key.
>=20
> Fixes: 9f7f7a859451 ("power_supply: serialize property access with unregi=
ster")
> Tested-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
> ---
> Since v7.4-rc1 power_supply_get_property() takes the target supply's
> epc_sem, and every supply's epc_sem shares one lockdep class. A driver
> that reads another supply under a lock its own get_property() takes is
> then reported as a circular dependency, and lockdep switches itself off.
>=20
> Tested on an MT8173 tablet (Amazon Fire HD 10, 2017) with PROVE_LOCKING:
> the report came at boot with a fuel gauge that reads its charger under
> its own mutex, and doesn't come with this patch (debug_locks stays 1).
> Andr=C3=A9 Draszik has also tested it on a Pixel 6, where it fixes the
> recursive locking report.
>=20
> This patch was developed with the help of an LLM coding assistant.
> ---
> Changes in v2:
> - Initialise epc_sem with __init_rwsem(), so that lockdep keeps calling i=
t
> =C2=A0 &psy->epc_sem (Andr=C3=A9 Draszik).
> - Name the "possible recursive locking detected" report in the commit
> =C2=A0 message too (Andr=C3=A9 Draszik).
> - Picked up Andr=C3=A9's Tested-by.
> - Link to v1: https://lore.kernel.org/r/20261125-power-supply-epc-lockdep=
-key-v1-1-c8a41b8a4470@gmail.com
>=20
> Changes in v1 RESEND:
> - Added Sebastian's Collabora address; no code change.
> - Link to v1: https://lore.kernel.org/r/20261110-power-supply-epc-lockdep=
-key-v1-1-39bd0a237a6c@gmail.com
> ---
> =C2=A0drivers/power/supply/power_supply_core.c | 4 +++-
> =C2=A0include/linux/power_supply.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 3 +++
> =C2=A02 files changed, 6 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
