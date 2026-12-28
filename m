Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=UBgLhJDvu3rsHUwUYgWRcN6lkM8Rm2GIh5zsgEJZn1XY/91i0xd0ATfSfpxku7O/Xtfx
	 7JsF4JShMPj+2ed07ubq+ujTvwU99RyXiooqrx5pvQPk4zYnH8ZzDp8QrIh0hm0dSBFHj
	 KwX02Fp0mqDgK55SiS0MeR7Z3S0g1UcCs3lnbCpCzUmIbZqDaS0xPO3QcwNypRBbunCXd
	 KK4liMjtO5ODBnWbTjrFNypScqexaM+IRgyBxJqiSbcGP1EWaXbYz0sff0hU642BJgP/Z
	 ZwlkejDbSXtf+SXu6FcoWrGoRpIfDj3dfl98F1fbievrUv33Pgrf+TRM2cr/qttzH/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=hxAAIPi+1+j6EujCkJo8xkS4LlTZlrbl7RWYyDd4L0feXT190w7/93BK9gLrfp9p/LWX
	 rN+zgZcWeoRlOux8xOTS4dbmdc1xYETQik57QZan9lLiCNiS3vNawOL/V6a/71G0/HbvP
	 onBrziXYtvHgc5MHw3KRKVKzii1P/aBVV0Ci557y/0UFuQEIx80IZDyP77yc6sJ5s2TBD
	 65vQki+nXco8NwMPPFuWfGLvDVrhbHsSTHvVfClQ1Cz/leKyTPsseU7cvCNrDNiCGLMxs
	 rf6c9cNZFKCVGkWERqb8GsNkYK9sIOsPJgmcRwHL+EAhiPmAcIi++cUNCCLlGCHP1Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4E2606A685
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4E2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-682562fe257so1004512d50.0
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=IcY0bfkD6MUq8mQyq//DQHG7usTBvrpA4M16M3f8yAFipBgPKPFAH8i41QOtAw5EXA
         v4yjsBU3464bMUpAMnhZf+eMLkPiGU/0zekttNhDZgLqwXAeW8uH7aNZ1Z8t3MOgP51e
         cWwL6hzogcTA5erubzsw1yeEiS2hAxTLk32JosgmLyouhIVG8CF/TLuiKx5SaH8hdnh/
         fwCzRJPmFrOMkA6QDqDZPXmEy/ny0/kiAEV9eRYglbcjPddmDLNBTcegsUurIAgsxdnu
         CpZTlYRMnayGSgGIugjbcokOkwmMpnKavyTK/6hB48/MBq9jKxUeMN5mRTqPObWV69nW
         zsDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=5ezd7o+EpXOq0zGPAjTr6nO7wl1pQwe0TONC6K78Cdc=;
        b=FBR2gUI+EAw/9gT2LdUmpZnblzKMKSsKyMdGJ7nA+xAu30JBeLGJHNnek01IAqx228
         Yx+95Z0UGfIGEPG0ti/o2bojzuEqDFSPSxNhGL9ZLgz+PArXTX8AJgoMBhK4b+QMeaE1
         l7Djb0hNDRKyZAlp8np99wnwBsmIzP8cAlge6hCuAwPEGEKrreKiTiAnvUIOYELjI+Z1
         rkWF56s5EVkvxaWzvfYc6QTh+c+3yqTuKBSOAdCe1pvfRy3tGwpmhKlluTq7oIDWeKZ8
         InxuAlqT41n5S7TF1/yqYbLEUfOUD4CYM01X7mN+CEJUKvHavzDpEwKJW/F4Fq9iiWIQ
         y8dQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=ObIKMzKf6fLn+JkfCpmJXADfka6PiknUD+YF//Q2skIGbpOYMqfM11zA35JRR6m4wL
         8K2zvaYOaRe15drsaVgqkRXeDBQpYrTu190iB1nFzzk1U6Ry6e9QeMQp5PldecoZry/A
         nb1xpg9n1PRzm1xMGvbUQCSRirxOZLd7SZi7BTsc2y0rfTJMmNB+JmGpUk2ujIyMvoqP
         uR9NNWzI0YokH/FDxVQfg7cxXeXqCmMylLZVswRAihgzbI/CxORDVODRYaUYcKzItWAw
         /S95ZgTrXTKJmSL9sJlAYdfhC1TqQYz+vbiov9fGdy6nW/8Ash6LN/Mj0Ykqv4yOaSsM
         7OlQ==
X-Forwarded-Encrypted: i=1; AL+hErE2Vh7Gz8hJnsfkCh6uT8W1YuiZERDjE6NjW4pNffcOednjaVj3AX3JNAgAPnuyjEBIhej0NLz/FQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBBb/kjZVs5m7o+NFH7phopAW5oAtEAojXCT+OH0MhH4N0nT4G
	bj4JDOui7TygMr+YEEMvvkEvMgyPcGjB0jC/OFfG1tucxBdVjmMcP9Q48QpBU2RY/kceoEh5dQq
	V7pO0JReIYufIZ3joM1B5EFy4kboxes0=
X-Gm-Gg: AZFdTZfeqbTUXEH5oh2V5xxQ11xTgnEXm8Tc/MaajD8CtcSPMYPG9v+eeu6YyA3KP5T
	1bAvd9eTNte7cn5WGaj3wPinyDJj+wgNnVb3Vbf366uoUJLxzadt5zNsT/rOdg7L43B5eNVC1If
	LQtAdwMw+O2TGoBYaLLGWe7tT2VgV2bC4+w6ievxzSeahmdht2riAxw90nAYIg1mytGaOQqMDkF
	nKCFf21KCU/zKAIfSeSPhlNikMcpHYmce4Pq+AF9mo8PsBPWxE/g7XGBcNnNHeSLO2BNa+O9T8C
	jBWhFBoSyi+8OBK+YT/+8v8Lyib9S7MegH7R6xR8ji2pSAXw0HdSaONB33IvSH30x8HhS7xiwPG
	GTQ4KCTooM0L3awbTig7kBYUAh3BNn/+Txm9YmKTHbWENl3zyqWkLLjtPeKkLLgTZsxH6C5bzfL
	jFm2in23hDfGcLFzLco69IHEMWLzEBtKYhndOusdan/wK8BR8X5sOpQlrxEuTLQbG3LeCRlGTO3
	lEUrsu/JT3YGonz4XF/6J6Lnw1GoYsTDKsbqP3UZeVZ6l8Xyxaf3Co2HF64KhGRDeBEqXaPoAtR
	ec9A857170EyZLwjK1XqZwOADafOLWwHliy/77E=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
