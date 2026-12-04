Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412358;
	b=ZmeoxKH1iRsNvrHfvQJhBEueDOYsg4ncA8FZEzhTjIBWMBsXy3uYz12RHrjndK9mu9tM
	 bKhqI9+/3v9ILb0zW6FmL+1msIJR6OO6wOKEU/tdtVwhT7gxkj9OprWGLaCgp6O1HtEW7
	 e5OyZDMaqqeiFIHx0LdiT1FwRG6qVYS712rWI9t2cQhXcWWFbdsDAwD+STX47Ufupi3ds
	 Eoadwgaa/Ihebh+SdhZ7xz5bpe/kKRm9ni5TKeodWjwuodccF7WXmtLvbMvcFSVvFW0w5
	 PFe4OBZ5GjwkkWTbGnn+g1Dm7gjYlH+iPAhH3AjF3I9BlFlZP3g32f6AbMCb/vqttOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412358;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gycr+//lcb80LsTlQrmS1fFT6djO2VGfuqWcG1bEbeA=;
	b=0TREv0TGhd+IFPothQc3Zw9yRdZb9gGE02A42pP2ddKPkM8t0ZWIr7RIAvhuJ3TuDbL0
	 5rn7jyGa5vjAbT3XOwXPyXzsseB+dyJ3Hunsb70+6qxO/z9YMkoQKkKQnd9mq782us4Kz
	 cLC1CRbgs6H2c9uh3JeHcWJY2LwZEZKfJqwVthNgzUniL3E+unNEhalFZLdGjN5FKNCin
	 pf3yRiAiqKoYPXowHkvI/J+nmsCw2Ey+IxnrY0JHEtZru4MR/jPpMhjGbWlpY3brwxnSB
	 t4vOGsCZcYMFuGvhS1FdkazWaqxKPxZ8ovRfWbWKT0NNjQeuaf86Yk66bk+DxExjF0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IURwgg64;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F71606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IURwgg64
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C21691F00A13
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796412357;
	bh=gycr+//lcb80LsTlQrmS1fFT6djO2VGfuqWcG1bEbeA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IURwgg64qVJ10nfEiUpjWgvfavESYg1XoabH4Q50BGNgOdRBsS2byuAiFPMXjrDIc
	 uecNCLMPAanSqzpGPo/YJX02ApK7E/276t2L0KFHTwfCihZk+YzYRf/EdX+3fwytbc
	 e07+uRj5MwrDBe+8nH7R00uxN5+Uivy8n2DoCCFdBckxMxNJMRojXhMPb2Rf7dDkz6
	 t50N5XHaVd5XUeW6E7f9CTi9xjYdP92k09POfe/iHTvZ9gibzPvfFvzHSJ46Yaafa9
	 uOfU3xstiw8JJGVX4wfUBlSTWMWmvhEl2jL7LBcOPJ+i7UiWJ2UNKm1uEayPaxt9zz
	 J7b6hR/wulJ2A==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ab3b29a298so10574801fa.3
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 11:25:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErER6KoE7FI1yQdv1vjg5WhDyVBdNfm5pS0nftxe9Ok7ZNKwN75EWe+ySl8Ze8XaPMZOP/cKyae0dQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9PN+3JDetWmjcfECrFSAA5iO2oXEtb0X+RjztJgMrxBrpq0E1E
	L0yE6wWjXcfM2NHBwf3GHzO/8lcz41v8g+e2yRaSq/umrCogl85i4cdXwKa3JHhOlIpOcjfiE+J
	UT/2yZIGLfCxmUDTI9tgrpVzNbUbKfRU=
X-Received: by 2002:a05:6512:15a7:b0:5c1:ace3:1313 with SMTP id
 2adb3069b0e04-5c386178643mr881831e87.29.1796412356205; Fri, 04 Dec 2026
 11:25:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130021043.2112758-1-haoxiang_li2024@163.com> <1fb5b621-d061-4518-bcae-f871fcf459ef@oss.qualcomm.com>
In-Reply-To: <1fb5b621-d061-4518-bcae-f871fcf459ef@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 20:25:42 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jYttKqaWXLTqsRjLQ21mCo4h0ruELOr8ZULsQv_QhRTw@mail.gmail.com>
X-Gm-Features: Aa3M54rKu2pj75or3RqEAMFdWecm6BTQQ1u9v5GX_jnIPjUwAu_U3dB-5qg4IJk
Message-ID: <CAJZ5v0jYttKqaWXLTqsRjLQ21mCo4h0ruELOr8ZULsQv_QhRTw@mail.gmail.com>
Subject: Re: [PATCH v2] cpufreq: speedstep: Drop the chipset device reference
 on failure
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, Haoxiang Li <haoxiang_li2024@163.com>
Cc: viresh.kumar@linaro.org, malattia@linux.it, davej@redhat.com, 
	linux@dominikbrodowski.net, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:58=E2=80=AFAM Zhongqiu Han
<zhongqiu.han@oss.qualcomm.com> wrote:
>
> On 11/30/2026 10:10 AM, Haoxiang Li wrote:
> > speedstep_detect_chipset() leaves a reference in speedstep_chipset_dev.
> > Drop it if speedstep_find_register() or cpufreq_register_driver() fails
> > as already done when speedstep_activate() fails. Add a goto error path
> > to unify the error handling.
> >
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Fixes: 9a7d82a89a8b ("[CPUFREQ] Move PMBASE reading away and do it only=
 once at initialization time")
> > Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
>
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Applied as 7.5 material, thanks!

> > ---
> > Changes in v2:
> >   - Also drop the reference if cpufreq_register_driver() fails. Thanks,=
 Zhongqiu!
> >   - Change the commit message and Fixes tag.
> > ---
> >   drivers/cpufreq/speedstep-ich.c | 24 +++++++++++++++++-------
> >   1 file changed, 17 insertions(+), 7 deletions(-)
> >
> > diff --git a/drivers/cpufreq/speedstep-ich.c b/drivers/cpufreq/speedste=
p-ich.c
> > index 262cfbde9ca7..d327e6b26074 100644
> > --- a/drivers/cpufreq/speedstep-ich.c
> > +++ b/drivers/cpufreq/speedstep-ich.c
> > @@ -333,6 +333,8 @@ static const struct x86_cpu_id ss_smi_ids[] =3D {
> >    */
> >   static int __init speedstep_init(void)
> >   {
> > +     int ret;
> > +
> >       if (!x86_match_cpu(ss_smi_ids))
> >               return -ENODEV;
> >
> > @@ -352,15 +354,23 @@ static int __init speedstep_init(void)
> >       }
> >
> >       /* activate speedstep support */
> > -     if (speedstep_activate()) {
> > -             pci_dev_put(speedstep_chipset_dev);
> > -             return -EINVAL;
> > -     }
> > +     ret =3D speedstep_activate();
> > +     if (ret)
> > +             goto err_put;
> >
> > -     if (speedstep_find_register())
> > -             return -ENODEV;
> > +     ret =3D speedstep_find_register();
> > +     if (ret)
> > +             goto err_put;
> >
> > -     return cpufreq_register_driver(&speedstep_driver);
> > +     ret =3D cpufreq_register_driver(&speedstep_driver);
> > +     if (ret)
> > +             goto err_put;
> > +
> > +     return 0;
> > +
> > +err_put:
> > +     pci_dev_put(speedstep_chipset_dev);
> > +     return ret;
> >   }
> >
> >
>
>
> --
> Thx and BRs,
> Zhongqiu Han
>
