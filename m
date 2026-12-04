Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411695;
	b=gfXZ6+nFtcH4TkXlNMYfl4nCIRmvs0Sp5Viga1wW+Ei5JD28loxEoMsssvmsv9TsjgiI
	 Ylpp61UmIUzFHa0gKJdEH5+TIQS4St4iSAQ1Oq9v7OlrdEajfgilhqlJkH6F+CxoTa7ts
	 sM6a+gXBt9ytH/t4VyU8zSbboSofpFELtuNUHW6NRtRcYytSzXrdCVBJHoI1LZgNEUCRc
	 LjAOW6ghCzTh3qEFWMO4wELWkU2bUVTIZl1J71Bo0fwsSjMSkjV6IJeH0Ss1lTGus7noM
	 QN9l5RZJXcbBynfZAlG9/9oHaovMAizkEwPeCwmvj9TzTACDa8nqo+TfhWPPGALZD0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411695;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kT0t3IWbhXQrNUx83c+x/6/8jFZuKYAapu2Exocp96w=;
	b=0IQ3u6QApw4eHEfv1LO6M9XahI4NUCxBQP1RGj1QCy5YF7C9pSZM67h7BK2jYtRCixFi
	 z37c+aJkGIyJkbSRGSLQlY2l0Ei7gvU9A5R/66r60RtA1ZOSejZ4+Z3p0QNW7yiGQfsAB
	 cCWSFnCc9sNYHOM6lrCxzqi4EnS3gpwJ9eKkY5+HWrGhOxHWYKv+w5td1Y5xD2vW3vv5n
	 viLPttZzfMOOp8QTx4pLfAAWjyGa5jfJ4W+5AsV2124igaZ5uPn8gkMMFjmtxsH25uCCb
	 iuqVIs55e4ebq89pZqMs+PRGTLaZSr2TuVZX+yamP78I5D2td/mNk37LPIE+4NY0WdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCLj8YIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C451606A32D
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCLj8YIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0EEC1F00A06
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411694;
	bh=kT0t3IWbhXQrNUx83c+x/6/8jFZuKYAapu2Exocp96w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FCLj8YItyDOOGQaue3wAnc6aIySxpHgxSpruLz26Q5kd4sAgyUZaQvZv7jroYPfim
	 C2ipA75EO3fFfHEhS545yuKa5UpWjwTNFT4jVdMtvRowWcEOzDUvXOQ/qEyb7Mr87z
	 wKaSwfVOvMcptP1OPwgTiOgaM/BpwSAPlK4u0ZN3QgnR0AjZDVwO7YX+vxXu5+vJnE
	 +qQMNy8NMLztACr593BKy4UUy+KfndmwpRJpWtQICeuiWtT3E4dXR+x2ErZrKLiO7g
	 PFdJR6tAE5zl//RJSfklEf+4lGimOguS29oh3UxHfDhMpgHHOUmdv0nJqrugZcArEM
	 5Ght/7GIb/4jw==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso950898e87.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 11:14:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9TmgIPKveRo0crCjnARLohzpSc7mSc79J/IZdtCQ9k3+siqC7JJsjmfNyGOa4jXxpFDxS9pO4TA==@vger.kernel.org
X-Gm-Message-State: APuU4Z97visibL0MEXln0/neM04hLmCu947a7AZ7EaiQo0cXJ+WDcSwM
	0OaPpBRxWOE60S1RGYkwuZjobp53b8rcrozAdbY3Cc53dE0wc4fRZjQgcHBZ1Otcen1b9rR3l/f
	8iyPnOM9U7zZmSqjSFVMp8ynIWNdZsSA=
X-Received: by 2002:a05:6512:3b29:b0:5bf:d9bf:6605 with SMTP id
 2adb3069b0e04-5c3861e1925mr721227e87.61.1796411693273; Fri, 04 Dec 2026
 11:14:53 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203212737.1038294-1-sathyanarayanan.kuppuswamy@linux.intel.com>
In-Reply-To: <20261203212737.1038294-1-sathyanarayanan.kuppuswamy@linux.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 20:14:39 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0g0cTiieD6cWhaVnUCc8_cA=rripAcLCDjWt9XvdUS=gQ@mail.gmail.com>
X-Gm-Features: Aa3M54rAUX6ZH5g3hVikCxwPyVxNEChZbKGdgytc4hSVLLO9QbkKNYKzOf3qEq4
Message-ID: <CAJZ5v0g0cTiieD6cWhaVnUCc8_cA=rripAcLCDjWt9XvdUS=gQ@mail.gmail.com>
Subject: Re: [PATCH v1] cpufreq: intel_pstate: Add Coral Rapids OOB mode support
To: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Len Brown <lenb@kernel.org>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:27=E2=80=AFPM Kuppuswamy Sathyanarayanan
<sathyanarayanan.kuppuswamy@linux.intel.com> wrote:
>
> Prevent intel_pstate from loading when Out-of-Band (OOB) P-states mode
> is enabled.
>
> The OOB identification mechanism for Coral Rapids servers is the same
> as for prior generation CPUs such as Diamond Rapids. Add the Coral
> Rapids CPU model to intel_pstate_cpu_oob_ids[] to ensure correct OOB
> handling.
>
> Reviewed-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> Signed-off-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@lin=
ux.intel.com>
> ---
>  drivers/cpufreq/intel_pstate.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/cpufreq/intel_pstate.c b/drivers/cpufreq/intel_pstat=
e.c
> index f07739d187ac..805d47f352fb 100644
> --- a/drivers/cpufreq/intel_pstate.c
> +++ b/drivers/cpufreq/intel_pstate.c
> @@ -2732,6 +2732,7 @@ static const struct x86_cpu_id intel_pstate_cpu_oob=
_ids[] __initconst =3D {
>         X86_MATCH(INTEL_ATOM_CRESTMONT_X,       core_funcs),
>         X86_MATCH(INTEL_ATOM_DARKMONT_X,        core_funcs),
>         X86_MATCH(INTEL_DIAMONDRAPIDS_X,        core_funcs),
> +       X86_MATCH(INTEL_CORALRAPIDS_X,          core_funcs),
>         {}
>  };
>  #endif
> --

Applied as 7.5 material, thanks!
