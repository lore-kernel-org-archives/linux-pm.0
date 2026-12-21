Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848040;
	b=4jffaGPAEVtsxSlHCoU0x3bbVAMQzie3KYH2ei6guIr/lzlfVUpALuoHO55lM2lbriNs
	 ObzRHeLHqaV6duFgxhleO3+RWK7AgTnGW+hjicwH9XUux0kFCWrE8TgiQLPw4WlJ5YhmY
	 OYzrQGe5poMRcuXeFYACqJrTP5UniFgryK3f0F0/BlburMX47GglwSRyRDjY0V52g+6Ht
	 xU1L6lkFzMgMQe16CNfjIAcTdoN1pVvhWz9vPci9eUnR2DJyHmnv072UfhNyyB5XShrb0
	 M/AOgHp3fHerhgKrHZj9xM0mFiqZgSOe92MNYS5zYNoqMW0xYD5h/9SBXtPuIq6TfmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
	b=k10IEPXfCJHw0Xlk6WLTiH3lLp3IGU6tgRBA67RkjvGrTD3EBreT47vlldJmFudPxWDW
	 GJ4A/ZBPkjTAvKx7PyN/k1RQaTykQ7Vzi0xKng5wvZYWJbziIeS0UwOwGGXt8+z4yJexP
	 tKYrM4cLj8Eog05FYpT37VNPRNFA/bYTpQXmoCwMvIW/IvlttOIeP6aXANjUpuGIdVLXl
	 1WEsv0WwLhCEm4jMGKXfJ5om6qxGoHg0nuZuYu8zMMnsTMbzvFX8xvrJ0UTrNMrOaBDaL
	 YMiF4JYXkEI73uF8BbVirAA68qo7AnBfIuE7t96y+jYmWVJ7iEagxHbDSu0DpPlJASA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fCy1/suw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A536C606A338
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 10:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A536C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCy1/suw
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so2414514e87.2
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 02:13:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848038; cv=none;
        d=google.com; s=arc-20260327;
        b=YYKtz71dUsYxXTtBYlU6Ri6k5CEo2JPv51Qu4h54lLJkC+UVtG4c/haaZnQNgD7+/+
         DJvEhQtLS1v7SJUCrXBFM3/Rwo6RF/0t/5qjEpLDzUO1m2+l3WwMjXf9XElJQHAAbFpq
         D6UJhN44EO8uD4xLf5A+UqqJsOxSMeAM3xErmT9Lf/RamcQ0hd3EJEIexeNp4TAs3KCg
         KXdoZ7nSbTUN/WtoS6+hfC9f1d3aKj2mw8cJynu69iiHhWFD0/LUeMD5biZAaj//H+YX
         Vet8AelTJKtVEvbpxeUj4PJ0lBLgpZGxBDX4rtPFxYGmfn55LKgUaSWdHqktTxVV/RdT
         0R1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        fh=VvXyvvQI5PgUelOoC3eUa5r9uN7b49QgEXBM7XmZN0U=;
        b=glY1f4OpYohx9zfXSJLa6/DR9UxemLVerWML+ttlpnImYdMfPLmFA44wpIHvRaQulh
         lZOC/WGnsEfCKpgVwwOh+RLYtdkphBJIVpmB/uFKXfcgkAMqV1O7ShlxNV7VRky5dAMC
         F98u+9Ogl+jPZXfg/woCL00qJKWPoUuDRPCOxfD0YoL/JYua49eVFgMZgVSi9e+R2Qhr
         Im3dW6zIgr7R6FSa8QJ1XNo6M+kCkwNcybQYuSYzr8pWnXkmhOfFB1RkiNGKjGlXACBm
         ejfSFyXY4pNL9Fa6HrGLd6iSnGgQDgstuZbeWmbdGJiBsTQyH02Ll5WnUGlZFrZNqPra
         7tXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848038; x=1798452838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        b=fCy1/suwQiUWJhZ7fEWuBfdDB0/emgTrY/TZR5bx0ciM+nHmRQQT0DfStjkME8Pdo6
         BRfr30oYF9Wqwb4OaGDZ2xwBSNxvF714TykCdmMk2qZUc+kzZ6ChD3s+kPkstVUEFwZY
         DLZnrvUguB5mEvpuYGfMwCinsNTWAC6DULSXKoVGdBeyeEz9qPaHTC6TVRm4rhCAscgM
         L5CaKclhJRGjEviJdn63lcStFcUI0zPrtYXmTqtfkQKC2FgkxD9bN4P4yMMqiwcnYj6X
         rMB/gBXSU/2yo+jHdZTbNC+7cI5i9ww94I2FqFyp0P58YyeQ75voZf5vCgvjJF7iy3H5
         CnWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848038; x=1798452838;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        b=Ygb5r0mhR0mE6G41LmAVjgp+kHNVSsKV+DpAvroPSNlwVZLUNlE8Cn4Zv5bKfUbXsF
         WCsNHmL/CleP9JqSHcU6qgUCx6NDmRRJGvHrLTlB+k6IQ5JkMfJVsVs39UiWdLFrqgun
         hKkOzP2LEVZs8n5SdQNhIayh39zz8KLO8NNY0g7Q1HWi23m1H1Toe/I+MXtywfjwMBvb
         JHo0HDPT2v8pHKyIcvGu3xbzq5rl/4/RzXzHCqyVPFqzDHSURGuVXd+kmQlaLXNAGmpy
         1xm7p+FxlUSWsTgkqfoc6ngUdumVUafHUigm8nQIzMGemEL3KLO1odXFt5ab5RSgjogh
         66Bw==
