Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798830133;
	b=A3ytfTBSAC9fkjTHeasBaxEGTTMrvTJyTRtcxPYLmYjX9vw3IvVdnVhtxMmfpKTpHTJq
	 tu0d7wRvEx2BiTlppEDfMJn6zz0/NR3+EHIt5Kko859qeuIU9UHxpoXMkv1k6q3Oetmd5
	 +IEmcYaPmJVIA//R1God5HHy2MHfpbqt2lSXniNlVOb02AJQNy/sJQ2+P4u23e9UA4iGy
	 /okitjtHSUREK0xTyrbQY4bCirO7EQI9tIBreR0XqglIuL371bI0+fMO+1Uery1yuUVmN
	 ERHATmis52cAB8eDyG32X2A7u9dc/ZDmK8XEF/KyZ3G6jQd3nt2AE0FsuWptMXVhs5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
	b=WzgSaSZ6ako/Si7SV4YbptKiUjm4HHof7fJZGfGHaDIJin9VG0R4t118Its/3I/Qyj1M
	 B7Ju3dXrsAfrTa3jzgkYXVORiIRC8kfbnROrfP9+9E/TU6h7j3eCCwfc+NjrWKvKF1Eq+
	 QyjmHeTTC0XRQ9NP4qUlQk5Txgh1TF6mD8Z3AiYZ3vRDZnbbB7j3iNB1qiL+mYTqGH15Q
	 KT0p5fKXQnnhKW0u7yXKxB8VTolKyohNi3Gmc+m+llX2j5ThR7GNwD4xGl6RBhfCT0mCF
	 JrZ6VQ/PxPERtjlF/UsESK+zGjgm5M5zt+fGLZ46wnklomGMeA6TapnslPZGGKqsIPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbgBny3s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41817606A689
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 19:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41817606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbgBny3s
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso14064518a12.1
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 11:02:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798830131; cv=none;
        d=google.com; s=arc-20260327;
        b=ovuNp0ECAHimoiNvVm7lrDnGufbWWd1m4yiSPWufSTBeaN7SQ8ZoenuuGFuDdFoUbl
         i4JYpkkBtHQy2wpJ+YalKK+x1OP172bvEtQrtGaZujZcU5OB5kqP9JKBU11265sgXGc1
         s/+KRfVbILF28NX1ZfetzqKEH3pCqDG3/mENRpftmTswYxKtpyY0aHTh5W1j6EWDTkO6
         ZpgT4twjgVNgFpMOLzJIVt6q92SDyARfqRyzTmUEAI+NtVxBPQaihtWB2m3WSje1NXEu
         zjhD/ABTXvYhd5gToa8czHmAVmGn/H+cj9Wr5yuf/L8999a1xUcNZfMapvVkGh9nyGJ0
         ENPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
        fh=ftMzp0iS+gnnGZHMWzYqAJRkThwqE1uuhPgMsnFIDKU=;
        b=kdfoVSvS5R2yNGM0IDbdVKvXvVWSUOkTuP0RpcDIUZ33K/Mx0bLT1sSjSIPW3XOuzZ
         NTBYf2qN8vZog7ZziwSdKU+tLaztsuLo5zgbyUWbLTPGn8KQ6WYhc+Do7cOjgR9ze0gH
         K6bv51XNVEdmcCx1a8Hod/yZNRSeIsdxti5sTESdJYtsuMz11EFW90ppjmUT4DJCZMkb
         pun6GkUs6muE2O+zRaZgnBuJkM+fOzbkOZs0/uNSjTV5+Zv9V6w2X65ByLDN+F+wzySI
         lMPcVkUQBVSSsd0SlLhK4knh4W+xW1GY9b2GIxA0L96QFuT9fzurWPVq1Ny+I79kcUF+
         5DTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798830131; x=1799434931; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
        b=SbgBny3sPGpI2dK1ur7csSD4yBY0tOJzFiE3urm0Z3m94k4HL9K5rYw7qJ5abrwR7G
         O5kcRK0aEa730QbrC243zBfuWvkmBN/VQa2NCAGKjlEqSCJ1y9LC6BZNwWh08GUFo5DS
         1AyK0j2p6oMATudIPT2Om+7dn3McRAF022qUJ+Xgn4sswTVbvlklGz6c/XZUTnwE62uI
         nMoNjg0wyqeqOR6s2U07muT97DwMFr3bPRysvtaPExwNFAbsm5uBfvndTm2R8OWhWTx0
         eoSTVa1+GamNNb2ud5eEb1eR1xS71t1eQLm93tHFFSSd+zvEh/BWqlXM0uaKc4z5wtRx
         23sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830131; x=1799434931;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YVh1zMltq+WNVmAzX7rGSEEW74AqjaTPphqT9INTnlM=;
        b=NYFi9UNqb6inaYLwa3lAZQDEWSg4RGShq79N00/iB+29z5jJRK5I7eLt8v8mXdt7qQ
         CKvyxUnVfT8PqXNN8d7MiH3Q5PHtH2D/yK3TYAhGpa2QRBXZxNyEPN+g3KWRp8aIFush
         OGYEqZ7oY7fz4JbGjyIo8g8zBkgfQbBD6vqFnsHKUB11j/Mj6m93ZIl0Cqw2pRKRyLXI
         Oxz9dZ9Gmnp4YtXYcgt0jFw4zDsYKjGnZ9L3RREwhZNPvYFmmdu59yHLmHFJwd9lJJds
         Ypp7qIykHN4EDFT7c9As4+KaLEnS1tyAb2sYyNQYVey2IamEThyFo37YAn/R9Df6hQhy
         9WFA==
