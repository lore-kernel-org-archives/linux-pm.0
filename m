Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412088;
	b=vvPMFnrXZWT4GlkBWvSmW46BQvSusoKy7bN1F176v/Dpr/mRd4MgFbgprnO1KhFDgwks
	 apGDkATzHlylQ4oMyKVE+JM9EwC4MaCTOguiuBZEkj01rbQQowORKpM++HOL0pv18ECln
	 k1739TmtE2l4kHZxhcjSpPjs1olQMApt9+tYlNp54uQoflPC8LwINiwE75jfq6HetbkuB
	 VrmxgSJQ7StLY0Ec3JPlHLV5LD8JyzC5+eAKxd951jwcMC1qDmAVjd21SJw2FJtvQtfo/
	 qHvkTi3nPk8K8yjCODYGCnjwyDeUVzDNnv6pJW0AcBRhJ2pcFMurOrbLPx6wGQR4BuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412088;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DpNT0zF4Q21fYTm44KC41CxUusrBsc2YXPP0a6gHyvA=;
	b=2ka3Ffvm0doTi30KO0gYwo1xZ0Cry4wiqT7be8berQ+6Mdjy7IplP+jWRhDvknnLkhXE
	 ZVP9nXVw6qkHcfroSBc/cEyxASJ5jTiKo0Zi442s9y7fc1qEloZBuxl4YzaUd0HM1r8qT
	 mKzxAUwPAt9ddNlNTfwWLlv+CQITbkzGRy0HSR1mSmHeVe7kQl2Ziwammp6kD+AJn2ej7
	 miBqRTcrSAaviMpYZsQK7aX2Bzj/E7K54dWaRCsMUtQvFBr2fCl39Lx0g3TGw7RsquP+z
	 Arxo40MAWcZdaDjmFx1K2NdQpkvuL1Ey1XJ/GFnQsLtD6vvKDqXH6Cfp/1v55I4qMPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH2EdaQi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EE9606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH2EdaQi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31B6E1F00A06
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796412088;
	bh=DpNT0zF4Q21fYTm44KC41CxUusrBsc2YXPP0a6gHyvA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IH2EdaQi2sRLjArGJqpHWdOGm9R0xXcm6cAR4uQdEzxYJ/YpHOqYkvZ8eqelZ4y/e
	 vLGihPP63nmo8iPO+Y1DGNRU9pK/nWiKf71kDSB7GNtQoqW32IYKcxkZm+N0Ducxz1
	 ts9hXKXOUTNe6MbQBlzpihOpjYZGTUzNzN7NLSufwJammedHN960FiA8E6HzGOQWRi
	 SV5k0CBzlKmv+foX3NorYZNJTgLd0kfE8cuaDrJkN7ekvsfwy1jGZOrogzBS/nYlxY
	 60MUI76bnPypOiCz3Ju8CcmxX35kOVDdhky558A6/tNFNW3eICWZcXfyBRMFr26XPi
	 hBm5vccASU64Q==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3adef977ad9so11034081fa.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 11:21:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHnIPQEbNGZAmyQT0UCU7H2h9rhfCh6ShlOxR6UpC5zGfTQOu910BY/e9XaBcpEMUlZAXLsXi4cSw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+5hc5j4qIJWtV+DLZ7YIQpbLwOMg9tN+dAMJAEHvh8uDpoYUii
	DuREBBTrnCzLl6684dWDIRH/yWH1BfwyXktFSJuR+5b/zs5T9shngU3YB9gSlpUs4KCI/y/P09h
	XQq6RI8xMF3ZAsiELuC5DFaB5pS9s70E=
X-Received: by 2002:a05:6512:304b:b0:5c3:282d:4ee7 with SMTP id
 2adb3069b0e04-5c38616a993mr808801e87.25.1796412086693; Fri, 04 Dec 2026
 11:21:26 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201154646.3553617-1-haoxiang_li2024@163.com> <92806322-b63a-4236-8b96-f1001430316c@oss.qualcomm.com>
In-Reply-To: <92806322-b63a-4236-8b96-f1001430316c@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 20:21:13 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jhxM_ejyoTc-DVFXQ0_eVYrSVRnmBT=Mer_005oyshwQ@mail.gmail.com>
X-Gm-Features: Aa3M54rCBsv3djAw6j7Cfn1_aJ1GO3KrGz02EFUbonX9L6lOeD-AcUnpuc5WXkA
Message-ID: <CAJZ5v0jhxM_ejyoTc-DVFXQ0_eVYrSVRnmBT=Mer_005oyshwQ@mail.gmail.com>
Subject: Re: [PATCH] cpufreq: gx-suspmod: Drop the PCI device reference on
 init failure
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, Haoxiang Li <haoxiang_li2024@163.com>
Cc: viresh.kumar@linaro.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 3:55=E2=80=AFAM Zhongqiu Han
<zhongqiu.han@oss.qualcomm.com> wrote:
>
> On 12/1/2026 11:46 PM, Haoxiang Li wrote:
> > gx_detect_chipset() returns a referenced PCI device. If allocating
> > the driver parameters or registering the cpufreq driver fails,
> > cpufreq_gx_init() returns without dropping that reference. Put the
> > PCI device on both error paths.
> >
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
>
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Applied as 7.5 material, thanks!

> > ---
> >   drivers/cpufreq/gx-suspmod.c | 18 ++++++++++++------
> >   1 file changed, 12 insertions(+), 6 deletions(-)
> >
> > diff --git a/drivers/cpufreq/gx-suspmod.c b/drivers/cpufreq/gx-suspmod.=
c
> > index d40c9e0bbb74..308ef312883d 100644
> > --- a/drivers/cpufreq/gx-suspmod.c
> > +++ b/drivers/cpufreq/gx-suspmod.c
> > @@ -459,8 +459,10 @@ static int __init cpufreq_gx_init(void)
> >       pr_debug("geode suspend modulation available.\n");
> >
> >       params =3D kzalloc_obj(*params);
> > -     if (params =3D=3D NULL)
> > -             return -ENOMEM;
> > +     if (params =3D=3D NULL) {
> > +             ret =3D -ENOMEM;
> > +             goto err_put_pci;
> > +     }
> >
> >       params->cs55x0 =3D gx_pci;
> >       gx_params =3D params;
> > @@ -474,12 +476,16 @@ static int __init cpufreq_gx_init(void)
> >                       &(params->off_duration));
> >
> >       ret =3D cpufreq_register_driver(&gx_suspmod_driver);
> > -     if (ret) {
> > -             kfree(params);
> > -             return ret;                   /* register error! */
> > -     }
> > +     if (ret)
> > +             goto err_free_params;               /* register error! */
> >
> >       return 0;
> > +
> > +err_free_params:
> > +     kfree(params);
> > +err_put_pci:
> > +     pci_dev_put(gx_pci);
> > +     return ret;
> >   }
> >
> >   static void __exit cpufreq_gx_exit(void)
>
>
> --
> Thx and BRs,
> Zhongqiu Han
