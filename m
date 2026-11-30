Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028125;
	b=pIzT/6WrSca+3rvLXlwCiBWlMgCOaHgG01iqoRIZn1Y+oovLpOSKACfKzUwgKoVf5+4G
	 M89SOPG9JBVIPNWF8VBzDdVwVjAeuWttr2BAc+VOT8VG6uXH9naAV9foT+IXJV+IFQmQw
	 pgqF62dppOu/urJ/06rpmOHfrnmV2oKnSWrylYk2fL8FQxNqF8XHTtEqsbGN4bNhjnjdo
	 FS9YZwRWN/mWSv7Oa7CRaoDNugSmUv2njZ0HlelcE/8fO2qM02w+2S5xYpJ+xHM2LWECL
	 Tejv8TalMI5QcYP23uCHF2mmq2ibiM9922NQ7BQlmS6O1CU6ppKZBwoFjLA5+rhPyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028125;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
	b=nQJ1uAV6cAgJV/Uwllv6rt116H4NtYJmf72GooB0g/+kEKSHqz1QCEI2wwkx/GGpvJbB
	 fJkuh8+rolnHHHSbE37bYS7ziux8c5LZ4IGpqGzgK59xVaW02O/JJcs5gmVnytmUc7FiO
	 c0ikHHUVvpWLbDCUTtoE78ZXzPvJHLy+QxoZI+jDINXrdKWz6M85a0o3ZD9J8+2SukBWu
	 KTk9gG6gy4/Vwc8rYCw9TCZM/1NL9y6KWk/p8hM+Bx+JvqRksqb4u7Pj5bf8qw0I4Xj6N
	 nuwI4z/XMRiU4bX4Q7ADvrID9akI6S18uKooEe2m7uW/WlDAU3rKzTriYcV/XESMRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5BA606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 08:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF5BA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4d37b7b345cso895324fac.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 00:42:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028123; x=1796632923;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
        b=2ErN9A4eXq5/l4r+cdvt6NjETMqjGMK0l9ecwntIotj/CqO4/n8vU6xkmdm0ndSYES
         mce8ezVGq/9eWCjOeIbRWFW14dDB10cvhj28kty94MT2CWxXFSHt+RFwbZ0MnVB9AAFQ
         OqmVWcDAtNApLCuF5Y7JyyNDg67rmDCC9Xj+IoB619WUgvlozS674WGzm9MI58PCKOa0
         mXKN9YJdYTjNmvLkVL3tLHUJ7G/uKDjO5PkYGbd2DDnaDHpB7cYEEiz4z41MpLdfdXGh
         EjvUE2ISbC3kROgXR7rcr3TVBtEX2KcP5bxdKcU5SbGLkAeCm+kd37AzlZUt8DKZJ5wP
         uVlQ==
X-Forwarded-Encrypted: i=1; AL+hErH8pY1Ftsr5NUUgP4hwibOs9RFZNaIsKRCKxdTTB66wSi2N5wbPk6hbDrfsNNJhHIJeZS/V2aP87w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+cde+RCKB6b83ApZucya44nxhgIGypQ3b/F6DUW2mMxAVxIeZG
	VO8Y9qGEQmfMiE4/ul/jW1ph7Eda/A0dKSP1aT9RjdIahoTT/S7Fmosvyw5Q76vS
X-Gm-Gg: AZFdTZeEZ2+46RWOjelNNq4iS3lZWgSEqRdlo6WLPsbTv3cREVLNG+zT8YqdWGHe95u
	lVsk6S48OROZpHGBX29rhSkWoWvWdsN4VPwDW5TIvaKAp1wQDhtEFykSzFV6IZGRZ5oYXuU6Wiu
	4q3zxBy7WWkhWplAY4EZvqLN4xZQ32Vg1xdCzYOP7CLSFKt3MNeLKZlQWbnHCac+tDa2iQc3lpT
	2BfJusYkp0S8UBBIe7bzshoDPQapgMT4xWJypzn4lRzbTuOFvh57qu3Yx3fzRZB23DWh58D/7uN
	jw3dZ3TQIyGaCz/xv+p3HILgHx3wP3bqMD8oNjYvBe+lGgjgmqaf3VsSqVY0SpaMxsgrVy5n6ES
	HVrbcaNVJiSZQynRF58C5UrDe9kw0GmKD2Ds/DgAIG1wCXnbfCqwHoezPXxZIrP1To90KKs0CrJ
	P5DBbcOCAeIPkLkUd39XttD5AOloTRoFGxwu2070Gz27+mlZb5zT5HsrIES5Dk2lCTJFXax6FDD
	QgvRIwhAP4ruWiB9cMmZBQNo/ZcO1YGB/CTEmHOJ/vhjjfKcAdWnip7WFYyNv5zfPGyxXKtghxV
	rE0lMOUJERsAibvyDzo+h1tMbURISP94LFUw/PajCOvZWHPuznCJX7TIXMvEhmUFY94=
