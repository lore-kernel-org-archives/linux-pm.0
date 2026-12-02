Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177562;
	b=fZCY+A5JzJsJeU+lb7890BiXAu4X8gBrEqWaLy2DMNLQmbwwSJJ6SP2N5TijizJuJ+m6
	 MeHpBPVLv4UuicXQCuLE+gtqZ2F5JPRq7ejTC/7e70CadP6taDensp7Bd9SkfxDRCGBGJ
	 vBangMX5BfxoAqhneAwNt9QgShlg4KlKpW7hRPaxtoDwF5qBJDVnxchRT4ZZVXyEukRde
	 a3bEMc+NgIJLcyRGjqlQGBFG8J8S5J2mbJ9XQMD2HALv3tdsr//pdmfjPcJJir5fjkHg+
	 75h48ITZ8wM8jntR7nDPxEfzhVNbdqsh6UYv0fEA7hqVbCeL7ZFCukstEcskUL5E7cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
	b=vM6YQuc8m34iYqsSo1kgyA8JXgR56XfAjBesU1cdV3Ml/RUPSvITdNkBNvwh0venSrO5
	 aTzD+vFCB8yjr7xS0gc3Lb7tZ2cxicFR6Ji6YACK1czsSmUnOkrf/yMCRllzO8RIcUeAH
	 mCclD8cMdcCk3TnX44fJyb17csHMwZUvRkV1+akfL0fhOz/6y7k2rs5bRiELFJl8mtk1N
	 xQXenDmpogcOam9kpeIUA7RZNIv2k6SbI8O0wazPL+bCaHoV5vDRY9PFbaJAwow+WcMbZ
	 aHkD1l7LdsrZ8qX9bF42DgmMi541y3baCUXgqVjsR9qyVdFUH1IKIUkexmk40kdYlXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aX3DANna;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7A5606A31A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 02:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA7A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aX3DANna
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso5151712a91.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 18:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796177561; x=1796782361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
        b=aX3DANnalXhtQLfFxb3rP3YZ3wNKDCJGWeqDR6/GkhZGHxCuS+YOBEhMwSJ+bZqqbk
         GXcTFuveVl7BuoErVM+ooiajJxz2NzWODVAD3YB1oSe1r5xtVTUttZ4Y2K1Nca1Zb9hT
         uX5DgQhACbvlLw3Wr2HUFrLAp8rVPf0e66FHPelPV3bLPtEhtnUHFuVr6prI8+Vkh7wx
         rVcBdrYQMnNjRv0CVgEmyJykdYA5UrpmIfRT8goLAsowCGlLRjvQOap7Fr2ZXUcQNEuk
         +XloAIdIk+/hpLapt4QyHMsis6VFkHGwkJhk04hjF/TzragkwwLGb2lXeEKocI8cTezY
         8DiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177561; x=1796782361;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T419/zSFQlr0yX1HqbJseGqVC0x2sMW5k5JUHCmmcFg=;
        b=MlEx0Ve7O2cLNd+cg82x1b4NxESh32fUxCK6lGfwT/M6TomAUrUqbtETrhVwNxah/h
         hKJJuZnGaiGKfA60q4oZrMWqH0HhvXnTLEjs7x5k9NuAXf5gF+Hs5oGKtgXJhjPXOR6q
         FW778lbAPxz+8Rrxhs1r3Yc6pABuUZoF/x5SJ7TsaQSEDstfimkLTN4kTSrjG8WVHi0+
         2Z6DJJ73CPOJCjql4VQz9mph9bmXtGvv674YjsaQgKZYWyOEWx3CX279lbnnYY28jCen
         YRmDBwGxV6hbOwTW5bhnYKcZr99IsVyPEPUk7lOiOQX7YtOPhtWJ2NqaHLmIj3l+XxLW
         C2Pw==