X-Forwarded-Encrypted: i=1; AL+hErGEZvb2F8iPhPleUAuLEehnB9v9YqtKspP+PFeq011SwdGe9UT0tyG+UJ9xlP9IUEaZWV/OWSqa0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwLwerzndaHepjqElgXsrmNtIlIyTBJN1aIM/yh9VtM46JBXhp
	2f1fYKeGZeZiRT/XHS82n2Qdra2SKTz/NZkaulciCN0/lgsV7XFO0hZ1piQGdMlsia/Lh3m1Zo7
	gGHwJLn9Fhyov5jrQVYXM0AjvF2Wx+Pw=
X-Gm-Gg: AZFdTZeCkDcYYsYfvxntsQNiWcyIx3QU2FiiTtKFkc0qXxTaZK/0rz/pSBSHlrOW6P2
	8PlBDKXvssqayEqP0Reef8xybn5wUAxRid0goqq8wxI8dHh9XPpr+C4hWot5snYEWKzFFElMsIY
	amHfTL0WvxZqoG2srDG97fkiPA+Eso0gbktv33x2ZHPVBF24Oevwqd3QnNk4JA93edSG33r7GUo
	fPljY7eB2HyDbH9d2sEuH6SJEvm8cktCVYR98EtELADFmvT8D52Af+RPpxhp+QL2mU0atSJIzia
	+CnBmxvy5PUBfLSPPzGNiAcgN9VaJzLUoqGhep1LuS4MteiSq/FuUnyn3DdzV1r9bjwNckojqEl
	/QSnKVu8Cr7vcWxA+asNTquBS474V00u9+YPdialUo1uc7gqWIiy5l7YEXl3WvUPK5tVUGF6rIM
	OZyq7Dh3KvflLsKQ==
X-Received: by 2002:a17:907:178c:b0:c5a:5f05:2ba4 with SMTP id
 a640c23a62f3a-c5a5f053ac9mr1017674066b.1.1798830130972; Fri, 01 Jan 2027
 11:02:10 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 14:02:10 -0500
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261230110234.GA2914@qnap.lan>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
 <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
 <CAHRsBfb6MPfK8kYPnf3f+m4HvHdir33W5TPHb_StxkdEF2sWZg@mail.gmail.com> <20261230110234.GA2914@qnap.lan>
