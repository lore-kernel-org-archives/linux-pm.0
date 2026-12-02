Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238519;
	b=3NNLVCQNEZrestJ7MHsrRLWGccclBUyIf7utB5TEqCZyasKCfhLEi2WeJDNUdi5uGssp
	 nUVBHh83R97V+ECRehJuvvLkiU2HV/8LKTNHZmgU3+8rD6LqBGAsigWksBDvIfmwpTHO0
	 MIR0FixEDEML786FnsY+riTPxdHg+N+q8clc7GSvGgr3O12FP21BadJKci3eDX3FL9cRZ
	 H4OJb/MHHgWrciakiVTKzsDHEk+IcmaBpGdoEN+vpg+JvHPa9zszFPeptI0K8xxMV8OQK
	 S/gS6BNTYRtvMkixcmD+I1loogTBJ6nvi1hLZoP6dfWwTMthPtEsFKRdGxGWyPaCI/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GgN3i0m1d+w89OTviU+FnwYWwMz+Lhe4oYYgdIOP2S0=;
	b=yBi4M8dHu1w52+jvRNABHhsQYb38sAgukteNXiOvzH+Ru50gBiapIdW3YfL6+tpp9lB9
	 VF0lZqJWughrDHvib0LfoLSEt7Y8xAvr3CyQj+Bm9eEUxseROhcuBwSddLDfBmxfLwFY9
	 KISnFOWT0bNbdQtCBKAecTYT5YX8TQtmCcqoDIxtmZqA7flI059SmQ/PoNtjY5BfBMhIp
	 tlk39glg4ehMDHidZKAiqmugUheD5yU/vgoxGw+WHjJApEoFPm6RyqVV9pd2VvbiKl82h
	 gCIFvGC1z1Q1sbFcwnWnQkcsG6cjJBYAvqES5JQb/3+E3ikm+qXBoWiLP7QT/o36t6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="kOa8/rak";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F96606A322
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 19:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F96606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kOa8/rak
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a357b1c649so7608812f8f.3
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 11:08:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238518; cv=none;
        d=google.com; s=arc-20260327;
        b=jMsb72qamfOcYH4UMrRDfh8BqBMa6EGd2reYfkiuqz0olY2CcWmcXGfw76wnnK8Dyt
         AFWhiOngj6fVPsnNDvI3uZGCcxR9/jHBwJb0i4Zcvm6vIkQScukAr7EOJ0Afx6YgnujS
         PRmBgxNpao/UB4vjSuJRa3PoVF2R1PAGFm4oGkizI8D/Ri/v7LMDq3a/H+NLnjKnKfl9
         cQyAhiNHR+vDsLWANeTYrePNCSaHMvYTu6ik7mWfjDxu+ZVez9x/TfiILKa76l2Ws2WF
         DDvBTutzBCr8RWgrbLy1E0V873hLuHz7sDlERMoyjqHsrPLzlFdGepaL/DgptTDH/KP+
         XgkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GgN3i0m1d+w89OTviU+FnwYWwMz+Lhe4oYYgdIOP2S0=;
        fh=uYcrx/hxgP74rgni58u9eUXXs0vxabQQpBBcElkr3xU=;
        b=CdP5C96n8jH2qHUSXgRRowf3WxtyVOremQzAOnyQ6/LgWsOFGa2hTDo29jcBHthl9e
         AJo0MuyuvGgR+p1NjWqC54zzH3tMTsmCb1bqfSxTlxkqNeKWAgKuSoxDPnGAJHJjr7k8
         KdBzktnYqXABwwHk90/Dk5OwHQJXudo3dyUAOD27pSAjFD2W/1BhW0LBEJC/ZiyYp7og
         QCXwuIsi1VLkyOFW2qjHhGVxoVkuasoUBdDDpKGx31xFpKvjikL+w36/8dvkZLfIXtzc
         ruiZo0uslrjQwA5DxJzGK441bsJWxzqRTFCsF8Dh7hjF2DBpWYZJnv0/MET+BGTsKJiK
         l5SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796238518; x=1796843318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GgN3i0m1d+w89OTviU+FnwYWwMz+Lhe4oYYgdIOP2S0=;
        b=kOa8/rakYSldHhUN9bVCA/EBkY+jKuwIi4dtlo+c/88B4btwlJKH/6QidMQMsv8ydD
         SsGfNKDUdXOqJwwSLnIjYkkaZvAhFUhHlRX2bUiU6MrgK19KLnNSNsH9o7Cy27HItuYP
         ZNg9xS/8GZQhqOJLZLvY07f7l2HJaXquERCduaaB4EPnhdfFMKKkWPr81qvG0CjqtV8l
         wgHXMuPRELGbK8M/0c+Kp7ntlntMymRMiPzmYMbjZB6WKlzxhsMmwHU8ijB/U29rnSJH
         UtzAXV76UdiM7E3WQJVbpLa1mS8eOLln+TSi+8d6cPwep5vHS2kbLUp6yWz0h3gDxADA
         syLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238518; x=1796843318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GgN3i0m1d+w89OTviU+FnwYWwMz+Lhe4oYYgdIOP2S0=;
        b=0VLLyxPlQeesyrvVoGuMferyxQ07N+/9vi7J1sho1VO6CIm0oU6TONhIf1U/vC8c1S
         GDYi5sFc/GOh3a2GpdApiuYRDtet4S4wTer70l9jDvh5p/eRi5ZSBOS5jedsrmWSTaBe
         UjnQLkX27p9lnOTMEv3UhWEBII7irBze7B5aNoCW++ncN+5yEgzgSa4y+J3LzG7YRkKM
         4MHgJfGvvHeGlLlnKReuP0fKAYjqyr9Lclwk9rMdsGA0dXG2NY06KczvcpgdgGxVv+vI
         Asn3Yz2J1uw/jh/Paki5FkH8hio7riJmKydVZy0D3r5Tzl8/DBcG4PlGUnHuV6ioIlUP
         V+Ew==
