Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531379;
	b=pryEmFdx1UDzCjnDyWNVw0SRGp0r7mXOc3/ABYg2oPdC/J0SQAvACRdzx7l70jF4Yge+
	 mBAh4Atm2YcTk2Z3bBFetGGVWQOk0IIuO5i/3Ve0DrvnDlTIuE2hHdhYVjzRnuxn/+NY4
	 26PxWj34v7doyiG/yVQqluVNArF86r1My1u2Gk30NxD4STPRb2NKiWaSjo4twVEPWr+0r
	 gOIfjaYdrjeZINfl2Zmj+pVpSlfJ7dv+ugiKVrp8J6zswFGXeE/rjBJGqsRPqDoD2NXnI
	 2E7nfZ5RvUZleaomRlmSfPSozoTDvUq8kXI3N7hyFZmcGYPo70WaS7w4/1OH9zEzM/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
	b=3kV6h6O+EOPIok2XC0NJXPkfQZvLAJLxJqTaLK1Lwo2Rjq624fZ3Dl7kTuYUXEbYv6zF
	 Zc88BchyNScOEJRevNxG+CruRYQFqRHGc6n2oaODVO2YKx8lk/EDptiHq+SAgWID5oFEg
	 PidblnKg3D7msFcMcoGPfT5JNe1CisSvanr/MDOewWaZ4rOOilH5TlpcjUv7AqtYeEgB7
	 jZFQ7AEPIXbeLGRKJcApCmDk5rqARhE92veYIQuCLFcuvWmTvl1F8yGaRoloY1VzOzbYS
	 N1IsYKUmuJfI7ZyMNWZJO88XbBLYLX+1gYhzg3tVuceWTUNHpnlFJ+mrIR0G+pWhifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hUjIzKua;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40ED2606A323
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 18:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40ED2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hUjIzKua
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec2361c706so636573f8f.3
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 10:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797531377; x=1798136177; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
        b=hUjIzKuabglaJOOYIn4/hUTDzwD+UKjF8ZJK4qCGUaV/QtJ8++h0L/9mQfRc4771V2
         jHhKfglOnDVnr+ISrHHtSagIlcBNSOCkFgmHRg5iJ9+GyoI05boYTOMMNorHj5DiAJ2w
         eeCc6G2HauA43HY/GmmYcokuYIgurVCdD8OmHXVKe2QqJAQdHB6dz/RQAwwurIZsOoff
         F1gjSkCguFru8Ip0Uxxq1gOuj+HaurRrnpvQb8QdfFnyQNUqHKZkF8dX31CpPLR7gMsY
         YbgbyqATViQNZp6GgopbBAoTR7lF1HThDSkeiQNDKTusabkMLkwAFK3s9NpYPYLBDyls
         bb7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531377; x=1798136177;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fmvFGaBE/VcuBw8zziiVoOX/LVkCiH0n983U/XN2T8Q=;
        b=wGwlszuwk1Vqeo3myNByEO3ddjEEzSV7LskwpQUBkswwVmaRalumsJTTPd46Z0trUa
         5kRr/olXzi/XWItncDTD9OwA04A4Ki5qWb5AkaEApWOiMpFneNS7hmuiyqi4sXVQuJTU
         7NFpHTtZkkMfP3JM0+7USIVgV/vRK5I5c5bixjMenioSlmk0elLCEhPRwCaDo0VfIKYE
         0W+uCsvgxeW0R3hCzN3iT6wdaaNvzNNOdj89gaxxbGTl5hsT/0fDC3ERGx7BUlC+TYfE
         H2Lt5gXc6p1jcX+zBSnU2m2PHRS2IcJHfP14kxXI+jqJY9uzyz11V6cbx6kitzW5lOmL
         DQLw==
X-Forwarded-Encrypted: i=1; AL+hErGR9/NVIkT0mp6rdf5Pnqrr9Zm87VL1RtpsmeEKtT7bT8n7L9LebHQr9ls4B33mcv59zUWBwLOp2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFS33W0uzUW7/o2CkNEiyTqW8PvjOaSBnD/gNvUGrqFB4msUteD
	+3r8QE/zLbLC/XIlRDvMNFUah7DxrCt09tS0KGUJtHSoMH70L6aKgtUcxZIKTkmEXbA=
X-Gm-Gg: AZFdTZdPzaMkemClzJvUtbH3qI5jnd0G3KDweDSrABHFSsads8M6OePWRl7av4yeTak
	My9prL6/vaN2zraH7TWYHVx8MTKsqGZIzGfnaL9vi/z7FxFXFUxn5e8wyQpG0p1prDE/fLvBBAT
	hl/hf6/F6Mtmt8FqFovdK/Ee/iL49uZIZJ3YleIMlJrQAjUz9at/+UI6aPf41YQLt8uP+e1EFAK
	GXUz3c1oJr5esfDONXVyfDuPyjph/EdXC7OFkFrQynoldrDXFCwdmN8MXt9lxQq1HlYjzTeme0K
	DA2S03OYB8Ss2f7TXQvyKU8L11cp32QL+gRWQQdbk8uxOVaxfxAIt08r6N/11hsbG6ZMf4TVBNX
	rJLwhStlZkKrc2Efa7GH81IxsehO5N9nqyr8I9DQBw+yU8FmETDDE4JMQmlBlf9/nlWzIlXfHFi
	NRAP3h6LyF05+4O6vMVLVmddlubWtqmMHSKj4TVh1Tj0FxA0gjL/AO6fniv5H96Nj70yibMtB6G
	K6GCE7OZRUBUevQlZsp4nougTgy7cSs3z+SMFhKnv+U0aAfEzvuESgfP7pe9RUiI4vZ/MCvFn3W
	VJR4Q+plaXicHI4gt6RHhbKnIoOf6UB2uHZh8gE55HVAxUCOt+Rqlt8=
X-Received: by 2002:a05:6000:2012:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ec1a883bc5mr4921030f8f.1.1797531376644;
        Thu, 17 Dec 2026 10:16:16 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm14128589f8f.41.2026.12.17.10.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:16:16 -0800 (PST)
Message-ID: <5aa613dc64c9086d37faef1380fd03c321a2ba9e.camel@linaro.org>
Subject: Re: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending
 bits
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 18:16:55 +0000
In-Reply-To: <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
	 <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tudor,

Thanks for the review!

On Wed, 2026-12-16 at 13:43 +0200, Tudor Ambarus wrote:
> > -static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
> > +static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>
> nit: now that it returns the bits, acpm_tmu_get_and_clear_pending_irq()
> would say so

Good point, I've renamed it to acpm_tmu_get_and_clear_pending_irq() for v5.

> >      ret =3D ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
> >                  sensor->group->id);
> > @@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acp=
m_tmu_sensor *sensor)
> >          dev_err_ratelimited(priv->dev,
> >                      "Sensor %u: failed to clear IRQ (%d)\n",
> >                      sensor->group->id, ret);
> > -        return false;
> > +        return 0;
>
> nit: if the clear fails, the bits are still pending, but returning 0
> makes the handler return IRQ_NONE. The level IRQ refires and retries,
> which is fine for a one-off failure, but repeated failures get the
> line disabled as spurious.

Right =E2=80=94 that preserves the existing `return false` behaviour, and f=
or a
level-triggered interrupt (IRQ_TYPE_LEVEL_HIGH) I think it is what we
want here: a transient clear failure refires and recovers, whereas if
ACPM permanently fails to clear the interrupt, returning IRQ_HANDLED
would defeat the spurious-IRQ detector and leave the threaded handler
spinning forever.

> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Collected for v5, thank you!

Cheers,
Andre'
