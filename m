Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416960;
	b=LA33Pq8CHbgS4TAcUKDPW+gV+V3N3h9qCYJl+hPsACQiyh6pVQuaJBS44CJLqOp6LOab
	 2VUcEUR+emcH75MYMBftpjWlo7zg2yRHukMEkkUnl219tbvA+ueJo+JS7s5lnyRF1847I
	 YLuul/c/twXtgfvHZoiOFz5Vx8X/PQqkmscjZAALzqeTi3zXnA/y/Dp4ls9skI9J+jA/q
	 2f0mNLSt+OBUNh02AqpLy94em+Jb+ftV18cvXwLpIJOStYevUWSgQlHqVtnbDBnTakCe4
	 an5w4t1NrdU0I4M1g0Ilm4ezrjy+3xyAujgkxpXO51ooEGSZFzUJ1coMW2FcXBzFs8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416960;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ojkNKFs09NTdOHXbMaupKpZ8nallNM+HaENxTTYaACU=;
	b=w01wtzgxrnBviUVg3/LKUMgztTNrLnrepS1YEx8rrlAXtKvLOUXuwRgi07qRy4iW/Pxw
	 Muy/AOvIG7PkIBYZEkdiZN9sqU4QlbaEBbDzieTa4wx/KEMwfHFtJPX9iMCEf54IGZIyK
	 zvdyB41Nm1ug3GTh4W3IM5hBL+uUFPgAVC/ke9/4A/30N0UiwZX0+3RZ5fUuxevTqG7qw
	 dXk5tT0v8ahg5n4QQKlzO+2NIhfswwlWs4jyTAVZz/4QIo32x0keO2k/W004+RhRu5Qbb
	 YdTuD6bEF1C/R4YGlx13iQkCeleUx+ki1AxrzMOtu6KVoW/d+ENlepbYbBBDEGOdqzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYJnAPQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AA6606A32C
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 20:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYJnAPQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A041F00A13
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 20:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416960;
	bh=ojkNKFs09NTdOHXbMaupKpZ8nallNM+HaENxTTYaACU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lYJnAPQF2mkY8kSLO11EIFvjWAI6ld65o3sW87bezP4OZAVQ9NeOR0lmZ1livr1Vz
	 k/+VyLtwsIXYbny1Ce9/I030Avzb04AV6kiDW13ARu3ZK7oYmeG4HhRd2yWASUR+Wm
	 BifgSlHJAlcM074gQlvdR7TD+ffGi+58V6n+CD8bhYc1mCe9spC/CQ4LghqqxuE+N8
	 GNFS/m1wJBZ56nGsbuHAGecKH8KWC5h2P9592QFn3oEBusZTV7rV79iLnHAZ3VRh4L
	 QLIrZGHais++ycqlc3MCk2KF2dPKM/3wN0fQwVNWXFLkDbhlLKM59D77sOImIH9hLY
	 AgsZqs1U5ItuQ==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso1136947e87.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 12:42:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE8hT7jMgBJ+NR5CCQxzjU5W7adw8ENswGTfHHmdPBCkVP9CqBzXl1ffkdLc0TNVinqixyW/yt4Hg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+iIkcOVeDAAy39MUbEwRKBggKH69/r/T4ZAUfbyM5uF6eygI89
	My1o5QhRFUsp86gK8JGtdtynwQF7rU+qqkC47YUeFxwI4oT5pyugRHoMnnQcIkwF17fv++0L3AR
	wCkfjVxJHBPBLdUAfgWNfkAB40z1LNo0=
X-Received: by 2002:a05:6512:2216:b0:5bf:b996:d8ee with SMTP id
 2adb3069b0e04-5c3861b8982mr765810e87.47.1796416958892; Fri, 04 Dec 2026
 12:42:38 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-kselftests-cpufreq-exit-status-v2-1-d7ce1f091383@oss.qualcomm.com>
