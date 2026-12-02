Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227328;
	b=JlyhxCbbmMxz9yOVfnxv8vc1G67QIlruLuGY03Ajb69D9lJYJXlMvgolLnIuL0Zxhcnt
	 rsASYtGEvgBWazKIa7xlgY2D0O1ZWLwOT6e3SM39cyR5Z6TAkUq0Q9wC391i7uvGfGosc
	 gevsnb1ifwCdzH06hLZ7x11nnS2ynZ1b2svfA554jdBs2e1R8Kyd57wCRSHQUJnWAs7Wr
	 xWZzzD7oyHTezm8QFtMdUk57AGDYbZVUo6g8eoRhCtmXuKXl0HEpJx71kW3ga/CqAdqnQ
	 DBqYGI+1XyvTheB8p2j0uWH4uyvlvSEEP2R3VeWJAOyj3P4PeVsID+hXuJquxL80zqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227328;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ghWMhO1ZM2QgVfUJGs/fgRkurmtUWMB5GODoNmxz5VM=;
	b=QfDFkvJfR64qC8EXZs5+SZIJ7o3+SnBpzB9T6MbHQerfTOq224DS5aLnM/rX5vkzqMfa
	 zZ2gbwT4KaDfhjDP9jLf77KW5MUfJlBaqTO+VgOL5cXhKYB+MJRzTmEJQgCCGD0Isp81Z
	 fFP829eZ16i2K4E5LXNdgXVnKfzhZWSb+hqbjCwBNIVDlAizplh8GYMLG45T+M6duzyeX
	 0lw83BAa/UuJzJD6ROlVUW68p/0E8+UFDKaN+j7eQ0Ds0RCyTL7QY5ZuE4SOlp3eAmhMD
	 7Q7d1MG+L/P1gkUPhsc9dZ+5ve+7nIwPlYnI29DKqmKgxzoTuu728z6tIDivsRbvc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F2D606A333
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 16:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F2D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8633b750a19so5061260a34.2
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 08:02:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227327; x=1796832127;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ghWMhO1ZM2QgVfUJGs/fgRkurmtUWMB5GODoNmxz5VM=;
        b=mYOpnQNijkSa0H3l6q1TyeYo2gEr3lrovVE/Iy4/UAq64cm+Pi7ZVbTFv8U+Fc1ppg
         Kj116vmTeZk92IBqcVdHk7vx4bgucdecNCOfXf7X5TYBcjAUWvPSE9SRFJg0a83+xlcL
         Id+MvFjl1Nu/oQyVMu7RqTwvHx7/pFLHdM5aLOTXwhpj1qL9WIQqh+HGIpWfEvqx4w/C
         F1G9OVP6XGjdigvMuPDSK97sIhnSfevn7SCVPXermNMYNNd9V5kiGWnPPe2sTqB9lvjD
         Us4NroPZcWFwkKCYtJsyWv1XA8jZq2IDEIK8ksE1JF9sfPjrBiPzDQPLqLbKGEl+xhz+
         6j+w==
X-Forwarded-Encrypted: i=1; AL+hErEdiPyT9FAMJAwHLXDJ8V4zbzGTvy7hTCZ72OxNBSt4uYhJSpALoz9UvWkSNKJ22XaTGGkkBAn8sw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9+z6vBiNvTe97QTgj7snLNWCDK0GaIAGMK2iB85ZRygGQRosYN
	brTnA78BHjFrL7fWevOWxWaH39dghFNeG+Gytv9TbE4JMO3r2EN4O83koCbL6iUj
X-Gm-Gg: AZFdTZfdhezYLTlj4C4ourlLosMcn8Ku7SIy2a7CEDISYcu5S1/7h7qLkJeCefKHTy6
	qB2VAB2M3BlbzNQZnb+cMO5xn1dj/44uTuVYXWjjI0Ui21Y1KRMasLhll7bU4/iV1crb7A5UlK7
	iFqA9t3MpOxWtEQHU7FdUdOpwVkW42bM4senTBC+qC5Y/EBeHLDpgArWYhQ5T1W27vXMfZ26V9L
	msvrH4f0h8wiYiR+0aU9ZVu8cElmq6QBmdQa0PJdTWvRpDbwOlJhCMQgecDM7zCF7+zNcdrPHZN
	dk1rtbyFFW66uUOKu32zBz6a4Kc3w5IzhL/iaYB2HrqG59dWQ/E97KnMO/UTJP1JKIUP/9VHnRM
	73rdEUvH2yLl+johu0ja6kZtP9rKH6Du7Uw5BNJCrRPXf1KLPWw1nreRMEs6r2Hn8wxx6J79Wm5
	/tpDjBMz1FsJhGRUsvP+VJMbTGRNxLEM0+PxzJvCF7YXFu4DPe+PdEwlVGA5REwzw+V2OVYtM9y
	Ih5tHmEU+Vpwsp55kziRBMfj1KKSg0jAlMe3gse9NXG+9zBMCfdZTUrCDy1H1X8u0YrGYVB62xd
	8gLs40R+mUC2lqYmxL00qAD30LOUrz7elEGPKNdQM8h9H+ecxgmWqBdX0wMAmzaEDQ==
X-Received: by 2002:a05:6808:c1d3:b0:571:846e:6f09 with SMTP id 5614622812f47-57a0a93089dmr40890371b6e.10.1796227327104;
        Wed, 02 Dec 2026 08:02:07 -0800 (PST)
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com. [209.85.160.42])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a34252251sm31881628b6e.6.2026.12.02.08.02.04
        for <linux-pm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:02:05 -0800 (PST)
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4ada9579947so8051767fac.1
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 08:02:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHJe2fTfnsF1UhwA92qSTUqET4kT8LK+glOjHwidgLv8XDxnXhX4tl4nU0HxKvKRjAq4+k3b0KS4A==@vger.kernel.org
X-Received: by 2002:a05:6122:e44b:b0:5ec:b4ec:e93f with SMTP id
 71dfb90a1353d-5ee8aef5b41mr24770578e0c.10.1796227304479; Wed, 02 Dec 2026
 08:01:44 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009165710.1320233-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20261009165710.1320233-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261009165710.1320233-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:01:33 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVPU+TOA56+cnSH3SnDjPcdJVCuZocQgMAkh=jkMP2Kow@mail.gmail.com>
X-Gm-Features: Aa3M54o2C-bggEYBfVgdtsjvIwkPY4JRSDGdWrc3Ywo_oNp6j5ErHKhytgAs0y8
Message-ID: <CAMuHMdVPU+TOA56+cnSH3SnDjPcdJVCuZocQgMAkh=jkMP2Kow@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] soc: renesas: rz-sysc: Make power sequencer
 auxiliary device name SoC specific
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
> The SYS driver currently creates the power sequencer auxiliary device with
> a hard-coded name, which prevents SoCs with different power sequencer
> configurations from selecting their own targets and consumer match
> callback.
>
> Make the auxiliary device name part of the SoC-specific initialization
> data and use it when creating the auxiliary device. Set the existing
> RZ/G3L configuration to "pwrseq-pwrrdy".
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
