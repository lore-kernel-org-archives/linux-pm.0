Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797120662;
	b=SPmP6TleItzj3J15OjkzG+MJoTS1wFcJmRGdlytC8f9eqnloWC60g1Pw4v9Lz4diujyJ
	 7tedVxh/cbFEd0uRl0FuapzvNtWPXAw20nSValqkIDBNPH20RhysOG6BKVoVyV4Sia6v2
	 ll6f8h6YECkeDmk6//mHA96tzt8dwa3Xt56Robkn6dE8dMXmMedCXP+r130qxLzbIfKmU
	 Djq6E/G6DA3OTdw4iHJt8vhCcqoVOHK9mM59CfHd0nKRW1R78WsT1ivLN8w0NPWJZ390T
	 wbwA3R/pSAwymUbROTDrnD8sRk4gLQH5sjm53Q9Bg0CejgCesZic0pOiTeRYyXA/Tww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
	b=aFUOP5/ptcAEP5lujES0F2yG6+XtwLFfe5Urt+4NVz3fA1TovbQ4LKTvPi8OxMFqPKf6
	 vapQYwkzA1AlaVQ/ctMLAND4Vap2R5g5WC82SE299nSxa/mByq/nPEllUTeKI/GoIE2XV
	 Nzv43xxOxc5FzvC/xZHObLwAstfvbQHoffdpUaFqyfCyXjlcVfkGRYxug56Jn2dLyv4zc
	 L94BL8L7Yaks2HXxqLFXcBuhdIyiwvfga8AgmIcTkUFRH62yz7UmlQ40qCh6WDbYSUZGk
	 xkoQoWid7wAKnYhi3cyPY+mGw4XHUy7vnIivnpzO1RJCyw66639NClyIXrJENKCtjpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CmHzteGu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E05E606A325
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 00:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E05E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CmHzteGu
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b502b9b702so21830477b3.3
        for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 16:11:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120661; cv=none;
        d=google.com; s=arc-20260327;
        b=gTuesFGjYfOs+vwr5Dvt6ysRuM40tXu0og9FUZK8p85UCLuJh+NivgD3teS/HFc6BH
         egc2O3aDo8YnZFXjIqeSbBf46Uz7NCA/IENRCt/bFDG8AVX05sZ9YWY5NBoah7phQshy
         8UC/gA2AYOFcZfrqRcO89ENb/ny8KulKYf1F5Knu6lmxwLJ2aIkVkSzV93UPLRO/VnBe
         Wez8EvCF/60sKYR0qggFZnpzdFY5S3Geucdp+lIQIfU7baiZaARZoKb/O+NkyRst3+fz
         5IbM3qfRoqLsSqn+LAtOutpeUHcaBqLdPze/RizEsFkynph8OT5whN33DFSHZrCovMdC
         SvAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        fh=OpgQdgCVx9GucXarlMQI56Srd0cD8lI+Ll4PsVYUIJg=;
        b=LiX0liZ2UcHyJT86TSxl+LZ67lEZEB0RZ1gfSa9a6fUF9dMxwPQHE7iECW270G4vq6
         Gpxd6BntgUxLtEV2ORHlUcv52ue/RJs2na0Vv2mbg9EsrTUPMYBnfBE6OHG8k/VxqRcA
         +mjpCDoCWS48QBx/kpuPfZt6Ttf13s/IyGTkkc/qZkysK/ccdmI0pgIY+xec4XYmLIco
         1WoKTrYegvRV1jnQbV93lmKSe0AUf4qQqmQ9eRUaH3QoJZ02k53fKHCMA1vGjg2t+3VN
         inkEfn9pV/JSY0rEN5QkFOa+f2Exk7m7y55htlggb+pHSkNI4jeGWtZJ6cr4R6Xvp3HC
         tCuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797120661; x=1797725461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=CmHzteGuRel7FlcJ1aFSzECxPAZTzusePTp+1PoMGd6eyeJJO6DwI6ZrksLDDjFgs6
         HvMpcbQSmo79A2c3/Lj1ebt3iuNet+U1Ity5BDJSBGm0wZEC367jD5f0iIKg89pLH59j
         onr4xi1/UQYErvEcWqNCCogWaZwjh0R/sar6AHsh1KGP3WKNMl42SIrAsbWIrJcP1NFp
         ed45q98M5Iki7leqDXWAcFcgsCDHN6EpEimI1B7JQbicVd4gSXKSBLbq+qenVCiO+O2z
         P0zVXHUd/2WY6oBWBIaJ6bQGZtmqTJqPkXJqk0H63JzOSXrfi+/EVqL6EXzcPYTUGy0g
         U10w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120661; x=1797725461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
        b=lnThOAetZTspF4JC2vodOc7DxMIRNTmK9pqGEM3IDubZ8SlIY4dDJUXdE9fJHQ6P/W
         jTnZonXY59FVcb8y8Qk1d9iOXG5O5MMEjhMGvO0BnhHBKXh/iWkEjABpEPcvOMkR4IUF
         MyaS36R5Jx7mQ030gTAFMZNhCECRGDxL8GfcmahUUjBy8oIzJzAst2dECNKcd+9zunss
         UYqVmRT4GHnF5+VQZOnUcSV5K6TupqW0SOMX4Itw+SJ3WOdYRkavadyroOVgWnJbrW0f
         7w37FL7qrtIh5S4iuYrxNGkWq2O7qGDPhT1Ufg6Zil6kfg9/gyIgXzxdo23ihz24PMyW
         XOpg==
