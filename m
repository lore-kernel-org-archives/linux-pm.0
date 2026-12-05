Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796459727;
	b=4nijp/I0hQNOVTRoBYb/KlZo2i3t3yLFcJqRj5woazalqNsNyR+TwSlTVlPbqmlV8SNU
	 +flsbQVXFX3cpexeQUWQyK1MvCeVuOvZdZnqsUdUDjMjUfssNb50iToVYRKyPwT/mD6Pc
	 aZNxouqQfCirgIWK/tGEHr1urNlPly3/3j/iZ0NGZM3jTRh6Km9dBE7imo5B15pLWNxqc
	 AJQAli90HjZtar38tpYUOjNwPDglupaerGhXhM8GoPisVUZVgQzqGMXgWic8CYWUjuv7A
	 a3cnRIjkM8zJzWoCU+C02ONdXZyhtsfCSflB/BBCIgB1FC2Jx5naIFoxRteJHbc8eJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796459727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MOFDqfQgJyKFA+ikATXpPt8Zwpw+KZwQ9FduYE26S64=;
	b=emWrIx/8KNLWI6/ljbP+cp31yQgprKpS9yf/qL7A20I1YqqykepmP/71ATymr0a9vPwx
	 JeNW4I7l6vbA0deieKZQ10iSkYh5Ycnk4sQNcii2zfklY1AmvaMvPoXArPUWCUQGrXENB
	 rQji0zQDp1yTVM4IHhbugvsEnVOs/EO3Dzv9+oBjQ5tJAFKtp8IzidmOctHEvxPlyQO4o
	 nSUZ2yd/iVPWYwJyb9aGVZChHUxMHGLyLMnMdanhIidVgnY60VhQ9cxCe9an1ypb3YALb
	 xd6ji8Dd10T6daBvhgvwO7K9VhUeaIozBEzsjeupHEa6qZdqODCAu39f6nlcqcpkuYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+1IjAdP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB128606A32F
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 08:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB128606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+1IjAdP
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4ea3c5afaso12336297b3.1
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 00:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796459726; cv=none;
        d=google.com; s=arc-20260327;
        b=bQE8o2fdBRQU8HrKvJb38Swg+QnSFNEO8o94dnS9zI8nY61AdMTgOz4Rwb7Arz+a1h
         YRhrWt59aAbSdz4IlWb/2LKLGhdp4odMYXqcrduPzjGGl68GY2K5FGpMA1RWVwiaZbVN
         drxgNPO1jwhaEcmfs5yr4mEyzCN+csPn6Sni0yBBYmfxo1onSktfEnPwP7gh9gOvRR5u
         C+yTPsphphuG5aoo3Fnpj00aiwfJq4OnZy4PRV/t+WAKNuC0rUe0j+EbU9RsvQgWqRNn
         aFR3HvSGlNkrByTnjTRS61OQ/6F/lXWl/XqSlVrSEKdqYqEDQEFjdXgN1xE7wbDH/rd1
         5AHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MOFDqfQgJyKFA+ikATXpPt8Zwpw+KZwQ9FduYE26S64=;
        fh=7n49qOt9bOQo/10o3y7rEQbZE3tD8H3gxyWPvnCU6Hk=;
        b=ipD7oDNHfI9uIvqXV/eeE4ETTLGFyommprIV9XdNlyjWc5VZR3YMg/WPnWsn6eeS9W
         TRaPAl+M4xuzUYL1Plmoat3juowgYXkPe4PiXsfD1AI0aDoj3mYm1mPypqmOl4H6DXJm
         2b75dncEs6KdJ91XdY1yKq8/gCoTQVGxmPEji1BxY30xRhEqEbjRI5kXkLEzeFneOIfD
         UtxyuOQUVUUdBkwWR0Ns0xj/8pkM8n+bi6nhp1r6VIpjISfgnu8Hr5GfK6LfL8R5N11B
         JiQkQRr525LlgrF/JMC6kktX2Rgcyd8uxpkx1F2c+PtH0Su2eCqqIA0HxwvxwdIoeG9z
         8+kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796459725; x=1797064525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MOFDqfQgJyKFA+ikATXpPt8Zwpw+KZwQ9FduYE26S64=;
        b=s+1IjAdPU1kNHyyAu/kT2sz1wwiIv+dRbNqd4kSwemFXRQM8ep0heCU6HqCMaVlnPi
         0/78sPeD0YupuGdbIg7gLf0EDX/NElT3dhTu+z8VntPA0rKCqwMV3Vadr9LR39Q6eITQ
         fV37IxL7ttLFwp+yxLNqkxymi+X/SDM5aRQTgB6qXARGHgFD1WGYL/3W7cE6AyMUs8hJ
         URgrQzwGIbzDnzeQw2AfZSuE3lJeqmCXY25F/UYWXhM/t9Uvr5aadzv2XrST8HudcRXc
         rc/zt8VgNIBMbAMJYeYDBQDrrCxE3uio2MeETxD+7v9LvO8R3YiLCP2nYSkpSsRma0zo
         klRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796459726; x=1797064526;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MOFDqfQgJyKFA+ikATXpPt8Zwpw+KZwQ9FduYE26S64=;
        b=hNMHMal2w960jWckOzSUaW2exgvWsAQjYaaC1ReQm0j41kSxrkhU4ZPJfx8dDF4pfk
         pWRK6Z6G7rLTy8b7aQslbEs8m2SvCYh+sdfso/K7kJ5DvhiQIZ5xy+XpWXDvHeoZTKWf
         k+0MWjVywAjKO+v6kIK1rXSA3uf0a6V04FTwDaiiFHX3pj3UFt4ZHL7fq8LQIGsoV0FS
         GmFuA+wUhBwGGaiIVurZ4XAOGent4La17p+y86/JPfQWtAkgN/9mAi8ttPHE74rhQb9o
         N3EG+G2bsd22stVJhvxth7Nekv4GNcCFVvzAN0dwJS7Spc1Y/T3lnU2lwdC/7mxLALYE
         fw3g==
