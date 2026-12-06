Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796563265;
	b=2Nf9Ae3Q9xuZZaWEsY1nygoBQhYyEVILsD9Wb3CmkYc/FB3qmiH47PkdRvJag7F8jgF1
	 KNT7B23DfJ6BMJqbUQSc9M0D2hu6gzkwsvmLQ0TMJp3XswHiE2FAltPvtN8/hO+yXeXb9
	 j5aDKJSizhIbgk1nU0MAnOK5n9OgYj0KNCZRNSLSj8SL11gDf1ooEO98agkzR5MYf9D8U
	 Ljczbw9N+1Nw1Ndr0fXLV8Qhc1kVqdXDhYHr9bgfflAeh7QRv1tIZkR5258b3CUDUjqlk
	 T+8ieP3AECcSKWNl80Tp+j/+kY/JnjsK3H5EDa49UriBTKU7bXMeX8Ti2au6mCzL5+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=SBcCfxS9SN8jURUMlDRkd84hVXa9/riC2j78OVYJXIo=;
	b=TPQeSCOOm85V/v9wRStL1tuaZxsGO0d+REeeGgfaZ6W79AwQ4I3MVl31cgz5oInXSpIu
	 pyvymxJ90TETQ+mtb1PKd57mzcnId8fFoFGvB00GSAvBhH+Qx3N0nAXN2kYsmYMWDh4Cr
	 kT2++9Zf1LCdhEIkYFvMc5jhTReIAu3nkpitdDwb60hz6Z7VYoTk/62u4OLUfNmnqy1VN
	 z2qNiyM6Z1XS/8RBz4Yml7j2eAurYW/jpMOf3RoFtxYtIFRJQCwAW40kdSnSGKhCrkkul
	 f0vxtvGjVuEyxV+5CdeXFEQuEfrgKa00PuM53fwz4zrG/YY6v172eXQKe1UwRtwlPkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgWysN6O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61756606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 13:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61756606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgWysN6O
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so5963e0c.1
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 05:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563264; cv=none;
        d=google.com; s=arc-20260327;
        b=o6HEyck9P2piHypd0U9ZoCew1XaRAiu5BTT579i7IVE5moTjLuf+fcSL8WG6cwqSOu
         0tW6kJSjOLCYMpFgjNiDemSn4t4Y10CNykdp9JpcPFHjJAUAQmY2+C4mBtAxQd8l0wZn
         X7gSvqceHMrJu7/gEfUuBcK4AH6BQMnT0x5kjZl6fH7FVKQfj1A3w3l6oUd8i3y/c0fy
         8NX74+GeX4k2GTfSCwbsSlMB/rpAF6AddC7eRtbBiz84rS/FQYpX+8ns+2i2kU7dzxmp
         CEvks+ipIMVL5Wg95y3p2FAG/bOnRebDfmSlDmFDNwYhC08618flo2qISxAM3mueHbzG
         yQ7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=SBcCfxS9SN8jURUMlDRkd84hVXa9/riC2j78OVYJXIo=;
        fh=sJN9l9n+TiS+jgDqQ5PU+oO88+Hnxwj4uwQzcptelgc=;
        b=GEw9u2tcDtGDoQOW1IAjeeE20ys2lj89iLJgVBg/2QSfWYbZmphAzkECJq+KozdqT3
         sSZhRCfPIZvZAN9tnEZgMTsIIIELNSTiwi2cOYdiHN02MRwvbSAVdJi0Q+9+8LfXjwAL
         9SEDHUYmiMvQ7VySwClMEyq2hHk1t4yFJZnxt741RZn5EHG3mgkSIYKhFt8bydI0+zM3
         osdaTDRZG+0fWVPb/hloX6PUJpyH6ACPu9iJIJ2jk287Eqt0f5Dj8KcrB8mH2pB+TOYQ
         2SAbOrKKOj3ai2pJD/7XQfQF1woArjRF1avSnG6Y82E/ufFokmarmuqVdjw9Nqzab92r
         egjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563264; x=1797168064; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBcCfxS9SN8jURUMlDRkd84hVXa9/riC2j78OVYJXIo=;
        b=bgWysN6OX2NIA8eH2xNGh3fQOm46/izNJHWjWPU4Eem1o3SGRo3SGGW1WW8M1pyijn
         mOQDSvo2oIPK0O7ShYsWu7NOZaKkNe2xHRdi1USeOCh29rw9H4q4V/WlPsvATdmdZcDZ
         RnKTFtTgZLt9NVNefSzNJ6kQ/e5doUW3+ykp9JiJwripY1MOdqpiIoTlrn5EhE+rlARn
         QjnAveNi6woUFJJxnTvw8BIj4EKaoq2y+UStkBgKkC6QSJBokqysEj/PRQEj5GG+DsxH
         8eTu1jAOpFad/aHLk4MaGEGquiF9TBE0u+5xA4KQ3ajE1VZ0vamQyR4+2x0MzSW3LOSm
         9FKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563264; x=1797168064;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SBcCfxS9SN8jURUMlDRkd84hVXa9/riC2j78OVYJXIo=;
        b=ywQ1J9QIczR7mZaZzYNqUt97iquPiNZyDGTubWFYdS93EcFb5EGO1QsqWQ7v4v2vcX
         +K4rqEoZWzQt9aLi++KByypu9jYbPdGwBMEOXHZhgevspjPJySg8Bl7WwHXuLokvpXZD
         8/rLMkGUv5AupjMUSuTs6PslCC65zRuFQn7FqV+fqiBiMEOmaM+3eko5F50QOqAli9mK
         oPd0BnIZX/GwbrK+nBWQy2cjc0XUAgGtl5wEBx40wA6xZDzmxrveAblL1YYlKotWry2t
         9U6fL5tcK15587pStGrYeDWiIIf7mJEXNl/Qomi/5BHy8RnW+lhp4DG57fe/IBqNLSiD
         vV0w==