X-Forwarded-Encrypted: i=1; AL+hErHO19PfoSc/MHMlCPLiMQ1xyX5HzUr4NFJnyPGgvAoDv9MZG8C1QDXczjSp4B5K0s3OdT4RQ9RlMg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH91YWqqnMg0RnyGu0+twKD95s+mPAz5obqvb5zlTiPuu4bmPiS
	Hg25pm4d3IciPY3gfbMgf23rL1ROsIF8kR0DcrLc29T1Yjdzsvsd5F2KWZZN06sQXM1Zzy7Nrgg
	MEvOIuWlNQeNdLNgOxn9Y3HM/c7UQDdw=
X-Gm-Gg: AZFdTZfLhVlkNUrCgaQg+2ONYWZicK2lrElSkP6jywylv2ukkT0LlkmOFWO4f/qWp8i
	/ww9xXIySFXOVBohbEaMvnjeWZF+1cyZ7mEqjla5VAxhaXDTfTg5Und+65lSAVUJjr6ChRDgo3h
	TkmQhKqAB6xGfbl+RO4AO7ris4Z4TQ31BuB9v1PJj9nwRfphoo0vxKqL82a+jgKKg9c0y0XaBPT
	rJP/lJRVaFlDld9Q402SLKU+CwdnfaPnc5sMaBt75sCokgwzV8YYfKWqfZ96187roAmgbMSJP9Z
	57ohKBAXtGvX+ucTTUBiUDkZ1WpgLZYhp3lbiA8AMndUlKfRHbD44nRdqceH0txW1D7cnSpGvox
	EbYLAks1Gg0KMSCVJGLquTpGB+dBEkAIGBFlkZgQtBwjYJcQ36PfJ3QDJU9qLHWNZfqiLdw==
X-Received: by 2002:a05:690c:6d81:b0:8b1:368b:391f with SMTP id
 00721157ae682-8b772760955mr11136917b3.61.1797120660667; Sat, 12 Dec 2026
 16:11:00 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 01:10:50 +0100
X-Gm-Features: Aa3M54pH6cKjaepHrXYnZrWUbFekFUpT-h89r_ytCVZsFn7RqKchrjKqAjqiEbQ
Message-ID: <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM
 and G12A support
To: linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ronald,

thanks for your great work!

On Tue, Dec 1, 2026 at 9:13=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> Extend the Meson8 HDMI TX PHY driver for the HDMI TX PHY found on
> Amlogic GXBB, GXL, GXM and G12A SoCs. The PHY is controlled through
> the HHI_HDMI_PHY_CNTL0..5 registers of the same HHI system controller,
> but differs in the analog settings, in the CNTL1 enable bits
> (FIFO enable and FIFO write enable on GXBB and newer) and in the
> presence of CNTL3 to CNTL5. On Meson8, the PHY node is a child of the
> HHI syscon, so the regmap is still obtained from the parent syscon.
> GXBB, GXL, GXM and G12A are instead probed as auxiliary devices
> created by the meson-gx-hhi-sysctrl driver.
>
> To support this, move the Meson8 hardcoded values into per-SoC match
> data (register init values, rate table and maximum TMDS character
> rate). The TMDS clock is now only requested on Meson8, the only SoC
> where it is needed.
A while back Neil has shared a diagram with me which explains the
whole video clock hierarchy. I'm not sure if I can share it, but in my
words:
- HDMI PLL is the root of all clocks relevant for video signals
- the HDMI pixel clock is derived from it (via OD1, OD2, OD3, VID_PLL,
VCLK, ...)
- ENCP HDMI feeds video data to the HDMI controller
- HDMI controller creates TMDS packets
- at the same time HDMI PLL OD2 is the TMDS clock which feeds the HDMI PHY
- HDMI PHY receives the TMDS packets from the HDMI controller and
sends it out over the wire

So my understanding is that HDMI PHY's TMDS input is still present on
the newer SoCs.
That doesn't mean that we have to use it at all: even on Meson8/8b/8m2
we can omit requesting/enabling it since it's implicitly requested and
enabled through the HDMI pixel clock tree.


Best regards,
Martin
