Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797792012;
	b=TjsHoXEHK47r5oZqRlj27EaPYk7Cj8ySy5uAEpmnlC7mkN/S7TmRIMWLAc0eKupDBwyO
	 LV80UTy0mXetdznMHCGwmfSLix7WXbfYIlN7TIFZX9nHnzViA/WHvwE4nvUsMl7nqaSaA
	 E/PNwt9YgvLs/Ez9UMOvgR07HFs0E9ICBtJKYsQQA5azKYTP6h4j41AtP7g94pRsQcT8E
	 U/DtPYbcV72j2DYZ7kpSFricSH5cR3q9smwbi5Nwv8TCvWT5ws8CrfIWVuiHAruyj623R
	 4J4BV6aFSpgYDjB3OKs365gLtkJ9vymdbrYMO6thbvUqlItei3XYxGSeNZ8igMMWVsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
	b=BCm2ZxZWrH1smGLWovNNlkE6nTuKFqX+A55XzVhzrUkiQbIg9QIQPJKebOQDvFVbfg8G
	 NoMDLU+dQfL9iWMSxuCpiLD3NAGc+Z4ab64vj0S1ymEoh0ynPS3MqFLGwKmQT5zVW9X9P
	 Esn/XHQXPHqjdc5Yd4iDvTMLLdTBbkx01pYBn55SSyOj71C5TTwspTf48O8jfk4vgUDZJ
	 JcNY0BtXFfjNtglC3No8GLbTERtnlcRZbI45V+c8vMR5Hzf23weZB3YkbE8Q8nvwK4EwP
	 JLDmdybDVJO5l/nPLhUT86VkIZIjjZzaZndsv7aDIyzi1IyWbTqQ/3+ENMgLh90QdDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjdzK2FC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CF3606A332
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 18:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CF3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjdzK2FC
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so1103257e0c.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 10:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797792010; cv=none;
        d=google.com; s=arc-20260327;
        b=B+xSScJfOGzgcxfwMwS8S1XpBfMXp4BC5pIzF5UquS5T5oIZ5bYPeO0EDW1R8MGuf5
         UaZDaavORmzdHbCxNPL4/FHPCge+GfxroIKfHst1IbhyA0sN0D8YAlPTpnVoakFhs3I2
         QL8XoIwgs9Pra5JewRvF0JxFWXbRK2a1iZRXBfJMozLlim2ARnz2V4x58fen7YIjbdLt
         wfAiD0rENp1Q6+F7qnqCj3+NBZAOcZEA4eXTgVApdZR2ipLhKflst5c5uG4hmokeKT8J
         rOHv2mYUrqyX9VZ/9kpZS1Qxj01GGd+l5zySp8pa7iXdje0mNucXszKVomcJIT+si3ds
         nvfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        fh=87ods+BpP0DQqRzTcAQ4aaJhXLtMvEucG/IWWYezgH8=;
        b=iwq/up4SCz2P3CVtaYrbvBiEhCA4RnjKoDBEra4CFdbzfNhkBI5ZWv211CXafGVXC7
         tbPowML45APIyJg1EA9gmtcO2yQJBNxH/QukvprztN05aOARhIbzGz2vX6mGyLoE5xt6
         yarpyRvg+2l12rIDlW7r5/zTo+E/XN5qcdbpazL81mUITrMLGO8VzoctiTaX3tWWPIKv
         5HQotPmKZeHhf17eLknTKPH2LBfr6mZNfR89x9a+42Wbw1ReDJCT9prwWIexu3H7CP2H
         a+3c33NdEm03Pf/OHnmps0d/VwOXmQzjdoj66yjeEkoojTlUoN9cjKJF76+kwb0UlfMq
         YTfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792010; x=1798396810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        b=KjdzK2FCXV6CYnIjZZJ5BlA1pimz43E8GyedqbzAgCoMQdV5pTO3QDFDLbVof8ZqwN
         3M/ztavkGqPCSDpmm9fygRsQ3XPh0dZ/GkrjuAOsM1JQvx9YtMFIrJEixi9Jl+E7DsPV
         WKzncv14Uux/dCkEDWZLO46rhrFOHgVMzWq6mGcBopX5pWmmUaBNfrXKorbovOfcCFY+
         GdPN+gNyFxCCPxEqIL27wWT4onVBfKL7M/Z4C1J7lAQHjqrjx91nxAvMUz1OOnTF8vBk
         HGMT7y8ffyrGWmLjhhaex+kspegi6BsNvKWQOttZIiu8GIc0V07eJY908IX1zosb4s2D
         u4/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792010; x=1798396810;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        b=VEX/UdSxYG312RH/T0h/NoCkFR2DmfCap1Sc2egeAbnnyAnTuojXTersej4S6rviQs
         e4GwDXoJfERr1QaJvpyryVQhZ7fH8UgrQHYXE1TgQ8iUKco3gxV9N0DY8sEOB56IbAKw
         ZfL7NCUC2N6SsqPJGEWZt9GFNP1ZhN2Ai8ezR0Md5I6M6Prlg68J8oetdl+Ums6nzumS
         jX+2dnebW8pLmyl3hdvgy8E2Tde0b06nlCSrvSA+AF7UMMLD6y41Aqos2tFYVevtokOh
         6gt+6AG6esaKVoT6rbfqhEDcIf0409OpMZk+JZJFtUhosbqFA3reiN7ngVorUNk6mBt7
         qiow==
