Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648998;
	b=XLrCLwAF0Q+SxkTWhTQ1C4JJm0qV8Z3pd/gBPkAwWH9vGR50woKjOLjffUzhfdCp3kOM
	 WbuRCwK3mT6r95HjRcXxDShEmQ/lq9kj35MdBizPKxTWaSi1a9dbG2JuIVRIFbijClf2X
	 x58Z46ISdxeBnO8UkwhECK4Nm0VHcT3U3QL4E2b15dF0WFJlQPKolh/+QRicpnHPnSWt4
	 0dU3N5ZtpPFG1VdHS3Y4B9tgLYIfraQLSqtEIGNkvnxi7qNJhpSPdqhGa7RjKY36oe8qR
	 afopoOFwwAqVEx8lWWHFYe7BjRfOrp/QkGK/jcDIIf0SYLlI/fI98HVS8+CNdvZ1jNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
	b=WNLhyt3tJxy9kbOX/YT7slotnsw6kpFwATqfy2Haz2h4Kf9IFVPY4UlwIlyvp3dEdwYx
	 H7L2qzQK46bNDnUgpXhwz/uDShJ4eatqhgO7PVkFI8/awSecNRD4c2n8BV78n4J2h1e0X
	 VD9dbmiupOcJVayE64nv+b+IsdfF/Yze0L/Yy0F4MXdNFqM92Tro9YCSelFTEhlfo2pEE
	 hP3NFjlGaapVLz9V2kHGiyFuNpw1ByOMwS11fjxwiGwtrww2AKmb/P680lpJbBgxoxIgl
	 9bsiL4rVQcVt+tforgb+EX9r7AHI4G20yPg2+AjzZhXcm5IZBPGeDnFb51Phvw41GUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bcFKgIXJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217A7606A32F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 13:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bcFKgIXJ
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b335eeb340so22797927b3.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 05:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796648997; cv=none;
        d=google.com; s=arc-20260327;
        b=Yhb5smkw8/+/SLlzRnixLK50Fleo+eA+pR2YZ5xE+6aMBayjQtcQIocXenraAGWIlx
         J9qb3LYFA7zPgzS2L3wagcSfTgE4PcsLfV1o4pIUe83C2Tk+Jzk6YjLQpop215MtmJ/p
         vqtYeuFTMh89RVeN++1FXkBI+vch5Dtj1VpEinWnEKbS8Jl5vmKD2aq1h5hj0248cQk3
         daC6B4jM5+X/h6MBISz1T7iNIvXmCgLu5xIeG/8Qf6RGUH4+z0zaMUnq6Y3mB0MVXfBm
         nV2Co6INjJAUELWZV0HlTKp4x7gqzaVKzXVKtTfYAOCbT/0gHIHOPY+CnaE7forANAQa
         1p/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
        fh=yEs3i5zXWpYnFn/T6sHW4Z2sVwC5nD5Rh3Lv7vj+ilY=;
        b=EpiJhoGBT0eVoWzv3zKE4rfaDZRl5+H/9YisYSQ4LeTcwv482zvL9PK67radzBNrbZ
         PzDuI/W5RUVjuQLXiOjy3dIWfncMs+ulxHQXMx7hx350zi69pzFI0AwPtFE6NB15N6kJ
         08smL6G5eIkPgA2BRXQdtxTM69PLjMhRtUGc911956LYNgOkQd0deIVkM4Q/2DVC94UW
         20Kp45sfVyrUdSQW8BFaBGlXwy6AS23RrDwpjIPwWVUUy2ZggzbqEbuD+kX5wES8o8yQ
         AH4onoIHNHLW/x4UDMWrMQ18npRRuKWc8AwGYLSRdPw//SNrlHMUWw+hw2x94vcsfssp
         D3Sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796648997; x=1797253797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
        b=bcFKgIXJ+U/4ONXdjMGsh0FcmYrCBakhPEcvgYG6BglRrsg2Cr64GleK5J9he6bnWZ
         xaFEA088mLMgZhP9BzpgGqsOwp2JehNpUPhgqR9njMUBXz8ozFzT5AWM0BzVTtefHbsf
         f5OLyr9dSIxLPQXYrNPFTjBYV3T4VEWPMAiTw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648997; x=1797253797;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBgJiJh214SlIWm53n5Oj3uE5r0j7gXV0gTWroS2nzk=;
        b=NGwmzeAZm20paiwGRNpBR44mXgajfqfgP9jhnHJFfjiHLtNPDsytoJyetZLBLZw/0/
         wt0jDGNd7droZ1atNkuZ7QCC6M6Sm/JjvSkH3y94rYR0+fYmGO9DMzfWNMzHv0hytPtJ
         i/9d7FS4kPB2B+OggqFC4l4szEhHXEahZhkHE5GIiWH/e3v9Sbx1lmft3mvjlU/fCt6I
         qhmjG166FlBAQ1YWsQATJmKWozd1L6zuuSuKyMt4iMqDIfNcZLHQUpZ+4yw41FCvFr6m
         m+6rSolVMg4CWV7xyjgk3pIIFENimoAxTHgMu9mV1O8EKB6lekHkKTbD8hkoO8tEdHXn
         /qXw==
