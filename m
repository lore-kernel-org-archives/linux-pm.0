Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796161978;
	b=vDbsgQNWs6pTuI7huEmNZWiCTVXmSvNGsfEG183IkftcuIP16Om+8pSnIemgBuBdgc4w
	 x3pCafXBTNBMncpT5ORDejl38DfVSP22XwQuIGPV7omNNJ+1WgkxeW2WfUvFabApeGfTR
	 ThXoovVirPEYUKc8a3HiFNizPz6/n1j8f1ySXdY7tf4xoCHmvMCf23U5CkK2MGkTMPhsh
	 UYbann03u8nwxsC+GHs8pl2QQCNfCne4Y9/s6nlq9YcGhVhIkQJRFtIaiLF2iJP5zQdm/
	 Jxj+B87QJkg6DsznEGzh/PRd1Qt8ckg3r3J37gIbrEezTv7ePzRwAfMcXSdXOKnvcUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DTrzrWF2KZ9hFMxYb1Dwb1mz92sR/6nZ2coT7JL5144=;
	b=fGX6z71PPOATvu1tFq4IJRXwfglOzZi6NSCa3k5ZDXx/bEKCle6baR9V1LlfKYiyk7gt
	 f7vcmxVpI0Nv+Yp983+c2jXyH3eHutc40LuoG/43oPMVeqX66oLVqBrccl8XuuY37+if1
	 ITC0JN8DCHXH6PtBlh98xbj6Ck3o7oEMXtdftiZUBWOUYuZt5+Ak36xJ0u6yt8Hbv68EM
	 GQESU6v4HEezDLzy7C3Jd+T6HlvRuaiqPZB/qUgtEL7hxKD4jSxVZN8hC8SbotHErlPNq
	 BDjMlin8GiFN4ir9nrgTmSlhkY0ZFl/w0U/XPcfyvO8/pg6EqSKc4T9WI5U3GhMx8nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nzgw0SaE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9296A606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 21:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9296A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nzgw0SaE
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so12583639a12.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 13:52:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796161977; cv=none;
        d=google.com; s=arc-20260327;
        b=RN1dLNO8yypWKokIveQDMeif6Ue2JcTPZIWx2TRcODs0yHx1itUEkEJjxl83FpcNd9
         2wpjzjVV08Ja/D+/zrL/GB3YP0bHNxduS9VIF41JRrs+YytqUN/R3gpzS98pyoee/rml
         jiOtrprzfxKPmxywPyj4bAeYki1rDXsitiAEnCxafiHtRihHJmd1gIkOghrPthJruGwp
         pnuDS4V+fYnQZyT5IYC0HLG+RUR9lp2ZD1kPTHZal7oHNiErR6fZNUsTnjGLpiz3OyqJ
         4xLtzXr1bmu3xTZzkXCaW6O7E1tw6oj2ud0kqKHtMUag/ljRuI7H5XFpE2239H922wmN
         rywg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DTrzrWF2KZ9hFMxYb1Dwb1mz92sR/6nZ2coT7JL5144=;
        fh=AXgBxxe0VjIChkiotuuTgmBBHwujVm0aKXFMKKO/SjA=;
        b=cIPE1iqkrrYZ9zKIie8AWq0ufkW9PfhhzoPJdhfZh9IRiclmqjWxhOBOrLkFpDBap9
         uNYQ/IV5KdgzSTbmj6jQo+ZlaBE209r55dsFjtcagzcw7LiZmFdXsCT+UmgBGdPOBXGa
         ap2tsfsbemtFOe7m0MWLpu3PnlFpkKNzRJdEbhslohWbN/Wzu7Bsnn/p5LIrdWu0skWC
         RHQ+mpnpyFkit8bndt/18guL+3l+L+wsgAl+C22PbkvsDs79ahrOat7dyE7x8d3egyvm
         FzIN/5fWK7/QRNcyJJNkqeZsSbAhYJ2rHRgLWqKxC2YUIY9zEiTri9707wiHr35Sp20e
         mL4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796161977; x=1796766777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DTrzrWF2KZ9hFMxYb1Dwb1mz92sR/6nZ2coT7JL5144=;
        b=Nzgw0SaEe5ik9X9ohEdrLeDE+x7buJ+fdJp4teH2tJMlnvlBjQNWdM5xGwyB0nGhKf
         Hs0KY0OIbS3u/SAfJQUrxejj6TulrTPDKFwmh5jbLVictLmf6ZbFLi4dWdGdI+JLbizU
         24WMemzOCv9BQYycqG5ae6Abxf/OhHtR7Pp/g01UIig28eF7Jyh8lBYpKW2EpgLudTZU
         wfiminuepSEEEoOS9xuhzUW07uLlwIcf8UsT4MqJlgZxgQhPtWz0vYAE3mLrTTThCW+E
         dz4xF6ZdGjc2gveVplCjLpT8q8F/5z+ZAeuEA8PiJYG4V6dUTDQzQ9EBP4nBRb7JrCUB
         yU5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796161977; x=1796766777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DTrzrWF2KZ9hFMxYb1Dwb1mz92sR/6nZ2coT7JL5144=;
        b=wyvMOSUYK5AfckRl+ZYBg/TviJ5roWkvmr06+c0PeeuuFPWupjjeDaJVg/PTTu2w0X
         HsmzyK2NlYiDLm6zh5F3fIyqH6Kdm7FjWpPxKfVUBLsc/hKv1FGq93O8EAM7v9lqwTls
         eWpP7G9vIgpc7tCvATl5OpPeoctBhL4FEokOqGZ7oQ4d70khtUKh3hhTE6E0gBDMVXbt
         UCI26wUAEduhzT2mXWldj0f+ePGgapu6UWV7cIUlHYeVCVeq4Kh13QGvUuhqK7uujNUV
         owC4rP6E7qGHG26Wi+8fniSdgaCUc+KCrtQ3yT14QbfEvaMqAsG0W6zgPuZ5idHFC71M
         SnWw==
