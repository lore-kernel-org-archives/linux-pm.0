Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806941;
	b=oJMcQn4Z7OO1HXYeVZw1lX+jv5EbHqNhg7B4ZqiYThmI333UVQvvWv6TfjHltUufg0rz
	 evCKSglycZ4wynDD5RxqHqyaqHLlostmRX8qLyU3KQIzwaR5P81qv0ILC2mG6E9ybmQsZ
	 ulQdXUhWya0BZtUdmDwfhfB1Op3SgU7fSDViE51jTKexPMZbQKHl2rvlE4LUSv3RFxL7N
	 jjTvEtbflWflbs3cvE2xGIfXUlLbqtltGs32+D1IkRrlF/hFzDBedA5mbg5qKGRJUb85T
	 umQpus6RTBsQ9DrHHKYs7CdV4XDUO6U3i+J8mucHprYEHIano6Pgr5tQOhXZtj3STFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806941;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hHwMacgKJVjeNesVJ5bjOyktIWUDOnX/2fP+h9e7CMg=;
	b=C0cNmiw9+2edBuRtBGgOHJOi5GZPDtD5r6mZ7u109gTCMZlzbODcsUeWjH6tebQ2g7n3
	 eSathJtD7OEJdCMtbCN8xs8nsZv35TqP0WWJLxsawBMuJcPH3Rf2kuO/OZFcoDZHfDyiM
	 VqTGW6mdqMxftbYjgAS2izUCfYDg9nFlOAeqOeFmr+e6651lFiE8cGa1Bh7yhngeyUIyB
	 EXqy0gSh2gm2qbh/wLSjNL85Ue6c0fGBIMl08SQi9kvHwksWck4nebWenARFfccaUj7ZB
	 jE0xSJvHgVWnz4tu/5LDI1APhaz6l2TNHC+iceKxMLDQxOhjdGWyMB/bWTqcdkec5nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1MpFD94;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6655C606A332
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 22:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1MpFD94
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24BEB1F00AE7
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 22:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797806941;
	bh=hHwMacgKJVjeNesVJ5bjOyktIWUDOnX/2fP+h9e7CMg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=j1MpFD948CR+89UXw4GtUBoLFGedxsCN27/8HOt/BQUaHWwBBBPvNcQrjZaWkUxtJ
	 5r9zeN3WqA6CbhDraIVesGTNOkb17UjkrJghmAo7nXSzN6TW/snbxdqKDkoa9+hMl6
	 e4kzZYvMmPDWlLMxDLE+7EHKnrjXjiffTgQyBoKbKWz6uOMSHK4vIgpjrJIVuPwm9V
	 uxM2vHKPOtpPUFYe8XKDF3agZapUiL1nc/qP0MYf/j1s99zwqhYjtm6ZtHJQJ1tpnI
	 6GDbnKEcfixGrs5L+4STkppqhRHrSFuqTPfIGK9VdPLYvVZ9R0QdpZ96ub/UyAGsLp
	 wgDF+jUuXpRbA==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95275a6db79so125565185a.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 14:49:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErElGIpxPvOEaCXVwCcuzIx5LdhAgz6rinezIlCaMs2qpR/AS7vlLOwAwl0/xGdiHVjqtrKjMv8XOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGA/WlEMZa2MygS3aSxURka4kArSuCJ9uZgTqvitGXGFkSYfYTe
	3VhOnpQk0fZA67GMa71tlLyq3ndmldk5IeaGYFcqFNtm99BMO6jdBG8SIFHfnbKpal+26sjtRzN
	upNW9VmzEIvt5SeRsloXzUYflfhHiSog=
X-Received: by 2002:a05:620a:2a09:b0:93e:6c4f:bdf1 with SMTP id
 af79cd13be357-951dc72b435mr1032530985a.17.1797806940401; Sun, 20 Dec 2026
 14:49:00 -0800 (PST)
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
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 06:48:48 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
X-Gm-Features: Aa3M54q6TuXw9dKnLW5eRhRPjznLdQ7LS30hVfB_1xivtdwgr_7rzrz8axFWQ20
Message-ID: <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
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

Reviewed-by: Barry Song <baohua@kernel.org>

I'm also curious what would happen if the hibernation device were
zram, which is a block device but not persistent storage.
