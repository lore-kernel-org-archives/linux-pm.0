Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674232;
	b=hUoGNUVRCcGzQ9gBC6U8ZDLGtNxUwHJh65je9VIYxP54gP/fSW6BZSJb7VFgZfdYtQd6
	 bYkGdSag83tUPBm6QZUUvgZLZsnJleXkigGyLPoBkcKTmZUHA91emRA/pHpbleXErfcBX
	 NYMi2jUPtN4XwAUw17qmDZsqXfNowewPTHmo2jOiaK2gqbnXVKoDi7S9nY5MwtnWpPObN
	 e4rLvfpmFw7B0h1knbCBcaQACoZOoUnnJJRuEZ3MeOW+XoechxQqI2gOWqrx2qmZa983i
	 hwDBNFYnAidGR2NABsGq9zwkzupvxunvwk4miARN1tq7j5yeE9ekR/CFTduxmPSP2lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WPszm8oTgjjurOjvzpQrouZRMobJ4hXy/DpbBgknRfs=;
	b=1CDVZEXGqF0ax4YH7ywmAv7BuI3kZLcwJZMmzVbLDGlIWArOBBnhcLEZBTImGkIT0aWs
	 3t9WR0PfF1G/FvJPSFBjMSG9vzktZ7kZAdNDbsZWLtn/Y4+tiQpL2ipfopxLXmTZZ1xvH
	 AwkEGx08RUcUCIXwty1Gw4PwnWaBWg9rKGpMJCCOj+OMiLOUFlEtXbD9dRKvvGtw35sgK
	 tNJIuX6Eg4qju6g7UW8tYePNDW2ybF914moZF725eQcN93WvMHLNa8B2Xy1jGlZoAhz1e
	 uo8D5E2mspGxMfX4HTBc9tK5W+b17fUGhGNbNcxxeYiOgNCn7DVcawtE4VqW/ItXlrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cWxB91K1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 218AD606A31D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 20:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 218AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cWxB91K1
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c553eed3da8so248551366b.1
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 12:10:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674230; cv=none;
        d=google.com; s=arc-20260327;
        b=hia05PDPat4Heqro1AyeTKBVENB4bqPaxFR0lUEoo6wyFFgQxVgIn+t2rxma0Mcznm
         DabBL7PxR/o3/AsvJhARbMrl8UPSHx3B0RdZom7gNrGS3w81jT3JCzm2m8YZLkkQlNFR
         YnM9VYnmGttMdMHWmd+rffPkiG266qzF9cJFy5hDHeIJmpRdEg8CDJeuBLGTBJI8Vwqg
         u0jiypGG0p5Vc6McAcVvCsP7DlDGWsHM92ZEU6kNdnrkUw9vVxHOOMbURT47Mn4pObMf
         kyTPGi8WT+/0kVHLmf8d+d3qp3HTWvLXw8oxA21UeBE3SZWSRtcQWpYHx11/Wl+gYmH7
         C4Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WPszm8oTgjjurOjvzpQrouZRMobJ4hXy/DpbBgknRfs=;
        fh=I72H9/MAgWqIMFud3/cP94+X5aS+2DXJ3upDiMaDQxY=;
        b=ofC8uMYx2ifNwHx4/mAeqSsUsWopDyYmlOYw5Gpk/Q1loCVxMZcWovoqPD2f+7YD6y
         SysMYsCqyo3W5uc2PXRSdHGzRgwf3kaspuqHzdHpy9pO4BAqsJuKNX53CPQBvaBYfGXw
         Kst+FaBVtXNIh/lL4fLk3BZElf0saGVnn0cOuIGj2UYpYhz6vPGNzZ/UruF8pFQbk41b
         vaVi8ZjPNY2FElLsk3aLbE9DGGcPngY3LO7RaRoCwKvLtRww5ndCAlbsc5xt7XcsRWRZ
         Hl0fHx1t+91vPYaJfEnXb4Ms9VW0BDBfM9+TMEsqIKE/nXzT7ch4OjbdbPFZltzW9W1r
         uVHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796674230; x=1797279030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPszm8oTgjjurOjvzpQrouZRMobJ4hXy/DpbBgknRfs=;
        b=cWxB91K1E7D5z2NebcK1MULy8AiPmcI7BeZ3yNvJIghKlC/37Bh87HWO1TB20wXGee
         khrXaC+1OCN+iU9gUZvOxMiY4LwBsQL6vy2jk9ICkRy3PcFIdYyhyt/m+s5TEwTVV/8M
         6CucdN0IDVLgvvG6I4rN2t1JumeYbVW+j4FqD/whRGmVuN0Ldq+VvzkqFtUv72ee9QOz
         I3cqqIBWwZJ10b+rW1IsvzmBldoNCJ5wZiivgF9dCl6fi/fIgWoxZ/6rmvjLIF/rhgt8
         X+Qu04Jak5q7cYv+NVLvqBtZHHogfE7CBl56f/zSk9T53e/zb/fxnTU9S0qKzDvjKQ7s
         Sywg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674230; x=1797279030;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPszm8oTgjjurOjvzpQrouZRMobJ4hXy/DpbBgknRfs=;
        b=P/WdtHweSV3vJlxSzg3qiSOlYf2gupfW/dVX5TI92bKLTr4Ib1b1SSosNJi13/v6PS
         g7844eKVrbMWiUhNAqYkcQmgjITcAgBGbkYYGtruGMr9FRnVR94xpUQqqIAZOMLPkuYo
         apRTDynYd8G9QFQ5VvXKZCQqo85VZtZ4O/Bd1qxFqWRz5SCKZX3HXPGa78xrhqo/JCZk
         z26bayWvf9vieEOmFrlxvNiDGOJt/79obZrdC3zLiyUFgN8HfuEMe5udabyhx+MzpYR3
         GrUfZExOBuuLkIbL4MY7kBPdkYYIDk9OBbasrbL72KeUa8o6dhRxS2QQL44ZcWHkDnEU
         QdLw==
