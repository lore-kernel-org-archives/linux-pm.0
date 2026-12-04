Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796412463;
	b=F9UoP4I11/ohtpPLB1BFv5Btdwf125HJh1X3Jx6LiCuEgmOB+dnT+N/4zF2k9DMLbHin
	 AvhHF+VG9J/gv6geyT67uLXBqetdTPBJwCGkAedm7XtowlXEQM0t2RnPlcMwg+HfkJlCW
	 k4j3wuNBR3tn7EmRH3nYNbxSEP7+8VnFKek+j7Do92mhEYUZld3R+0iSkk3/xy6HJ7iXv
	 5cDpA/1VmrCpsGQP9bIm/lpyxaSd2sWh+VauoRdwW1ztht6xxEVoLOL08GOkzMdAY/lVC
	 aoqf3st37g/Xh+rk6ClOVn080Fn3Ys3hRFflO5yR3u0DXGvhgoqtPBBMYwNhD2lwF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796412463;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5pCVARmoL+rF6St0u6cWaNlBzGmEaWjgrUbcciK3b50=;
	b=Qa2QKjP47vAVkNnZeS65ZsZaxlsJmM3yETxwodCAWMQx5FeSKzyTCUt4rlc/mxpoJRbd
	 +JuSo5xUhQkZUMfzRqCdGJzpXf/y0dkM7JxpciOvvMGloI+eqL5+no+xGJdgC+BoS5dvq
	 mZh7Atfvy/ZkzbgMxpFiZrK2VaRRaTzTh3RxV4pxjQvazSltYs0gt/fdilgvG9L19j9ol
	 zOyKcmi8NfAQzdcJTNNjyHQh3DlCHOvdiYM7h9mMMitaORBpN/CazNxR3Jbgv5OnYB2MI
	 R70fYVB6O2hZfNZWKZaGP0nOqnG0bXB0YmqD7G1bFx/TwKcMWt3D4MhwV3L99tzbfaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjYA1my2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEFB606A32C
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjYA1my2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259AE1F0093B
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796412463;
	bh=5pCVARmoL+rF6St0u6cWaNlBzGmEaWjgrUbcciK3b50=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TjYA1my2XMPHhHIU+7XXVxo1qZPtkZXpdCMXQIfMflTN+/l+7aJsG5bA18Da17I5H
	 Y9koLGgOBRFpWznt6UmoGAbEBFDrmCiyJLGDdyTZjmU6Q4tcU/tm3dwzYTxOc3NXwb
	 nsVecYi3jHsMONBuE8Qc1NuxlJeB6pyY7zTHwG/LJNWzSItX2aP+4OU3be4arD7HGO
	 CORDIbKwa29ARCfjre2+BLijAMC7vAnb+BclSGlA0J1zsK7M8vOWlPSa7Gv7gLRv3d
	 td+1DHdla6sktS2PCFIcvdH5uZ0KaPmAwbVlRf+wXwG3A7ugFYIzlUtCsx6FyoeGt5
	 ynMUZpKYQZnBA==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so10699071fa.3
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 11:27:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErExPOaaZ6GUV0/RyK9MQ1w5HtrRaU5vFqgNsV874tLj2/JqV4gjzhgZ+pyRHwjYTonhoqnGzxxcwg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+nKSUBDLUxhRzqNN8Fzn2uTFwTD7WF9sLLXobB0qZXJSglHKoe
	oRnTZgyy0R4VReh7S9AQcX3hZaliOWih5B/Aq21g2EVwLNQKjrcBqrKDlI9fLwfbObYBeWl2L5t
	x4TH4JuS7ZbzEN0dIFXTll17qBxLKFoU=
X-Received: by 2002:ac2:51d1:0:b0:5c1:5a23:ec04 with SMTP id
 2adb3069b0e04-5c38618ee19mr779027e87.44.1796412461669; Fri, 04 Dec 2026
 11:27:41 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130021916.2118880-1-haoxiang_li2024@163.com>
In-Reply-To: <20261130021916.2118880-1-haoxiang_li2024@163.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 20:27:29 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gx_MOC4R9F-rL_xqpr4ozjg_nyqAWRvhirBwoFKJbZwQ@mail.gmail.com>
X-Gm-Features: Aa3M54od5M2V5EKzN9Hs5aOrb69GcYaPnlJqlDidA-aFne-PJtM-EjDki3qfRGE
Message-ID: <CAJZ5v0gx_MOC4R9F-rL_xqpr4ozjg_nyqAWRvhirBwoFKJbZwQ@mail.gmail.com>
Subject: Re: [PATCH v2] cpufreq: e_powersaver: Release ACPI data when BIOS
 limit lookup fails
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: rafael@kernel.org, viresh.kumar@linaro.org, rafalbilski@interia.pl, 
	davej@redhat.com, linux-pm@vger.kernel.org, 
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 3:19=E2=80=AFAM Haoxiang Li <haoxiang_li2024@163.co=
m> wrote:
>
> The resources allocated by eps_cpu_init() are freed only when
> acpi_processor_get_bios_limit() succeeds. Also release them
> when it fails.
>
> Fixes: 27e954c24167 ("[CPUFREQ] e_powersaver: Check BIOS limit for CPU fr=
equency")
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
> Changes in v2:
>  - Fix a nit  in commit message. Thanks, Zhongqiu!
> ---
>  drivers/cpufreq/e_powersaver.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/cpufreq/e_powersaver.c b/drivers/cpufreq/e_powersave=
r.c
> index 54689ebadeb2..da2bb6d7dd15 100644
> --- a/drivers/cpufreq/e_powersaver.c
> +++ b/drivers/cpufreq/e_powersaver.c
> @@ -284,11 +284,14 @@ static int eps_cpu_init(struct cpufreq_policy *poli=
cy)
>  #if IS_ENABLED(CONFIG_ACPI_PROCESSOR)
>         /* Check for ACPI processor speed limit */
>         if (!ignore_acpi_limit && !eps_acpi_init()) {
> -               if (!acpi_processor_get_bios_limit(policy->cpu, &limit)) =
{
> +               int ret =3D acpi_processor_get_bios_limit(policy->cpu, &l=
imit);
> +
> +               eps_acpi_exit(policy);
> +
> +               if (!ret) {
>                         pr_info("ACPI limit %u.%uGHz\n",
>                                 limit/1000000,
>                                 (limit%1000000)/10000);
> -                       eps_acpi_exit(policy);
>                         /* Check if max_multiplier is in BIOS limits */
>                         if (limit && max_multiplier * fsb > limit) {
>                                 pr_info("Aborting\n");
> --

Applied as 7.5 material, thanks!
