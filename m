Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796546258;
	b=YBswQZb6rIttlBP5Ova7TdBbrZxmaokDQpSlaj2HCAJE1r4AJQvA7pF4V2iay1p/5F6i
	 +fI8Lggn5lV7NCHsiS9G5pctGVSuyjltEoiSXj7jajv965YWrVklWiGCu9CIqZVwMPcXj
	 gThvXm3Oig7tZNkrEhju2aJfkkalRKUl6fXGvU4kQl3VO30DwZ19s9hGFdStn8RfblQZh
	 UoSGuV+9Z+QRbtcw3WVMcGPPhhErdAXzD1XlyhCKLn/CCLe6WZqhgxbaa8dGd+WEqqeQ9
	 iFcif5nIkzf7AVjEXT3u/Nah82AB2urp2CRVVGPPGcEBvwkmIgaiqybcc3uIZx3gxdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fP8NK5GOR28zthYHptQ/++YatWn1ytkgu7MnSxr8AhY=;
	b=BsPA00dMGfWJ1gHGRD2t8YAbyxaH51j4IuROSp5Ho8JrfaLoZ/0mw8EBdWmP93HTLTRm
	 q4bZu5FHcHtRmmRpmcwDr5QCPL/12MT6HGfOJy+VdkWTRAYY3xJ6uFG6FcH+Rrw2dOjv/
	 oVUZpKVnv3YF6Rv0b/+evC6fHzb3Nq6tVRO8YzYeoou2ndyYBByycpHAo4pdrULA46TFZ
	 nyUzspOm1QAksFQICK4ALOKXjf2NlTQj0MAU5z/znDeSRUNe02qkI2bg4EP4CLf2gqBm1
	 OtAJ/zmCFzHWChbudsDamxhlZySu6jLXNeYlhyCNtm5EcIV511ivQ5NiKScgv6Uoruw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edaDlk2E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542C1606A322
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 08:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edaDlk2E
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921d1820958so48161406d6.1
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 00:37:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796546257; cv=none;
        d=google.com; s=arc-20260327;
        b=ecMtD0xgBlSHLYdvJZAUzKP4vg0w4upRY6dma/eoM0ROpp+11KGYV0GZ2jsSwAQ4JV
         xzDeaGB2BOuqJ/JlpZJuheLLSs0yIdIPaanepsJF0nr86tcsQDuxkFce9+imiiUkjIr6
         TbECXEw+qHDLWHXTXZDA4K5feL3bhyyWIuJNNVkcAZriHn/4IzBM651dOU15yuUigVde
         xR5NCOlz4AnfOn8eY08kiTwyDiP8e+lzL7yLvkJYu/Qp/k0MLpPyFSYn4YvwEPA12FVH
         cG4yHdcHOlGQsrED0lcNJWlVQ2zuoEOX/S7DFGH0pU+4kpfmyeafC2ZebkFeRdZYyw/f
         PfIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fP8NK5GOR28zthYHptQ/++YatWn1ytkgu7MnSxr8AhY=;
        fh=SH1iJJTtn7kt+TAc1cNPEGfFnZ8jixgLEOvGFQ9graQ=;
        b=krHs1MilhstMwnWIyv0iR8CRNH0WVtPTvDXXwajf4I/VlBAACX8LpL0VGwtOgDtLWp
         d9WHzbnu0/ThRFAyFbL/CxYlUURq+ToPTgnt6vakZSv9jHeFN037Eg4R3grFheYvddcf
         I10ZWHeXHCPlxB66P1+Y05N/KfFCGBhGf1rhE+VGQUL/GWDGYe92u5zHs/2OL5kRpUd1
         4VriPu/n1HZFnLsBTn0QZUyJXL2HTtd4h2Cu+HCSPFKgQmf7MzI5IjX9x+suSNRU0IDQ
         BDbAT+iYLBrUhqRFJZOJDvqIswwp70yOOlDrE2x0/8mxJxbWPwlLo6X2dfyuxyfcfg0N
         FF5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796546257; x=1797151057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fP8NK5GOR28zthYHptQ/++YatWn1ytkgu7MnSxr8AhY=;
        b=edaDlk2EwZLQkfxdcjEAcGhO2R5k51EX+gT25zK8xlGzLnhJDiHEJEO9BxCXIhWury
         OEVgSArs7LwvlrgmRED4aZMmVa7r05uwn1tkH1eGp+VvWcshsPB7TYHQgR/bbyieeaPN
         XSZL+WGIaEVNKajRZ+RH5EWj3bDRVkfrJqMcrp3buS8Y8qRjDYNJucQUd/q14HVS45ZO
         x7YXslvE+0FzsPmwg8zZOuP7bdO9ZN5ZvZd2tkmcQUlot7i6c6ijehkpkr/b6CA5bw12
         JTaPkMr4WkdX5AirywFAlYqu2KSMslecjB0m5ljQSRCkNzcP2hel/l3XceBkb8z3pxDb
         eBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546257; x=1797151057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fP8NK5GOR28zthYHptQ/++YatWn1ytkgu7MnSxr8AhY=;
        b=z2jNpX4OyoJyHTlDBdwijNSfgRCKXJXPtUevSOgB2svmSo60qH++4xDqqQsiCu0WCo
         sblGwzNtk3L5ng7myme5gcq+iVsnUYVZMfAFAvIK9afny9RWAUAOt3e9R2iJHGtTR5z5
         UlGevB2swZB+rkFCH40ODVF7XxzYSfHwrC0Bq4Er7poUP5HViegHgYMI62xTmNckP/0u
         e8dcBJUTZ65WgKJMe6T3MILKxw/RxJmXwLdyu08d5aDRzO9ffTuZ0iAZJN4fGfCjp3Am
         iJEVo7YReqGokCdGcvOTEwi0nNiBnfSxPZxoxHRjMsPJFo25hvunIGezbrCxE091X79C
         EYlg==