X-Forwarded-Encrypted: i=1; AL+hErGTo3vfcIIOrenq19lkQBNppJZ8qbAvSPXU2V7SHocU4p1cM/PVmczXRwPuIf6t30QGRqXFbvA0AA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/fAZQaEdLkCCpe7LgyhPg1OKaQeYat4alf+ab9AIjphl5tw0Xv
	5OAD8dOWiWGuPD5EM5kMzrCpviP1lufTKAEiGsLlx0mnuOLnlS9flzcCO8bABZ89CPHi3h0Q+mt
	QNLVJlklIpm/iobZdkciPrSNYkzQWxUUEmWLTfeLo
X-Gm-Gg: AZFdTZfZLA9rTPz3pmnJOTwuOu9SlQIxU3EypbRIWAT8XVCdRXqFxrZTQwwtMmyVeMW
	MTOjRMxeoZTaFS/5l/+XXHgSsNNQLj2I3Dr1MSY7m01KXbUPk/HJ4hRdAZYFTh9FixF0e17bXsK
	tYC9O8HdiUn3Sv0zlXX1/qS63SToaJ4h8nuMwmgA9+4SrKwfsDYvKQmr4FslNdpKrFfRsNVKNrU
	D1yRg0EtB9GZMptPeCLV12u9yXQdyuIIYrxFEr3vtOt1AeNhTXAxvTHmwEmeomeb9wnnfXSTFI1
	/xCkkzhwQWuRaDZ54MDiAWHK1/V3TGFmEp+jFZdpBAKsEdYTg6fm9muQ5NPnX9GQLnnWQ5xOBuM
	0l/IHEXN2pOjb4PdLHUtANtdmJxbdwQxiOYxqWFM6XwFYjsvX3OMaenR2yzE4wdoYZ10c1Ps=
X-Received: by 2002:a17:906:9f8a:b0:c4d:31cd:9dec with SMTP id
 a640c23a62f3a-c526246ae20mr688588066b.30.1796674230056; Mon, 07 Dec 2026
 12:10:30 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <87ik16kzg0.ffs@fw13>
In-Reply-To: <87ik16kzg0.ffs@fw13>
From: Samuel Wu <wusamuel@google.com>
Date: Mon, 7 Dec 2026 12:10:18 -0800
X-Gm-Features: Aa3M54orT2txbU7WUBMGNbmXSHHG17YWlwpnnukzsGoQRiMBO8fz5Fj3GUYSWGo
Message-ID: <CAG2Kctrb0jgLONPzxjFtpE0O-dBtLTxh88oj8HXhLFC6gMeKqQ@mail.gmail.com>
Subject: Re: [PATCH 0/4] alarmtimer: Reject suspend earlier when alarm is imminent
To: Thomas Gleixner <tglx@kernel.org>
Cc: John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 10:59=E2=80=AFAM Thomas Gleixner <tglx@kernel.org> w=
rote:
> On Mon, Nov 30 2026 at 22:13, Samuel Wu wrote:
> >   alarmtimer: Bound wakeup source timeout on suspend abort
> >   alarmtimer: Extract alarmtimer_get_next_delta() helper
> >   alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE
> >   alarmtimer: Hold wakeup source on resume for imminent alarms
>
> I've applied the lot on top of other changes which fiddle in the same
> area. So I had to adapt them. Can you please double check whether I got
> that right?

Thanks for rebasing and applying the patchset Thomas!

tip/timers/core mostly looks good to me, except for how
freezer_expires is cleared in commit 182ec6e98482 ("alarmtimer: Reject
imminent-alarm suspend in PM_SUSPEND_PREPARE").

The clear moved from alarmtimer_get_next_delta() to
alarmtimer_pm_notify(). However, I see that alarmtimer_suspend() can
also run after PM_HIBERNATION_PREPARE when using the "hybrid"
HIBERNATION_SUSPEND option. So alarmtimer_suspend() can see a stale
freezer_expire from the prior suspend/hibernate cycle.

Some idea like this in alarmtimer_pm_notify() should do:

if (mode =3D=3D PM_SUSPEND_PREPARE || mode =3D=3D PM_HIBERNATION_PREPARE) {
        /* Clear stale freezer expiries. The PM freezer has not yet run. */
        for (int i =3D 0; i < ALARM_NUMTYPE; i++) {
                guard(spinlock_irq)(&alarm_bases[i].lock);
                alarm_bases[i].freezer_expires =3D KTIME_MAX;
        }
}

if (mode !=3D PM_SUSPEND_PREPARE)
        return NOTIFY_DONE;
...

And then the lock around freezer_expires would make it consistent with
other usages.

Please let me know if it's easier if I just send a follow up patch
based on tip/timers/core. Thanks!

-- Sam
