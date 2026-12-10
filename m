Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936972;
	b=spOB62CKBGYpKxpfg3Y0Cx6fA+EVMvEEG1txjUhOsDM1NdkVfzfHFnGzUFeRca/3KnCg
	 E+vQRE3cPqT0+HoHKvYHuc386p399HQKiwlVyF4VitXAVHIyHe5eGZyZ1TtTuOzPPmaYZ
	 QCEYILyGCUxa/cQlhY+58J336KumyYiVdKtXp/wrRczQodUGJD2yOYmOiAL8vVw9ofuoA
	 EPBtFjVVJX2JH+760KHjipWQz1hmFGDXxV/tp0oX8d1TBybcL4oAPgiu8UCyoR0TG40ws
	 9RE1zI8yZNwjygyyiIwJMGS+/pgeXwTlHEJ5ozkARhX6pCz79SQwlSiV0Bkn1oM1scA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936972;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=F2Kh/s5W36XndOg7MGJIX0+euFplpA1LKV7DpAz0HOw=;
	b=cMdqVWNHSim9WgBBwLvQhvD9GX/Xm73K3T9XNFp85MOn3fGBEh3I1mOaZ0KdWN71QqbA
	 8yI8fyWRzNptzqLJIklitJnVLEk2Aq7peXDOErda7KmmLD20F2LCH6TEt2h/VXYv9LcMd
	 LB5Gfvro8MMf0wKh8D2f5XTmLJ0PYNkUVRzEixR/LsDI4W9MdzR+84WXvickqZMmKRocF
	 hVkSNSUMX0uU0sNGdM0mPxrAvYtKgrb53pxqRCUFq4VpAYiVADnb14rjTaP/2cMndtRv9
	 A90GvUKVQrO2FQbMKYagw04abucVd46FRNw1iM1MPboZR/GDmxQo/oNtrSuyfoCHsrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QV4rUjkQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A6F606A336
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 21:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QV4rUjkQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DBCF1F00A06
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 21:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936972;
	bh=F2Kh/s5W36XndOg7MGJIX0+euFplpA1LKV7DpAz0HOw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QV4rUjkQZRWbMuiB3lhxZLBv5l40FFEG2oZPa6aiMYj7dgxGPV9m2f2nQuVhu5Ykc
	 Yo1jOQOSGZXfYnaNIyS9jaPO2K7aBQBxjCg86Tw+LSqfzllA9CdpQ6zVHF2TFnkB7E
	 5gxoYq2VRJVpXstBqxjuRn37Mlzbq1jw7YFLRrRsdD7i6ZEtptdSX60eA0CEKq87px
	 a2uvG3Wp5wjrSidKPTClEZLJUnAssktD6aCkOzXmb19wGtrOQSoeVSZiUJZwmO3AmB
	 30Ar+2Zsp29zYP7dqYEIRvXH4WwwbnUVEDiCAeTLzIWqhul7SWKiaV5+487QEfgsFL
	 hQw96hjcSvOPw==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso116366e87.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 13:09:32 -0800 (PST)
X-Gm-Message-State: AB4q+uEMrvTPEdXIi8GupLTxbYtB/cABELAt9XlGSvcC8WUz5DYxoNYV
	D8rIKoNtVacBHeHCiJ2Xdq6cFlOyiYbKKoauEzo184dezXYKhh6wk+AiVli2u5f5xR283lcinLo
	Zne+njsuH3MmfrEKb1y5iE0sbZ0V9tc4=
X-Received: by 2002:a05:6512:3e08:b0:5bf:cf80:dfd8 with SMTP id
 2adb3069b0e04-5c505524f39mr113622e87.23.1796936970750; Thu, 10 Dec 2026
 13:09:30 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208061140.48723-1-zhongqiu.han@oss.qualcomm.com> <axejqgU72nVuYqCi@vireshk-B250M-D3H>
In-Reply-To: <axejqgU72nVuYqCi@vireshk-B250M-D3H>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 10 Dec 2026 22:09:15 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gWrHQqhLym=obie5gXOv3b_QRhFR+aQp5xAAUdW2-LGQ@mail.gmail.com>
X-Gm-Features: Aa3M54pCgicrgCVxnIcyMC7L6y9bfAXLGcOzlXjdqYP3bWIxV3s3T0eEO4VXznw
Message-ID: <CAJZ5v0gWrHQqhLym=obie5gXOv3b_QRhFR+aQp5xAAUdW2-LGQ@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: Add myself as cpufreq reviewer
To: Viresh Kumar <viresh.kumar@linaro.org>, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:29=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro.or=
g> wrote:
>
> On 08-12-26, 14:11, Zhongqiu Han wrote:
> > I've been actively reviewing cpufreq changes across the core, governors
> > and drivers, and will continue to do so.
> >
> > Signed-off-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> > ---
> >  MAINTAINERS | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 0b3804f6b3a5..b9f86c425593 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -7085,6 +7085,7 @@ F:      drivers/cpufreq/virtual-cpufreq.c
> >  CPU FREQUENCY SCALING FRAMEWORK
> >  M:   "Rafael J. Wysocki" <rafael@kernel.org>
> >  M:   Viresh Kumar <viresh.kumar@linaro.org>
> > +R:   Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> >  L:   linux-pm@vger.kernel.org
> >  S:   Maintained
> >  B:   https://bugzilla.kernel.org
>
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Applied as 7.5 material, thanks!