X-Forwarded-Encrypted: i=1; AL+hErH14DcOiH/xmStW4fhgbT+96EP083b8G+DaNKu1uQ1nh1dTVUFrHhwTQuexFBnuY3svvNMxUJg+Pg==@vger.kernel.org
X-Gm-Message-State: APuU4Z82LaeQh6Fc4dxVT9kFrV7FAGRB2MLcG9AaDLimOXe4VmgJsfH3
	sEnCbsVrIrhvmSYAEkERjhgw7jcJx6JDy/cMA4MD9x0bp+lEKIlq/GiuncUp70vrZG7KPs2S5M/
	m1gNQXnP+T4hsBMPD4mESoy/8Jp5W8XY=
X-Gm-Gg: AZFdTZdu2ft7T1b7zYC8rWRfJpN/JMjlvuRP9Ks/vB4A5GY7dasw/Ds8E6q2UboBTTt
	sCPOnT2/9sNGfMiyy+hIGlQ1xOD9XvUnOsTWdUa+tXplZWVGfDbp4p1LP9z0g9yykYuOp+qUi59
	KHy9H59+X+q8uG6rr9yPTZLVuRe94l1f9awfF18sAovla7EypzsJBKGXdgCkoUqIZ3jerJQbSeG
	u237BMCPtUWw4vMYWqttQjeJNJHSE6TO0HE1lgC5szA3knL5rStrNx+EGKyqVFAsn/HnwtVK93g
	6Bj37gsBBgzADyi4L8CL7hWkGDDf7KAnW/0J3W4XmP8dV5XOa8kF3j53uJDBjIKH1tiBY87C5A9
	g0I6dF/g9vybiu4yqg4qBzd5wxbyEvgKHSk54xw==
X-Received: by 2002:a05:622a:5cd:b0:535:1463:ec25 with SMTP id
 d75a77b69052e-55e38d64728mr98681491cf.25.1796546257283; Sun, 06 Dec 2026
 00:37:37 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126201959.28743-1-prachodaysutar7@gmail.com>
 <314807f4-dedf-496a-b4e0-d034ac97ade3@ti.com> <CAPE1b8XVOmBtyocoyXAnLQZY62xunSJEFvVtj=2SJsauG+jhEw@mail.gmail.com>
 <axRYaLqodDak3LTE@venus>