X-Forwarded-Encrypted: i=1; AL+hErEYH7eU1hUq46KzhpKDV1d8s/DkGDMvuUSFN0VKFDtAaHJzPoWgq+wBnHdzJJyrx5bKpDWzIBDxPg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8K5GCYGQtxIrX1mJqLp+OW3Wf8Eefg2cUTYMKkdyGDqES8bex8
	t5jyGyTXRxCiAYwhT9Dg0fugBHbFUq+4GvGAqk5NiGzi0MoY8MP5GcdMFrEKcu4HBjqYGmOYJNk
	kangXZalw0iZ6oZfV1+1AelQ1YrpDmNMMtKLl92spUQ==
X-Gm-Gg: AZFdTZd+KKBjezBFHNvW/ksop5SF/E+SIhnfVru0KjX0yG0qb02AeowdP08GatLP82+
	wacwdI7UA6OeGMDyxawk27cY7qPHmOyzcb2rLJD8uFujV9XLdIG0MUN2q8TB3po64Huw0S9eEor
	x5BDtEmVSXs7zFp9ECiV6QVNqpTSVgOfhh+7Ty2MpW5uM7wbBPoFchfLJ5nErNVMOUMjQ4ZBtMS
	uaBANPI7vxWc1PJuY4KGKHi9bfIap7l37KEI4GLfJgH24S+NzdkKVR1b68t9t9LlVabFARDWMOY
	lP/DuvCFNO2AAT/dhvzMdZXOWyKTwuWB5XpqUZDWbjX+yoML7xSGBsWSv1LqT5Mp1bIGi9q0kLO
	w5+gwee1vHiich7mphQNaUUWuKk3ETSEoutzvThokH+36NJyuq8WKSgnyitzIO4mlbFb6Ag==
X-Received: by 2002:a05:6402:5411:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6ba37ec7ca1mr28699721a12.38.1796161976826; Tue, 01 Dec 2026
 13:52:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHRsBfbYF3wocif+a0FRyBBkhcL+FtKF2qm=ne0jgLCzL8cH9w@mail.gmail.com>
 <20261126064837.GK191152@black.igk.intel.com> <CAHRsBfYO6pLC4Lu80u+Z2arEhEmAWx21_xe7PzGq5Twh9OP8nw@mail.gmail.com>
 <20261130063324.GG953667@black.igk.intel.com> <d3f29e0d-7422-4ced-9f4a-6408f172e6e9@kernel.org>
In-Reply-To: <d3f29e0d-7422-4ced-9f4a-6408f172e6e9@kernel.org>
From: Marco Sousa <marcomsousa@gmail.com>
Date: Tue, 1 Dec 2026 22:52:45 +0100
X-Gm-Features: Aa3M54qabnhh33_xPnVi_SA9KJwH2jRdJXkLqwUL5wVR0NePC0NvDdb7TZch7uU
Message-ID: <CAHRsBfbuFpGKgvWpbZ2Mq=ZqK3uiKCuA_1-d6uRkk0F5AjLuxA@mail.gmail.com>
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add
 causes D3cold->D0 failure and hard hang
To: Mario Limonciello <superm1@kernel.org>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, westeri@kernel.org, 
	bhelgaas@google.com, lukas@wunner.de, rafael@kernel.org, 
	Shyam-sundar.S-k@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mario,

On Mon, Nov 30, 2026 at 05:23:14PM -0600, Mario Limonciello wrote:
> So in talking to Shyam offline and looking at some tickets the wake
> sequence should be coming through PCIEXP_WAKE_STS which AFAICT we are
> not using.
>
> - ACPICA's fixed-event table has five entries and bit 14 is not one of
> them, so acpi_ev_fixed_event_detect() ignores it. An SCI raised from it
> is reported unhandled.
> - The bit is only cleared in acpi_hw_clear_acpi_status() on S3
> transitions. Nothing touches it in S0 or s2idle.
> - acpi_s2idle_wake() validates wakeups with
> acpi_any_fixed_event_status_set(), which also ignores it, so a PCIe wake
> delivered this way during s2idle is treated as spurious.
>
> Can you please try this attached patch with dyndbg=3D"file
> drivers/pci/pci-acpi.c +p" in place?

