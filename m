Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798293778;
	b=suEZwN8O+8CF0dpy88CvBeH3OejWSUY/N810sNPLU8gyRbl8DmihaQNFY6EuF0toPYoC
	 QIWno3qLjI67EYOfHZZBXN10OtDww17BkXkTykktDs/tkAN7ow68Nv+3a4DO0HuJEoyjb
	 0ufOePSAfPhinMwXz2xcD5TozUQr6aofEwNOn93yRwYaoB01FjOlD5z5rihE8nb/pZUJr
	 vtQZEsV17sLySzDs3MZuyf40kt0hiXTSkDZHNmS8JWiNpRU1+EnS6zSAdedu3VzimKPp+
	 6FUaurh1eeaX0gOf6hXgkUFISgVBx2RCu23riX1BEMxPVzoxf1FyYoPQ+a7ll8zOvDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
	b=h+tmPllySj8fMfUakDiSk7DtLY84XnELmIzdnv7hzwUrNC17SjdnzeStu4jqLKFIw80z
	 zE9/EcDRB2XTJ/t460NkuY93DT0qE/IwT/1Ew+uH0h5qwJgJRoCJ7sXS5EZO1Sh98KqZM
	 38Eg1hv1CIq3vEoxutc/XgXNZyYxvB3x+rmV5sOAS7fCl2a1DU1Nj+cxHHEcCK0L9kXzJ
	 SWCliVLXCyDIBEo6v+vrmqh5jbw4ZlXtaAhpX2gUSs0tF1d4muY8yXpJWDXaxy/JpTv9F
	 LwJ0T/4LG5AspSl/dJFVyFNMj7TgXizbJ0jGDGelEiIPCWhtHShvemF3fjXQE90JCWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bjm4sUkE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017EA606A31A
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 14:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bjm4sUkE
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e717f7c9fso44148081cf.1
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 06:02:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798293777; cv=none;
        d=google.com; s=arc-20260327;
        b=RPYeIxdqVD8iUUYcuRoS6e/bGV2VBoGQYJvvVPcYd6PUAF2YuH9vEzAURW3LdVQWIE
         r2VVlWEqinvXjus8bZTJMA3H2XckPgzExgU/yAzq0IOw3HdtbbtHUg8JXALCa4v6+4Vl
         5zg46B/GhJL84BSe90WlsOqPrGlDUqi0IUWYKbGoo/gdAnVXsx1YJpu28kHPr7qwckNj
         86LfkaAyDLD1JD2a2N4HGDiRy9g3AJf5L0HNIgCBlw54ivugJRA5bwblEnVq6MfgSufU
         k5rSAqOovU+P/zU+yb5IhqG5NSmsPEShKKmi2d/1NYjclylSgOT3Qr17t53WNwyYifF9
         cO0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        fh=aiFIwuLMAP7eDV3MftlE90Gg7EF2rghp1Vdk2G+CYvg=;
        b=VkoXiVcWP4HvnFbStwMtSEsDoWYW3bEW0Rsnq86uidIdmEbmPalnZ13ogm0z0vAedD
         SM7beW/OM0u9nDKyzoGOYWsPXZIDYBhlhYOQAW+dGlgKqTET2zEOna3Ioasn/MKKvPfK
         ZXPUDONfBGbY68diN4fL2V6v+UuFoypF6CRsrfH6RCgp4a7sHXl56SNs/1fBVg2FP5oB
         x8Us8R3NVfeFc5isY33mMZW72YmhRZDk0fEeluiRljd+/pdTy/3xBC99Frv4HdJ0stD4
         qUUH2zOhVYO2IdDOnR4xaGX0AzLbdljkNPb6M0ypvDdrB8b605829Dqs287InXnrtizl
         qhPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798293777; x=1798898577; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=Bjm4sUkER30oZzOPC1XdbeHOiwcJ8xM6T1KLMWSHbaqGOXGkWXGMf3jtC9embhOWVc
         MzkrBuPoyCThPoSsdabo93wishXhqC/gnCkkuGuLq/mrndDOGPBh3qFhwLEba10Q3a/T
         foA5O35091Nt7moivG7neWhZZBjP+4WymSRmcu4V0B7+xNOOicTolXNYLR5NMzvWlelP
         UcJ3s56BvtJNrrkrvJVP5Phn3ORRmztRB6uzf1d2nw51W/6Vp7Rc0bBpqzWjmwuS3L/K
         6tMXvzY5FtbDIjNOlrMo7OVLM+XuN89kaY69oRUEhGs9xDmv5iA808IV62A+pbggRWZk
         /JsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293777; x=1798898577;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=Z8vc4nrfa5ikM/dX7o1i5uGbKeYw7xFz9948ZNK/vrSR4CVLxDCMyTNzODpfolEiJk
         NmjvU11lwa1knAjfW36P3HHtFQn++Zt6VSqrvQ00lVBWt+H9+44JesWtQALazIWPcTD4
         jonA7+Fz0HKe7blqjbcfDCPby0nqt9SqPxwPibrFFPvNlXTqa/9JXfLsCQ8aBpnfhfjI
         ZfgD7Lkg2yzb8jSl6vKrYGv2c+XHvq/8cffZP02fJs3yl0SBcfyfKnEJL5eY6rO/0AQ6
         QJHP10nuLhUXc1+ozN43DiMkWek4KS674x0+Oi6+Lz0CfcsV/OU6Xz7QTtbbAFlWeFra
         pstw==
