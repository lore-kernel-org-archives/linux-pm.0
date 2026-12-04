Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373482;
	b=cghJlYkIvOlEyZb6oOIr5HAu8G8/5nTSEjK7PpmzwP76vZX9GHXne/B7lQcEXTIizIbg
	 oF0LE9xlSqeUoIBVx/+i8I/yKNM/oBmCYjiLopeoxAN6JQuojSDJQLGMXrxrIx9XDEavw
	 kDVb+czknqvAyRBl6wqIwDlKcpbONlGNk+ZxR/OXfTFriFI+tUrkHXcdyzsm0+n6tnGyE
	 ZW6ofA1eL4UtD4DRx5Z4q6mxyFf8SUL0om2hN6n+IOx6fsEqJ7yrJ3SGUUik9tkSkEo0O
	 akUk6gesGKraKogxdGK78GfmmjooxGOyMCMPp5RH5v7N9waKtPlLbgOVpPwqosY1f8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373482;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=;
	b=zLKYwLOIrVxw76PHEFbqEStvtSYy8N60yRKAr/8yYg9QcEQV+G/G6ULxcukeIr9yhzRx
	 6Yh9T8SQ6/CbJH/aMa56cxntO1ZDBhHoB4GRAr3GKtMf8YI8x9IqkGhX6bbZhOTYm7Ktw
	 PcwHk+5F2+K4h9mOl8dGri4+Au5hQmRXJxjQergrYgK12er7Ugc+28Ya5Npk56nBfwnJd
	 Et594xu0HX2EZ8ICtDVaRDDMjPW4MIgi48zxC3leSCamsNN6pG3ZswcNzqqDgY9OnnJKG
	 DtfpUGQISPnmVxcU0dITN+8B0EOr7ZMGtpZaLTZPXrResG+FExTrgcyKs7Rj6ba+sdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92024606A6AD
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 08:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92024606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso5123065e9.3
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 00:38:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373480; x=1796978280;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=;
        b=r+Bt2BKWZE+n9Z1O1zJwn2cFkCKa5+YNoOBzhMVYvqR+3E2D5ycLhNF0dANvleg+aQ
         U2ANHwsJyQ3g8HyzWtGoL6vC2nbsvdBCoWLvkgQMbGhtKt8QyjW5Cp8/KCXrV16yizUd
         C6x7oVyCOhXVIShxW4KNdBm/OcC/LFYAINJAbpjrNwPO7LCLJwDF80cNZ+uLuY/b2AWw
         +HZsEkepjDm+Nj/S8gbZHzOLZVH8kdj2xhCAasppyuQPvZpL1DqKCQtvSt4qyvcgoYwt
         21mnNZwmexCFnSgX9JGnuixfk1hHl6IhIsrnHSIsF+ZuaDGfvRg6JqOtbjlUMNqoV/w8
         ydkA==
X-Forwarded-Encrypted: i=1; AL+hErExAmVt/Lnq3qCIEYfwk4MCphL2AsBsXsEXKEHBQJq3I9zaXPy+lRE2VSAuUn3aFwZzLR4c8pkEOA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/8vzs5lW4rMD1OVxgqi44wUn//ecDISc8P+E4uKgfV/ywm/r0v
	CXO2tGiDOUfrgFz2D8QBG+Bb2g4tFcriaEGTCW9bxYhxfDgdGiFqaWXZVkPEjhqygFw=
