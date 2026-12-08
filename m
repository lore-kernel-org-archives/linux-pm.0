Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762664;
	b=AGCDDOijC5x4AcB+6DMj/jmASblMo25EnnjZN07zjI49DzqssjYthjCBgEb4C8Fx2s6M
	 W4yA5R1mphz9VDr0zc9zFHaoV/aEKIcgH+DVvV4hw72MtsZGmiX+vaWMsDOc0oCLo0H0Y
	 ErztSiSPKC9+XVPiFEYVBtA5RpnrbCcNfp5Aw4upaRQeWGgbinzYsT4TC86hi0fiPKijX
	 Uw7nkhrqaDdiDIwjQX7riSRR97zAl5MLmaiScT2360fIBmjOToAtnx0K72IbHZyiqPHUU
	 d7SNPTy2XH+L1sztmmfzyWfYT3cHThnPUCO8XK00XliuXyq+5TWEELKDyK5z3FObSKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762664;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I3GLZb5XptSQC6ds3mXKa4F6oAnCNuKCECWEfwYQpBw=;
	b=qPx8QD4rAaWZmNZQ5r5psD6jOOyV26rEsEvQ42nox7iSNS3NS6cC8ZhxCu+5tc4+0ftR
	 o6pX8A5gIeyUociEUE0wG5kOlWc4sbSrCBTlKfr07GtuHuFHSE9KWp1IgdzV21RS8ggxc
	 x//kSKMR/Qoio+pGmSOOtq9D1n+h1zwI3h8i86v40t8MerjEGaa8vHF8uzIERq6qe7enl
	 dxhImkuIgZMQaoOKvqe/e8gcW6BhJ6PPO3CFRht7ScR00C34ENQthP6cnxomvI1HxX+JQ
	 6sEdTdpk+JJSm3FrMlVf58jQboJn4hpkJ5NOu5QDqzN+e+NnEZ0P+a0/MO6N0oebyDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+UXmUo4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5155B606A31D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 20:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+UXmUo4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5E11F00A04
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 20:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762664;
	bh=I3GLZb5XptSQC6ds3mXKa4F6oAnCNuKCECWEfwYQpBw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=E+UXmUo4EoF/LCwjy9f9BhyVhK0s2+DmObmzEN8G5sySp83ktmw2Vxrem4rECZ2ZE
	 spg8+Zu+6vjZHuha90EpK00GDeCQRaTKzpXptXNHLUS7rK/apiD1kb3WUKyikEGzv4
	 9p3zdKdqLb6p56sxPSw/5F54inYDEyevioiZplJ69yH9S+v2YkNRSIbgZP+v8xIhLG
	 75AlfIFbH1aOnPBIuQya0YH2XWNjPJ3xB2nlpXFVMPWbKIUEH3T3W3GyaP5TqkmS4Y
	 ZtpaUJFDFpSa99F1wy8VqMJJFhYzGThWZ3eJoF8gPUdWxh08xFzC7XtxYfzs0tyVOm
	 x1JekcWk/XQow==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so16668e87.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 12:44:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF/D+AI+3IPLxkt4s61kUJVIenSv7LfKzTp31nPiNQrQPzrHqAQ2Q7lz489gxSs1XBXks6jIKWEyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqzSR7LDJfxZ5CIH/qoQY2qYoqdYcteBCgW2A4dzSVfQAPr9YK
	g8RgHodwermr9tU1af8cFKKNwD6PLeO50XBavSPtJ9szXIbTjM1WfaHCbT9asr0zp6QXph9WFCc
	YskmbqSzXjn9Te0Z2zM9g7FQIugaqfB8=
X-Received: by 2002:a05:6512:3b1f:b0:5c3:9b93:c25e with SMTP id
 2adb3069b0e04-5c3b4bc5f90mr123948e87.19.1796762662615; Tue, 08 Dec 2026
 12:44:22 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <05455f0f-d86b-4a67-844b-5dd364dbedc3@linuxfoundation.org>
In-Reply-To: <05455f0f-d86b-4a67-844b-5dd364dbedc3@linuxfoundation.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 8 Dec 2026 21:44:10 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gXH8cbvQC3qW_SM_oPU2fozEdbsVaakV2-Vj9_0=PVrA@mail.gmail.com>
X-Gm-Features: Aa3M54q_4j-fwM4hNO8y2rL-4Xanxg4IGLdlwkfV7oHgeXfyHsndAqBavnOVVx0
Message-ID: <CAJZ5v0gXH8cbvQC3qW_SM_oPU2fozEdbsVaakV2-Vj9_0=PVrA@mail.gmail.com>
Subject: Re: [GIT PULL] cpupower fixes update for Linux 7.5-rc1
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, shuah <shuah@kernel.org>, 
	"John B. Wyatt IV" <jwyatt@redhat.com>, John Kacur <jkacur@redhat.com>, Thomas Renninger <trenn@suse.com>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Linux PM <linux-pm@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shuah,

On Tue, Dec 8, 2026 at 12:13=E2=80=AFAM Shuah Khan <skhan@linuxfoundation.o=
rg> wrote:
>
> Hi Rafael,
>
> Please pull the cpupower update for Linux 7.5-rc1.
>
> Fixes to build failure using musl failure by including stdint.h for
> int64_t in the CPPC helper and a use-after-free and stale limits in
> frequency-set code path.
>
> diff is attached.
>
> thanks,
> -- Shuah
>
> ----------------------------------------------------------------
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>    Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>    git://git.kernel.org/pub/scm/linux/kernel/git/shuah/linux tags/linux-c=
pupower-7.5-rc1
>
> for you to fetch changes up to 4dc30570ed7d65a13bb68048ae3a3451265b6533:
>
>    cpupower: Include stdint.h for int64_t in the CPPC helper (2026-11-23 =
14:00:23 -0700)
>
> ----------------------------------------------------------------
> linux-cpupower-7.5-rc1
>
> Fixes to build failure using musl failure by including stdint.h for
> int64_t in the CPPC helper and a use-after-free and stale limits in
> frequency-set code path.
>
> ----------------------------------------------------------------
> Florian Fainelli (1):
>        cpupower: Include stdint.h for int64_t in the CPPC helper
>
> Lukas Beckmann (1):
>        cpupower: fix use-after-free and stale limits in frequency-set
>
>   tools/power/cpupower/utils/cpufreq-set.c  | 15 +++++++++++----
>   tools/power/cpupower/utils/helpers/cppc.c |  1 +
>   2 files changed, 12 insertions(+), 4 deletions(-)
> ----------------------------------------------------------------

Pulled and added to linux-pm.git/linux-next, thanks!
