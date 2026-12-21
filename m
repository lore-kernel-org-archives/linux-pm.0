Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875949;
	b=UZ80zvZlhv5xAd33NreGImWSuw6dPkrgk023tHtur1ZI5ikmmxUGftnYpkirXiRDEfz4
	 i7pJUWbcgNggD5VSChhEsJ0cWGCEKkfW/iE0C9AGWSomHa2WCSRKOT9LNo/9EqIzH0hgn
	 NGdBRPi/i3mMS4n1uwWOn3jgBtiRNO65/qpoH7kfBfewK2P1rSRRGYIKKczetftgfquop
	 YXZ80bq1XRjrJRmHuqo8CrS7id1WazEaAZR0pnoQrqWXjjsOkUkvpoXVSNS/98GldL25S
	 adyl6PRtIrc5qy+FthOxMC60l+l1Z7IlhjLhJBUSuUj+aeHIujkE9mpNfSV8dN2bp1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
	b=l/6IR5zWY7dC8gNQl9VRxfH9zXf9NRkcAtrJyj9pMy4ZsWKxkxG9qxdM/RgCnMM+NO73
	 IxJm946epCrHpyV8b9VvRTO6VZZnGHEn933vY68CoLsxV3brEutfr1QkcYsTGYo4IM24A
	 MRf9uAFRSfj4izClaCeO7leW+fHVW+5V1D/NnMh7S+KddA1vWoqRzIoAHgQj5fFkAOwgZ
	 XEoq2G5QtFrDiYD+hokYuUGrpJUjfB2Rx61ITg799tycxRQSd0n4r0fG4z2UFbB8v/wQu
	 piQdW8gXMg3M6hM/9oYP6NcX6JNJD6F6IKYjnhlkMhZhdr87NenQv7If1V1nxmyAVcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=c06VpHi7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD1A606CBA3
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 17:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD1A606CBA3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=c06VpHi7
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55abbe80d3so1830766b.3
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:59:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797875947; cv=none;
        d=google.com; s=arc-20260327;
        b=M32k387pnEgX0RDsKJOoDo+W+zIRJsniyH5qpfho7Hs6SqcqDXJLYW/4hTUtQT6eyI
         rgAiz2cZC0OC21UkYamqS10+JfWxd2dnncSMJIsif/2u4HutruErAArAdp2rENBDPC8X
         9y0BTm64xGk8cV69BRSSjLQwhlrt3MGmGFax+oGWp3EwI5B0QeUR4GTehghvekT5pdRx
         h35mYpkNvjZkAvAVnVoGhfvkmsqZ02Eh/KvplSyG2Jce5N7Z9Muak+cL2gf7r+rvlUx9
         W1gKNc3H7qhcex5ionXWYWf5ddUi06NUGlnCR39J+XOekiJLuBv4eCvr6osAMj/Ib+0N
         Es9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        fh=euZxYhSg/cRa6/idIcRxgBeOfwxTc9hMN9nlNT6DKD8=;
        b=n5MBGiPMVKYhFdXei+0GXX4ur5WaPDe8sLOaJEzPj4RXuE9T74V/m7YvqfeDayaOqL
         qFYwcFIULN5yOZoiVMvaBxxWpPeoJ4tdjnwkliYBuXfMBUqI9M1flcDx1kNo3b3yvCb/
         y4y+/H+rcsTD1+TufgjntAWA6e3HfeB2iE202RvfG9pBuZRmV6YgCnVPZGlZjjwpDAMe
         53nsgGmgi9H6BS/SrlEhTCFvqd+Po364b1KYT23D8PTgLceS5bW9/FmX1QUi+hIz8gts
         rqD7I/iEqVuAoMPuUwZu8Tj3PIWaWbE72hyh7j8J5XKEMPsJ1suaN06F2Vxoj3PCNCyN
         Or2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797875947; x=1798480747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        b=c06VpHi7SKFAb2KfOQjU8xK7pl76dy+7pTunh5Y/PhpGFGue76bYrNW2xsmeIRYVLc
         AwDZkJvAE3SnreTJpgBBDJmgcf0BKuWndHvmxEivvBfJbOLqcJwamS3s0Kx1hDAEF2jl
         XBlClUX9uCeJ1q/8k52uB1BLEwfvTH/lKUW2jCJgpQrk4QpAN+F5or9X+rNfwB2GY8kw
         ZNHgUVOovsJkOgpVIx0f6S73BaDRFEpPaZmn6KnLdF5coRIDe1cLbQ7dU3Otk8p9NWJd
         yvQF1a42MD0Q3S+YUJoFP4NtG+hEIkdRRLrY5RMDmifFK1e+Kuy35Qymcjf6onwWHI8J
         nSxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875947; x=1798480747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4sbD/tA7tDhkAT/hU5MBDjn/X5Zpwq/ksx2aiT6OBY=;
        b=sBwTCsyNkPVvVnKKSzOqg0/7B4cVHf5wGaYMVsOtwbfedTPKm/jcDOijoE4DlYcKCR
         E82EbhswsKScjFKG/ai/832YYs6SgdNTnx8KqXxmx0JH94rNVSC/zAtcwkA5rUdLQXnP
         K/I7Pz64xOz9c3jHiH7CwWjZsJvNawXWp1EtVsidD9NIurypCfx8f3DFYtQZ3D/v4lue
         aAU0crCLev2jjJuOpHQfFzSxxFviDAbAKB2s62E8vdcOIPzG9Zakq262oi8rksrjQcsG
         iy7mQfUkqunC0lmO7MFqc1Z0POKCieTLZ+C+L2gln5XFHfVbYQTjG1lG+fyxPh4oA48n
         kFjA==
