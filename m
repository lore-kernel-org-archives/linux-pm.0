Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642994;
	b=rusbrwa17X6eOFPMzX78xE92+0+UtlNa7v9l3C+6B+55txWdZruh7tcqprXIuWAcCi5I
	 4o+JZTPwf4LTHkiR6etFJc6hUpkSNb4cZuQjkTeMZrG1w9GMgxWGscwQ5Fuqb1KPCIrKA
	 hw73rLg875ZJ6BGixIR1or1CxAyiVbWlXjDoLNXYz3Xte0tOBW1fkQGEKxowbW4S/EYBP
	 sjl9SKBZUhO9YxEmzAWS9kyht/jcNtvuUy5m8jGzIx1f2KxIiK9ej/XykVtQjwWMkL382
	 Z6713Y3rIiTa1TAubj2HEBgU5Pk46VuIUdZdf7kXDM/ttn9tSewnt0yFODaJIicxhdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
	b=muKLs0Q2Fjro7nylJSV85yX/FHD8rVYJDJK1tAzbqccTcELeDrGKxWbA3zU3nhk5MghO
	 gwcM2EqOOhcs36zWlzgDiHPbBYotGs+N68PGCLrWuZgpIZCXM4MnDrkpcwZj/mc8dJpqr
	 1JUlG5UY9GK7AId0B4hepBOrqiB3E+9fmdGOwcsqPHvsG88qQZL8SqsHAuIZv6xqmwQlx
	 GoxiHFRKf6XTqny0Zc1doRBXA01NhHYBprV5Z37kiO31ssSfh7LJulkNAdMDTzwYbDnzj
	 GEwwdvkJZDRBov6sMkJgVOJyYzhDrhTsBgKQyW6dQJ8yWpssuQ/TNLw+SGkkXnMt3lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1Iw0Zoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724C9606A32E
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 01:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 724C9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1Iw0Zoo
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-6806c12999fso2388706d50.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 17:16:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642992; cv=none;
        d=google.com; s=arc-20260327;
        b=slQNVJrOzQHJR62vmvMZUkx+y2GJYeRe69JGwbH1lLHuxldc0eSIpF665j04xBQ9RG
         5aAlMzUUkZnKke+fWNeL4hVQ1wR6tka0V3tnBlIhz2z8w0i9hOWHIfQPVfV6fh4bUVeh
         P704anDKsW6kCXHxTWaEwSoTzawh7q2UbYBywAOiQsC64x/kyC2EEqT44btQQYU7Njpt
         WtCSPUY4ITN8l+/aV5OEc5tGpA0OUx/i9rd+vJY+jM2L0q6h2YMimrot1I1S/xbAzCax
         nU4RDip3JCRwsOXVYtN0P48joXuUeQMQ6/Epx147dMXbyfJG4V+YjvBYz4xOITL53m1r
         nsoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        fh=zaMmxQhB1+nhE+w3iPIKCtbUHkm/T2PSOO9B1nW/Qkc=;
        b=QsXbZDS5MlE5UVDWDPmA72GhGoJPyWS0VTqm4+alxoftqRO2hHKgsbylq09S/vPxSJ
         r1jOEdV6rOFbr61EJEQejwhbsCrjPbrfWhMuX9/Pg6s+8SZWwD32tRHCeHD4e/cmoeqy
         EZLPjHxIDMyZvBfwoqgjGn+dShYVmmRadNhLuY5hffms//Kz3Z+7eeU5MBhq3unjN0Da
         TdbFK/hkiRDcPvsgr+dZJDnhMYBTmKaB55kzaeQTNgn4kAcYnrCOq5iLVBlkKeJ+SUQX
         Wm5VH/OTYXvSJUU3kQx1tIDB+yfpHeBcMiFZ5/QEGTPwJeOx42Srh1/S8xH9jehAy+dO
         JHzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642992; x=1798247792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        b=h1Iw0ZooHLstx4OcXYdR7dgcTPCHtONYtSCjTAPa4YjYBL+7qEIHvdaXaeYu2Zh2r8
         kgx321f4hTZ3VHQJmx+CWOnhwXkHRQxhhtXeJMkJQXVDCbY01/YLnC51SaCa9R8Co3wp
         roy1M0iNSBpKkxY3T6WqHwzpo2i7fK5g8FcaYyRqZLSo1abdwpXTZ9YYG98RtSmdSesE
         Km4mONmewcT6xvIuI6nuSTeejJn1JoANh7rEx82cPkE3nhhhz4IzBPW/15qiB1DMqXPz
         PUKSbZgq2RFA5AsGKZQfwzpIMiW3f1uM0uV170UpUlaQkgTt9mXZ3O4KCkBMocGrLIyU
         8Mdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642992; x=1798247792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        b=Jvn0N98MqchqfKbXKSPBdi4LF6h/olcLwlsRo8YSQ0kf/vqHV4Vw9XwkILKfR404pD
         7M6aV1yotnmDZUyTOBYroHioSebbvsfeWjwX+U81HHnP+zdJ5IyZa7sZzTp/zrxRCVt7
         lRDbSaXalMsK9+413Jo3Xn9GEb8B+AIFhWZ8e4Bko4EDsgV05HeygzkTBd/u9a6KeDyl
         CLfz6f9JpYq6uN9CEd1EQZZxwqirfhinwHIDKotLuNdL35YOxkEYegdV2AjyFy6hVU40
         LgIVawsrNFToBeHarSOwoHWhYuRthx2BwXHRoP68yieOxv21R7M0H5Pbzjtp9kEjC4c7
         HwQg==
