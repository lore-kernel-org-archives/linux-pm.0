Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541046;
	b=X1C0WDzoFLhsMmqpK0YD2lN8pvEHoxuebx3YAY9kmqP3L8r64a8c2YWD2gqoPA1HbZm4
	 qhjrknAAqjG3GGjYhgxrfwNmkPtc8iHXJIodTNWyQEkgkii2y5rOhPmm+PJQVH1d/bH4X
	 GcirVJP/qRX7NdSU2dVtdmtOGEMY6HcTSoVCZuyQPzSm0F50BATA0SvJtMH3qAOfrheqO
	 UhM16JSO2eMeUP2VBX8dOJ+UpXAc/ISfiQy5sUqGMe/rw3FwZq2lX0zgUdvR0ve6Or9gN
	 fQEQW+gRRivfKKHKiUa0agcB0Pvl49Nz1FEiox0Wyl/f+rAo1tBHHdWL+oUxCRD1Bww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W+GPtyUsph/nzPzJR/BgPpchOG96cc4tejMa4p15sHs=;
	b=Zjb/IKiTilb0clJS9hgZZ+mONvUY3RehGTMmYAok7YbHslTr2tRG9bIsc82Y2Wj7ngnu
	 wRGC6wTEuRbYh21BGYqzpDpeCEk0VUHw5uSijeVRxAF7lDMFj9SDE9p4BDOt/9bNiG7fc
	 NFUovmKqPyxUNy1QaD4Iagxj2KdTaykPNt08hvZfLgDVXzyo5gLB3AIP8a7g35+y20Ugv
	 UEGMEm3GDV55rnyfiYTKR97Ox5KFqAYxRp2MFHg1UOxz73zInR7xzLTZ6FFXcZs9DFRe1
	 coPSTCslQIxay02vfiZ5f+Z7plOyvLLvY5t9DuNXHSZQb8fi1x/pz5HOMUp1qHlhC0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqfKkXgO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49970606A323
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 20:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49970606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqfKkXgO
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so595336b3a.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541046; cv=none;
        d=google.com; s=arc-20260327;
        b=hK3JlXOFgMdVziLu0uyarbpzk1nNZHIngtaoauRC/vv3m29orhGeGI1xZXu7X5PPOu
         TLkVMVFalcV9EuqXFry+W0/KXPH4EjhBASHADOBO3Xq9SPdA8/WNMj+6YdeXmMLJCVUX
         uti0i8fUYywdsGUM53+3MljkN7uFDJ4SBR2xX8EZOSqvltjb05G2572zl0SrmhA0JQ6I
         twkZgvnjNv/m5SoZ4nyx7Wcb/2R6BN0+0y2EQa6kn2i3t+s0nDMdAVZEc72kfv9bIEP0
         fGld8MO3vWxZZ334rVRhHvgIbWXrLuXCopw2Lz5ltwy2mxXWZlNHYXLlJE7D5m4iwmrm
         O8EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W+GPtyUsph/nzPzJR/BgPpchOG96cc4tejMa4p15sHs=;
        fh=jQ7Z4+9bsPdCNHwzlpWs3Qh425Au2IYTEYb4SGAWj04=;
        b=pxAUe0MtPofoXUW1xi6DptMbygBQIWiBV9C7Ae99ZpP2ZNCGQIzyaateDn4eJvyPSN
         2/808lmdTMhHWo7p+i+NKDDA8rUeHA/aB1181kmIsPIW1h8ohWGXARAjWx3Dn/4ri4CD
         KGhcNhOl/jnatwSpqMWHHp+PMaHjyoDEE08cVVL7ww5koO45/KwaAbFSegVBRfdrHMTh
         KMcoVMbx7CmoRZISQ3g3/Bf790FItvgUrzY2V51T+Tj6YvP5Ai6tmdyPH2wnM7Hba3Bd
         7J+Cylpf3+W8Giz2doltTt+Nf0ZFU72jFbM/FA7sFEo/LYay+X2e6SMI1WnpLlKJtps0
         GW9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541046; x=1798145846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W+GPtyUsph/nzPzJR/BgPpchOG96cc4tejMa4p15sHs=;
        b=JqfKkXgOEc4TNy0WcqCW0DlLhjoZsNrszILnLVGybBd4SRbeP8zpcczBomgYpmioqY
         xWQm39b9LRn+HiiznGyYylC3+oG0XY7U42d15Ye6K73s1bUljls/kiOE8Z8vE3kc4HYk
         r/H9H0yXVwxjRT632bTBpx7mrqJ4GyGZ3kTwYbZAZ6K1FOqCuTKjIewAAYxMOZY70tI1
         alhVBi+E75P1sX8vd5gZPAnF4X4YXisi+gIiCeyWwW25LNMn30EytmtMufCjgYAgOvGl
         w3FtwlrLwF0a5UXRiZ6unxsa8Ku+TpeVZ+KvVulblvnI8EWRqN1u0eqWlGpbDZvIV/A6
         UZjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541046; x=1798145846;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+GPtyUsph/nzPzJR/BgPpchOG96cc4tejMa4p15sHs=;
        b=mF4m1edjW++cI/HQi3jDfacJ+ROC6+Jcg5Lh1lGF7MjEx4+wGfLKAvFq6cJBB6WKmD
         k1nLqPCxeU1S0ECUZ6OK7EkYstNlKqYcEMWw58Ej3cY6KiK0TTA9bFeopakxrbGXe34V
         l+28zcOEpJKZfH0DItQYNG+LmKotuo76Ru82ZAjqIYDxgDr52JY+/53VVsSI/eRYMF5v
         PW4OmKN9wzDthgv51avBXR3agMMRNwz3W/OZovQOk1bDuHwi6fpfjVPV0iQZ2UVa0v2o
         h/QNNTKa0xlCEm/cdr5q15961nBmpEtjMaMP7HCfUfDa5uUR1KhaBibDJ+B1k84FRCrK
         +iYw==