Thank you for putting this patch together so quickly!

I applied it on top of 7.3.6-arch1 and tested a clean cold boot with the
HP Thunderbolt Dock G4 attached, my local userspace workaround disabled,
and pci_acpi.dyndbg=3D+p + thunderbolt.dyndbg=3D+p active (verified =3Dp in
/proc/dynamic_debug/control).

Two findings from the test:

1. FADT bit 14 (ACPI_FADT_PCI_EXPRESS_WAKE) is 0 on ASUS BIOS UM5606WA.321:
   In my acpidump FACP/FADT:
     Flags: 0x002085BD -> PCIEXP_WAK Bits Supported (V4) : 0
   So as-written, pci_acpi_pciexp_wake_init() would return early at
   `if (!(acpi_gbl_FADT.flags & ACPI_FADT_PCI_EXPRESS_WAKE)) return 0;`.

   To still test whether hardware raises PCIEXP_WAKE_STS anyway, I
   bypassed that FADT check for this test build and logged initial PM1
   bits at init + entry into pci_acpi_pciexp_wake_work_fn():
     [ 1.776092] PCI/ACPI: FADT flags=3D0x2085bd (PCI_EXPRESS_WAKE=3D0),
init PCIEXP_WAKE_STS=3D0 DIS=3D0
     [ 1.776096] PCI/ACPI: FADT PCI_EXPRESS_WAKE=3D0; installing handler
anyway for test

2. Even with the handler installed and PCIEXP_WAKE_DIS=3D0, PCIEXP_WAKE_STS
   never fired on PCIe tunnel activation, and 0000:00:01.1 stayed in D3cold=
:

     [ 6.279613] thunderbolt 0000:c6:00.5: created link from 0000:00:01.1
     [ 6.289707] thunderbolt 0000:c6:00.5: 0: resetting
     [ 6.289763] pcieport 0000:00:01.1: pciehp: Slot(0): Link Down
     [ 6.289847] pcieport 0000:00:01.1: pciehp: Slot(0): Card not present
     [ 6.321349] pcieport 0000:00:01.1: power state changed by ACPI to D3co=
ld
     ...
     [ 9.615016] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
     [ 9.617022] xhci_hcd 0000:c6:00.4: power state changed by ACPI to D0
     [ 9.617168] pcieport 0000:00:01.1: power state changed by ACPI to D0
     [ 9.618007] pcieport 0000:00:01.2: power state changed by ACPI to D0
     [ 9.643022] xhci_hcd 0000:c6:00.4: power state changed by ACPI to D3co=
ld
     [ 9.768020] pcieport 0000:00:01.2: power state changed by ACPI to D3co=
ld
     [ 9.769013] pcieport 0000:00:01.1: power state changed by ACPI to D3co=
ld
     ...
     [10.688216] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
     [10.689508] thunderbolt 0000:c6:00.5: PCIe Down path activation comple=
te
     [10.690798] thunderbolt 0000:c6:00.5: PCIe Up path activation complete

   Notably:
   - At 9.615 s, GPE 0x1A (\_GPE._L1A) DID fire once (gpe1A counter =3D 1)
     when the dock's USB2 hub woke xhci_hcd 0000:c6:00.3 (XHC3), briefly
     waking 0000:00:01.1 to D0 (9.617 s) and back to D3cold (9.769 s) =E2=
=80=94
     about 1 second BEFORE tb_tunnel_pci() activated 0:5 <-> 2:9 (PCI).
   - At 10.688-10.690 s when 0:5 <-> 2:9 (PCI) activated:
     * Zero calls to pci_acpi_pciexp_wake_work_fn() / no PCIEXP_WAKE_STS SC=
I.
     * gpe1A stayed at 1 (did not fire again).
     * IRQ 33 (0000:00:01.1 PCIe PME, pciehp) stayed at 1 (from 6.289 s).
     * /sys/bus/pci/devices/0000:00:01.1/power_state remained D3cold,
       0000:01:00.0 did not enumerate, and igc (enp96s0) remained absent.
   - Counters after boot:
       sci: 62, sci_not: 4, gpe1A: 1 (EN enabled unmasked), gpe10: 61

I attached the full sanitized boot log to Bug 222327 as well.

I have the test kernel build tree ready here, so I can quickly rebuild
and test any follow-up debug print (e.g. polling PM1_STS / 0000:00:01.1
PMCSR/PME or GPE/FCH registers) or v2 patch!

Thanks,
Marco