X-Forwarded-Encrypted: i=1; AL+hErGP1p8+ylMnqrc90HH0391YppPNg0Bt/HbqDE6ivAOWqFkhE0atP4TiDkk80kPSVo+fczne2l2a4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGySrgEzA5Ni1gW5CHlV9e7NB6DmR82PBAHJiONIhqadR+9MCT1
	dUepTGn8+Nd48mHwjZF/EQrINubq1PrrPd2HDYn0fBiGMS+hEXoFNKT/iRYXkJF6JUeWfKMSCP5
	eD/uoRbBg+fiUVt+I66bX54jqGyt5FlQ=
X-Gm-Gg: AZFdTZeAgH8tblZpyafeunsKcjGiYpdwoZfU4wP8vuDbzO/KBezncMbSzj8OH5WZsTs
	FT6a7BBljiv3t6pPElGxLST+6TnS/rWz4lF+fgEHpY+/2Ff3pI7cw6SXl+QiyMTIyZ51greDSs/
	lZKm35uD1fasJj2HV5sxYWBsFgpSpoxOO+SSQs5qebu78pYImz5m15BPn8G+lwCpMVy3jjiT7HR
	yG4qwKwJJVn3YW62PianCsGdEv637uKekduzjpwRYfCcc5XeFAAT38FdqMQpQMDSohXC1n4X4DG
	us3wsgXtUJrVq28VhqFkCrjffK+tarhnp0igYgQpY++0vzF4Y13j+wqDAOP0CAfcLTO6Y+en8R5
	tTbAPwlBgYX9JsJ/dimZiFwQ67KDXi1RTMZiFPw6BOje3ozhGtPu16QyiBw==
X-Received: by 2002:a05:690c:9c01:b0:8b4:da1a:8f6f with SMTP id
 00721157ae682-8b660d36a0fmr17774117b3.39.1796459725606; Sat, 05 Dec 2026
 00:35:25 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120181620.12648-1-sumeet4linux@gmail.com>
In-Reply-To: <20261120181620.12648-1-sumeet4linux@gmail.com>
From: Sumeet Pawnikar <sumeet4linux@gmail.com>
Date: Sat, 5 Dec 2026 14:05:13 +0530
X-Gm-Features: Aa3M54p4I6ooEyBh9YsRZf39rGH_rJBCQMD474PiLjgg7YGQtoicEuG4XFPOb_s
Message-ID: <CAJ9orWRRs7DFk7dKkYoJAzGJpoP2S2ofYZedW+XT882N1QKoHg@mail.gmail.com>
Subject: Re: [PATCH] thermal/debugfs: Fix truncated cooling state transitions
To: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com
Cc: lukasz.luba@arm.com, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Gentle ping for review.


On Fri, Nov 20, 2026 at 11:46=E2=80=AFPM Sumeet Pawnikar <sumeet4linux@gmai=
l.com> wrote:
>
> cdev_tt_seq_show() can truncate cooling device transition labels
> in the trans_table debugfs output. The largest packed label,
> "65535->65535" needs 13 bytes including the terminator. A W=3D1
> build exposes this problem as a format-truncation error.
>
> The buffer was sized for an assumed maximum cooling state of 1024,
> but the transition identifier reserves 16 bits for each state and
> does not enforce that assumption. The signed identifier was also
> shifted directly, which can sign-extend the upper state when bit
> number 31 is set.
>
> Decode the packed identifier through a u32 and size the buffer
> from the largest representable transition string. This prevents
> truncation and prints both state fields as unsigned values.
>
> Issue reproduced and verified with a W=3D1 build.
>
> Fixes: 755113d76786 ("thermal/debugfs: Add thermal cooling device debugfs=
 information")
>
> Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
> ---
>  drivers/thermal/thermal_debugfs.c | 11 ++++-------
>  1 file changed, 4 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/thermal/thermal_debugfs.c b/drivers/thermal/thermal_=
debugfs.c
> index da02d8f179b0..107569d12965 100644
> --- a/drivers/thermal/thermal_debugfs.c
> +++ b/drivers/thermal/thermal_debugfs.c
> @@ -322,14 +322,11 @@ static int cdev_tt_seq_show(struct seq_file *s, voi=
d *v)
>                 seq_puts(s, "Transition\tOccurrences\n");
>
>         list_for_each_entry(entry, &transitions[i], node) {
> -               /*
> -                * Assuming maximum cdev states is 1024, the longer
> -                * string for a transition would be "1024->1024\0"
> -                */
> -               char buffer[11];
> +               u32 transition =3D entry->id;
> +               char buffer[sizeof("65535->65535")];
>
> -               snprintf(buffer, ARRAY_SIZE(buffer), "%d->%d",
> -                        entry->id >> 16, entry->id & 0xFFFF);
> +               snprintf(buffer, sizeof(buffer), "%u->%u",
> +                        transition >> 16, transition & 0xffff);
>
>                 seq_printf(s, "%-10s\t%-10llu\n", buffer, entry->count);
>         }
> --
> 2.53.0
>