X-Forwarded-Encrypted: i=1; AL+hErEhpS0QThUST7mOPT2Z1jiFlbsvQQd+UKwNvv9//GnLzrOLBepTqmHIiZv9LvVmtXvxPz7aU8KAAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZY9aa4qFr9KACMjjxXLLaEau0kS3Dq1zLFR7RRvJ6LsktjREQ
	tDWd2tvwhTe4q0M/BYf+An2u2Y0OIRgOsi0PvPAJ6T1vrlnZmlXqSx1WmgBozkpekOkJ7vSoujV
	LH8A6AlI3VBdbashvpymHsOWQI3vQsbCyTDQeVQ8r
X-Gm-Gg: AZFdTZcKcRD/OQMfrgOPaNSRrVnYalRNnAkcxUFeBUGYyBSVYXs1Z3DAHQqD8stYaVo
	Csb4e6I1yL6dOhedQb6p30yrwwFeabyVqJckE+O7SacrNvbAIek3XQTbFM0aAvBWZmZgoJTR/hI
	Ya4kyboUiKxjv3gpyhgMqNSKDlipyiWAr5tD259CxLf284TW5wCsuV4BPHo0PwfGwogpUpDz8Tf
	vX2w2u/kXPYgo6H3dil3d4BHUoNzfgw1cRCOgThtI/CNcTKxmH2MswCRhto5VXfk2Es5JCLndhy
	DKG9BXtpfRdvUB8dgRG73bjq26ha5ptToLcB8SsRdi6RoJGESTjQIvvMzdGnRIyTlR286JaBTT5
	bO6kZWZA+4HbPyEL2APC+EJ1AI1+tiJU6U2d1o0Pf8fLLTu7W05JyO39tzXU=
X-Received: by 2002:a05:690c:6b0b:b0:8ab:40c4:ed5 with SMTP id
 00721157ae682-8b660deb3e3mr37184927b3.111.1796648997158; Mon, 07 Dec 2026
 05:09:57 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126081155.501493-1-wenst@chromium.org> <20261126081155.501493-2-wenst@chromium.org>
 <CA+V-a8tqzDTbMu5375vub=DBHmpJWW2TvUGKfsuPf_gjpSuC=w@mail.gmail.com>
 <awgoaQTep07E_w6i@shikoro> <awhNqrbdy_pJ9r0T@ashevche-desk.local> <ujnzfnj666gkvu6zdpsqt7qovc65fnthxirlykeinjcgy6islj@ya35vuxrl4cp>
In-Reply-To: <ujnzfnj666gkvu6zdpsqt7qovc65fnthxirlykeinjcgy6islj@ya35vuxrl4cp>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Mon, 7 Dec 2026 22:09:45 +0900
X-Gm-Features: Aa3M54qhHjN2xJYxExT_5e_wx2X9_RL-O-7k6eGucJdkm_x1Jn9Xh-KSTUYqP0k
Message-ID: <CAGXv+5HXS17bhQ5Jv5Bu7ctqYSETiZcq0vdGDewmDWgDxoka-A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] power: sequencing: Allow desc=NULL in
 enable/disable stub functions
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-pm@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Biju Das <biju.das.jz@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 12:33=E2=80=AFAM Bartosz Golaszewski <brgl@kernel.o=
rg> wrote:
>
> On Thu, Nov 26, 2026 at 05:18:02PM +0200, Andy Shevchenko wrote:
> > On Thu, Nov 26, 2026 at 01:39:09PM +0100, Wolfram Sang wrote:
> >
> > ...
> >
> > > > >  static inline int pwrseq_enable(struct pwrseq_desc *desc)
> > > > >  {
> > > > > +       if (!desc)
> > > > > +               return 0;
> > > > > +
> > > > >         return -ENOSYS;
> > >
> > > Bike-shedding alert: What about the ternary operator? It is nicely
> > > concise here:
> > >
> > >     return desc ? -ENOSYS : 0;
> >
> > In long term this may grow to something else and ternary would be harde=
r
> > to read. (Gave a comment with my true love to ternary and Elvis in part=
icular.)
> >
>
> I prefer an explicit early return.

So I guess this is ready for you to pick?


ChenYu
