Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227401;
	b=yOkf6KVNn3RWXLqOQBjLKfYYdwn7pLvBld/MS6iqUgMHnEUMHkpHpb4mbKFL0IcTfB7+
	 0ZOl4Ikn1M0ln8I8tM0UGsqED/LdkJuVgYNSo3YL5vZGy/rR7YEqdpl0P/mPwXWf/MCCG
	 soYhwDoaKsJdJS0HdEvjcJrBl8rbXXzjeB7rsax0Qcq1otVRmA4jI9hNOZylFHB2HmELa
	 6MXkeR7qOq37fTECDRX8JD+rONWMPgxDpMg9HBDPSltTebEpONQk+ZSKqWwyV8uTM10r2
	 Df3fRkdPuHKBQVd8qX4nDb1ioZ3megmxjIxgeer/vfopwzKGORnTVVapDAMgrmuXpyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227401;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=8ywXiVf9YH0cXJfEYoPqTA5+Fn8xzW+St2luxxsYbxY=;
	b=JZ1TFYI4zOtY3S0whZOB/RHV4/otSl4uv+4t5dA5gOKVvIP6SqGP8Qyy4Xx1D5pDW8v4
	 FB6x5j95w6xTxRvQK0Zovhk7kpeX7zSQIN8K4px3okuLmNaVYT+qOhM4Ik1XuowmppNne
	 E+LXwXLkZjN2nkDIRSNlzpFxIWrD3znufX4fjxAI4S4VFy/Eg1jvInuGU45wf3rMl36m6
	 Vh0nKVaBo5EKshkd2Ozoq/KVcAtaPkH38wrifOjBph4ZZmVBQYXkiph66vWAAbeSoXKqh
	 KTR85xmTI81jNNz+k8IAem+05JcfqMfDZCXR1pUMP4pFpObLsvpptTJViaHxkAk73Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7518606A323
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 16:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7518606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5eafaeb8684so4097977e0c.3
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 08:03:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227400; x=1796832200;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8ywXiVf9YH0cXJfEYoPqTA5+Fn8xzW+St2luxxsYbxY=;
        b=HhLeZs6U50NYaKMFi3Z0HLFaWn9Y3l+pFP66/uzreM96sln8LZrxZwHgcR0ojrQzX+
         ct1Iizsc09u98BGbclm+mlc4B6HAmvTl+ryI8KdNR1F/gM8H5xcNmxQnIs55nQCGwokq
         XXdlGw9E6QJ2Wb7V1d3QX/oqG/NmFfyDcZbqNd0/KCkaDQRLEFdYPefWrQLYlAHkaALG
         muGXXkGTM1Af+iPE70bmtPFIDvxh7kEyMrjxO2o6UMrWB6uWaVCT05WiVHXs24o0KqrF
         4KctngfQsBIzo2J6+Bl8WnEz696Z56QtGyvkSSA33BxZgYGodUTaS7Yqf7tqzTsNLxkq
         fGFw==
X-Forwarded-Encrypted: i=1; AL+hErEpeXeHY499zq+1UMSKL+Nnr/UlEmeZpdjGBNzAlHNyZp+Wl/Ofs/vsM3U9kRAsY1gzBjWsCdRPmA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+5wzeuVGVtcxlPzDGhJr25Idk4kURInsfyvhPkOoOEGVAaR31C
	92llj2RnPllA/GWwy6iz+T8qii7cOqvYiRFw4qSVJpPYl9l01TQ8kPPv4IhK3fFk
X-Gm-Gg: AZFdTZfqQp3EJS7iLX1iOP5jTCuvZ+74/OYvqNC8RFHXohISCxDSphZo9xMZkNeoq5O
	ZG5u/O2T0MB2uFCehVYyFnT4rmcM5Tt0QDXaHvxp9QZaAAM6eXz4ZbeMC2OkCXBCY75FBdybGdd
	/QO/jbcoqCHPOqGDaq/nNqmbQ/7jfoV8yWYMmH+fvktljf3ty49q4xxKDbE5HZxEJCU6I9ABYGT
	HKO9T0b2MqKAtqNPrRJnywaMVTpNbd63SpgXqoWxbeu46AZuYICbHo1ibo+/0AcbqkYxwC0x1zD
	6zivdjK7vjZHPeHR+hck/ouPG9pe9nVs8avXXtbc7M+yImlfk1f9Xbujzv+6XqUcc0xB/qCPlFO
	LGVyi21chW41MPEW3/rky1KQgT0VNQpifmVlsf2YbQdI4+6YX9/55UxzElkCS7vLtW0Kpiv8bkC
	hHKuzWt9h7A0nFi0BtokmOAOrbrj2OceAQbpBILB7K3iQdLotYkLsBUQmfADFNkSe3reAuAxZNU
	k6t3b90A/WyxPRo7fJHM0nwdHf1DgsV6VM1ZgePAU7KDbNIR34HJ+HwbCrItfxFoTXduj30N6CV
	kRoZ5lOwVWeGCHfOXcMXeKFW5UCakx+nWFJVnCzmruouMt8o8c3RNzxOnUdtPIlnLg==
X-Received: by 2002:a05:6122:7cc:b0:5ea:a0f0:192f with SMTP id 71dfb90a1353d-5ee8aee2709mr27016413e0c.10.1796227399708;
        Wed, 02 Dec 2026 08:03:19 -0800 (PST)
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com. [209.85.217.44])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm8284510e0c.10.2026.12.02.08.03.19
        for <linux-pm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:03:19 -0800 (PST)
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-77bf892b496so4725331137.0
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 08:03:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFVdtd7Uki88t7s72xXMGS0I0DLoE/glGPvE1ImE9V3plxUEMH3HN6Y/x9h6Rb0scCG0cHvEe7Yrw==@vger.kernel.org
X-Received: by 2002:a05:6102:3713:b0:7ce:645a:13a4 with SMTP id
 ada2fe7eead31-7d7395a933amr26127183137.20.1796227398857; Wed, 02 Dec 2026
 08:03:18 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261009165710.1320233-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20261009165710.1320233-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20261009165710.1320233-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:03:07 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWNF6HiMUtx-=Wzv516_5MDmyq8qqd+NGyFzHZ1nf1YqA@mail.gmail.com>
X-Gm-Features: Aa3M54pkzx7AZ2DJ5x1fNZT1ScuFfjdMkX9B6vLUyuS46iXyvws2s1uYQfo0BO4
Message-ID: <CAMuHMdWNF6HiMUtx-=Wzv516_5MDmyq8qqd+NGyFzHZ1nf1YqA@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] soc: renesas: Kconfig: Select POWER_SEQUENCING_RENESAS_PWRRDY
 for RZ/V2H and RZ/V2N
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
> The RZ/V2H and RZ/V2N SYSC drivers register auxiliary devices for
> power sequencing, which require the pwrseq-renesas-pwrrdy driver to bind
> to them.
>
> Select POWER_SEQUENCING and POWER_SEQUENCING_RENESAS_PWRRDY from the
> RZ/V2H and RZ/V2N SYSC configurations so the power sequencer driver is
> built whenever SYSC support for these SoCs is enabled.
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