X-Forwarded-Encrypted: i=1; AL+hErEQ6X3vMySNY3YbSkGQ16uTSU+0RJMhj7bvP7xYICLMYilJPzDb9LlJG49EQ4M2wlFjupUd2ZdoQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgcGb76bfmPdgMiRsywZJXNO1nszt9EK+KkEajRosaZXjkAiJG
	hA/WMkUIrJM6fBvKV0/g6aII8lt7UNeKY6Y1V/lmVAUKZ+FN87u3mNOL0XcBcyUXtbp1PfmHOy7
	au2R8we++luUNo8snkZZlVw/X7SwJrBvlU1z6fm2bUQ==
X-Gm-Gg: AZFdTZfBOuhbFpduQHLj9YWJVF9Q8CL3X4rJeORt8kZj9Kyn+0Nz5EyGrBMfigi8X9h
	u4zkmfXLmlLrRlX2ZV5GtnXy7OXcoyr2EjNeN4V9tr2Ca6T1PfGiAm7sGBV0YYycEUaAzFz0WIu
	7yPMgWQ7NNo/Iq7xmgPmBdeJVVne1208gtpRuV5BRQtSqHCOeZJKWxMFevD0lz5Ygcr6xsD0han
	welh0Ua+J/gRJxumHMENSwe9dYqRJ5s6PhVnZyrmgX3g+l4vCSqiUJwDFDLDvEPq2iEpr4ikh1I
	T1HEDU+NtncEDRTGT2Tdv9Fl82O69AxFmGkZaLBG3Dqpm3G1ReS2aXsHu/le8eiNzKDMLZFJUaK
	AJbfP8F/CaXs9WbrW/iCuw51GMFSJDL0q7Phy3XnQKloL4XB7/YjeQ6bMm+fuv4LFkn/vdz/YJD
	/3UQoUxr841CIYtg==
X-Received: by 2002:a17:907:3e20:b0:c59:9709:f357 with SMTP id
 a640c23a62f3a-c599c1fe8a7mr420570366b.3.1797875946769; Mon, 21 Dec 2026
 09:59:06 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-1042-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-1042-sashal@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 21:58:50 +0400
X-Gm-Features: Aa3M54pZbGK-Xj8D0PZi3a4wB54-e167Y8LqdI0rynaDpHa_w0PSOGqr2qGB0hk
Message-ID: <CAKTNdwFvm8yJ5aP3e5Vek5ZSNFS1JQLCmWmGZNVrrvFrNJ-FvQ@mail.gmail.com>
Subject: Re: [PATCH AUTOSEL 7.3] power: supply: bq27xxx: add support for BQ28Z620
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, sre@kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 9:45=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> From: Alexey Charkov <alchark@flipper.net>
>
> [ Upstream commit 5d32ee3bff8bc943095d04e801e1b45f1c695753 ]
>
> Match the BQ28Z620 under its own chip ID so that code touching its
> relocated data flash can tell it apart from the BQ28Z610. Reuse the
> BQ28Z610 register map and properties, as the standard commands the
> driver reads are unchanged.
>
> Keep the 10 mW scaling of AveragePower() even though the BQ28Z620 TRM
> lists it in mW: readings on hardware match V * I only in 10 mW units.
>
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> Link: https://patch.msgid.link/20261002-bq28z620-v1-2-bdcc10d42519@flippe=
r.net
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>
> LLM Generated explanations, may be completely bogus:
>
> **Backport `5d32ee3bff8bc` to the checked-out v7.3.6 tree.** A gauge
> identified as `bq28z620` currently has no matching driver entry. The
> candidate supplies that entry and reuses the BQ28Z610 implementation
> already in this tree. A three-way application succeeded across all three
> files, and both affected driver objects compiled with Device Tree
> support enabled. [Verified v7.3.6
> patch](/tmp/bq28z620-review.kCpsu8Y9/bq28z620-v7.3.6.patch)

This patch is purely new device support, and nothing in 7.3 should
rely on this support being present, as far as I can tell. Doesn't
deserve backporting IMO, even though it's trivial.

Best regards,
Alexey