X-Forwarded-Encrypted: i=1; AL+hErEzoL174dMh5Bx7xnOaEjw/xcNCUyRJekGzWvHRD0Mujc3EsQ7H+Zdv9I2UI+vamFkZZDtuy5261w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9i+yE2MUb0zCSHgAz7UWwGdMc864OHKzt8I9H0zXiywYW3LoEa
	e0XAN0vhAFwFAVUr2iiQXgz2OJJAL+P5m3prztlsBiC2yZsSidyzLwOFT3y1iMA3TFc0FJ2MnEu
	cpsrfLoj7q11CQoukA4INhvV9dkyMlxyOHTXuJMd3t+moSPMOCN8s2Bo=
X-Gm-Gg: AZFdTZcPoYAlQUNQ9pL195LY1xFmJ+9BzIrA/cDYN6srKMHrA61Xv434VaDGNXu6ucw
	rqL+QC/0ANA/bq29TUxer9lQ3mgAfkG6kg6GtsL0v1Dcn3fYDL3I+q1CpVUJIxAX5u1AuoE4cz5
	CBFi7b9ZTnmUgF367MBz19dPHpabqm6u4i7WU0RFKE4ogphFxzYlik6+vt2trXS10fP/EuBwGTS
	aQSiSU3D08zsLX9BSSfm7Dx9EWPzkMhtfSklgQwAEWBBVEPnFwwkgxLd9nW5sGKGRNbX8Z9baOR
	jO7JVV+V3+4p6BuvKchfP8xYpSSOG5SUOSgAU0/cPoOEvUzTUqoTnscgCh/svaS8j7r56Q2Ttmw
	amNBXUifh5IIDBQ062i7Ncr0FBmOI7wSohrQKZtmV57Rc2OT7ICCfL6VrQpoAjd9qAEhbc0JC1N
	Pr9rB+fH56FwwIHhEse+TNbQE+46j8feonCoqwtICQkXAB4I82/KcW8r5Io8SvxB0BeG7XrAedW
	w/Z19+MBk52SlzjZT7+md/r/YVLWiNzhwjmNZZDC/8myMgjWRfJvQ==
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id
 ffacd0b85a97d-4abb2910b8fmr76628001f8f.36.1796238517499; Wed, 02 Dec 2026
 11:08:37 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <20261201061304.2825419-7-wusamuel@google.com>