X-Forwarded-Encrypted: i=1; AL+hErHKf4MlfBIy408qwPNAOSQ+qmin6heBNZA0YKpZfnwY1CXqKvjchjJwrw5QZsVdVnYWLjXP0+5NeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGV2Q+hHfvmYIfqBastFBPXdOLE44twG5iDqKyQFJS9tl4lon0Y
	xQmbkrz4iJTuFpH8+zbboaMOg5ZUNNw+z5Vuv9uSY57PxvAsUQVemsnTxb0rlUIqhwfr+NR8iQn
	I9SGda/g/c3wQog7x/M672m1tqghl1x8=
X-Gm-Gg: AZFdTZceGPcHHQKuOHToKM/PXUEzD14GVBsI1xO8FMSTWTWd63+fV4sL5RfzMtWQAsf
	p2ehaTFgf/tFL4QOI0JZ5v9Y85QBNR/8Aey3x539EWnfOMGdtlW6+eL93WqdSvH33yNXBW0ywEc
	OzjI/VKZfAgTe4boP+OeV2SLUZ8RTYjgbZZBx81W+2nx9BKIhEoQcOKYtbgu+BNEh9pKYkXmk87
	YkxdJ0svShNA4BixsGLJICQ2YEDaPGPl69FimbVb+O/P2koa0hr1EbE33BvcShzSVBekkT+l5Kb
	9U/tYOeUqyscDkHIoid171+zhtgiuZr9m87Kzv8WDYUb7pKNceaIbwicXVYXouHl/Z9JnH0lNgc
	4XID2hOVrSbKFeL/q+WnPgQCnfJMixTFWUcc8t77Nb1BL+zOqB1OIyVzlPp36Xt5DrMU2JJdAoM
	SPw4euAkLU0b0=
X-Received: by 2002:a05:6512:10d6:b0:5c3:a38e:cb0d with SMTP id
 2adb3069b0e04-5c580a69143mr1355580e87.58.1797848037504; Mon, 21 Dec 2026
 02:13:57 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com> <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
In-Reply-To: <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
From: Jianyue Wu <wujianyue000@gmail.com>
Date: Mon, 21 Dec 2026 18:13:43 +0800
X-Gm-Features: Aa3M54o0MeIakhULIyWP-XjzbPMGcrAwqv3ZgMe_NNp__cwLWLxPqOVi8qo1AMY
Message-ID: <CAJxJ_jjNJGObJnVLMwy5rzvXrMdT11YW8cUZYKb9T9gM66OpWA@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 6:49=E2=80=AFAM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Sun, Dec 20, 2026 at 2:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.co=
m> wrote:
> >
> > Attempting to hibernate a system with an active swapfile on a network
> > filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> > dereference.
> >
> > Network-backed swapfiles have no underlying block device, so
> > claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> > __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> > SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> > kernel, automatic hibernation crashes in find_first_swap() and
> > SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> > the NFS swapfile precedes a valid block swap device:
> >
> >   BUG: kernel NULL pointer dereference, address: 0000000000000034
> >   RIP: 0010:find_first_swap+0x64/0x80
> >
> >   BUG: kernel NULL pointer dereference, address: 0000000000000034
> >   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
> >
> > Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helper=
s.
> > Regular swapfiles on block-backed filesystems remain eligible because
> > their sis->bdev is non-NULL.
> >
> > Verified with an in-kernel loopback NFSv4 swapfile:
> > - NFS swapfile only: automatic test_resume returns -ENODEV without oops=
.
> > - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
> >   /dev/vda, and automatic test_resume skips the NFS swapfile and comple=
tes
> >   snapshot write and restore on /dev/vda.
> >
> > Fixes: 21bd900572f3 ("mm: split swap_type_of")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> > ---
>
> Reviewed-by: Barry Song <baohua@kernel.org>
>
> I'm also curious what would happen if the hibernation device were
> zram, which is a block device but not persistent storage.

Hello Barry,

Thanks for the comments.

claim_swapfile() sets a non-NULL sis->bdev for zram, so it does not
trigger this NULL pointer dereference.

However, hibernation does not check whether a block device is persistent.
If hibernation selects zram as the target device, it writes the image
into RAM. Even with a zram backing device, zram_write_page() stores new
writes in RAM and the slot table is lost on power off. The write can fail
under memory pressure, or finish and lose the image after power off. This
is existing behavior before this patch.

The block layer has no flag for non-persistent devices. We cannot reuse
BLK_FEAT_SYNCHRONOUS because persistent pmem and btt devices also set it.
Can we add a new BLK_FEAT_NON_PERSISTENT flag in a separate follow-up?
zram, brd, and null_blk can set it so hibernation does not pick them as
the image target. Hibernation can then use another persistent swap device
if one exists, or fail cleanly instead of losing the image.

Thanks,
Jianyue
