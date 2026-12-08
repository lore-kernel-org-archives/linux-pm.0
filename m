Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762339;
	b=dJKwVrC94OfgR5N/Svbq9UYW2valZYJzEFjn+TFSHee0F6ah1otXzOv5aZHDZERrvD3A
	 fLE+SJ6qImBnGleMmL0H9RTjcCb48jLP10aNEFFMaAI2m5P+rJ6m1hscLOM4AAAcmivDD
	 ae8SuM6qsd7+YGJnh++K57XO2sgOzL1jcDkFv9NhTzKe/VuJsD+rN/ahujZ5Z1sQVOcvF
	 lSIbltESCLdIgcAfF2ZHnwf4upFLZmXcB0mYAdNf8WOHdTF3JVulUI/lkuQrZfhYIen15
	 ElN5UMhOvoAsPHc5DrS83i30Spcz4y1c3Wk4NAw9ET6GogChi1HnVKSpWMggCKHhRNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762339;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UvHvAaz/eGovp0ZEjiHN9FWjgat/Rc+VkRhxWTXg2+Q=;
	b=rbeyEBzCYEUNbVP3Xvhc8cznIXuxo1nlfGoRE/iE8+F2QOwYkpIqc0HN9hMN0aLe/tKG
	 uzzEuWnI1+BW8CJyIaYVRl4gJ/W6GWHCWs3opxH4fPXmw7jr+7VODfUzAL+myBEqnf9+w
	 IZZF/ridCMYF4Ve4eg1aXm2iG1qloyRjj+/XwtUZhba4nCn6bTrWOlr+DwX2JPXLkzK+c
	 L4lq5CIdaEdkN7sBFZ9LWqfsmYDe9zK/2TOsCl+Y2vBfYItyqzOiDIhVN0Gqw7fpCC+QY
	 E41iO2xuwy3A4nFjMLuf0WIeCUbsQbRsXkQLSyp1FJOVGFfrSLHgirsTdfFYwOxfTjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSUq2+oh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8606B606A333
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 20:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSUq2+oh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 641161F0092B
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 20:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762339;
	bh=UvHvAaz/eGovp0ZEjiHN9FWjgat/Rc+VkRhxWTXg2+Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RSUq2+oh5nnJI8aFgT4gxUh6FtxU0VXPNdpMWN9BwLLVCZQd5GDddLOS5RUHu4PI6
	 5UnAIncWHZPgKvEUNbRaSutlh9pov6aW+0jMsYlPKuDn1VC8ez+gQ/P+1Hx/1CBGsN
	 3aI4gtuYv9i7ulXq+EEjUJaV8aUOo7kHOuhqQdl6vOCEEt1NAR9pS+gKZIkThE635E
	 6+vdUWOrgIDk0640HS4DzPjYl/oFQhKg6QPtvRKZdFVoQDujFFILb0QQIqMmy/t6wo
	 ebX5zGEj0rmMs0VLwZA+0perKevAAt+u+QPw9RbJcjBZNyXtN953xT6WGPJIdPwKya
	 flAQjASR7pC5g==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4fea434bso1168343e87.1
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 12:38:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEEqHwbhcSz+n4B6EeFOH7mbexCX/h6fFxzvxX/D9hgq7EgVqwZRhYyDVNZl2LOIgIB1gI7VPaAVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzwfDF3v9AAi9dbgL0ygIYAkuwp5d3eQTvWhtG+hbE5U0mqH/Z
	g8aMjAJVnyhpkkVz+8w7Q9UKEnUjGvDqs2eq5+aqUFDrNzP+rsbGs6XKBc1/tLddluGef56KrA/
	ppm65SGE0MEZOzCILFXZmupGWC99DfLI=
X-Received: by 2002:a05:6512:3e1e:b0:5c3:17b2:e3ab with SMTP id
 2adb3069b0e04-5c3b4bec793mr92877e87.5.1796762337781; Tue, 08 Dec 2026
 12:38:57 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <363d96f0-ab6e-4434-9745-577882f23726@kernel.org>
In-Reply-To: <363d96f0-ab6e-4434-9745-577882f23726@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 8 Dec 2026 21:38:44 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iR-+jhTyh1gpYxw+AaaMe+6NA44OOd4Q_iqPTDjKCvAQ@mail.gmail.com>
X-Gm-Features: Aa3M54rPNV1yzpozQpobM5lHOiXABrI7sNjDUigXI8eLIHOw1HBzzt8TdFPV-SU
Message-ID: <CAJZ5v0iR-+jhTyh1gpYxw+AaaMe+6NA44OOd4Q_iqPTDjKCvAQ@mail.gmail.com>
Subject: Re: [GIT PULL] amd-pstate changes for 7.5 (2026/12/14)
To: Mario Limonciello <superm1@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, 
	"open list:CPU FREQUENCY SCALING FRAMEWORK" <linux-pm@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 4, 2026 at 11:01=E2=80=AFPM Mario Limonciello <superm1@kernel.o=
rg> wrote:
>
> Hi,
>
> The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa752=
44:
>
>    Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)
>
> are available in the Git repository at:
>
>
> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/superm1/linux.git
> tags/amd-pstate-v7.5-2026-12-04
>
> for you to fetch changes up to 320d3b0a3b950c87c555333965895bb368b0bc06:
>
>    cpufreq: amd-pstate: Preserve names for aliased EPP values
> (2026-11-30 07:55:30 -0600)
>
> ----------------------------------------------------------------
> amd-pstate changes for 7.5 (2026/12/14)
>
> - EPP handling: preserve named EPP preference names for aliased values
> (Zen6),
>    restore original EPP state in the unit test, fix shmem_get_epp()
> extracting
>    the wrong bits, and require exact mode string matches.
> - Limit/perf consistency: snapshot policy limits when updating min/max,
> clamp
>    desired perf on resume, keep minimum requests within policy limits, fi=
x a
>    frequency unit mismatch in init, and guard a NULL deref in
> amd_prefcore_param().
>
> ----------------------------------------------------------------
> Christian Loehle (2):
>        cpufreq/amd-pstate: Keep minimum requests within policy limits
>        cpufreq/amd-pstate: Clamp desired perf on resume
>
> Mario Limonciello (7):
>        cpufreq: amd-pstate: Fix NULL dereference in amd_prefcore_param()
>        cpufreq/amd-pstate: Fix EPP extraction in shmem_get_epp()
>        cpufreq/amd-pstate: Fix unit mismatch in amd_pstate_init_freq()
>        cpufreq: amd-pstate: Require exact mode string match
>        cpufreq/amd-pstate-ut: Restore EPP state at end of
> amd_pstate_ut_epp()
>        cpufreq/amd-pstate: Snapshot policy limits in
> amd_pstate_update_min_max_limit()
>        cpufreq: amd-pstate: Preserve names for aliased EPP values
>
>   drivers/cpufreq/amd-pstate-ut.c | 63
> ++++++++++++++++++++++++++++++++-------------------------------
>   drivers/cpufreq/amd-pstate.c    | 59
> +++++++++++++++++++++++++++++++++++++++--------------------
>   drivers/cpufreq/amd-pstate.h    |  4 ++--
>   3 files changed, 73 insertions(+), 53 deletions(-)

Pulled and added to linux-pm.git/linux-next, thanks!
