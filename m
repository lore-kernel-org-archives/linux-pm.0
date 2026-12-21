Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848770;
	b=378FK8glko8Awt4/T+xNlB35Jz9p1hk6J5thBfojky071GgNmW2SljvTT+rGOYEvkiZI
	 DvhjvKItQYJAfu8kBewoK/eyv6RPSuDEmdgOdBQOqPV3duEhwsE1HMgB+190BEaK/jlAr
	 r3YDOQhJ4c955ZPdvzG2s+j9vzBSx4DpXjscAjZuNnN5/Jqrh+ERKYaHsobT2QeGbFi7/
	 3OcEyDVyf1ICji0VzgIrBEALt+fIoBAD4CaRRNEmV2dZrRTKj64pURuyMAWrvjzJNUxbT
	 2ba6K4VvTq7U3rrTThCm0fjRSRTArUgzklCX1P1BhMivBTjGG70v7G4nFViiy/oOOog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
	b=koHINz2Kt2XkT7jcEBh2FbnhXDoWpUCHGQHEDCXJ/QSx8IlrJKHv4N/Sotjl/IAFaUZw
	 ceY7mKpfoFpmv9XtLaVv4JpGTBQksCSmKigIF1w4w8t7r2IIF6I8i3D6AlVpXTQsxEyUp
	 0o71OECpEm7ohmoZB6Ay2OhCYxb0NvGBuJvNhq0j9pK3DG2h3B4K+At08k5fNAP/MGEel
	 Bu//ICPUueebzeq0kqwcCQUd30KBtdmKQ6ANQ0WIfo5AW8/0H6dK6lYSTRSt7oNxZKxrs
	 eCeP8iEh3fB3tnE3Wz8DQELrL7mWzzopAEGgVBVy35VZcpqx66P47CgIdrHx5bhuetg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bT/Ry0dV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DD2606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 10:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96DD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT/Ry0dV
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec860521d9so3440031f8f.3
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 02:26:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848768; cv=none;
        d=google.com; s=arc-20260327;
        b=ne9KQHNwOBel5IQSDUmLI3qIztW4cQxSbC9P58dHW6YNnfiHp1h0fRNZH8fs3+IT+f
         i66JQo1hz9Fg4xRBs5SAOQ5BgqzvsyyrPUytN6wFThr06l97gyK9IBkNnkBB3vNjg9Ig
         wdwRuQPWOKORzVBhlH5TyNkjg1WeZ/+deiTyWbjtElDIOJx9ZqtESrwWWsDKQnpSefE2
         YA/o2yYFzuvL4GM3Pd6EtWG64P88bqI7mJVN6qAF7gVs8T7aSYMGOQv/60P9ZlU+qNPx
         g3TL6vlYSs21HpKwWQwxL+L2rFEQ6h5k9kiUcUMbed90YrHXIYgpyb9kM8B3Icbx/BFr
         lIDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        fh=6FO/zWfVh9MrD0aRcSYlgxXxVOIWfFibWvKqMoFZvcQ=;
        b=P+scgB5SZJ3uj0vJk2Q6EYA87KwYXvgS4vALANYRfzm9JbPF3mHh1zYHKDTLVLw+Nq
         KBG2ofwgpOR3TQBPQqMJcQGWkCJk2kY7bhVRE5FwIOYNicONxW2BwrGBLC4O8tAaIIVX
         WX63TLl0vrX4MPyoy/9Tk+8H8P6AUnr/TvKyB4+r3qII0Jxr/qn8W0FgptDgEzIcStfu
         pL05FnuI5XlfTeY91jaYZnW32iJzQ46u4Lc22iPjYnZZETmj2tuJunvO52i645PwwNIa
         cF47il5q6l2S+akEZ10/4DaEtZqwae35CTZrXDRbxPQEL+Fo/COtz0lj2cxEJhLWJpng
         I5Aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848768; x=1798453568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        b=bT/Ry0dVnaKdS3CyQEdVts7Gov0R97REOyVh6u8qeodCCU7a8I7LWRzlJBH6VzMArd
         Wu0Hf1R6XNFoIe2UQJOwa2taha+AE9TU7qyv5jxtTnvxq6K8Oao2ibPcIeUErABCnuI+
         U/Mg33F7up6FG0QZifz2L6L56dlR5xBr+Sb4PwSEgnf9WVR7Yr7r5s8yhCpDOESPkqEG
         +iS8DW/tWIVlXERu2C6erY4hNCwgr38shL3/T91Od7yW3Dxf51Pt4mwjqdVKfG07dXdV
         ly16o3OKcEIvvp9aIJ8x8KDtE4P57aO/muxoq2dKcMdx8LCM67qo745maaDe5RKXMWYv
         EGRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848768; x=1798453568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        b=A8Y0q90FXucjCRHx0SLG99dQMZjv+hAByCFSFNARq2DLKCdPsr+rGnrgFHuj3bBMuo
         /rtOm8r94iZFw7rVqS5dFpnrKZR5pVVK1z/o9lM4sq3ojWnJEQmGx2yQViGSuFssFxX4
         LxQO3zq+UUxTJ2B64ijJ5BYZ9No4FOIfMRpjMaf+aVDuUvOM/ELXRQqiGTeOSzlxAqyb
         iYFtqBwMTHOxfJ7JmdQRK9ud3zvwsFNoxptS6v2RqjAADA9ILw8cONqDXdXMCcvZmRhX
         N8ALzG3USdUWtl9jzav/I7QyB6wu8QiB6Z63L9ZdeQr9HtegYmIdcUrJ9MO71Z+uxCgD
         qmkA==