X-Gm-Gg: AZFdTZeAqSez8U975wbhJj/lqN57ll9lmCUqFw/x13BctM1DtW1UPP0L5kj2zNx0V05
	r4hQ9bIemq5AMdU+xYIFeikif0k5MhaoazE7YKACnpQcd3hs6QGwV8q0x6In4yBmW7t11iy0A4P
	jaS+9UoAH1241ympy29Q99og4rBTYq2KJGlQz92Z93hyYQnIkKpJmft0EdqzBp1NM2cOH3H5gR2
	ukHePoO3aBz1zb/NRkaLi8qXKjBN7oTSK+Rv1HpPvEC0QbT4BY1QqUxXVZ1R7uyI6GKB3mjm5Tu
	3pVXQm6qGYEHAyUOoTljg7/trSEr1L6mvZ2ht2cl+CZNokjTRlbFuf/b1zN9I7ig6RjYtZBJ2IO
	hQR3GpDQ54bWG3zrWhlZfeMwkEpGayDHxNYY/Zf2nPbemw7dbJif6sPLNLNRrbW/iFHj5v0/P4o
	2Y3fj43CNUJqrM8BN+IjeKRtZh/AuSYDmP1rYFypm6/XbQxPCq0+KmW3xfVA1dEuiXtMVapZnE8
	pTJBxxfRg4XnyUrtwc3ciYW6rMlbokmXtjU2WWRdHsWMFlOu9a5kkyAM15ecbk49nGwxyRdQmGs
	WcO29ol0qWE/mXS5F8Fq1f2JJdaRbfO9cewGX4Mmi8NiJaWXfvTPRh3jWwjh2BnOSQ==
X-Received: by 2002:a05:600c:4595:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bbeb8795damr21494595e9.9.1796373480041;
        Fri, 04 Dec 2026 00:38:00 -0800 (PST)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com. [209.85.208.47])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm140545905e9.10.2026.12.04.00.37.54
        for <linux-pm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:37:54 -0800 (PST)
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so737886a12.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 00:37:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGbIQOQGnzIMvRHukDcBtVw13kyz5k84zXlxYJb13sPdEVtm3+MkvC6TAzkfxgceXppKKsfP9RoGw==@vger.kernel.org
X-Received: by 2002:a05:6402:5d0:b0:6b7:b12e:1638 with SMTP id
 4fb4d7f45d1cf-6bcc1141f15mr721560a12.37.1796373473756; Fri, 04 Dec 2026
 00:37:53 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Fri, 4 Dec 2026 09:37:39 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWt14N_e+kOvTP6zoFwz=4+G4DseqP1A2CMNRH0V4DwqA@mail.gmail.com>
X-Gm-Features: Aa3M54pMPzzqhLh_FSsEcRHh0M4NjR5zzN-GrgS7tapIVB9BDYwlR4AGFe88JJA
Message-ID: <CAMuHMdWt14N_e+kOvTP6zoFwz=4+G4DseqP1A2CMNRH0V4DwqA@mail.gmail.com>
Subject: Re: [PATCH] driver core: fw_devlink: Print supplier's OF node for a
 pending sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	Linux-Renesas <linux-renesas-soc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 18:06, Ulf Hansson <ulf.hansson@oss.qualcomm.com> wrote:
> The current message that is printed when a supplier is waiting for a
> pending consumer may in some cases be misleading. More precisely, when a
> supplier represents multiple providers that share the same OF node, one
> expects that it's the provider's device name that is printed, rather than
> the supplier's device name.
>
> Unfortunately fixing this accordingly isn't straightforward, as we don't
> have access to the provider's device at this point. Instead, let's improve
> the situation by printing the name and the unit address for the supplier's
> OF node, as it's a better indication for where the consumer belongs to.
>
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

E.g. on Salvator-XS with R-Car H3 ES2.0:

-genpd_provider ca57-cpu0: sync_state() pending due to ee000000.usb
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to ee000000.usb
-genpd_provider ca57-cpu0: sync_state() pending due to fe000000.pcie
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe000000.pcie
-genpd_provider ca57-cpu0: sync_state() pending due to ee800000.pcie
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to ee800000.pcie
-genpd_provider ca57-cpu0: sync_state() pending due to fe860000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe860000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe870000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe870000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe880000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe880000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe890000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe890000.imr-lx4
+system-controller@e6180000: sync_state() pending due to ee000000.usb
+clock-controller@e6150000: sync_state() pending due to ee000000.usb
+system-controller@e6180000: sync_state() pending due to fe000000.pcie
+clock-controller@e6150000: sync_state() pending due to fe000000.pcie
+system-controller@e6180000: sync_state() pending due to ee800000.pcie
+clock-controller@e6150000: sync_state() pending due to ee800000.pcie
+system-controller@e6180000: sync_state() pending due to fe860000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe860000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe870000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe870000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe880000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe880000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe890000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe890000.imr-lx4

which looks much better, as the Cortex-A57 CPU nodes don't have anything
to do with this, thus confusing the user.

Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