X-Forwarded-Encrypted: i=1; AL+hErGKp/vNL+mDCjIMd6m62QuzH5EN0Dji/Mmum+nVSE/IVS8+bXh6PZ/uv3xmlMmk8iSU4nyDCFTOYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWajOhwAHyPBmbrpofYntAnHbbfY3L0UlJ2lujjri1TYN9xV8r
	HKvduIc6hz7YAYcS6s4GpOW0JH9q5MQoztTmf8ZMibCozfokPcGbbsD4MTrpaD3z+97uaGxAQV6
	nncZKWmIv3RmnSs4ZNvfMK1B2TwVPV6M=
X-Gm-Gg: AZFdTZe3Dwf9nmAaOuU8HdfJKfixa5acknpql0l/38umCvrmQPAMdNddHp9xGYORSNN
	2iUNA9cfq4BiEtwK3xTQDYUci3x2iGEnsKTfkCsfkmq6Oz26GO3plca4JujH5j3zK/L75Idrov0
	4l0zEs9RcxpYwDv5fhtG8B15AbKLvC532nRNuP+JkVQ3czmV2guE0dFlWP586T2T0lmx4GiJbHW
	UACkdRfPHB6lGbfsAiO0udJdWsIBqC5CyhHErUh5vxMvJPRB/Yt7f0IPhMec/R97989RCACYKQY
	N3CV3hyKWJxedUuEf21kOmhuJBZnybf/eQXGbq/P7hmkFMcsU754jXb/YlbPDj0F0wecS8EKfDb
	ewsrSZvrJFPnXEFdhQWsZt1sC/XM8E+l9SRA63hpAMd5ipDXLJGCidQFYRefuBulAQKcpqUNVMz
	oaoASZ0Ok4lJTlaXNxilci3RWUIQ05bhPWboUfc44j9IhXDI4=
X-Received: by 2002:a53:be50:0:b0:67c:1557:7b48 with SMTP id
 956f58d0204a3-681d9e38b40mr31648d50.64.1797642992345; Fri, 18 Dec 2026
 17:16:32 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com> <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
In-Reply-To: <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Fri, 18 Dec 2026 17:16:20 -0800
X-Gm-Features: Aa3M54puTUK06JHQYZI8A2O1sXpWeXVClxGwZUn8BsV45XuCL5439iwSTuXzrts
Message-ID: <CAPaKu7T_s_pwgkMfbcs-r7xM4BEmR2MPqC+iZD40nwywX=QXuA@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, venkat.yadlapati@yahoo.com, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:31=E2=80=AFAM Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Sunday, 13 December 2026 09:32:48 Central European Standard Time Venka=
t Yadlapati via B4 Relay wrote:
> > From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >
> > The nvmem device is registered with a size of 4 bytes, but its only cel=
l,
> > the shader present mask, is at offset 0xd8 of the shared memory. The
> > nvmem core then refuses to read the cell with -ERANGE.
>
> I don't see how this worked for me but wouldn't work for you, so
> I'm pretty sure the difference here is that your DT is doing
> something differently.
>
> Plus, I don't see how you can get -ERANGE from a read from the
> nvmem cell. nvmem_reg_read and its children don't have it,
> and I don't see it in its parents either, e.g. nvmem_device_read.
>
> So please elaborate what's going on here, because currently this
> looks like a sensible-sounding but incorrect change.
I am seeing the same issue on v7.4-rc7. I think this is caused by

commit ae35ac13e1a527e9daae791598cbb1c11e0026f9
Author: Sanman Pradhan <psanman@juniper.net>
Date:   Tue Dec 1 23:26:56 2026 +0000

    nvmem: core: reject reads and writes beyond the device size


>
> >
> > Make the nvmem device cover the shared memory, as its read callback
> > already expects.
> >
> > Fixes: aeb6d7c676f9 ("pmdomain: mediatek: mtk-mfg: Expose shader_presen=
t as nvmem cell")
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > The shader-present nvmem cell is at offset 0xd8 of a 4 byte nvmem devic=
e,
> > so panthor's read of it fails with -ERANGE.
> >
> > Found while adding the MT6983 (Dimensity 9000) GPU of the OnePlus Pad.
> >
> > I used an LLM-based coding assistant to help write and split this patch=
.
> > I reviewed every change and tested it on the OnePlus Pad.
> > ---
> >  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmd=
omain/mediatek/mtk-mfg-pmdomain.c
> > index a52e71b3912a..e6e4be81016c 100644
> > --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > @@ -888,7 +888,7 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_m=
fg *mfg)
> >       config.dev =3D dev;
> >       config.read_only =3D true;
> >       config.priv =3D mfg;
> > -     config.size =3D 4;
> > +     config.size =3D mfg->shared_mem_size;
> >       config.word_size =3D 4;
> >
> >       nvdev =3D devm_nvmem_register(dev, &config);
> >
> > ---
> > base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> > change-id: 20261213-aries-mfg-nvmem-b155050b80d4
> >
> > Best regards,
> > --
> > Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >
> >
> >
>
>
>
>
>