X-Forwarded-Encrypted: i=1; AL+hErEkUA8FaltG074qjjc5VgGyu/pUHK3GTokNRSWll+j/XyRuBwGwKRCMj/zlWlZhE/Ym4j9AaV9Icg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHr1YrZ7rLtuDZKU7CFX9NYXkU3WRuPVXsQ8+VwsUJNf76e8//H
	RrYXVLXoaPGp/wcCIM2vdOj2BAy6gXQCxw0spvBlmvM5kurtGMbCMvfCFYP+RNWxZnrmdQQrs4R
	ckL5Dx5OHw2e154cyTMlzYfrNZY4DUME=
X-Gm-Gg: AZFdTZdDdjrN1leli8xHyJtKMwDQHhf1uTPvyZT5MxsfjwM6rXbT7bcDw9t0IAAfAhf
	y0aIOBcYOOwDyZSNe3J4R61X5l2TTyzDn5PrWX4bbw4m3M4EfnOzMO2+KiA8ZMkwxSTKu5fxwxY
	OZBpnksGmGo/vBZ8a3MvPWx4VY99U3mCA88Qycby65Ky//SUJrx3PZ/Q/6kBN/QdcZtps4N6ILh
	GnFWO81IAvfKf2K1JvPQuIkAFAmNThYHQtbKfURdUnu/QmzKOebm0Ar1/aArCSQ/VJr+/bEzsFr
	F9gsx0m8K8F3Uq5pkCWPmsY8Q9qsg4MciN8/V74iu/WyQNN8zvexo1Es+jLB4ucemsYRhqPaCoD
	JMj1iNE1gQERasuk/eHP5EqdrLSDsYgvs64CTMxADUevrcQMqH/+QrdYzs+VBCOvmet7rSpF4Uy
	IJ9X74mcR4qEFCxRGqMYUVCaUe6umCf86tImyCHVuNQ6vMVS4MgD7Ep1Y3RInYcR036QETlugmi
	i4KmqQj42PZDS8MqCZVQVw1umdCj3k6/DWa
X-Received: by 2002:a05:6000:2285:b0:4ef:da21:c0fe with SMTP id
 ffacd0b85a97d-4efda21ca4emr3271963f8f.13.1797848767709; Mon, 21 Dec 2026
 02:26:07 -0800 (PST)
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
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 21 Dec 2026 17:25:56 +0700
X-Gm-Features: Aa3M54rTTUpQRDZC--ftzz_YbWsqWsRAxqcFve-FwwcSSp9PlChnPv-3SniuwC4
Message-ID: <CAKEwX=PH5zL_xVdgUtBZx2N2bbNCvtMv+yhxy9xvtEm-4f9RVQ@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 1:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.com>=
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

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