X-Forwarded-Encrypted: i=1; AL+hErGKSuvGQqB5Wm4bOJL9T102WygyiTIrXw5mKx2ckKgioUkIQH8TbT0JdST3lMm03QqWWF0re7lv5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQFWZ2W/NQAEIPKcHCZCINZBb0Mn4Fvasuf43nmHMpxKDbG6hE
	/jKqQsXYBH2F7v5GQIfYky289Djp+qUxdeZcxp02npsmjRa9zOQxPlQ2aWqqsnVuWPWNsJL8Zmi
	uRqDnavPvZ4Ho7nit9xVEdqWSkd8EUdg=
X-Gm-Gg: AZFdTZcuzDP62utksP/oKmRBjeg6NS5oCELChHdqqVX5WLQB/2AXXetMxRUm66B9tQg
	lDUD4VGmc03DlcupmjjbskqpchyV25wLOpNzaklvH+Ug6MuuUdD2KNBNcM+Kd5ihL0Vnz53ttP3
	tggigxerMiCF/4rdrF2FkDOyAGtE1W3cVk815d51Gy7OMkwmi0dplOiYtln4V0qYHMRDWhtnOkC
	lJ6ikfOWERyMOLnTMBf84p4fJW2VcxN85CwVBWVRuzLFh966or3BhGdPSeNTEQfPCk+ls2RgZ5U
	vV/MDv/jXllmZ+VG7sDlMN9w2H85ZQtDXU5bjnyF6Yd2K66/dFdTwWexiMQFadoFxhY8lwOQ3OA
	Bn7oSscE5dkc9aL7R3DNpFpjuZGcLsq//2Y7KHfKDjotcHsIbtR9ZNnKc8f05GGSL2FtGSMwo0L
	las6/3Vheq1JaQM3A=
