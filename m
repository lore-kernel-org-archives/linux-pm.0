Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227342;
	b=N72oVUPSWFYv10VC5q5LovnfsmVW2pdwXQcrkTwGSNm8M9hctSXNlwjtS4utQho9LCUv
	 a8CkwtF8FoE8eq54EEM14Dcd13gL+AawMW2pk2DMS+9BgKiyyRQ3ikJOy6oTGyFYI5HTp
	 ceMA1UBkKLrYTPyR5AklCR8lhm+biB6pnP6WuyF73HUG+/H0Yw3+/Ils1IHe94j9xhaA6
	 DqILPjT/zjKvJhgG4uoHqzoS8DJjNRsxwFXjieasJNF38ziiMnP6V5u1Emb1fKCsMth7a
	 vulwXomx8C7CmLoZ9OuTMqiPEs2eQ5EBOBbgx4JnMD/tDHBxFDNYyT/zefCi2IQuDfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227342;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=U905Buq3jNvM1+vdznA4mZQW9AM/blTNvhYp5HQBFs8=;
	b=i15yDPmClE/YGGGBhKho1B9vBJpPTOVz/HPpZgdFJDNpdAZMyyZP6iUx2nDE520Q70Pz
	 VsY0hDrBohkYrQ6RdpCUoHy8Nd1aDZ4TQJod24Rm6ESy+kZ9jyA9yx9zk8PpwyO1hiNh6
	 PbJwF5KEj0cAxtOtJbZEK/OQwDxwViSvziJUbViTCWBHMoKYg2flBSRpmDUGg4oghvRhz
	 hgTiLVt0BQEJJ32yV+sJXINyc+Sh+G+LcQ9vv61WMljacrewEjzKeoi9T655OKcc3hbEu
	 oaBDrn5+LaQvLlYlLpYHZGp2514q4S+LcJfNY1Irbe8bvA0xW/nkAILTOTwO5shzeCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A546606A331
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 16:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A546606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso5268545137.1
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 08:02:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227341; x=1796832141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U905Buq3jNvM1+vdznA4mZQW9AM/blTNvhYp5HQBFs8=;
        b=z+0uBF5KCnsk7AHK9rP3lJTkjZFHBVbKPX2CsYC5KcYouchGxDKxOq9ZnZhlkhhuPA
         8nPmbLZHFI4wm3CSrc2m6VscIdYbtn4jnj3n9lkb7WuvWAmdLvaAe9Px+59NUwANTzPw
         cX2+Lstf3yrlD85N8HOzOz8OhmAO4xjauvQjqE1q+n/9An0/vEYL9wDCdaLlwp1kNPOh
         /B2xXaVzvHRfqenTQeY1tXSOCYTb4/2kEBUATNlyZv+72a64pb4AoBygWmDH3RDRU3O4
         k5SD/LdBaVknEEIsNMHhddQ4fA1mRlUhEXdKL4NFR1+ig4FHlhkQu1KKNEMx6+BeFh/A
         +bPA==
X-Forwarded-Encrypted: i=1; AL+hErFVWc6JBfgw/6GIqXtSrBC8JvGP6RkgJEzujRDwQU6+UsRcGgu0TP8ArAqtHyY92yO/5qUOW+ba9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9OXA+IDzHWml4ruWQwxcD1pwZJd9ZrbBzbWvxIIUvUZtB40yLA
	dbhQwsxvPuXrMdJM7jtI165F8Fm7sWjldRDXNeX1fZC99vOyyp3r0CThoFPi/XyW
X-Gm-Gg: AZFdTZcuMcrCeiguWcGhmAWvp32qe0BrqvhwaX8ucEQhJWT3cAvICGZROeatBBH5miS
	dKmNH0lrEX3uTOQFNGQQ4ZiI58mc7J4UIF4etgEYeM9SrfGJs/V7ebOCH6WJogbf/pyiNuG9Y7o
	snJrz3udcwX/dxvPpI7yo85IZgaD6xPw7maQttY/Y2n1slRsvpxytGooNUrMhm8v+iQIZZuV/jh
	4O3mwz5LV5EGOn9CsNEHzx9yId+d26Hu5ZnVmJA+6Fc/oB4vQMeOOHR658dJZDV0tUoacGFjI/j
	KtmQuqozAWq3LybgpK5y+Bjm980fN7ucnljSHD6EFCSrY4T5d018c/tfi+Ql450VxKJxXTPljd3
	FkMWoCzvgJ8f1d0GdZNEkUITMBUHpa9Onn9da0O44l0oPhn2gbVd/7enz5wdq9Whh+0pN2Nv4U8
	1MaiJ0Hv7vmwZcfQlgbDfdl0VsRi2WDCrDFfn5cYJoetXfZaAkospLcG3U6+nJ1k5yiw8MsMBHu
	9loCE7Z/IQbI67FX6jhmimigAzlXZB2IvpIQKzeoho2GurUqCYkh8iLFG8HGaButqQVjDY+JZJJ
	WL9i22uoNAwLtW6Na20ItxL+D2jCZ0EysmA1F2V2/3BKHokorips34qpi3kFoypD4h+zng==
X-Received: by 2002:a05:6102:604b:b0:7d2:7827:c01 with SMTP id ada2fe7eead31-7d7395c0d75mr21684051137.28.1796227341285;
        Wed, 02 Dec 2026 08:02:21 -0800 (PST)
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com. [209.85.221.173])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7d76b74sm41949623137.1.2026.12.02.08.02.20
        for <linux-pm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:02:20 -0800 (PST)
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ec690faf85so4625938e0c.0
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 08:02:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhB5jjOImgLmWJ6AnawEQ42eKIG4cYK4dLpRv7hZA+1nyNnChlJjdVCGf6va7GRDVFCYfv9VtzCA==@vger.kernel.org
X-Received: by 2002:a05:6122:628b:b0:5ec:e6b8:eb94 with SMTP id
 71dfb90a1353d-5ee8aefcf60mr30804286e0c.12.1796227340552; Wed, 02 Dec 2026
 08:02:20 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009165710.1320233-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20261009165710.1320233-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261009165710.1320233-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:02:09 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWjRQuo-uco=pU4cAroz++pWL20inzk+WmDKevVZgZ+ng@mail.gmail.com>
X-Gm-Features: Aa3M54q7XENqv8RtsIAvDuvgxcA2F-pinjxMmC4ZAzqf96tILUWtMP6LaPx5Rgo
Message-ID: <CAMuHMdWjRQuo-uco=pU4cAroz++pWL20inzk+WmDKevVZgZ+ng@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] soc: renesas: r9a09g05[67]-sys: Instantiate power
 sequencer auxiliary device
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 9 Oct 2026 at 18:57, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> On RZ/V2H(P) and RZ/V2N, the SYS_ADC_CFG.SY_MSTP_ADA bit controls the
> power state of the A/D converter. RZ/V2H(P) has a single A/D converter
> unit, while RZ/V2N has three units sharing the same bit.
>
> Instantiate the power sequencer auxiliary device for both SoCs and
> provide SoC-specific auxiliary device names so the power sequencer
> driver can manage the shared power state across the ADC instances.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