X-Forwarded-Encrypted: i=1; AL+hErEj9Q9hDiVgOQ+eiTzaJCtnwiUWmFOxiZPdlocTd5IQCKGVP5asGA/T38celHHV4xWJjhRGwyEkBw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9mNh/naEYs9yIKyZl8SI7j/5R/DH7dMVRlD05LPxZBvhUj5RMR
	8BnZyZ68BVPQKX++0htYcZ+W91v5dtIRAiU7tIjUqB7Hw1T5Eh2Rk0tfbbArDrLgQIg=
X-Gm-Gg: AZFdTZcl1HgQH4y5s+wk4ERqZK3UKYpKvHxcralJGGGHh9+hWq4f31saTK8xend/pRg
	3XW8K7IYfgJvr5v8aU4I3p3qSdDXxirJJefIQUtKIJug9h6BuFl/8vux3eC0JJOi/zv4sJ22n1Y
	ecurmdP1SdpWAfTnJGjfgwReRD/fVRzyCePKKDi4z4YFo8/33DCb5d4CVRJEFp9UkJP/o2gMKs2
	XjXy33QjZSWJlYIePQH7I+DL0jvA2hhd0F+kUNS6BCh2qQthGDJH8AT32wJr1LE/5DOZ/p6SwvP
	soOSUuP9gtfJpv1TfClkxCXHXad1u4Anw2SuX1pf07rC9hvlvVY+D3o+HqO4h5kSI53s0gZUYkR
	Bl8ycEV5kCAWR7julU0eS8lYtMGBJqbDrAv7ozy5M6lavE49hqd8YblHX7ptjfaT07ZR8sfgE89
	hFRzT1hi9i1YEs51Ot2htJ1KpskxR8MIWDI5+Pb51HVAIzABfUZqiWYSnQwDaLGznqzdt4sD62j
	3hmrjNWJ3XPU6cP5xjo3jjSwk/1HZNozEmdNYlYdwSgc/qwqYXBGBg7W5DZ1rEYfsYEnGb2hxFl
	NKEU6XuI/QSKvCdhYHZD1kZ57w==
X-Received: by 2002:a17:90a:d2cf:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b41c7abf82mr40505617a91.8.1796177560961;
        Tue, 01 Dec 2026 18:12:40 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5210be133sm28548899a91.11.2026.12.01.18.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:12:40 -0800 (PST)
Date: Tue, 01 Dec 2026 18:12:39 -0800
Message-ID: <20261201181239.f00ecd55d127@baylibre.com>
From: Kevin Hilman <khilman@baylibre.com>
To: "Kochidanadu, Scaria" <s-kochidanadu@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Christian Loehle <christian.loehle@arm.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: Maulik Shah <maulik.shah@oss.qualcomm.com>, linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v2] cpuidle: psci: Allow domain idle states in s2idle for all CPU idle states
In-Reply-To: <3d3924f2-9fd0-4ca9-acc4-aa82bfb2f6e5@ti.com>
References: <20261117-topic-lpm-psci-domain-callbacks-v2-1-744884105846@baylibre.com> <3d3924f2-9fd0-4ca9-acc4-aa82bfb2f6e5@ti.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Kochidanadu, Scaria" <s-kochidanadu@ti.com> writes:

[...]

> The cpuidle and genpd governor select a domain state considering the
> next timer event and predicted idle duration.
> This does not necessarily guarantee that the composite cluster state
> selected is compatible with the CPU idle state
> requested by the participating CPUs. Should'nt the firmware act as the
> final arbitrator, rejecting composite states
> that are inconsistent with the overall system state?
>
> Thus I believe domain-aware callbacks could also be enabled for shallow
> CPU state in the regular idle path.

Possibly, but I intentionally left the regular idle path out of v2
because it's a lot more complicated, and I don't want it to be a
dependency on the s2idle part working.

While I agree that the firmware *should* act as the final arbitrator and
reject states that are inconsistent, I have very large doubts that
firmware does this today, and how we could be sure it does, so it's not
something that is safe to assume.

Kevin
