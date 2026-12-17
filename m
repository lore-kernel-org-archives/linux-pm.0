Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519898;
	b=NsCyBtJl1tm88Bw1akoFNtQmKpRLx3dlE29EvsC+4FuINeVF0Pr6+e/L2HGbPs//J1sR
	 p67mjbGbKevYDPVkd95ztNR5p4q1cpSpYsuhSnFjr03fe0ka7OYuiDpjGMAaji7957JwH
	 LiMl074kDnczic1jR1H1JARki816l3y8VgKLSMuaYu+gaFpqPqLbWOPuymHcZ2QQF6Pkc
	 e8zBcnRhyO00/QsOpNykfiItrgBaYI/DHAqAjSZOY39jFvdaB6kt6OjaMs+u1Fxbp7js4
	 xuskczYp1DFX6Ii9CaeOsO7nvxAyFLvMu3G0A9f6kKpGSNEjyPp81IidCp8SonHCBHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mQCiijbo0eQBHz++aJvJKFTp0qfQjc7dl/lKA2v1++Q=;
	b=vCR/kmqgG7ngKCJ1VbjZNHO5EbanYtxl7nys8ezXLCqIgn+4iFI0v7/e1Z5pD4wLm7Rk
	 VPSHSZ/4qy/DKXUa5aNLbV4qSAutHppyV4ELNTZHkXa3EjHnapvIRx12QrDcjfr7rd3M4
	 zKxToAgqEBj4DDYizwIkzuGXLR+Pf0jbS6qmGs0Dl3oOS+g3ILdmrPO+CRN4C+6k8NrH4
	 uxm0XZYGoguwdlCmGBAb8LHCgTWNW8kFcVU+PTNLOWfQYVbfQ8XPWqAPmeqkJfqjlJy9h
	 AKRjZjW4qmFTkQJBPfYzuSSiDOknCPrAMwqOwnO+aB7wHVvDUsnvI0bs8T5rnOjnDdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04nxGNzg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30C6606A32C
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 15:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E30C6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04nxGNzg
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c567956a12fso151196666b.2
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 07:04:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519895; cv=none;
        d=google.com; s=arc-20260327;
        b=dW/p5AhTcrWy0A/nPwUNNwknk+VIkEYhtFLW1tIdohhfqJgrVH9gfbnMg2/mAAL1E2
         OdbHCtZw+H1/DDOu/Nw4fJxL2PGvfEy9Rl8ltyxoKiChpB15d7FZaV/Z2cITAb/qO0g3
         +p1Vhy2vFgUao1/7M9t7Y5mXMa1UxNQjn2dz7XHmrazY1eKUTevPau9lKGzyqkIKsHJz
         xhu+oklpB3yCcdLxDq7imFj360E56IlRR0GzWAblEqTLSieIS45Y4J7FeTnUz28JQvwk
         TnfSzLJHSYgY+OzHFa23x6/C9VOKV/Ky70iSNl3ww184OVy8KtEEtUIzGiyUCbdrsz27
         p8+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=mQCiijbo0eQBHz++aJvJKFTp0qfQjc7dl/lKA2v1++Q=;
        fh=s51j2jmFxUuEB78e0MevH4DXAxBKcrP1pv+9Osu3NqY=;
        b=X3NmsM8KUsHVxHsaWmyeMFm04ttwXYC5eixcqduJcJQYB4kLpYzSs/tv2I88PdmHPu
         66BG7iuxAVD4YkwCp4i9Ro9qBLBTZ9aubzumI0vEu8e7ha77SqumPKNS5rXn8mCbmRPw
         CXBNdPySeSeQfoWSH/ZgQjE3i0KbW+dW8RCuhuPmrWL2Fa4B08x9JCFi7SDiptzjmiCN
         Yif6VvikiHyX8mz/uBw6m/8Kqund3MxRe+UEDF6AWe9CDqGh9F6+qr/xUr5vDfrcbuXj
         8y9scXig3T5uaKEmm7enYU5gWOJYY5UNZzeF8CkXDZweAOmH+G/cCa4NNVDti6NeSWD5
         L4Ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519895; x=1798124695; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQCiijbo0eQBHz++aJvJKFTp0qfQjc7dl/lKA2v1++Q=;
        b=04nxGNzgMghjVO6SBfJYglPhYqRhHjJp+5UNrVuC/BLnPAnq6R6yEXY41WN5uXf4e5
         GXZiqxgbS8HjOoti7VR/KebheyX77NtlSKP179NaLeAJ/OJqMnMRFytsOTCc15YHw0yE
         KmRtUpo6ASZrbnnr2a2vGpjl8xfiqHc7gvwPvTuWmmpJTJur2AoMaK5udW3O/m8AcgF/
         y9V5JLBChfHiMIFv1fMetDFaan9gJfHl3jSgbGX3o7/unEEziVC67oghn3Moq9Ag2G08
         hbZ0EOCBEUwZmDK8ImZFROFl8iU4eqyw7JUmaUyV6GVoivdAnxLoxIvnWjHWAhKlBkjM
         RyBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519895; x=1798124695;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQCiijbo0eQBHz++aJvJKFTp0qfQjc7dl/lKA2v1++Q=;
        b=BBM0PjEUKK3+ohggSI1/mjllf9PGkTt/2mwpJcsTpoy9CwxT22QKrMxXsmZx7Ajg54
         59gxv1wL+oyTf+OfcDDUENjSPNYFu3oPmI5RvOegx9XXD3D9709NL6pPoTCD27pe24Iy
         Cgxymi2IO/z1Clvc0i5XT4OfjnDDmLnrrkK1ry4/KhxrZl2ScmXe6PSTUPfmh5FbkNXo
         RQsr0aSIHwW5kfODXUxgIxH3BrOrbW2RqP6LbQpoGsBUE5n/7eN92F5wlJWUJ3vfmp7m
         Y6aqD6eXT8Tn1/F5a2960ZKOEolALnFDJe6vuSuis39hw19PzH8lM2N78NqxRqBlDHcU
         coAg==
