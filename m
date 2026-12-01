Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200452;
	b=xDqm+aZpOTusE5dFnfPkdu0so5vxk56bjhAXDko1dHYqlBOhHpwd/aaD88cAay7xtvT8
	 BF2V93CkPtlxulkiMMo/veb+0fKvzemQNjjyFvT7yOu8BGDBbK+FvWskx4+qSFWKOsq2N
	 fgQckjhrBaM6AWU2JQVY/CAx1/bG9QY0M/5+2U2TyadMxsxiMLcBAH+EuE6uO0MBTTU5O
	 QVfKKcvxwv1cQi9JJrxqnZT5Wf56ryuaY9SHyME0/ZmrLPW36jpd9GBi3TaS6Yvf3TV9f
	 0ChFL9pXY4LjtWdKraYRKES3D6jE5DW4+pV6bPp5OyxC+1FQh9xBJZwArRwbWKNA7qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=ywCdLt36Kli6u3HAYlPuEwPjr8pLahxWUnCiKAkHqWM=;
	b=15qqgJl9+YpHvGU/dY+r45DLla1nJ3TDwB4tY5J+OL+EOzXYbvZoIDdLimuOkJzBEcnI
	 uscfhfEY1ib+bb0/PVFChSTRFOLMqCAdx9gpAAj/TtDc/idalTb0fm35d1SWY4TEtpda3
	 TPKQNglSkSmJ5rCe2hwMZpiJI1kUlNriR5RjT9BxKzwf1nYwzCAJxZ9qcg1RnJ/miBhC4
	 7qxaDLm+mcyevCQ6AbcvtgpBYyJQYN8RoCaxzYY3U4J8ndJNyaD1UJpnQ6pm0TCHJ/YfA
	 bnYXReKNV3yRU7sEKUUNDLQzil2kPx69iv+qgdnCIVipNABy5kaFfsyekiiNinEFAqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqZwxQMm;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D9A606A327
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 08:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D9A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqZwxQMm
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so102294145e9.3
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 00:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200451; x=1796805251; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ywCdLt36Kli6u3HAYlPuEwPjr8pLahxWUnCiKAkHqWM=;
        b=JqZwxQMmxoyg2eRSOM24aOghQy01q7INGAA7HqqWeP5GjzIoGRod9pLhQUQDNaf8cY
         bhrxjw9IKOh6mhnzqNARpkuTzhc6eSjfSU75qz80mt20PlmI80wozVMR1EOshEiyn9GT
         zY/BO7n3dfFpjI/LNI5P9PYr/NcCeU3u/km6tyPEx9ibEKL9gYDiXvikodPUWG4Dpj0y
         jjwPpY2HWkdD3zPOGPBYGANdUx26mTzaYG9D8GCvCbo4c7SzZNzwU5FyE/Ei3iOSKsg+
         nJ9Ao7jq1oEhQo/FuMOI2ldehWJoKHoLoS5pJf1BwOgl9/1r10+K9ecEfWlp7lwbv3ia
         he5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200451; x=1796805251;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ywCdLt36Kli6u3HAYlPuEwPjr8pLahxWUnCiKAkHqWM=;
        b=ghQ8tBlhFLcLzm/RSQDt6mtWM12bF6VL9I1DOM+2Hn/+88t+8xXnojO5Kb677tu5e6
         MF+zwtOBzoTHY+R5qlKeTbj51MwSzUhIihE/m9VYeYw4A7kQ0ogVX0s+VVyNITx4v/h2
         c3x5+bfnlhKRSiHOKpxWEHp+bxXBvhqPV75RHWYQhFvWUQeVRzCgwe2r+9FtdlB7H/92
         c9+iss1NHJxIGHW3zZj7s1UM3EB3IqNyyA60LtIgFuDhlMFnVxPFHFTaOvcv78uCW/wv
         YKHw5ELzRV8Tl11Cfu1vBGt8xOzaplwjxQpVpZ2/pWUzILuk/IOvSx53ZqvOt3b9ag49
         adHA==
X-Forwarded-Encrypted: i=1; AL+hErEX3IhhaJkW2/LAvLydWsxC03zhwPcXAzksKk8Zd+xnAQR7R0g935VraftLDX3FrEOUshguD8olXA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9PaVEKYIO0r0FznkYzwnqIkjom7SUY3/jmVDdsSXVKAHmqW+Id
	lUzMWCW7kQdoOp8n7xLP4cT67iZ6XYtPZ8XBvrn/cyxQbLEiyZaArP4l
X-Gm-Gg: AZFdTZemFZKI8WzNQOdQsEJzKD//s/2WUrWquq1Q9lIrg/GII9jam2bckdrdnALrr8M
	vPbUvqUqAOhxulONriBfdcTIHCJHJvO9+lPdxRp+bTt0R1Ew3ozYE1ckhS3TkXHKmv0ZqeBLKne
	qJrD4isyzqjpQMpb9p/O5LZ/g8uDo+svGgwwzprwJQxMS4oOmYofjKIwCZwhpzlf5n/2kuBQBlp
	656SldJGDaCiixlQpHNcGWVOEnNGySKaG4VpfVAtcN5pZ9BD76vGUCXHhXpyDUUh7qj7CIH5Cay
	FkG33MJZ1nEMVk2Gx484W1MBGo8jiRYxqyV711B3RxBpE6wTq/ERVfXPPddB5gpRiL5uOUeVFv/
	Z3/P1RCYME7kXT1XEeY4ww9dib8xQbayOAM+kac5PrXfseOrkYoOuYgBMXIAu9zkJWdGrY+j88Q
	RwPB048v9vJc0VqT+Fkwsl0wqucs/Y2NKyJM4g8F5PiRMyKXxF3jPCrywFKUAE/ltKa61YS/tzK
	KMPr/J4xSlTjgh+FVXOY494FyIUYPP6cnNZ2dNdATChiHWC0SOExWpo15SYcecoA2OYZPCMLCzh
	VdzAQQYdsdOvyQFPbGxP/zfm3uMszBKDtU/dQDdOcw==
