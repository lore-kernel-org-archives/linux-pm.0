Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798842166;
	b=DkuCMqzR7Am0cUo0jVcfyYgTP5hpcX5X1ZUp1dFpBCsX6RXDaQX5RE35UcLh1mPfanbF
	 qIxweukg3msSqipVvpC+USKt+6PsHHvWsTISnB2otGr0GNkBqTJDNRmdXkPVwHWpp0RXB
	 aR53yBbZ/+MZATT3cKvD9uuZ4l0JKTz+fDuuwGI87ExPsG0oa36dLnYSYRni2Y3YFIwdq
	 02WXRIc9kOD3rGUNBMif1oWagQibJLq44andhn3tB3y6ffD1bBZPzzuoKmcTX/T9FFdtF
	 6DIHMUFB+lQ3+CX29OunvQzUo9hFcK2cH9mFynKmCVhhtzgNO9xZwgno3aS3GbM/l0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gp0cz5NgaErWZ+muN+hoj3TGgx0YlCWvoj6wsozumk8=;
	b=GR3yq2q6z6BjcPJIBTpme/ls73CuD2fYzsBflJP4o43YVODsLReb/b9CeuOhUnYzdeIU
	 A7/m2fdCQF+sv9PqXbpuqKnjOwIeNgzudRc7pNIyiSG9mczOmdTM3EWqlJpTEIfzMGys7
	 Z7ZEfxUz8xSOIXBak7OH/3Ug+zlkFfLYUg0mhdf3Jcsuo8TWVo5Acp6Xj9gn+Oak4BYQz
	 vvMULBXVjgHRGwtmtkMIEY3k8AVcYf/FYUPV/TjBUAn8AIPyQoUuablAJq6UOWgeBZmR4
	 oiaq/l+jRxAGvmLBSU22SDWPqGy+a+EU4t1jrwMhpEFGprbcP3P0kG0n7c/nK1XcAIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBzf4TO+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49475606A684
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 22:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49475606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBzf4TO+
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso411479566b.3
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 14:22:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798842165; cv=none;
        d=google.com; s=arc-20260327;
        b=dR8M/I4qXDmysxgzE/AKQqcOkk+J7Lqvj+0eGva6Bua2kDDe1a5rumAfy9MqF8Myhy
         /kNiyavPdxV5tRi3RsyvK5gWugzrdCAwXRsHSg/A4ONAY8GDnMpwzihcsc29dYawi1Rg
         zIqmHnz4p8QUZW0diBxMROq9VcZr6384H6gG4UweGHKVdzQ/3lllGOs17ml41PCdzc2T
         JCC8/FAApLqaCFLEuYsOkicgHmFLKsVENl/Wewbwyz/zH8RziV4kxEQwOZqLcCqfbBYZ
         cvisGV0vOQ/b+DzfJPTx2dAhMctJU1qmI18bKej74YnPHH8NBuKbuiWAGq3J1zEKEI4T
         ngtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=gp0cz5NgaErWZ+muN+hoj3TGgx0YlCWvoj6wsozumk8=;
        fh=vhY3dsdNS27Ni7/8rN6n5+zkS4LTID7YWQ8L8dHQWvU=;
        b=QqiWzcjOGp4uTynC5wSTHJe5eV/brCuTm1vjYoHV7mYgLWoaeTMohj+2mBxtYfptVs
         WeuSBzldaIsVQWz+uAv6IooWS86Bjkj5bw+a1wlgz9ZQd0lujjHsNvxteYhZ6bS8s55W
         aJZX16dkaibEdkPH8jkPZpUjS+AdK5M4qjqr00ThV8Y4ChW6D8B5ewXV2zzw0iuiXMQv
         Nw5EZpb2MVa9l68e2mvyKA8JeYriBjuWlz0WgFgy0Byal1crbEZgnhw5ekHOvCdf9GTE
         CFVoRzDmnVCkZ5uwDEHNoqHIP5wUC65/mol/9uJTUod/iEI6bgDT8oqzIIWZcu42lvtE
         tfwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798842165; x=1799446965; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gp0cz5NgaErWZ+muN+hoj3TGgx0YlCWvoj6wsozumk8=;
        b=PBzf4TO+ucMx8coDCfhv1y0i2MUBeba9rQ+VBb0hGOGvX9Ol8jK406LP+Ssg/0L/yP
         Ne54nRWMcJH3N91P5u5HTRu441I3Ps9wBkrPJneJYgnXCHPH3kebhKyFpH4stiQpINkk
         SYdA4f0Es+TEp+YXGYYc0WuYcQUThc4gzPSbHJICwRhvnaZAAvbg9eJ8c/X/oS5R59Kj
         UaFsBnbUD6nB/OsJvrU7rywIXzm+RvgMAuMmHteG6LxDswlmQWdWyKZ4nXMGDcg8vPpI
         EDGSF77WoAx2nhqjbKjGnuCFt9b8Q63wSCA8wLabSb9jxUX9hN09KeggOSkGriwWkBsj
         DDqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798842165; x=1799446965;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gp0cz5NgaErWZ+muN+hoj3TGgx0YlCWvoj6wsozumk8=;
        b=bylBJmmATdXb9O3CjxmixUQACcJJNfRuWfui82u37GoFJzFw/drfKMcGmyYeyO3TMJ
         aV0FvAs0DauAxPBst1MxKLgz7Yi9QxLcsFD4FzD7eU4Y/lJUT/EU1zUPVhwJVsAeo9q6
         JmPqvnaRIh5Y5SBHurhM/eywy+GYO8oXK36RemudisYridZweB3PRtMe+mBMsuRA6sMm
         0hxYUTri8eGAz8L2UChZsy1s/MPpQTwcR2ozrr6akoJmDD2EeSocOcWzXNRF9VxRve3h
         1gnMgebFC0cht7AZ67nNwjsPIjhGDk74zfp9Y5WcMnoTHFoDEaQakoNV4YvLoCh0U2dC
         CSKw==
