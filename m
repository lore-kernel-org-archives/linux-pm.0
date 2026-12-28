Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=mmLosBlUTYsMwh5k2So3AHjSKpX+Dx0I9LGCdgzV3DMQCyPnxHVRRA98mz/Bpt9qOfln
	 6hpcHw2eTaqUwTirY/Y2VjFqcdLLi1GGR/FslGUUqjTRPySJFR4oJv3kIYMpRJd9jS3Qz
	 BRmZMm3hTuCFMrn5JvE6ga2ugOSFn+tKcdM34bDiV2fcrvYO/DeY5KW9I84RU7YL5zee8
	 8eJKRCpy5DN+ooTXA3LwNoP23/sCFKnnO72D3kwpJhgbI0VTZfXH/MVPprH9ggD3zlS24
	 KvhTWsAsHPn0vQuAtb+18FrRCff8BDQQ650Hlu+7I54PF9QQUBSJqA1nZKmzZrTcA1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=Qzo3BWx205d3xJxfZFrp+ueXR5gQYZAMcZ/W65MIJGBgPpk6aE8lpwgWRsZp0D7baWXH
	 baIblOntCFLhElaE2H1Z07udZQKW93cE7CNCgc7gnN7utsVVuIgodob7OmhDV2ZscA9So
	 GpN3byk2bdsX+9VEz0M2z5EEAfaxqZRx8HcHauc+eh4jjkBfQxA0qOiAT86QVfs1FzOYj
	 xYr7ONINoVHrxcM9oUReCiINBV7d4Qg8K8BDXtN7o8jMdLRQ6AQabdwr8nHRS0WltJiTy
	 ea0tExUuodq/XatkIdi+AbwfkzniQgciOGuNuJIn/3XlwIHyi+Zf8QgZ9UNpAivgCpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EF5606A68A
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5EF5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-68215b119ddso3897103d50.1
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=VgL3F+/CFQhJOc/hRv4cgd4pn0oxZNYbTVoGzI5oRTfTwKFQX/JxcMsZDhiYMpt9t4
         +Lk0CGoFjWDieXstL/YFG/nBOez9+sCb1zHuKWuCuH/iBQCuYgTDl4nNjjhbrsJ+zLdr
         1jlJVKbn+1wRVgj7OC0GQqqpStKqp4b3bKC3KzoHE3gpTyGh+7A49zjO1klasuHPxM4V
         te4TOif8kTdfH3JdM5gxbB7MQ60CBdSsyg303ffr9lT2C/2/4UDPj46Efq173XFbAZQ6
         ktqG1jLV7UNlncqyPu/Sqx3qeNpOzYcFT1SSTHHIFz65uLHQLdtB+DE3G7ihg8DGmTbG
         MT3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=H2L/tXuLR4hUe4NU9MlItDHe5AzOKtPP7/ARGFG4BqY=;
        b=PtuYn3asKMiz5AGxmpVd+Yhjdd3HyfbcwvqGpTDnBfDQlbVdHsM7eNRbS+OFQNER9p
         cfJIIQCRfLzr9AmjR5BgfQnCCA7liMffS2MP/BNfy5o4dNCErzwTpHggtem06k8Lksqf
         1BfcExFMU8gYGpjdASB29Y3O1CveRxGfPd7s/ph6Py+YXeGXZz07Mv7jiAvDk9l+qGLc
         2rsDgZKqxOE35HFUo9C2Ekyqz3bSJwAmlmIJ+bOohRxJKBrQKdaiy9FJkk66MsicXTsj
         44GoU4kiwMa2aTmkx+Uv0ZtL2z7E2FPC+2DyJFbgpXge6tqogv4FqkcqXFNaJlcgh24I
         YYPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=EXi0OfSq14EOh+lIlYkjUMcsjeph6QQidibMOAbmKfQO0tsbLL9Tt9o2Yte7IBpt7U
         PbftpjDpvrZW8eQmMWxPdVkMHM8Y7QOGmuhXCG44TAyeC8DqncPqahaVfoGhFNZV2lXw
         vyROWathIA6wCgJrfPVc8jwAoGAXxjngebzT9xj+AFhPHPgR8ZwoBofj7zCQEGcA5Dm/
         JRGpSWnQvrDf9BR2KjxReJu8Nakzw2ZclIBMB31KndtTCnHTy80A66I4SyMTrGwYyA45
         /yCsDfF9OlFtjMH0tZSv0DaS31clzwr6rhvkskCvw2LR39PbPwyISykxTEVMMRx3ODd6
         XeFA==
X-Forwarded-Encrypted: i=1; AL+hErGmfGFa28U+TfhUjrywwX2w2OvjOWzPGESrxOp6eLUMx1q77oyheSHc1nEM+78CMVj4Qy4gUikcEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3KJ1a1Hkdgg2YCG3LyplpEvCr4POjbTCfx+G03fc/1ShDZhjO
	tetlbouIUjlzhvaiIoeZKEctq/I6tsdcxaEfuDJALVisgVWtE9omHOil3ubbImNAvKxFcpJqbvl
	sBfPsg3Iz2oseBMyr3AIHo7ICI+L1Xes=
X-Gm-Gg: AZFdTZchCF/RJJEuIZraj8+eT73MDJ3FmYECcCcAQyXxsESUSP6/A2rLRpjurQ7MYXl
	Ntwt8YsTpZ64GBR1TlG4IzNULxTM9CMFMCksDWREsQVOFgDHcOdXXcubDKV8G+cty/26YC5t1qJ
	yN7Ifte2514Jc0YseCrZ2Vi49g6Bcblmz6snxked41KG9LSAax4Y2p0SFg2EHONlsjq5lsO2nsw
	UEycfaiMbzqi9NBlG993tIjpbsa0PTEhGStnzv2Yjut3Y8YZjeRnUcVjfMhG4UtKGyAzyxH/rhh
	NOW+EJIsM6jAIBAWjPRuSxe2cD4Kq4uLPp2vdn2YRCSQ8zdPsQs5xAzV+DUDJTAK+Zj+uecZijc
	dL132DU5jEMW9yWhaOz94nWQVkhqM3CeFPBOz+0WI8HQd5zYzzneVrwjbdtjAAHDvDEGOwsFicr
	UsRXiLQTiZHEJfSzjSOQLlW2u6fcvNPJX7O8ZPCrjO6ALFzZ4Wwoif+RanzrSz0jJl1KlOKv8RM
	3DIUl35h4s538AnO2daGe9gz+zis9wTFMZWWjBA8hA6nto+SCfDvzXm7IcWMJ8H82hlnYjF1Hm/
	SlrOQ1spZyJQPwfcyw==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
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
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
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

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