In-Reply-To: <axRYaLqodDak3LTE@venus>
From: Prachoday Sutar <prachodaysutar7@gmail.com>
Date: Sun, 6 Dec 2026 14:07:26 +0530
X-Gm-Features: Aa3M54qEv4Fa1wyiQFCt-DnFjCFh_JQu7dX1HLMjEhoIvdT9s7Vi4WblivQESj4
Message-ID: <CAPE1b8UAAcUWkTg-16vqUsYQqOi4YSgXvDAj2KojXMhgRSsMoA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] Add TI BQ27Z558 fuel gauge support
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Andrew Davis <afd@ti.com>, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	pali@kernel.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Sebastian, Andrew. v3 keeps the fallback and moves the chip
type into the OF match data:
https://lore.kernel.org/r/20261206082501.10506-1-prachodaysutar7@gmail.com

On Sun, Dec 6, 2026 at 12:07=E2=80=AFAM Sebastian Reichel
<sebastian.reichel@collabora.com> wrote:
>
> Hi,
>
> On Sun, Nov 29, 2026 at 07:55:18PM +0530, Prachoday Sutar wrote:
> > On Fri, Nov 27, 2026, Andrew Davis wrote:
> > > I thought you said you tested this with the fallback? And Sashiko
> > > says fallback will cause a NULL dereference, one of these must not
> > > be true then..
> >
> > You're right, the test note was wrong, sorry about that. The testing
> > was done on a vendor 4.9 kernel with a local backport of BQ27Z561
> > support, and the board DT used only "ti,bq27z558", not the fallback.
> > In that tree "bq27z558" was in both the I2C ID table and the OF match
> > table, so the I2C ID lookup succeeded and the fallback-only path that
> > Sashiko flagged was never exercised. So that test only shows that the
> > BQ27Z558 works with the BQ27Z561 register map and status bits; it did
> > not run the mainline driver. I'll describe the testing accurately in
> > v3.
> >
> > > First, the `bq27xxx_battery_i2c_of_match_table` and the
> > > `bq27xxx_i2c_id_table` are out of sync, so we match with OF
> > > compatible, but use the I2C ID table to get the mach data.
> > > The OF match data is currently empty, that needs updated.
> >
> > Agreed. In v3 I'll add the chip type as .data to every entry in the
> > OF match table, so the two tables no longer need to be kept in sync
> > by hand.
> >
> > > Second, `i2c_client_get_device_id()` is only used as we need to
> > > fetch the name, but we only use the name in `request_threaded_irq()`,
> > > and we could use `client->name` instead. Then for getting the match
> > > data use `i2c_get_match_data()`.
> >
> > Will do. For all existing compatibles client->name is the same as the
> > matched I2C ID name, so the battery names seen by userspace don't
> > change.
> >
> > > Third, I'd just skip the fallback stuff. If you have to modify the
> > > driver anyway, just add a normal compatible and use it in your DT.
> >
> > OK, I'll drop the fallback and add "ti,bq27z558" as a plain
> > compatible, which also matches how it was set up in the tree I tested.
>
> The fallback is the correct thing to do. The binding is not just
> for the Linux driver and the only reason the Linux driver needs
> the specific entry is the exact chip name.
>
> > One question first: once the OF match data is in place, the
> > fallback would work without any BQ27Z558-specific driver change.
> > If the DT binding maintainers would prefer to keep the fallback
> > for that reason, I'm happy to do that instead. Otherwise I'll go
> > with the plain compatible.
> >
> >
> > Planned v3:
> >   1/3 dt-bindings: power: supply: bq27xxx: Add BQ27Z558
> >   2/3 power: supply: bq27xxx: Use i2c_get_match_data()
> >   3/3 power: supply: bq27xxx: Add BQ27Z558 support
> >
> > Thanks,
> > Prachoday
>
> Greetings,
>
> -- Sebastian