X-Gm-Message-State: AB4q+uHtdaqbOctP2k8VBi1ml7rnogW97M0HKMCTU2TD+T2Ed2tyxnzk
	KrVk3QTJfQfosyfazFUCYdIST5UPKzlCIeYmXN0K9i4uh0iXlcKeqmhh7GxwSkubAs9X65FQymO
	JJppCTwZ7B6E44f5V4Bmhb3oif+Lpp8c=
X-Gm-Gg: AZFdTZejlBQB2xufFRpuBcA1/MWjpA+mNOYu3Dv2wfzsk2qWPrWovd2SiG1fWrV+PVu
	/YF2omnG8EMg37ryI8FCjeDBhPaTTMVf/9tksTiRVOk0L4rSjnb91pcjH1pGYOPk304V/e7BJpJ
	D58iHFE+ggVMglNKxFYxkaatxyTwWMtCL6BIgLleSVFEb8fbbqEPPfM33FmL95IZccLQUJaEipU
	lmx3pDxJTkS/mDmLCmLmQwFT3yIUCnw6kV9mQuv715Xr2MASn+XxFh/7C1IlqIka/4I2F1UHhcX
	5XXfl5LOlDSZUPEgAJNFkF7G9rfd8TM9DRJCfln2pJkX4U9Sj2C2+pzrIKl1vnn9RtrqOtb1hYF
	E19Oa4ngA+7b+xb130YuM2Zt8uvAETazBpWoTbv2gf2cYJbdo5koyma8Dfg==
X-Received: by 2002:a17:907:2d08:b0:c55:8c17:378c with SMTP id
 a640c23a62f3a-c59ea811475mr1859495666b.20.1798842164394; Fri, 01 Jan 2027
 14:22:44 -0800 (PST)
Received: from 351440826816 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 17:22:43 -0500
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <243908d9-433d-495d-ac7a-d4f14f12da04@kernel.org>
References: <20261230-sound-autosuspend-fix-v2-1-76dce9916fd9@kernel.org> <243908d9-433d-495d-ac7a-d4f14f12da04@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 1 Jan 2027 17:22:43 -0500
X-Gm-Features: Aa3M54rSu_y6jNl5qsLZ9wAaoVJIgI5NPhn6tsUU4VR6NDbWe7NCYs6n58SSWcA
Message-ID: <CAMkDn1mY_r9Q-ZhvG_gAdzWkriVEY93jS7y1Xw36oiC=0b8WvA@mail.gmail.com>
Subject: Re: [PATCH v2] ALSA: hda: ensure PM runtime autosuspend is enabled on rebind
To: Joshua Crofts <crofts@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-pm@vger.kernel.org, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Joshua Crofts <crofts@kernel.org> writes:

> On 30-Dec-26 10:10, Joshua Crofts wrote:
>> Since commit d1706f9da9f4 ("PM: runtime: call
>> pm_runtime_dont_use_autosuspend() on reinit()"), driver core disables
>> autosuspend on driver exit (unbind or probe failure).
>>
>> For HD-audio codecs, autosuspend is configured by the controller via
>> snd_hda_codec_set_power_save(), not in the codec driver's probe() callback.
>> When a codec driver is independently unbound and rebound (for example via
>> sysfs reconfig), snd_hda_codec_cleanup_for_unbind() calls
>> pm_runtime_disable() so pm_runtime_reinit() clears use_autosuspend, and
>> snd_hda_codec_register() later re-enables runtime PM without re-enabling
>> autosuspend.
>>
>> As a result, pm_runtime_put_autosuspend() suspends the codec immediately
>> on every PCM close instead of waiting for the configured autosuspend
>> delay, causing repeated resume delays during PCM probing (e.g. ~10 s
>> PipeWire/WirePlumber startup delays).
>>
>> Track whether autosuspend was enabled via snd_hda_codec_set_power_save()
>> and restore pm_runtime_use_autosuspend() in snd_hda_codec_register().
>>
>> Fixes: d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()")
>> Reported-by: German Pacenza <germanp1982@gmail.com>
>> Closes: https://lore.kernel.org/all/CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com/
>> Signed-off-by: Joshua Crofts <crofts@kernel.org>
>> ---
>> Changes in v2:
>> - Make use_autosuspend a separate bool to prevent tearing neighbouring
>>   bitfields (Sashiko)
>> - Add a mutex to protect power management operations (Sashiko)
>> - Fix typo in commit
>> - Link to v1: https://patch.msgid.link/20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org
>>
>> To: Jaroslav Kysela <perex@perex.cz>
>> To: Takashi Iwai <tiwai@suse.com>
>> To: Joshua Crofts <joshua.crofts1@gmail.com>
>> To: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
>> Cc: linux-sound@vger.kernel.org
>> ---
>
> German, any chance you could test the v2 as well?
>
> Thanks!
>
> --
> Kind regards,
> Joshua Crofts
>
Tested-by: German Pacenza <germanp1982@gmail.com>

Everything seems to work fine
-- 
German Pacenza
