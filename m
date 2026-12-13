Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797139025;
	b=U+SsGlHY2Ln9Sj0q0Akq+nEOTa02aj++tafieduDw9TerXT2uUvXU9vfQI2vLxB4w8gY
	 1nwXx2lZHnwIVwYSqcwFfg+jcJeKQi4GAPurTEgSKi6xaQD4S7KGYTkrb92GeiQm/wJ5Q
	 MI/6uIedV2D6wpatBSTvLdAdI5EBpGJ/ngmncPd2EiP3V681aDgNoEdAwu3x2XI3fKUcE
	 dp9LPhdji5pidvzM3KADlmXqQGkoabTstF2etcrY/Kxtoq2RuqhjuAOfas1GCuTFzedJF
	 JLjTTLRnF6/XhKe/384FxlAAT0vQ+iaRLAitB0hX5SPlMND8CW8heOe3vP5cBiaqrKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
	b=jppvM7vjnwBLC73lIFzu65WNRM9hArwHoTSf/hZFHKkAEusRgCS9rETpQD+P6i9nIYXX
	 MCg6b9yCnxQIFtffiEU3NpKIrT9z1ndAW23cxd3MhG8JyjNoGpH4KUFubAVIfPUr86BS0
	 2/ol+90SG1Xxid3cBp63izzR5mt6m2qX2BdxOAzOpNCBiyC1BoYDWvgSyDPZGN0cr2YAu
	 3OfRa9OASQ2uTnQIXsu6W4IextGzDVQH2iI+EO5MJxeoy3/s/rXw6CDjRBkcaqI7ZTmee
	 ty7+eXdKebPXpH6FJnzWS+B7tGqyYhK+a+/qe1Oky8Z44DVYTP1hvnsZ5kHM/CmhSFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaqqia+I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23692606A327
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 05:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23692606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaqqia+I
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so942107a12.0
        for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 21:17:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797139023; cv=none;
        d=google.com; s=arc-20260327;
        b=gtRIgtRDBNTbNLYlusPe6wVnrs2Qd24wayybubT4YFT+hgh7WHdKxDZzM7HGHuRy+o
         WEAIdqZ/WHV8UpSf4JCxLX+McgCEm0/oKfSrhWwvI5Gnb2sCZWcRlFZCDJdkH2RsbvC5
         zpTj/u5cVgEqieq+dUXK8XEWl33mGRDY2DAmU7KjYyJ48hooEqTIYyHbEFkVwzrUxeqg
         B7E9r9yBTIXy5akF4J2XnT2lTiMcLKwA1crbnoVJC6WEm/FlHuIlVvHsIRMsWSahXVHk
         lSpXEGHYy+wZOXS7HOwx4MYT07nEOKNSi09PovVgXF/wWvvyhsCKCFHmC+SgwFCFQ5p7
         YnSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        fh=4nGYPMDgDaQ/cRAP5s6z/FJ2zlewY1tjYy0+QnDorn0=;
        b=NeqAIUAKxNWddvEqTKLbDaTXdnVmAL2IpamERUUb4Y3PxabV11OHJgK7kJ1yFtQ4Vb
         TREAiMeCoNncgB4CLoRkUVwryLz33XWdOS0COBFRiRCPDO0l8PqCUwSKLEDZzHaMmrBu
         uf+o2qjp7GNJtDXrlZFY3J8G6S3YTrnR0sXeZWK9JL8I4Dk7m7s5bxFrCp01tIB87ABk
         65HVWOti/6KBChTNeSiJlC8tzNy1nq9HB6q6x/68KJhIY6utwOqmpzrnO95C97ttfk+s
         +ekMMDWzmyubhZsUvpVuwqtTRg0TN+wYBm+uSV5kFyhI+tt8qe423rIYQS8ff8G6Dq15
         LUKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797139023; x=1797743823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        b=jaqqia+InYHFzdzkokkbGvPA9lv360f0KzCKOZ1XW8BbC7hYZUI83JdVimrKxsyBth
         5F+ZGQrzwseY6EUtBQY32l13luItpJwRkSB1cfUacXfV+98HvpqOLkFcTNPhQNryoJnZ
         fsloaoKCNNvdCGXR8ChY0z7qKxRiiDzViNg5EtUqKsApEFZ/rm69RpAbxHwsh2kJR2TW
         m8LmGmkSUPwRPXkET7ubxa0gmh6VhlTrhZ6IPTbjpXEjX9KzAVa1uKu7sArDEf29a1hs
         fTCLvVCFzkWeQCReBwjgK/RLtTdXJbPSN7gbyJ6n/P4iqJQNEvbySbhHgoPviTm0RtkJ
         4ptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797139023; x=1797743823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        b=MmQ4tO8iFgfP80p360pkfveQ6Nu0bLw5sOT5ZfnkMmFPtpxBEa3YVm7+Dscx480lOK
         CfU3mYe7F2yMVMDexkHcf8B31B6ogCYSBYzbgu26+r+OfRsTWHJV8PcXJq2uS153EUN7
         2PSdEWKbhQrt/d3tEAPX1JCXT/lAgXAX0elfzGOt6czY+RgPHM7In1In5dH8az/uhd6z
         DH9ued+2aDJINvihjmk0azzhOwvy9YH94gJgAQOGjU5ZXbzFtQXIPtrtfVrKC7g2u4Mn
         /jEHZWNO3RNpghZQ0jFsvnUbAT+KeEH43JZINUgz4LdFFZhfiVCy3KYr/ZGYPhWMJRW3
         joyg==