X-Gm-Message-State: AB4q+uFArgEkQrTEK0JPsFwg800NceXlxn9k/eL7Kv0ZCe3QgZ7ESUvW
	/FQU5GxFPqCJNu88JMi4Xu5E/W/b8d0XCfH8/ZVtYYCDjIjz8s+7+OVx9GYK8I6MhalhTg+N92b
	kpiaxTU/CBOJV4d4z8kgiVndLPZGmZYk=
X-Gm-Gg: AZFdTZd/hyCSBaq68MATrk/hf97PDsrCIS9ASeofGUdjTx3O+Ccn4jU1N1Y0FGBxEwb
	wC3wpslWS4xnlZjelVJIUeRGl8g53QatJ3Ki+VAJBEHlstjJEof8e1ZzWpqIuGIFzKaGCB3iKYy
	ryG9o94pou8GT6Mt/jiYmDINK9VJC4ipVkBaF3apbzr58osTWdiJoWuU/Pcc3x2Y221xG3UmThL
	siNCTfbaEZThKXMMopvZmsJbLuWrTGHwsDbKgRF/4ESQO35Z7hTSQDMohXS1rOWlF+f7yzq480H
	8pme5/xR3LMOJ2Ef5kA6eFsXvXKrM3Rfvg0+baV2BqwfsB4VXX7fy2pxLoBXuZYC6gKfhKnfP4S
	W01h9OznXj6Wb32QbpO23cn5g9VHuDE24nIQYqRRkQRzSVqv/3GVNG506dA==
X-Received: by 2002:a17:907:94c3:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c56a3279777mr147838766b.1.1797519895311; Thu, 17 Dec 2026
 07:04:55 -0800 (PST)
Received: from 351440826816 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:04:54 -0600
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org>
References: <20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:04:54 -0600
X-Gm-Features: Aa3M54ojIbLSCUWpo62j1Qr8Q3w0O1pXGctgvLW-lC5CiJAYeM2WemOzMLd2drw
Message-ID: <CAMkDn1nu7V5oib=vb8yV5hsXdLRZF3QTtME878m3YcOogyRaNw@mail.gmail.com>
Subject: Re: [PATCH] ALSA: hda: ensure PM runtime autosuspend is enabled on rebind
To: Joshua Crofts <crofts@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Joshua Crofts <joshua.crofts1@gmail.com>
Cc: linux-pm@vger.kernel.org, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Joshua Crofts <crofts@kernel.org> writes:

> Since commit d1706f9da9f4 ("PM: runtime: call
> pm_runtime_dont_use_autosuspend() on reinit()"), driver core disables
> autosuspend on driver exit (unbind or probe failure).
>
> For HD-audio codecs, autosuspend is configured by the controller via
> snd_hda_codec_set_power_save(), not in the codec driver's probe() callback.
> When a codec driver is independently unbound and rebound (for example via
> sysfs reconfig), snd_hda_codec_cleanup_for_unbind() calls
> pm_runtime_disable() so pm_runtime_reinit() clears use_autosuspend, and
> snd_hda_codec_register() later re-enables runtime PM without re-enabling
> autosuspend.
>
> As a result, pm_runtime_put_autosuspend() suspends the codec immediately
> on every PCM close instead of waiting for the configured autosuspend
> delay, causing repeated resume delays during PCM probing (e.g. ~10 s
> PipeWire/WirePlumber startup delays).
>
> Track whether autosuspend was enabled via snd_hda_codec_set_power_save()
> and restore pm_runtime_use_autosuspend() in snd_had_codec_register().
>
> Fixes: d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()")
> Reported-by: German Pacenza <germanp1982@gmail.com>
> Closes: https://lore.kernel.org/all/CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com/
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> ---
>  include/sound/hda_codec.h | 1 +
>  sound/hda/common/codec.c  | 6 ++++++
>  2 files changed, 7 insertions(+)
>
> diff --git a/include/sound/hda_codec.h b/include/sound/hda_codec.h
> index c7f29ad64e02..1a609683950c 100644
> --- a/include/sound/hda_codec.h
> +++ b/include/sound/hda_codec.h
> @@ -253,6 +253,7 @@ struct hda_codec {
>  	unsigned int dump_coef:1; /* dump processing coefs in codec proc file */
>  	unsigned int power_save_node:1; /* advanced PM for each widget */
>  	unsigned int auto_runtime_pm:1; /* enable automatic codec runtime pm */
> +	unsigned int use_autosuspend:1; /* restore autosuspend on rebind */
>  	unsigned int force_pin_prefix:1; /* Add location prefix */
>  	unsigned int link_down_at_suspend:1; /* link down at runtime suspend */
>  	unsigned int relaxed_resume:1;	/* don't resume forcibly for jack */
> diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
> index e367cc1c6e78..296e923fa34f 100644
> --- a/sound/hda/common/codec.c
> +++ b/sound/hda/common/codec.c
> @@ -818,6 +818,10 @@ void snd_hda_codec_register(struct hda_codec *codec)
>  		return;
>  	if (device_is_registered(hda_codec_dev(codec))) {
>  		snd_hda_codec_display_power(codec, true);
> +
> +		if (codec->use_autosuspend)
> +			pm_runtime_use_autosuspend(hda_codec_dev(codec));
> +
>  		pm_runtime_enable(hda_codec_dev(codec));
>  		/* it was powered up in snd_hda_codec_new(), now all done */
>  		snd_hda_power_down(codec);
> @@ -3447,12 +3451,14 @@ void snd_hda_codec_set_power_save(struct hda_codec *codec, int delay)
>  		delay = 3000;
>
>  	if (delay > 0) {
> +		codec->use_autosuspend = 1;
>  		pm_runtime_set_autosuspend_delay(dev, delay);
>  		pm_runtime_use_autosuspend(dev);
>  		pm_runtime_allow(dev);
>  		if (!pm_runtime_suspended(dev))
>  			pm_runtime_mark_last_busy(dev);
>  	} else {
> +		codec->use_autosuspend = 0;
>  		pm_runtime_dont_use_autosuspend(dev);
>  		pm_runtime_forbid(dev);
>  	}
>
> ---
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> change-id: 20261217-sound-autosuspend-fix-012ddcbf7381
>
> Best regards,
> --
> Joshua Crofts <crofts@kernel.org>
>
Applied this patch and fixed the issue.

Tested-by: German Pacenza <germanp1982@gmail.com>

-- 
German Pacenza
