Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341528;
	b=l1E7LXW5ZRnhERXN+QKXfb6dmr8MO7tgPme+zgxkGG9BommUwBuBZwO3SrZXMI9EKQtG
	 Ul5w/Ya/QwWn8WbPBsxg6MkNSoAMP3JxWFL6WKqrEW2WwTwjZ0A0gv69gWYzYjPLGlMIQ
	 BEO8Ov4+8FA+m9YbC9u7OvAkqoMtK5AmpD/XXz07xyJGdOOPMXbJqXP7gqm6/WMY4wZtH
	 8lGhqnRkz2Q3G1JUl8OEReI3L2q10bJrxCN6p+llMa9/ezhAv8Y5VfeHfuMlwAs34tZK1
	 gCPyzEQp0Am7zZKiiRNAz0sFFjNl/oXdhychggag4kHtrCpiVABvXGsME2tBfLWCUTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341528;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uIJTdfyPRrjPZBvC2u/vYS5cC+g4VxZRQZXdnwyBsvI=;
	b=TddXMoWZbOkd1LbR5xHQtdax2pBdrzf7leLJmkQ274xwJtDEMJGJ67Z6dOaALELcVh6c
	 /m9dhHk75c51ssj/++Hywii1fVjlOIlqH1Ucgu2QEHNisAn9prS9yGT6Nfi+x77oXQKug
	 rpPQ6zESzY03XExMA4y4Jkr8gJgv6pwxkThkXIVu7DwXWSy2hrK5BfOtBOmJSLKO8nWY5
	 f3XDsAqYMwclXFf8zwAdSKC0cdY+c0xl8wr6qqsGwC9Usb982P0BOmolMGJOrxajPyRk+
	 9lY5THny+Un8YnUBvtBjM/GRSGtcAt0uTTwh0ktHzfvXhA7yRDSiHb9vceCas9tv2RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNvyg6az;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B80606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNvyg6az
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4E41F01564
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341528;
	bh=uIJTdfyPRrjPZBvC2u/vYS5cC+g4VxZRQZXdnwyBsvI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PNvyg6az9HVqXPXijMflJRn8GZLYVcLFKb7UAh1ITmtZcLZtRLVUswjhx5gw0L+pE
	 ISQwB4e6lxwQffQZRPReHdC9U0qZyjFy6myUpzUG7sm0zsfQ7oQWksjBjsH6KD2jE4
	 uMJjT52R0vJ3YgibLVKjbQkYxENK9JEiLQwBZdBQxutDxLmiUfqrPpLUoLUt7hRSqn
	 6p3ndW8jZaD7OusNWfjG1k6HpWEpeg+eg93y0adFfpcpjuQqAO3L083hbkNJD4ogAS
	 iZgUrh9PfA3DQt1mKT7KoZY0vKEAqbn30YWaveyl3WvUYEekzrss7WszaVhw5442TF
	 qyHs2UUcdQ0JA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso557741e87.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:32:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE4yfTTzJ3EE7f+vbZ3krpfxAKM3IYYRP380U1VSKVs5ONe28uTYrdH1hf31CbGiv1pNCkhqiK0QQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtbK+xnMVgANwA7k/dQa1YIB8UtM5bdMK5PSP3r1uHYnOgw7+4
	BG1AV2tXVbzYrm9kBxvezTLqjqjeX9Hm42Wp/e8f+nOEolLjF73cUzVq0G95HNqntmUWFQ/PIDM
	tWezxX9QUepjPqyBbqG5B41qp26DHWAI=
X-Received: by 2002:a05:6512:86d7:10b0:5bb:7923:207e with SMTP id
 2adb3069b0e04-5c53630b278mr1061031e87.52.1797341526891; Tue, 15 Dec 2026
 05:32:06 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <f245867124efc29f329be54519b9990d6e8a9d62.camel@linux.intel.com> <20261207231230.548380-1-weidongw@illinois.edu>
In-Reply-To: <20261207231230.548380-1-weidongw@illinois.edu>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 15 Dec 2026 14:31:54 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0h3t0VzbC9m3AuYPucK4OP0tKiwknjmUk5XZhw9=e5WJQ@mail.gmail.com>
X-Gm-Features: Aa3M54r6NAYDw7MYxmW1upfr12dFNHpr8Y2I3ZX9ait7bm1Q-18yJ6UQIYPAQDc
Message-ID: <CAJZ5v0h3t0VzbC9m3AuYPucK4OP0tKiwknjmUk5XZhw9=e5WJQ@mail.gmail.com>
Subject: Re: [PATCH] thermal: int340x: processor_thermal: Fix trip restore on resume
To: Weidong Wang <weidongw@illinois.edu>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:12=E2=80=AFAM Weidong Wang <weidongw@illinois.edu=
> wrote:
>
> On Mon, 2026-12-07 at 14:38 -0800, Srinivas Pandruvada wrote:
> > Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> >
> > Need :
> >  Cc: stable@vger.kernel.org
>
> Thanks, Srinivas. Rafael, could you add the Cc: stable tag when
> applying, or would you prefer a v2 with it?

Added Cc: stable and applied as 7.5 material, thanks!
