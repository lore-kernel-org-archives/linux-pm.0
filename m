Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415749;
	b=RRSm+zI8IRckLsWuoNeTp8Uo7aC7jnJz5sIpc/dX6gMwXy/RJDh6B8RVlLxSS3nxLtx8
	 wLR/ONS0csZ6kpZ3LcVEsA3KxaptLAKrZUVYvoT0Unrxzc02R+ZjCQDDKUKMGOBq3kPhB
	 hq7qMKz7TjoScmFomYU3A778GLjfRZ1zGPqOvTYWMFnWnGOvItlRgzdgaXcsRIqThtgY+
	 dBgS9ZtyBETxGRiyyY4ZsASTA6VSKaq/SWqZB2+ZB9QnJfIIdynPA4osH1sCStm225Lst
	 dvZI9ZamF6Xvzz6skEHKObE76i/TBfxOaO3zzNIelqzCft7b/Rz5sVV+wH72SCU6kFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415749;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lzlSduvHovPEwDCDevmjD+qMJTNI1rumXwp2Q2iZI3g=;
	b=BQU0/IywIoXTvgIB/BVOl9urYOSSQ8Qc19ahTeT+u6rOJfUnEU63yDPDBGCEU06giUXX
	 BGPWDMeN75kpsr2PXbCZWn2osffOtZyHAWdA/0aIO3DVI2JOLcf+lDneNrCKYhC89DyX9
	 1Q4FDTXuDIBogGh6za56CV/dZgL9w2mJhLkh0feKWU4o/qr5A45wNY/dqXg6xBC1Me1kg
	 XboSrNHr/xPLIz0zDUgN3huHqAZdyMMxlxO+uAksfsmw7PgCyTwIgyOeo8yu7BXt3e/YC
	 /hgjbfwX7TmSN2A5CBAGY+4L9uXIb8Y6NYs/Ozmqdsvvz9Ez+pexGwguy9V0G4ks9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkVHiw8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD98D606A32D
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 20:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkVHiw8l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4D391F00A12
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 20:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796415749;
	bh=lzlSduvHovPEwDCDevmjD+qMJTNI1rumXwp2Q2iZI3g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JkVHiw8lOWM8CclCwNNAsFxHGqv5mRB4ZXAjR4nRaG9Z38TJRgrx6DuNXAjfLWQQg
	 74MJktUZUmQHnchQT2i/n1X/DWCwGdr8QwGgpX3YLknXdXQI2OSCMyi2uqbM41SUyf
	 iHOFYqHuZAILbMJshyTtlXebEjNEst+wpMvu3xmRawwL2onDSn71KPDkihcxwj7Slk
	 yT4qS104ao4JLEuNjw97wEPrU5WgMM3eE8zrDS3o/Y6wkBBXDlg0DAsPWP/dv/Ss74
	 a+PTEMRSBS9UcPa6wvhvy/20JprXOVHkJ9tSkWpo7NmCZ2QnEBNxANecete/Rzsdde
	 MCBYhCtUaLEiw==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso1431752e87.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 12:22:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFN7SJtuBGxsEDQoDkxC976qVkcwtlCiY3jsal6vODP/I8l5dhfELOyvwg/m0d4wT0/NZQx4Xh0Zw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9J67VwZPvRdl9MUdjfIEBdaO57Qx8JsOcnO6Ncg/Q7q4QqEIWG
	lh9rHiwHMc6bOv1sEqJNNZyRP9KsvYAMc6gOHUMjA+NvTxtaz6MNkgr/MvJQsp3KimLc00xyI/J
	VNdUcKNMY5Dnb7HBsfsXxFOhz3OpCxZY=
X-Received: by 2002:a05:6512:128b:b0:5bf:f6c1:430c with SMTP id
 2adb3069b0e04-5c3799a3030mr1559959e87.8.1796415748119; Fri, 04 Dec 2026
 12:22:28 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-2-lee@kernel.org>
In-Reply-To: <20261203195529.3063246-2-lee@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:22:16 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gg5PiSxAS_BGGCy3t2KXeP+g3isSJwi-iVr6i7sGmPvg@mail.gmail.com>
X-Gm-Features: Aa3M54qKXvfkpazketqMs5xf3Ih2jWxcS0_gz0skYwhzLvr0_8u7LwOVRogAKaU
Message-ID: <CAJZ5v0gg5PiSxAS_BGGCy3t2KXeP+g3isSJwi-iVr6i7sGmPvg@mail.gmail.com>
Subject: Re: [PATCH 01/10] thermal: intel: hfi: Pass byte size to
 alloc_pages_exact() and free_pages_exact()
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Jez Ng <jez@sfcompute.com>, 
	Aubrey Li <aubrey.li@linux.intel.com>, 
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>, Len Brown <len.brown@intel.com>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:55=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> intel_hfi_online() passes hfi_features.nr_table_pages (a page count) to
> alloc_pages_exact() and free_pages_exact() instead of the table size in
> bytes.  When CPUID leaf 6 enumerates more than one HFI table page, only
> a single page is allocated, allowing hardware writes via
> MSR_IA32_HW_FEEDBACK_PTR to corrupt adjacent physical memory and
> intel_hfi_process_event() to read out of bounds.
>
> Convert the page count to bytes using hfi_features.nr_table_pages <<
> PAGE_SHIFT, matching the local_table allocation.
>
> Fixes: 2d74e6319abe ("thermal: intel: hfi: Handle CPU hotplug events")
> Closes: https://sashiko.dev/#/bug/linux-213cb649-d604-43fc-b43b-8cb453a25=
2d6
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/thermal/intel/intel_hfi.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/thermal/intel/intel_hfi.c b/drivers/thermal/intel/in=
tel_hfi.c
> index 8ff094eccbaf..19355679c1df 100644
> --- a/drivers/thermal/intel/intel_hfi.c
> +++ b/drivers/thermal/intel/intel_hfi.c
> @@ -470,7 +470,7 @@ void intel_hfi_online(unsigned int cpu)
>          * even after having been reprogrammed. Keep using the same pages=
. Do
>          * not free them.
>          */
> -       hfi_instance->hw_table =3D alloc_pages_exact(hfi_features.nr_tabl=
e_pages,
> +       hfi_instance->hw_table =3D alloc_pages_exact(hfi_features.nr_tabl=
e_pages << PAGE_SHIFT,
>                                                    GFP_KERNEL | __GFP_ZER=
O);
>         if (!hfi_instance->hw_table)
>                 goto unlock;
> @@ -508,7 +508,8 @@ void intel_hfi_online(unsigned int cpu)
>         return;
>
>  free_hw_table:
> -       free_pages_exact(hfi_instance->hw_table, hfi_features.nr_table_pa=
ges);
> +       free_pages_exact(hfi_instance->hw_table,
> +                        hfi_features.nr_table_pages << PAGE_SHIFT);
>         goto unlock;
>  }
>
> --

Applied as 7.4-rc material, thanks!