X-Forwarded-Encrypted: i=1; AL+hErF4L5GR267Khi03IfUZBd4MDlj73jO6xhWtRrkU6ImqPoLHrizUOGiid1VjY8N+v6g8QWq3U3b4TQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKkqzEFUoT8IIJz8EsKINbwz3xl0Z/2092DMmGrthxP65YtRef
	wmL7Fw+pFKb98jUhZ0/z6asQYbxhJN8B3r0klVHFVnsSbd6cNBEIIU8dv6/C4Yrz7rTfcAeaP2q
	stjZtTrp+SvPTF++oM3dN1LX35Dkgb9Y=
X-Gm-Gg: AZFdTZeqO618/lNBA+pBvZOEQ18qSyhEYyTcpDm76ehH/4RoM//HuZYMQek3rm9R2l8
	NR/bhWAG34g7ppn51NFysprxBnXCHjvPn8BWnKDOmBE/5sEeAfneoIupoy3DIiX+IGX8K9AbCjB
	Ie+ridDK/yGMHQxQezmuR1KEFT6/lroNQyz/UedeOv3KD9mrNYxK57M0yQrnFDXDwJElhBs6AnH
	xM11Ooc7uXNMW2m1NlIA8NtvPFNxV+Xp/ONyVAoefMPyeeaSdMmxkXs3+pS33f85dO0VqsMCbma
	yAluOxLrLnjE+2lXeujSrcHRA+WUKRohBptKiGJVKiR03OHtlK9sjQEVbS9AD2H50i72okYeeNO
	ABI/9AtToLuBHqJYfgWLcA6rH7dOzBJK9hyrHklLs2ofOawbaMaKIAQ7UxJ/d9mr8wL2KwixrNA
	0=
X-Received: by 2002:a05:622a:8c1b:b0:560:94ee:96e0 with SMTP id
 d75a77b69052e-56094eeab54mr245806101cf.75.1798293776958; Sat, 26 Dec 2026
 06:02:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260716171733.300885-1-akkun11.open@gmail.com>
 <20260716171733.300885-2-akkun11.open@gmail.com> <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
In-Reply-To: <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 23:02:46 +0900
X-Gm-Features: Aa3M54o86pKbdKNvxs6lfbalsLbbDWzT39tteLjyuQYrGudTYHxIPDrRP1Lwos8
Message-ID: <CAKr_iV4Gqb2zqh-Dr3RuAWwbWGvahONu5SfwycOc=5vwdLA6fQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: soc: mediatek: pwrap: Add compatible for
 MT6589 SoC
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Sen Chu <sen.chu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Macpaul Lin <macpaul.lin@mediatek.com>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Flora Fu <flora.fu@mediatek.com>, 
	Alexandre Mergnat <amergnat@baylibre.com>, 
	"open list:MEDIATEK BOARD LEVEL SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:MULTIFUNCTION DEVICES (MFD)" <mfd@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi Angelo,

Sorry for the late reply...
I'm currently working on v2 of this series.

> > @@ -19,8 +19,8 @@ description:
> >
> >     IP Pairing
> >
> > -  On MT8135 the pins of some SoC internal peripherals can be on the PMIC.
> > -  The signals of these pins are routed over the SPI bus using the pwrap
> > +  On MT6589 and MT8135, the pins of some SoC internal peripherals can be on the
>
> Soon, this will become
>
> "On MT6589, MT8135, MT1234, MT3456, MT...." :-)
>
> So, perhaps, it's a better idea if we say:
>
> "In some SoCs, some of the internal peripherals may be accessible only
> through the PMIC.
> The signals of these pins are routed (blahblah)"

As far as I've researched, only MT6589 and MT8135 support this feature,
and since they are quite old, it's unlikely to be added to future SoCs.

Since the list won't grow, do we still need to change it?
Or is your point to improve the overall description of this section
while adding support for the new SoC?

Best regards,
Akari