In-Reply-To: <20261204-kselftests-cpufreq-exit-status-v2-1-d7ce1f091383@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:42:25 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0j8ikt8r68OrF3sWde1GcNa7Of1R1rs7j7BhCZ5cFf5zA@mail.gmail.com>
X-Gm-Features: Aa3M54qcpWlkFOLEOuGy6vMQMoseB_fbz3MlO2GQJTTO2Ohk0H_y2zNE6ceNOjU
Message-ID: <CAJZ5v0j8ikt8r68OrF3sWde1GcNa7Of1R1rs7j7BhCZ5cFf5zA@mail.gmail.com>
Subject: Re: [PATCH v2] selftests: cpufreq: Propagate do_test() exit status
To: =?UTF-8?B?TG/Dr2MgTWluaWVy?= <loic.minier@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Shuah Khan <shuah@kernel.org>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-pm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	=?UTF-8?B?TsOtY29sYXMgRi4gUi4gQS4gUHJhZG8=?= <nfraprado@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:45=E2=80=AFPM Lo=C3=AFc Minier <loic.minier@oss.qu=
alcomm.com> wrote:
>
> main.sh runs do_test through tee and checks ${PIPESTATUS[0]}, but by the
> time the "exit ${PIPESTATUS[0]}" in the if body is executed, PIPESTATUS
> has already been overwritten by the [ test, so the script exits 0.
>
> The exit status of do_test() has been lost since commit 40d70d4d6097
> ("selftests: cpufreq: Write test output to stdout as well") moved it
> into a pipeline, so that its exit no longer terminates the script.
> Commit c7e84706fd3b ("selftests: cpufreq: conform test to TAP") added
> the PIPESTATUS check to propagate it, but the check never worked.
>
> As a result, when do_test() bails out, e.g. with "No cpu is managed by
> cpufreq core, exiting", the test is reported as passing:
>
>   # Bail out!  No cpu is managed by cpufreq core, exiting
>   # # Totals: pass:0 fail:0 xfail:0 xpass:0 skip:0 error:0
>   ok 1 selftests: cpufreq: main.sh
>
> This was hit on a Qualcomm Glymur laptop with CONFIG_CPU_FREQ=3Dy but
> without CONFIG_ARM_SCMI_CPUFREQ, so no CPU had a cpufreq policy.
>
> Save the pipeline status before testing it, so that the failure is
> reported:
>
>   not ok 1 selftests: cpufreq: main.sh # exit=3D1
>
> Fixes: 40d70d4d6097 ("selftests: cpufreq: Write test output to stdout as =
well")
> Signed-off-by: Lo=C3=AFc Minier <loic.minier@oss.qualcomm.com>
> ---
> Tested on a Qualcomm Glymur laptop without CONFIG_ARM_SCMI_CPUFREQ:
> the bail-out was reported as "ok 1" before this change and as "not
> ok 1 ... # exit=3D1" after it.
> ---
> Changes in v2:
> - Point Fixes: at 40d70d4d6097, which introduced the issue, and explain
>   that c7e84706fd3b's PIPESTATUS check never worked (Zhongqiu Han)
> - Link to v1: https://patch.msgid.link/20261202-kselftests-cpufreq-exit-s=
tatus-v1-1-05e9c2a9a075@oss.qualcomm.com
> ---
>  tools/testing/selftests/cpufreq/main.sh | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/tools/testing/selftests/cpufreq/main.sh b/tools/testing/self=
tests/cpufreq/main.sh
> index f12ff7416e41..03163cd7813e 100755
> --- a/tools/testing/selftests/cpufreq/main.sh
> +++ b/tools/testing/selftests/cpufreq/main.sh
> @@ -207,8 +207,9 @@ prerequisite
>  # Run requested functions
>  clear_dumps $OUTFILE
>  do_test | tee -a $OUTFILE.txt
> -if [ "${PIPESTATUS[0]}" -ne 0 ]; then
> -    exit ${PIPESTATUS[0]};
> +ret=3D${PIPESTATUS[0]}
> +if [ "$ret" -ne 0 ]; then
> +    exit "$ret"
>  fi
>  dmesg_dumps $OUTFILE
>
>
> ---

Applied as 7.5 material, thanks!
