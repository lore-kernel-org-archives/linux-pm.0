Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198117;
	b=PJdRJKVKy+9YQte7v97qiw9aSXobspHx+SSyp1vQ2PYqaw+Uza4o5px+ayBQ81ll1ErE
	 2qhU0m58rp1azWGeHqfclIc4+ejLPUW7U+YlWCAl3LZTwBvPv60MT/rdt7nFh7AniOb3h
	 x2b/ozpCINElooS3JdTU4pgOmaZMECiG36gMTnJmcl87Yr2/Lab6k97o/6j+hlJv1qOQX
	 0fN2cTGXPixpkJNhZ3dUblTVBqshB8OV9DnS9tDWwyneOlxUacW5oAtCSqoHCoHbrp5ba
	 TPatwmLjbr9147A6/syemHvzhJ55lfZ31MzVGWrUarKxdafwUdCMUCoNLLrblVHMjdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198117;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tL0LE8ERlqVjZM50f/FaNbWLqu9xPQ3srLyxZVVtYCU=;
	b=GXov/KMpnJnq4PXVUd0ZaCdzVQmfAAG8ZUW5AfG4YeKF0Z2tvUZCaQIBjOqsFYiIt2QU
	 JVaAC02Ly0gcjubw8fN26bCseRBHQCB75pfdGr2KlvqWpUiNqWQF7H1CvB/K8giIhEd/l
	 3FTkdbzFDdQm3+yLfsGy13o01p2G5FlQpr6NicvIVKarYJI3cxifZ6/UaJ5lMJ2A1SJp3
	 cbUQvty5Z2ftAviHkoBWcpcxRLF7haymsRCTEMMOJrzBbbWUhnOqMW2pJzuM90ENrQNsA
	 hpQC2GMZ/I3x42aPXcUX5xk/pRZMmPMx6Jh5EIJgf+i2vMTet/XkMbCEAels/oMbZUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF57606A325
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 07:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF57606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso4951883137.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 23:55:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198116; x=1796802916;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tL0LE8ERlqVjZM50f/FaNbWLqu9xPQ3srLyxZVVtYCU=;
        b=ey1nQopmLjIJEXJH6cvTUtS6o67cqimRaFnK/nhiJsw7WhHsq/sCNQv0sMsxDQSuP6
         oJe0TtBw7mBMbkQPqqqtUEDk+f8kwt8/MPvyugoPsbYcBh52H5jB7FlLHi50jcBpmQjj
         RzStb9SU6y231vl47DBmhZfajEJfHeHLXvjiqHSBl4lNvRmOS04Yr/z8n7oDpKlZqC/V
         d08cxo6ashOrTSztqLdaekZcjFY9b3XL5W3DRjr2f2FGwzOOzVftBpnTiQfb/Py4d8uR
         kOD1YCqxAnsRQb0DsZD7VsYNTX/DqNqf2+G6ksehjX04EGgFNa4mZsvZKJQ2calRu2u6
         mWrQ==
X-Forwarded-Encrypted: i=1; AL+hErEHkSxZo96gxGL2+xEjxpdQ8lMDoVastD67Zfbuejr9uJcNCheYW7lJroF10ptgxdJOQxKUA6Er9Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+QlFYx/p9EQ2vHRNJhOQl5BqNyeytO4sQnL9Pk5pgGpxwjd5dS
	CIC2+1XQMcsgaV2dPsne+jLHlOd40njKe/oa/qc2LXwK/0TAtihfk9Mku/Om17+7
X-Gm-Gg: AZFdTZeF1E/sgQ4NqTbvIJZCBGwq2U4N3SnoUvOrOKN8AyxooYb3ZiQ8LPxB0lBW52a
	sForMwXx0eMuhbbB8/HGcQPFhGXgYE4+6n7laUEErHkJRCWOqSXhBl7B/uFRNgWexQFC0D2F2tI
	Ey5HrJD20zzVqNJCrKAbfOEKBuDXhoJmVVglDz8OZp9ebPCs5nQRxEKg37r5+CP1HQ49FIrH+tK
	VswQunDTejFtku70ZevYGpIlvR5Pl57PR2BdLxTqjd3rMRD8D9g6Ihjjg8hj2kWfF6vawgSYefD
	UW5WTdC8vtUvgRK+9h1oe/Futv4xqBgi5SyvEcw3+5+Pp2p+a6zbji9qiwOB7XrOxlfzWLhL86d
	KQPoreJJhFSQtOdhu6cskc9gGslFpZlq5bzzq+VWTgTQiJatPY4hCls0LVtb+sDhmmq1M9drH8k
	oJDWPHNlBVmMSzLi1t/RH3u/C/T+cO3rX6J04FxCfbFMJCKdVj0hizFh4LoE/tzeiJgaP7oJp3H
	Hro2TZ0rfYmpxcb37b1Adbq9pYOQguYvI2dv1mR5z7Zk/q1XDEKkZMasLZ8ef7g8olJgEfYMLIP
	440gMxaKN442akUPbDpJq4zOEnXGRvcwA6UxSnwZ4eKK2WnzhEBwCYQ8SHvYS7dOVg==
