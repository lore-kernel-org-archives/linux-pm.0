Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411490;
	b=v6dEZZ3qFSEya/o0AZslRHdKIsVBTGPJvqHc6w9kzTdg/Gsk+S7jd29wWDmc7ajgIKYi
	 vFdSLIJNi5jtKqcs7449MEfHRDPlRtsTdr32bw9UJtFMufGfYr5ETkO7XsCZAkEYO3G9P
	 N4UdP3f9SFF4h4SzuiqJYDZfoJoYK7CAH953XN9hd26n27wybOqGnGH6dURsNSVUdr0S2
	 Z2icdl1m2Rp4RfgU6c2o4NGBCA1uQMIHX6T6Eb3+RqpZGh7roBAUCjMx7lznH/9aufx8v
	 gmgzJc9lt1vu+vwvuT8oko2sXmWhaoT7YL87K6/+uagt6dp7mjwFCoQJr40wc4trExg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411490;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MVj/t+0++fQVsRVSZNW6aBCWNkST2p01A+0isA3HToc=;
	b=mUwf1ZLL6PljifRgvhVjRzDh9rTW2qp26xInAQWSG1wRTbD6JDC2vsjFIbqmHbOSrdLY
	 04ls6wyxxXGgfpct3XOXul+JAm8NaNpngAZFHeYkUgClO1wmrB2kTPkIohdXjB0nt9pd1
	 MtHhi7YmWeNsQ0BE5O56IUbnANq09JQkeVrXcuQ+ZMRaxOUwN5YeAaUiQMxkknwyVK0fJ
	 8v16cXHOuaGl9es5gNzEIZjq4zAKMB+5xM6/avTDWNpKVtvAbsLblBMOxzJMD/m09+UvQ
	 O2q9x3S6xSOWPgJaCk6II3E2Qk+yuaErId+ACw0O8KTbdc5XO+d6tczCYQsfVFwl9NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2A6XjNg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85BC606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2A6XjNg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0351F00A11
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796411490;
	bh=MVj/t+0++fQVsRVSZNW6aBCWNkST2p01A+0isA3HToc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=I2A6XjNgxrePaZnwwkFsdxNm3juCmEEzY77aRvazaZ9D2D8UhPw8re3cn5y+n+kAE
	 VjLeVXUY0DWU5mVNJuvfip17KRssZhiDnd0AV9N7zUMoJIExoV+qTwDAhRU4AqySJL
	 O4m0koYMTAysckk4c9hFPqlFVds1ouaXynOQSxvwyEBZSEDecRRJigDAq2p8lYuAkW
	 w+q0Sf0W0EHKYHnTX8TGgMfQIXaly3+m1TdT0iWXjyncKcgjtKg7NaskUwUjvEDOTl
	 1wELkzd4dljnh1AXz46mTR5nEfpIclTXNwwMJfVPsAYJELvblilqkmMskhRK+mgCW5
	 z0rbV0eNkLZPw==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c102ad8420so1011569e87.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 11:11:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEaRdwpR6tv41DkLzhNQ/fn5l7TQQPJsOYXET5RUP/HANohKGYynk6bnOkQj0AYAHy7Hrzwm9zTeg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+L69wrBD+jJO86pEZ3BI7Gss+FQe0jYVIM+ZWSWQtiQ1PtDC2/
	+/t3FXpVwVZ98KlnApWyUAPysMCqqFeKBXpVh3t1lBO/g7TJLtcIZvFmlIY/1m1x8skJfyeimpd
	Ai1j9yVFmmsw9JMaJJdKuLLCT/j+2Bhs=
X-Received: by 2002:a05:6512:3b11:b0:5bf:cf80:dfd8 with SMTP id
 2adb3069b0e04-5c38616c22dmr682467e87.23.1796411488686; Fri, 04 Dec 2026
 11:11:28 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204031926.278915-1-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261204031926.278915-1-jiangtianfeng@linux.alibaba.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 20:11:15 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0h5HpV-SteXBnHOq5HsEpuuodUtx9LUsr5EFeHHjgB6Ow@mail.gmail.com>