X-Received: by 2002:a17:90b:1642:b0:3ac:ea3b:f28b with SMTP id
 98e67ed59e1d1-3b96fe6fc30mr2334826a91.24.1797541045561; Thu, 17 Dec 2026
 12:57:25 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAP2PDzOKxjVfLKfd=kePqLqwyoscESvLrCvb6Dow4oBC2u=WCQ@mail.gmail.com>
 <010601a27c1c7395-b4d7ee28-0c7d-4554-9ff7-2ef60477e189-000000@ap-northeast-1.amazonses.com>
In-Reply-To: <010601a27c1c7395-b4d7ee28-0c7d-4554-9ff7-2ef60477e189-000000@ap-northeast-1.amazonses.com>
From: Curcble Forceps <mqf080@gmail.com>
Date: Thu, 17 Dec 2026 21:57:12 +0100
X-Gm-Features: Aa3M54oa5loOLBGfaTyegYdw9ufaWyK4XnVFVhUXvpOo-Gu7Wqmxu9qffJv62EU
Message-ID: <CAP2PDzMNgtLLHRswrsLYHKvyHjKg4OPxRNgweJYtq5FCzT+TyA@mail.gmail.com>
Subject: Re: [BUG] MECHREVO Yilong15Pro (GM5HG7A): keyboard dead after s2idle
To: Tom Song <cucumber@salad.best>
Cc: platform-driver-x86@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-pm@vger.kernel.org, Shyam-sundar.S-k@amd.com, mario.limonciello@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tom,

Please feel free to go ahead and prepare/send the patch -- combining
`spurious_8042` and `need_suspend_delay` into a single `quirk_entry`
makes complete sense.

You can use `Qingfei Meng` with this email address for the `Reported-by:`
tag (rather than the display name on the From header). Once the patch is
posted, I'll be glad to test it and follow up with a `Tested-by:`.

As an extra data point from daily use since my last message: I'm now at
33/33 consecutive s2idle cycles over two days across two boots with
`amd_pmc.delay_suspend=3D1`, with zero unresponsive keyboards and zero
`Failed to enable keyboard` errors (just occasional non-fatal
`Failed to deactivate keyboard` lines, none affecting input).

Best regards,
Qingfei Meng

Tom Song <cucumber@salad.best> =E4=BA=8E2026=E5=B9=B412=E6=9C=8816=E6=97=A5=
=E5=91=A8=E4=B8=89 00:49=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/16/26 03:16, Curcble Forceps wrote:
> > Hi Tom,
> >
> > Thanks for the follow-up and for pointing me to amd_pmc.delay_suspend=
=3D1.
> >
> > I tested it on my machine (MECHREVO Yilong15Pro Series GM5HG7A, kernel
> > 7.3.8-arch1-1, BIOS N.1.09MRO19) and it resolves the dead keyboard issu=
e
> > here as well:
> [...]
> > That confirms `need_suspend_delay` in `amd_pmc` works across both
> > N.1.09MRO19 and N.1.10MRO28 for this DMI.
> >
> > Best regards,
> > Qingfei Meng
>
> Hi Qingfei,
>
> Thank you for running those thorough tests on N.1.09MRO19 so quickly!
> That gives clear confirmation across both BIOS versions.
>
> Looking at `drivers/platform/x86/amd/pmc/pmc-quirks.c`, "MECHREVO
> Yilong15Pro Series GM5HG7A" already has an entry using
> `quirk_spurious_8042`, so instead of adding a second DMI entry, we'll
> want a combined `quirk_entry` with both `spurious_8042 =3D true` and
> `need_suspend_delay =3D true`.
>
> If you don't already have a patch in the works (and if the amd_pmc /
> pdx86 maintainers agree with this approach), I'd be happy to prepare
> and send it with your `Reported-by` and `Closes` tags. Once it's
> posted, a `Tested-by` on the patch would be very welcome. Or please let
> me know if you'd prefer to submit it yourself.
>
> Best regards,
> Tom