X-Forwarded-Encrypted: i=1; AL+hErGvBKtom3dA/gV1rtfaYGqBvB4s6fdEJT1oupR/++VvpmNg9yn9aNE99/5iXAdWG7hB4ExASqSESQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF1033SW/vre9kqkl449U5oBtau/YSk97H3Zeugn7ylqkctpVsv
	s/mIlXrmfy++gEy4akPX7GNFZ/+EtA4EQTja2hpue7+hjRMdeuNx4v6MgZ7SZf6aoYfMML63Na7
	CoeILf6oDwQlcyBQdAAItyHlZkcLC6Bs=
X-Gm-Gg: AZFdTZc8sK2icQ4iM6lmYu31uz3hTx2knZaYMViOUyoaOpid4g/nhpV3tTSHmAdgbdW
	htcHIY2LiYBifdbVJHiEj/RTQr/+R5C5RWf+FhyC6CDuJ3vSBpjfal6Q/QpCIAy975OoXqMXk+T
	5KydOpCm37Clw61BwBaWsaNndwce5bqi5Xgw5aItcXC3q0pXDQ9DWfM9Cxpo6EhrgPq9U599gXR
	d+PkI+Pf97Oe1GiZi7ZrzGdphrWu64DPPcsB3AGzniX7rLuaauwWaHG/K+PKNLp0DyCt6JlMjQ3
	V2Vz59yV4b8Za184cJ4o+RmF0HIWaT29mYAKH1fj1/3qEoYnY/oYM2zhu/wdYYRSj0cmBC0aLb1
	zVlq3H/Ym2LRZ4sxCiGE7lb/MEFanawci6OSI2iB/sLWgYsMJ7SQHAV5CNddWPRBm8ywyL2xtSO
	LGbwXujruZ4MJ6xQ==
X-Received: by 2002:a05:6122:2893:b0:5f1:cb48:3f54 with SMTP id
 71dfb90a1353d-5f1d9f08318mr1268736e0c.16.1797792010595; Sun, 20 Dec 2026
 10:40:10 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com>
In-Reply-To: <20261220064108.9457-1-wujianyue000@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 02:39:33 +0800
X-Gm-Features: Aa3M54pvu4cqoWwEshn7kDkt0Zbswillgtgf-wGcl_Q-rM989vw9nIiVxpLOy5I
Message-ID: <CAMgjq7C+5F+GOk238r8gOpPaUJ_xqSGFYzZsAd058iEvNQd_og@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 2:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.com>=
 wrote:
>
> Attempting to hibernate a system with an active swapfile on a network
> filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> dereference.
>
> Network-backed swapfiles have no underlying block device, so
> claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> kernel, automatic hibernation crashes in find_first_swap() and
> SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> the NFS swapfile precedes a valid block swap device:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:find_first_swap+0x64/0x80
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
>
> Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helpers.
> Regular swapfiles on block-backed filesystems remain eligible because
> their sis->bdev is non-NULL.
>
> Verified with an in-kernel loopback NFSv4 swapfile:
> - NFS swapfile only: automatic test_resume returns -ENODEV without oops.
> - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
>   /dev/vda, and automatic test_resume skips the NFS swapfile and complete=
s
>   snapshot write and restore on /dev/vda.
>
> Fixes: 21bd900572f3 ("mm: split swap_type_of")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> ---
>  mm/swapfile.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 697ee88f7010..b3dfe68d81f7 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -2308,7 +2308,7 @@ static int __find_hibernation_swap_type(dev_t devic=
e, sector_t offset)
>         for (type =3D 0; type < nr_swapfiles; type++) {
>                 struct swap_info_struct *sis =3D swap_info[type];
>
> -               if (!(sis->flags & SWP_WRITEOK))
> +               if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
>                         continue;
>
>                 if (device =3D=3D sis->bdev->bd_dev) {
> @@ -2495,7 +2495,7 @@ int find_first_swap(dev_t *device)
>         for (type =3D 0; type < nr_swapfiles; type++) {
>                 struct swap_info_struct *sis =3D swap_info[type];
>
> -               if (!(sis->flags & SWP_WRITEOK))
> +               if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
>                         continue;
>                 *device =3D sis->bdev->bd_dev;
>                 spin_unlock(&swap_lock);
> --
> 2.43.0

Looks good, thanks!

Acked-by: Kairui Song <kasong@tencent.com>