X-Forwarded-Encrypted: i=1; AL+hErGr6MuO4neuvEGgzgCY5DglPsnPQgdaKYP+BEpOQGI03YSmMNAlMWL9GAxr3c8Y1QpimJurvlhp9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjhcSXUByoO3gP/Rw2XY4aAxenqAchhMcqBywYAY+/CS2TecOa
	ispWrT35yVuTAsnBD9ZUus+MRAxxUTIQZ7toTMNV9lDAERj+RdPy5dU63gJzFLRU7W6+GuPhNwb
	2uXB+Pv7Widr0WKsYh7BvLqpHdKuBwaQ=
X-Gm-Gg: AZFdTZf9T495/GSO5pqY1dlIox5KuXa910zUyGBIoZzogYWdiCD7RoYQ8hq3gWFPg35
	3DvduZ28IAvStvC+wxNZvRLXN3nudSEM5wLEv6i20JPay7Q6vHXyrOqp94nMOtrPcbNVR5B6MiV
	NLCdTAnXTBka/oWprr2mj7oDZlChvyrJbgoJ7CmzxVMxlzBI4U2DOLyHsQpwiNssTVDaMXxO4+H
	Swtu452cD6hNs4stgw42OZ9p7gt5S//POvxU4PBP9bzwdtoKKIaAdsviYtkATMsjUZb9aCSigeN
	ZHap8Cb4lp/MqZjmly2Q3L6/eznxYOehvdhWwL8q2SiQruh2YAm+34To4PdMKCThnLwP0OhDBwb
	wBvXv+oT752CuufpRCtOUG0ZNe6s+0tRxT3i8CiM+KW3o62u4HrqoOst6yM0vQ2y9JQdg8z5oPg
	==
X-Received: by 2002:a05:6402:13d2:b0:6b6:e6a9:bf45 with SMTP id
 4fb4d7f45d1cf-6c368877c91mr1582414a12.5.1797139023251; Sat, 12 Dec 2026
 21:17:03 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
 <20261210150003.853955-7-jerrysteve1101@gmail.com> <20261210163450.1573095-1-weihong.guan@gmail.com>
In-Reply-To: <20261210163450.1573095-1-weihong.guan@gmail.com>
From: yjun <jerrysteve1101@gmail.com>
Date: Sun, 13 Dec 2026 13:16:51 +0800
X-Gm-Features: Aa3M54q-fiuK5cTbRnxoqKpN66o0cQzjZ8rdhR0z4aXN3s69QJzwC3cJkwK_4RI
Message-ID: <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Weihong,

Weihong Guan <weihong.guan@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8811=
=E6=97=A5=E5=91=A8=E4=BA=94 00:35=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi Jun,
>
> On Thursday, 10 December 2026, Jun Yan wrote:
> > +     if (manufact_id !=3D SC8886S_MANUFACT_ID)
> > +             return dev_err_probe(dev, -ENODEV,
> > +                                  "Unexpected manufacturer ID 0x%02x (=
expected 0x%02x)\n",
> > +                                  manufact_id, SC8886S_MANUFACT_ID);
>
> A data point from a related part: the YourLand CodeBook, an RK3588
> laptop, has a charger at 0x6b that its vendor kernel describes as a
> Southchip SC8886 ("southchip,sc8886", "ti,bq25703"). Registers 0x2e and
> 0x2f read 0x01 and 0x66: the SC8886S's device ID, but manufacturer ID
> 0x01, not 0x03.
>

I've uploaded the datasheets for sc8886 and sc8886s [1].
Also, there are a few inconsistencies in them. Some sections
in the sc8886s document appear to be leftover text carried over
from sc8886 and need careful cross-checking.

According to the sc8886 datasheet, register 0x2E (Manufacturer ID) is liste=
d
as 0x00 (POR default). I think we should rely on the hardware-read value
of 0x01 instead. The Device ID is 0x66, which matches your observation.

> With your series on 7.4-rc6 (this patch's id-table lines added by hand,
> as our base still has the older table style) and the node switched to
> "southchip,sc8886s", the probe stops here:
>
>   bq257xx 2-006b: error -ENODEV: Unexpected manufacturer ID 0x01 (expecte=
d 0x03)
>
> We have been driving it as "ti,bq25703a": it charges, and its charge
> voltage register reads 0x21f0 (8688 mV), which decodes the same at
> 16 mV or at 8 mV per step. I don't have an SC8886 datasheet, so I can't
> tell whether it has the SC8886S's 12-bit charge voltage DAC and OTG
> range. Do you know whether the two differ beyond the ID? If they don't,
> a "southchip,sc8886" compatible (with "southchip,sc8886s" as its
> fallback) would cover this laptop; I can test it.
>

The charge voltage registers (0x04 / 0x05) for bq25703a, sc8886 and
sc8886s are almost identical. The difference is the voltage resolution:
bq25703a uses an 11-bit layout (`0x05[6:0] + 0x04[7:4]`), while the
SC parts use a 12-bit layout (`0x05[6:0] + 0x04[7:3]`). Therefore,
the existing bq25703a logic works fine for sc8886 / sc8886s.

The main mismatch is OTG voltage configuration: the register bitfields are
entirely incompatible between bq25703a and the SC chips, and their supporte=
d
voltage ranges also differ. sc8886 and sc8886s share the same bitfields for
these registers, but have different upper OTG limits: BQ is 4.48=E2=80=9320=
.8 V,
sc8886 is 3.0=E2=80=9320.8 V, and sc8886s is 3.0=E2=80=9324 V.

I'm happy to add support for sc8886. Based on the datasheet,
this should only require adding the chip definition and
updating the dt-bindings on top of the existing sc8886s code.

> Thanks,
> Weihong

[1]: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en

Regards,
Jun