X-Gm-Message-State: AB4q+uFnWzB1x7zadGfuH6PVCtU9h2xDF0cfY63/nGp9CgJoL9r1xX0W
	VBiQdPn2SQb0mVHjxa9bzyoKtMLV2HVQzDrtauaYj9K4w5y25OFDTM3Zry3d6LUVaPFLpPdMB3Q
	BxXKKW1lOwh5Nvs8PxPMJl6WQ7WuxzE7AAUUVAWw=
X-Gm-Gg: AZFdTZeu4ADYcm0TQwuE9dfD0F4GxIDgTsW3eXmrAe+HErxniQtYvZ0+ywjbRTGCPoo
	uMKkVOCneUMesDJu8sk0Ri43zwNqVQ5EYdGEowI9fZYOd5pBT7PSq3u6MspnnsqBd6YK74vAlNe
	/Iq1Jg0d4bqrSULPZ1A3RyDXYZgTzuzyz7YKfhDHkYEEBbie6leCN3l74nv34vqc9xSjJN1lnk3
	XavJZ9NnYHi0rv86jnr+x6oI8cK8tOqMewCdD0O1SoboHQPyXXxF3LVYwLzLWSCXCrlFaZfyXIR
	KGMQbmeWoMMVRaJOiLhFM1tktDPxAmXX9EMqvmwO752o0fJYSwGz3qCu74gpKOZ5QXzQJM6+xg+
	kAJfdQjun7MFb3fjk93rzS8Gjmc0Vh7OV4bTjtA==
X-Received: by 2002:a05:6122:6e09:b0:5ea:9218:eac1 with SMTP id
 71dfb90a1353d-5f01d0eb986mr6238035e0c.20.1796563264317; Sun, 06 Dec 2026
 05:21:04 -0800 (PST)
Received: from 292824132082 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 05:21:03 -0800
From: Anggara Putra <anggaraputra87.ap@gmail.com>
In-Reply-To: <CALo22m2iYci=gT-f6FcitM5T8OBTLfoWJhPdUe=2SyLNPxU5RQ@mail.gmail.com>
References: <CALo22m2iYci=gT-f6FcitM5T8OBTLfoWJhPdUe=2SyLNPxU5RQ@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 05:21:03 -0800
X-Gm-Features: Aa3M54o15Bqmj1FTxdA159qJy9TtFcRd3oxVjyp47SVm2nxQfwUrWpYkjU1sflU
Message-ID: <CALo22m32sc656u-bjJNvavw1QaPNY_=v-BRS27PB1QnwF_f+8Q@mail.gmail.com>
Subject: [PATCH RESEND] cpuidle: Allow a terminator after a full-length state name
To: linux-pm@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Armada XP, "MV CPU DEEP IDLE" fills all 16 bytes of the idle
state name. The description follows it in struct cpuidle_state,
and the sysfs name attribute formats the name with %s.

Give the name room for its own terminating NUL so that the
attribute prints only the state name.

OpenAI Codex assisted with the patch, commit message, and local tests
using the public KSPP compiler diagnostics.

Fixes: b858fbc19197 ("cpuidle: mvebu: Add initial CPU idle support for
Armada 370/XP SoC")
Link: https://github.com/KSPP/linux/issues/375
Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
---
The mvebu-v7 driver and cpuidle sysfs object built for ARM.
In the rebuilt Armada XP driver object, the 16-byte state name
and its terminating NUL precede the separate description.
The idle-state attribute was not read on Armada XP hardware.

 include/linux/cpuidle.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/cpuidle.h b/include/linux/cpuidle.h
index a248534..a0f0fea 100644
--- a/include/linux/cpuidle.h
+++ b/include/linux/cpuidle.h
@@ -47,7 +47,7 @@ struct cpuidle_state_usage {
 };

 struct cpuidle_state {
-	char		name[CPUIDLE_NAME_LEN];
+	char		name[CPUIDLE_NAME_LEN + 1];
 	char		desc[CPUIDLE_DESC_LEN];

 	s64		exit_latency_ns;