Date: Fri, 1 Jan 2027 14:02:10 -0500
X-Gm-Features: Aa3M54ouJa5bPKDZuS_mSqlG3O2kcuuL7Mcso5nhCQKn8HZjxxVKl6xNaVO6dhQ
Message-ID: <CAHRsBfYWeE-xGXt+rN9ULtjAYsB9+RitSJm_Y1BBLHPOdP_X+Q@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
To: westeri@kernel.org
Cc: superm1@kernel.org, lukas@wunner.de, bhelgaas@google.com, 
	jcurzone@gmail.com, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, tglx@kernel.org, 
	mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, 
	x86@kernel.org, SHD-ISAC@outlook.com, igotmysoul@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Mika, Mario, all,

I understand keeping drivers/thunderbolt out of native PCIe PM. To
test your hypothesis (ACPI GPE only, no native PME), I ran a minimal
test patch on v7.3.6-arch1 that omits OSC_PCI_EXPRESS_PME_CONTROL in
drivers/acpi/pci_root.c:calculate_control() when FADT PCIEXP_WAK=0,
on my ASUS Zenbook S 16 (UM5606WA, Strix Point, BIOS UM5606WA.321,
0000:00:01.1 [1022:150a]) with the HP Thunderbolt Dock G4 and the
local usb4-dock-pre-enum workaround disabled.

Boot confirmed pure ACPI-GPE-only mode:

  [    1.748663] acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug
PCIeCapability]
  [    1.749348] acpi PNP0A08:00: OS native features: SHPCHotplug-
PCIeHotplug+ PME- AER- DPC- LTR-

IRQ 33 was registered to pciehp only (no PCIe PME service loaded on
0000:00:01.1, 0000:00:01.2, or 0000:00:08.3), and pciehp left
SltCtl.HPIrq+ LinkChg+ enabled because pme_is_native() was false.

Result: even with native PME completely disabled, ACPI GPE 0x1A still
never fires to wake GPP0 (0000:00:01.1) from D3cold.

- After the PCIe tunnel activated (10.754-10.757 s), 0000:00:01.1
  stayed stuck in D3cold with 0000:01:00.0 and enp96s0 absent.
- gpe1A stayed at 1 (only the boot XHC3 wake at 9.701 s).
- IRQ 33 stayed at 1.
- Register proof right as lspci -vvnn -s 00:01.1 woke the port:

    RootCtl: ErrCorrectable- ErrNon-Fatal- ErrFatal- PMEIntEna- CRSVisible+
    RootSta: PME ReqID 0009, PMEStatus+ PMEPending+
    SltCtl:  Enable: AttnBtn- PwrFlt- MRL- PresDet+ CmdCplt- HPIrq+ LinkChg+
    DevSta:  CorrErr- NonFatalErr- FatalErr- UnsupReq-
    UESta:   ... UnsupReq- ... (First Error Pointer: 00)

- The instant lspci woke 0000:00:01.1 to D0, 0000:01:00.0 and enp96s0
  (1000 Mbps) enumerated immediately (IRQ 33 jumped 1 -> 60).

Also, checking the UM5606WA BIOS 321 DSDT/SSDT: PNP0A08._OSC only
masks CTRL and writes no hardware registers, and GPP0 has no SDSW
implementation behind _DSW.

So on this machine (and likely Joe's Strix Halo ProArt PX13 with
FADT PCIEXP_WAK=0), neither native PME MSI nor ACPI GPE 0x1A wakes
GPP0 out of D3cold. Mario, do you know how Windows avoids this on
Strix Point/Halo (for example, keeping 00:01.1/00:01.2 out of runtime
D3cold only while still allowing D3cold in s2idle, or something in
ALIB/SMU)?

Separately, I tested Hugo Sales's patch ("[PATCH] PCI: pciehp: Don't
add devices while the port is being suspended") and it did prevent
the secondary s2idle hard hang cleanly, though cold boot and awake
hotplug still leave GPP0 stuck in D3cold until a root-cause fix lands.

Thanks,
Marco