In-Reply-To: <20261201061304.2825419-7-wusamuel@google.com>
From: John Stultz <jstultz@google.com>
Date: Wed, 2 Dec 2026 11:08:25 -0800
X-Gm-Features: Aa3M54pYh4egGgguOM-N81YrBiUBaMxTRFZCinUGUFBpImE97oZ0bxuyoPKMBYI
Message-ID: <CANDhNCqFZ=v=caa_czPjL7UTm7pTX=-uR2puKG2CeHdFKMQXLg@mail.gmail.com>
Subject: Re: [PATCH 1/4] alarmtimer: Bound wakeup source timeout on suspend abort
To: Samuel Wu <wusamuel@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:13=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
>
> When an alarm is due within 2 seconds during suspend, alarmtimer_suspend(=
)
> returns -EBUSY and holds a wakeup source for a fixed 2 seconds. This fixe=
d
> 2 seconds is suboptimal, as the system is kept awake long after a
> soon-to-fire alarm fires, and a far off alarm (e.g. close to 2s) has no
> wakeup margin to process the alarm.
>
> Add a helper function, alarmtimer_wakeup_if_soon(), to hold the wakeup
> source for 100ms after the next alarm is due. This gives callers some
> margin to process the alarm, while minimizing unnecessary time holding a
> wakeup source.
>
> 100ms is chosen as the margin because it covers ktime_to_ms() truncation,
> jiffy timer rounding, while leaving ample headroom for userspace delivery
> (this was ~1-2ms on a low-powered wearable device) and for userspace to
> acquire a wakeup source.
>
> Signed-off-by: Samuel Wu <wusamuel@google.com>
> ---
>  kernel/time/alarmtimer.c | 21 ++++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
>
> diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
> index da6b3024406c..686fa12c0cfe 100644
> --- a/kernel/time/alarmtimer.c
> +++ b/kernel/time/alarmtimer.c
> @@ -197,6 +197,23 @@ ktime_t alarm_expires_remaining(const struct alarm *=
alarm)
>  EXPORT_SYMBOL_GPL(alarm_expires_remaining);
>
>  #ifdef CONFIG_RTC_CLASS
> +#define ALARMTIMER_MIN_SUSPEND_DELTA_NS        (2 * NSEC_PER_SEC)
> +#define ALARMTIMER_WAKEUP_MARGIN_MS    100U

I suspect the MARGIN may want some tuning on different types of
hardware, but it seems like a reasonable start.

> +static bool alarmtimer_wakeup_if_soon(struct device *dev, ktime_t delta)
> +{
> +       unsigned int timeout_ms =3D ALARMTIMER_WAKEUP_MARGIN_MS;
> +
> +       if (ktime_to_ns(delta) >=3D ALARMTIMER_MIN_SUSPEND_DELTA_NS)
> +               return false;
> +
> +       if (delta > 0)
> +               timeout_ms +=3D ktime_to_ms(delta);
> +
> +       pm_wakeup_event(dev, timeout_ms);
> +       return true;
> +}
> +
>  /**
>   * alarmtimer_suspend - Suspend time callback
>   * @dev: unused
> @@ -249,10 +266,8 @@ static int alarmtimer_suspend(struct device *dev)
>         if (min =3D=3D 0)
>                 return 0;
>
> -       if (ktime_to_ns(min) < 2 * NSEC_PER_SEC) {
> -               pm_wakeup_event(dev, 2 * MSEC_PER_SEC);
> +       if (alarmtimer_wakeup_if_soon(dev, min))
>                 return -EBUSY;
> -       }

Generally looks ok to me.

Acked-by: John Stultz <jstultz@google.com>