X-Received: by 2002:a05:600c:4f4b:b0:49f:fd2d:23c7 with SMTP id 5b1f17b1804b1-4bb888226c0mr975031545e9.27.1796200450706;
        Wed, 02 Dec 2026 00:34:10 -0800 (PST)
Received: from strix.localnet ([197.250.161.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1994920495e9.4.2026.12.02.00.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:34:09 -0800 (PST)
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, spacemit@lists.linux.dev
Cc: Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, Yixun Lan <dlan@kernel.org>
Subject:
 Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
Date: Tue, 01 Dec 2026 22:33:15 +0300
Message-ID: <GeX11p9TRk6WFUNHgqnoWg@gmail.com>
In-Reply-To: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPartwx_dF0mGRYetYMrdRe134g";
 micalg="pgp-sha256"; protocol="application/pgp-signature"

--nextPartwx_dF0mGRYetYMrdRe134g
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"; protected-headers="v1"
From: Stefan =?UTF-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
Date: Tue, 01 Dec 2026 22:33:15 +0300
Message-ID: <GeX11p9TRk6WFUNHgqnoWg@gmail.com>
In-Reply-To: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
MIME-Version: 1.0

Hi,

Am Donnerstag, 12. November 2026, 10:45:43 Ostafrikanische Zeit schrieb Yixun 
Lan:
> Connect downstream Power Domain consumer with the supplier through
> the device link API, So when the pmdomain driver is unloaded or unbinded,
> the consumer can be automatically notified and purged gracefully.

I ran into the same issue with the zx297520v3 pmdomain driver I submitted [0].

The issue happens when the pm domain device is an MFD child registered with 
mfd_add_devices() and the #power-domain-cells rolled into the MFD parent's DTS 
node. In this case from the DTS's point of view the provider is the MFD 
parent, whereas the runtime provider is the MFD child.

Linking the consumer to the MFD child that actually provides the pmdomain 
makes sure that the consumer gets unbound when the MFD child gets unbound.

Why not make the pmdomain child a DTS node? writing-bindings.rst explicitly 
discourages it:

> - DON'T create nodes just for the sake of instantiating drivers. Multi-
> function devices only need child nodes when the child nodes have their own
> DT resources. A single node can be multiple providers (e.g. clocks and
> resets).

In my case Krzysztof Kozlowski reiterated that in [1].

The clk subsystem takes extra care to handle provider registration from a MFD 
child - see dev_or_parent_of_node().

I don't deeply care about being able to unbind my pmdomain driver and/or build 
it as module and unload it. I implemented it because Brian Masney asked me to 
build the clk drivers this way[2]. On my hardware the pmdomain is easy to shut 
down without crashing/powering off the board, so I might as well. And to me 
being able to unwind a device registration is a good check that the device 
registration itself is built the right way.

Cheers,
Stefan

0: https://lore.kernel.org/linux-arm-kernel/20261120-zx29usb-v1-3-b0433258e51b@gmail.com/
1: https://lore.kernel.org/linux-arm-kernel/20260717-uncovered-feathered-groundhog-eab16e@quoll/
2: https://lore.kernel.org/linux-arm-kernel/anPD-I9GDyOZSDO7@redhat.com/

--nextPartwx_dF0mGRYetYMrdRe134g
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part.
Content-Transfer-Encoding: 7Bit

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEQxb0tqoFWyeVMl1sPRO8yFRPGiIFAmsPIPsbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJED0TvMhUTxoiEU8P/1Wdxy/uGvge9JUu6n6H
gldbwDUS71pCnZR44VA/LO1IXOuUjSUT+k+TsEaLh4UoJkbqwgO/64Tj+AUtfnsa
nhlClFRYf/zkDEHamiO5Uwz2w+LLXYH1k3a/rHxbn4pjL49R8kHzQq1qVBfzptZs
jJZsviAG0u3iHZKUUTp9Ng9tnZHWfSmQOYzdmOupAPdgsK637FMCp14U/qFh18NJ
OOv6s+IA2xQMrWEALPtil9t7fa9Gr7+kIRgV7afOGtwnWaFl6luPZAGCYhjDGe9+
7LJPpjBJgY5V0MFnCHOR7wCPPkz2LSuL0UrDRNJjSWLDwMB90FT60FxWwZechvdt
ODALqQcKheU3fCI36he+jesaI6XJBZvlEaSirIaOa4ak0P9dZe7Z2v4YSWAIy6vy
4IHSnxWkwvvLvvq8OxyCJXOmkn+8OFUgJXOJWUTZhVSpA39azgZK92r+f5u2AHZs
7PK+fijuqK8vOi/ale8084jqjSySpUx0SZkIfcVzskVhsdQ6GHxLHdbd0dlchBeb
Hxf9Xetfetu5uBeAGMbl4d/5HnspbkSbjbzHhCPOEqbAFliiLxzw7llNx3QNeFSw
U2N7Y3umiloq2nMBCjZ0R8DbdbCIy1rfoazT64Xab2WonY7ItQ7ZrGchH1F6oamg
p4umPsh3JZqcGKeudx/6REtx
=V2px
-----END PGP SIGNATURE-----

--nextPartwx_dF0mGRYetYMrdRe134g--