X-Received: by 2002:a05:6871:3518:b0:4ad:7e96:27e7 with SMTP id 586e51a60fabf-4bc8346c048mr33702281fac.22.1796028123454;
        Mon, 30 Nov 2026 00:42:03 -0800 (PST)
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com. [209.85.210.47])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60497300sm29770711fac.11.2026.11.30.00.42.02
        for <linux-pm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:42:03 -0800 (PST)
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-844a8bf7e25so5644088a34.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 00:42:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG1agvQJM9Wt8U48vXpxRTRQh4wu+hd3pBs48el+K/90BuVvytLRvwYg3hvUOQjL4S7QWUcBZNkwA==@vger.kernel.org
X-Received: by 2002:a05:6122:4f9a:b0:5ec:b6d7:9c86 with SMTP id
 71dfb90a1353d-5ee8af4a6a9mr20982604e0c.18.1796027788396; Mon, 30 Nov 2026
 00:36:28 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795094688.git.geert+renesas@glider.be> <awyaZluUxJKkStsG@x1g10>
In-Reply-To: <awyaZluUxJKkStsG@x1g10>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 09:36:17 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
X-Gm-Features: Aa3M54ppsbAw07rxi7d6jCOCNz-g8XEpE29N79D0meWC2wdxWntNl2AIVEscFPY
Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
Subject: Re: [PATCH 0/6] clk: Improve consumer field in debugfs clk_summary
To: Brian Masney <masneyb@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, Russell King <linux@armlinux.org.uk>, Paul Walmsley <paul@pwsan.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-clk@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Brian,

On Sun, 29 Nov 2026 at 22:35, Brian Masney <masneyb@kernel.org> wrote:
> On Thu, Nov 19, 2026 at 02:40:33PM +0100, Geert Uytterhoeven wrote:
> > When a driver uses of_clk_get_from_provider() to obtain clocks, the
> > latter show up as "deviceless" in the consumer column of the clk_summary
> > file in debugfs.
> >
> > This patch series aims to improve that, by introducing a new variant
> > dev_clk_get_from_provider() that also takes a consumer device.
> > When callers provide it, the consumer's name will be shown in the
> > clk_summary output.
> >
> > Sample clk_summary change snippet on R-Car H1 Marzen:
> >     - sata 1 1 0 62500000 0 0 50000 Y deviceless    of_clk_get_from_provider
> >     + sata 1 1 0 62500000 0 0 50000 Y fc600000.sata dev_clk_get_from_provider
> >
> > Overview:
> >   - The first patch removes the unused "dev" member from struct clk and
> >     the "dev" parameter from clk_hw_create_clk(): it felt wrong to add
> >     yet another user of clk_hw_create_clk() passing a useless device
> >     pointer,
> >   - The second patch introduces the new dev_clk_get_from_provider()
> >     function,
> >   - Patches 3-6 convert users to the new helper:
> >       - The Renesas clock patch was tested on R-Car H1 and H3, and
> >       should work fine on other Renesas SoCs,
> >       - The Rockchip HDMI patch was only compile-tested, but is probably
> >       fine, too,
> >       - The OMAP2+ patch definitely needs testing,
> >       - The Renesas pmdomain patch depends on work in progress.
> >
> > This series has been tested on R-Car H1, H3, and X5H.
>
> Jerome and I reviewed the core changes on patches 1 and 2. Feel free
> to add those to the Renesas clk tree if you'd like.

I had planned to send a v2 with an "of_"-prefix added to
dev_clk_get_from_provider(), and the OMAP2+ patch dropped.
Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