X-Gm-Features: Aa3M54r5gnCvkuYQLeYs6xtmgKvWSmME9N30tMzvUwiDUrf9hDpCi-HHMKMU4Fo
Message-ID: <CAJZ5v0h5HpV-SteXBnHOq5HsEpuuodUtx9LUsr5EFeHHjgB6Ow@mail.gmail.com>
Subject: Re: [PATCH v7 0/2] cpufreq: Keep global boost enabled after partial enable
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: rafael@kernel.org, viresh.kumar@linaro.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, zhongqiu.han@oss.qualcomm.com, 
	christian.loehle@arm.com, ananthu.cv@oss.qualcomm.com, pierre.gondois@arm.com, 
	zhangpengjie2@huawei.com, zhenglifeng1@huawei.com, zhanjie9@hisilicon.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:19=E2=80=AFAM Jiangtian Feng
<jiangtianfeng@linux.alibaba.com> wrote:
>
> This series treats global boost as a persistent permission that userspace
> can configure even when no active policy currently supports boost.
>
> The first patch initializes ret to 0 so the no-active-capable-policy case
> records the requested setting and returns success. The active-policy loop
> is unchanged: active, boost-capable policies are still updated through
> policy_set_boost(), and real callback failures are preserved. This
> intentionally removes the no-policy -EOPNOTSUPP result introduced by
> 77cf053b041f, which userspace sees as an -EINVAL write failure.
>
> This also handles the CPPC default-enabled case: userspace can disable
> boost before a capable policy becomes available instead of having a faile=
d
> write leave the global permission enabled.
>
> The second patch is the existing partial-enable change. If enabling at
> least one policy succeeds before a later failure, global boost remains
> enabled so that the valid mixed per-policy state remains locally
> repairable. Disable and no-success failure paths retain their previous
> behavior.
>
> The two patches are functionally independent. Patch 1 changes only the
> no-active-capable-policy case; patch 2 changes only a failed enable after
> at least one successful policy update.
>
> Changes in v7:
> - Keep patch 1 code unchanged and collect Christian's and Zhongqiu's
>   Reviewed-by, Viresh's Acked-by and Pengjie's Reviewed-by.
> - Add Christian's Reviewed-by to patch 2.
> - Rename the patch 2 policy_success boolean to restore, as suggested by
>   Viresh. Initialize restore to true and clear it only after a successful
>   enable, preserving the v6 failure semantics. In particular, an enable
>   with no successful policy update and every failed disable still restore
>   the old global value.
> - No functional change from v6.
>
> Previous version:
>   https://lore.kernel.org/all/20261201023001.1131130-1-jiangtianfeng@linu=
x.alibaba.com/
>
> Viresh's restore naming suggestion:
>   https://lore.kernel.org/all/axFKMdliDVkbXG6b@vireshk-B250M-D3H/
>
> Validation:
> - Executable boolean model covering 28 state/old-value/call-sequence
>   combinations, including no active capable policy, all-success,
>   zero-success failure, partial-success failure and same-value success;
>   v6 and v7 results are identical. This is a state model, not kernel
>   runtime testing.
> - ARM64 W=3D1 build of drivers/cpufreq/cpufreq.o with Buildroot GCC 13.3.=
0
>   and binutils 2.43.1.
> - Complete ARM64 Image build; size 43,010,560 bytes, SHA-256
>   070d6a30ab0343a584630737561a0439c8b2301735a0a881ac3a3f5049eabc5b.
> - Final v7 patches: checkpatch 0 errors and 0 warnings for both patches.
>
> Independent reviewer feedback:
> - Zhongqiu reported code reading and QEMU testing with a fake cpufreq
>   driver that injects ->set_boost() failures, including the no-policy,
>   partial-enable and online/offline behavior matrix:
>   https://lore.kernel.org/all/c01a0ff4-abda-4aad-9e29-e04780188edc@oss.qu=
alcomm.com/
> - This is Zhongqiu's independently reported testing, not testing performe=
d
>   by this submission. No Tested-by tag has been inferred from it.
>
> NOT_RUN:
> - CPU hotplug, suspend/resume, driver unregister/global-write concurrency=
,
>   lockdep and KCSAN testing.
> - CPPC, ACPI, AMD and ARM hardware frequency/QoS testing.
> - Local runtime fault injection for policy_set_boost() failures.
> - The existing policy-online callback-failure handling is unchanged and i=
s
>   not claimed to be fixed by this series.
>
> Qoder, an AI coding assistant, helped analyze the review history, design
> and draft the preparatory change, and review the state matrix and failure
> paths. The submitter reviewed the resulting changes and is responsible fo=
r
> the final validation and submission.
>
> Jiangtian Feng (2):
>   cpufreq: Allow global boost updates without active capable policies
>   cpufreq: Keep global boost enabled after partial enable
>
>  drivers/cpufreq/cpufreq.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
>

Both patches in the series applied as 7.5 material, thanks!
