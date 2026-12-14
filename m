Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256904;
	b=w6YylwPj9Lzc0xm/J7fzUwt6cxTEsea9SQgiBx7pTn9UGPNh+QE4mJMN1DTzjv51xyig
	 KywX522G/Do4VzcpqU9G6x9FAPsAwyaPJc71pE/FK2bYlspW8RS4m/CnMRJUXBKjOKHDn
	 8xCm4c7xkxj05j8C9nj2T8RBmuwX2KtBfZKPLkP1IdsetQFyRVpOMXIVnyNH2n//Fgarq
	 X6ThnEbg7cOa9LsUkFXT9SjwS+/xEo+uv9y2eJcB/FjDBR1ooPGl6/WI18RBXUb8lIteW
	 ecyj1Wy5gq2fUQxIVjuxCj3xgKSjMCJb53A6ln639duqP7RS2lN4qc8SKo9vCnl7Afg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256904;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eLPjTyoj9Z6MsxQddqZ293XCTdRKUA60FJca2aT7/1E=;
	b=DM0czK+njHmubdyt5TS9R3n47HZf7LSvcQ7tmxeCpv6hRflk0Gut5LYPmRL3QFu8RA/p
	 SxlCaIo0/5wIWkCO10R7RB3a/kjXUuLRo2v34172YdV58ZTF/xjFE80Ewztgwn1n/Kd+O
	 ALWiCaAIIRJO+iw7YuiSN3FnWGGb0xt3wKpxG2pHcIdd8Ob8o/Qvb3RIpaUKUFKD6doyL
	 /0/VI3rmcVpkLp4YteR28MirZ2j+Tby3uMzuvA3xLAIB5STAKR2f0lPhwKR4nki3BpNnW
	 vovz+xzEboBhr8loXJH7kQ7Vhi9cG5vtmaRGILixN6UWoUtE2UifXQq/W5/hxTmUkjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kjp23xjP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9777606A31D
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kjp23xjP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 587A41F00936
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256904;
	bh=eLPjTyoj9Z6MsxQddqZ293XCTdRKUA60FJca2aT7/1E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Kjp23xjP9qe0eOtMfsB7YjFuQO3ioUuhYuJKxJrgvBDLiGnjwHpNtqDu+3HdoNYea
	 byMENttIdnKPMKE5QL8Q+l7xf8JPnDKFdNfbKeQYl0c2Ulbh+oZZV9z3nAvhPn5Vx6
	 dtuBeoVmZLhgX1ca7Pf+R7El0t0s1oiFHTzFHVrdEpiIb3j5KsObXDMmOPlFHDZ3wi
	 c3BiQYLYETJLXz6V0wpX3bAL8VzHmNC/XL7GNJGpG2pNfjrQ78zNV0qC/kcYfBhHZl
	 gpUmIvceXs/78QrYXaKvalxG4XFVEakeSOZr022oqSsTvhkkATN7Eb9UweQ108HvDM
	 yDE9Mact0pJsw==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a4128725so2634133e87.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:01:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEa6BSSn4zQNILhlELed8K1Ac6YmzAQFHUo2DvG5P93SMFS3/LWX2M/cqsb+d+zAieyfmVRN2FbgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVEHcdNdpkh3wqyGAXrW5SHnV3+3IB+FiYundPzrvOyy7zuQ6J
	WyYKKoQ0BUrRpC3KJybnIGBDlZz8haE17TTi7gOvoLFl60lYBIh6KIHLSRalwGBCe+ZJ+eQW3nV
	Ica0JNIjhdABLPJ2KFdAP3+KdLp7Q4X4=
X-Received: by 2002:a05:6512:3d1b:b0:5bf:d9b8:15f9 with SMTP id
 2adb3069b0e04-5c515f5a083mr1776909e87.34.1797256902765; Mon, 14 Dec 2026
 06:01:42 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ax-ZOHY_yEJ4J7L5@vireshk-B250M-D3H>
In-Reply-To: <ax-ZOHY_yEJ4J7L5@vireshk-B250M-D3H>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 15:01:29 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hv-7Pfr+buHw-SinFeDCTD9i7HE1hn2HmbBmmSNKZj7A@mail.gmail.com>
X-Gm-Features: Aa3M54p4gke4jI4PFKMbQwTCYh-ndFXZ2Vnse0Zjma7QssFirePlPaVnJeZjzuk
Message-ID: <CAJZ5v0hv-7Pfr+buHw-SinFeDCTD9i7HE1hn2HmbBmmSNKZj7A@mail.gmail.com>
Subject: Re: [GIT PULL] OPP updates 7.5
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:22=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro.o=
rg> wrote:
>
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/vireshk/pm.git tags/opp-u=
pdates-7.5
>
> for you to fetch changes up to 5337bcb955a95c147463757fa3339cf203d1aa7a:
>
>   rust: opp: Handle NULL OPP in `config_clks` callback (2026-12-07 14:26:=
08 +0530)
>
> ----------------------------------------------------------------
> OPP updates for 7.5
>
> - Rust cleanups (Bilal Hashim, and Maurice Hieronymus).
>
> - Improve OPP DT bindings (Rob Herring (Arm)(.
>
> - Minor fixup in OPP core (Ziheng Wei).
>
> ----------------------------------------------------------------
> Bilal Hashim (1):
>       rust: opp: clone cpumask before adding OF table in from_of_cpumask(=
)
>
> Maurice Hieronymus (1):
>       rust: opp: Handle NULL OPP in `config_clks` callback
>
> Rob Herring (Arm) (1):
>       dt-bindings: opp: Allow 'clock-latency' with dynamically populated =
OPPs
>
> Ziheng Wei (1):
>       OPP: unlink opp_table from lazy_opp_tables before freeing required_=
opp_tables
>
>  Documentation/devicetree/bindings/opp/opp-v1.yaml |  4 ++--
>  drivers/opp/of.c                                  |  6 +++---
>  rust/kernel/opp.rs                                | 31 +++++++++++++++++=
+++++++++-----
>  3 files changed, 31 insertions(+), 10 deletions(-)
>
> --

Pulled and added to linux-pm.git/linux-next.

Thanks!