X-Received: by 2002:a05:6102:580b:b0:7cc:1a41:20e7 with SMTP id ada2fe7eead31-7d739357d52mr27020421137.7.1796198116235;
        Tue, 01 Dec 2026 23:55:16 -0800 (PST)
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com. [209.85.217.54])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7fa0467sm41632627137.6.2026.12.01.23.55.15
        for <linux-pm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:55:15 -0800 (PST)
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso5067973137.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 23:55:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGlHDe/T16pEttWk6yAvbFdc+xOrbyYDJ7NxM+rCo/rAKktEokpEAqqzxaxFYggee94+1jV/rGE9w==@vger.kernel.org
X-Received: by 2002:a05:6102:374c:b0:7c1:75c5:c4c with SMTP id
 ada2fe7eead31-7d739570939mr23187905137.25.1796198115011; Tue, 01 Dec 2026
 23:55:15 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdVeX=6DCLv5GZo1UFU2Nn1Y4zGxCMovxyQGefO+JpuZ8w@mail.gmail.com> <20261202022652.GA372687@killaraus.ideasonboard.com>
In-Reply-To: <20261202022652.GA372687@killaraus.ideasonboard.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 08:55:03 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU5mXQ3g1d-vtGqQoJR7c=O2yECMuvPOURwfPChH-FFgw@mail.gmail.com>
X-Gm-Features: Aa3M54pL7IFZRuvhqLJsMOP67ofSpFMM75sedAKRQJa5CoFs3Cv0mlTLf6YJLjY
Message-ID: <CAMuHMdU5mXQ3g1d-vtGqQoJR7c=O2yECMuvPOURwfPChH-FFgw@mail.gmail.com>
Subject: Re: [PATCH v4 00/13] media: rcar-fcp, vsp1: Enable on R-Car X5H
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Paul Elder <paul.elder+renesas@ideasonboard.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>, linux-renesas-soc@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-media@vger.kernel.org, Phong Hoang <phong.hoang.wz@renesas.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

Hi Laurent,

On Wed, 2 Dec 2026 at 03:27, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
> On Thu, Nov 12, 2026 at 02:37:46PM +0100, Geert Uytterhoeven wrote:
> > On Mon, 9 Nov 2026 at 14:34, Paul Elder wrote:
> > > This series is based on Geert's
> > > "topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased" branch [0].
> > > A branch including this series is available here [1].
> > >
> > > This series enables the FCPV{B,I,D} and the VSP{B,I,D} blocks on the Renesas
> > > R-Car X5H SoC.
> > >
> > > This has been tested on an Ironhide with the vsp-tests test suite [2].
> > >
> > > Full summary:
> > > /dev/media0 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media1 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media10 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media11 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media12 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media13 (VSP2-I): 157 tests: 150 passed, 0 failed, 7 skipped
> > > /dev/media14 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media15 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media16 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media17 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media18 (VSP2-B): 127 tests: 116 passed, 0 failed, 11 skipped
> > > /dev/media2 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media3 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media4 (VSP2-D (a)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media5 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media6 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media7 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media8 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > > /dev/media9 (VSP2-D (b)): 114 tests: 99 passed, 0 failed, 15 skipped
> > >
> > > The last patch checks the device revision and prints it, which is useful
> > > for debugging but is unnecessary processing for driver operation so it
> > > is marked as DNI as well.
> > >
> > > In v3, most of the patches have become DNI because they depend on wip
> > > cpg and mdlc driver work. The non-DNI patches are targets for immediate
> > > upstreaming though.
> > >
> > > In v4, thanks to Geert's new rebased branch, all the clocks and power
> > > domains that were in DNI limbo have now graduated from DNI status.
> > >
> > > [0] https://git.kernel.org/pub/scm/linux/kernel/git/geert/renesas-drivers.git/log/?h=topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased
> > > [1] https://git.ideasonboard.com/epaul/linux/src/branch/epaul/v7.4-rc1/x5h/vsp/fcp
> > > [2] https://git.ideasonboard.com/renesas/vsp-tests/src/branch/epaul/fix
> > >
> > > Signed-off-by: Paul Elder <paul.elder+renesas@ideasonboard.com>
> >
> > Thanks for the update!
> >
> > > Changes in v4:
> > > - Change the clocks in the dt nodes to use SGD1 instead of SGD4. (see
> > >   patch 1 for details)
> > > - Removed "clk: renesas: r8a78000: Add clock for FCPV and VSP for SCP FW SDKv4.36"
> >
> > And it still works without providing these clocks because the fcpv
> > and vsp2 drivers do not manage clocks, right?
>
> That patch added the SGD4 clocks as fixed clocks.
>
> On X5H, the FCPV uses both the SGD1 and SGD4 clocks. The documentation
> doesn't tell what each clock is used for, but the FCPC documentation
> indicates that SGD1 is the AXI clock and SGD2 (FCPC uses SGD2 while FCPV
> uses SGD4) the APB clock. I assume SGD1 is the AXI clock for FCPV as
> well, and SGD4 the APB clock (for register acceess).
>
> On previous generations, we only listed the MSTP clock in DT, as
> documentation didn't mention any other clock. It may be that the
> functional clock was used for both AXI and APB, but it may also be that
> the APB interface used a different clock that can't be gated separately
> from the AXI clock.
>
> So for X5H, we decided to keep a single clock in DT, and list the SGD1
> (AXI) clock there. SGD1 and SGD4 can't be controlled separately, so
> listing both SGD1 and SGD4 would create complexity for no gain (as far
> as I can tell). It would also cause failures with current SCP firmware,
> which reference-counts those clocks separately. The SGD4 clock is
> therefore not used in DT any more.

How can it cause failures if no driver actually manages the
clock(s)? ;-)
This is now purely (unused) hardware description in DTS.

> The situation is similar for VSP.
>
> What's your opinion on this design ?

OK.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
