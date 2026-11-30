Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045804;
	b=L2m0dEwICe1g7by+XmL73v/0FrVaTfBXCfpe1YmVW+IMsjDl4hLQ+2Qh6KRdvysbUiLc
	 vXtWC+PcdTofpNPRn9ZQPzc/aHwgH8EVZXTk2M3OuUNSS+ASA7/a8PFw8wi/PWrpN/bq7
	 4Vp7UUVa7nkH5zfeOqLE/w+aG8WJgYbvMekNwtiGZFnYio/3NC9ItabgDgzvERv+CmW2h
	 OSiHmXxEwZcqaqm572v65TNNkrsq8QPz8oeLagF1Wfp9jo180EyAYmc33i5pFHlVJqoiL
	 D9lI40GUndeshynSflTzh+ePpmk7vSpqugW/sVcPZ73chB04PFu090v62KhGf6yxE6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L/jcrQWV3MWPQaf0JQ06YrAHb8nwrS2s5CoM0FiNQBc=;
	b=t1tRUC0XDLwfK4FRhTLBiZr36DYhWGqqK0x7fIhiHTvkLQJ71sStQIiDf2zNfIK43zdC
	 u13A4HBYYJnyr0JoNfNVpWkcp5o2HYmY6B6CZm8tvBJfvNHishCEtpbwIMk32eBFZD+G9
	 SOdnf+AhldZy545Mc/JsarVMVpbMwhF4iYRe2/bvKq4b7ubnLQ55uIIMTS3NNacF5mXTq
	 cQW/8JLE3B9QPLW97d8BYEgjaAzWSg+azEZ74/X5vg9BAHmUCcWBvgOcfK7Zho93ItEqf
	 KiPCufq+y4FYFZg/0TFHZDFhuzbhLtbQZywSMGcAFd2Gy0O5WdNoSIDmzO7xM9rUCng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u22h+4Me;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C726606A325
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C726606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u22h+4Me
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8a52db5f9so12638098a12.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:36:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045803; cv=none;
        d=google.com; s=arc-20260327;
        b=ayldo8tnW40oapV4hq0ZJHNmiWY6XvPT6gvT6j3B0VifhhEoJGpipr3L0iwJfJMyJF
         53gZxpaBtka5ur/AMQBGKLQo5I48CrCR7/Y3x4I0Ay8TCy/BPl78FPGxJf0z0d1Q+seD
         xsQ5dBArfybApjzQe5QHMw/lxAc0wh46HpwFQVY5iSaSjVYSH1AP0SYqXxZnUm0kiRGH
         nxf3WWkdxIIGzoVlFGlTmlznifmCB0PmJHiA5s5ne8481f8nnEGfRPmoJK+d19I2HFMy
         0Pm2ypzPGBmf3Xm2e7v1qmZM9k5RnCpPVJlHB4BbXV1GLjUIpDnndyyD2eN5xNfgjbLK
         6hyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L/jcrQWV3MWPQaf0JQ06YrAHb8nwrS2s5CoM0FiNQBc=;
        fh=nfu+tyUc9MyaIG1hOLRHontXho2Geu17r7MSK7dTwMY=;
        b=oGUz+8QQIr7bn64FfG8KtXbjaD05NBW9fG1kIHna71mS+ccet2V5/TzpKQX85XO5DN
         ucEobKLtMe1euuNizbNyalqaNjOrIYbz3MneYzkOLsbS0HfSXkkscQaiS/4XwfWka2I1
         tL1SRaPj3+T/RmlBq6gr+bSM3f4r5nn+b23wN+3+srNF5QYScGBovHYHwEd24vWcK2Co
         XlBKIcUMFY0tYKnjxgyCHs19taWNMuU4in5LQF5Z0YePy5vHNO881qD/SEfPrLckHx9i
         u17os8l/2L00mvVeI+zcrzob6HYrA6VhGpqxqMCoZmWmVmMCbuND5KhEXin32RC0KGsc
         xZUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796045803; x=1796650603; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L/jcrQWV3MWPQaf0JQ06YrAHb8nwrS2s5CoM0FiNQBc=;
        b=u22h+4MezLxa/XJEUfC3X1MrvI/Y0SCkaNJRIycoBRglSvtNqNBORkeJZT1BWULn8o
         s+QtDGCwM3KoUQwQ3YUGw7UPWmILkvaLlTN95wyxX2Tmlvmr7xx7Ywd1OGOLiZeBJ4de
         1Re9kuvD7QHIE7+V7xchWQhdnVYfQSohDspefFtdPWHATcnAPmdL6hzy/zu1sIDi6ubS
         +LT2gsDcpdxxOC2aXXv4tWzKSClMb+3w0Z6nK29FJ+XUT2f6qSGypMJMkCs0YXBfijYC
         iIBHvIiHWXnVJ7AvSs3qaEGCu/RjCZHEqMU0qo7S5VWF0EnVxuLBdOues6OXVjyomW6S
         6wpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045803; x=1796650603;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L/jcrQWV3MWPQaf0JQ06YrAHb8nwrS2s5CoM0FiNQBc=;
        b=Bg58Wk61pSWqZhQ+bizdqoqrGJQGQbtJimC5mFGJNBcQPLuxVDJRtIYO/wO9FFps8I
         Ew3zMb1Eb/PO1dKhre51mo4Nob8pIJl4dH2VBVoZf82zVIm/vVh8jDBaqtR0P5p3wU6A
         2Sr4DkHdL9J6hA31ZJ8N9SfHMhUNzDfYVbbCEHbqoUbugA8agJzq8m9ZsB4dfIpIfUoi
         /haJWNUIfLFp7Hu1CgeD3EpOD6MGi6jcdVz1SZHPY9ck/9ASa/6JRk3ly+PDNZVxs7vf
         jcpPnb0NNrYQzUDio3XyQ0zp4P5n3JjwVslVRKId1d5OobEO/FKbXugh43Uz0igjbPBE
         VWaw==
X-Forwarded-Encrypted: i=1; AL+hErHzkwgGirgmFEcI3wuBPgbzLwTBgK7EmrnncSdqojrhKB/6HvOWbrYPZqqvkyGy59uDixgPCzXadA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9qhluKmCjCdc66uEcI4EbqzE5RqIEYByqD4XhrOas8Aywnoumf
	zo8ym0r5R35Tq/q+wvxq2RRf+d4Zocb5NlQGPxuKl8+kMlaf5/XqiFyP3jHwXrYNGhf/dly8pOd
	7O4uWRwu32SS3BhJRINdnv/XU4RE4U/y653SYD0SvQA==
X-Gm-Gg: AZFdTZfYWCdIlgtcZHLjbS7nB+U3yeDwmW2pQPNGHmfQ4oog+eXFN8jOp39EoweXdE/
	DwqPpNpo+ovbsdBQzf46vgt0jOlbelmFdoeagMmqaHydUGSfJfLPle+Qju/Ud9gqsstCAA11aK3
	UQ/P3zwqmX39oMj3fjV4Jqa8FWaizUF+OTISO/6Rf6RHNUHaaC+Xo9yUQbRwSqPUKce4VPLf5oL
	MBlWwQnDiSBoTK7yCwxKJTxtULgOlzXhNpQ9BXFrgkzkpYu9XX9gU7unP7h832rJGQ0rYiW5AyA
	1hyJPFiLLz58YJnrR1u8gk+n4zpBNhyQnGzRvALQn6KZBA6kDV8kGX26YxLBuOwTY4HgJubpNX5
	DP8UHUpuZ8NFx5hbEhz+9KF2tsoKPIxYgph4Pg5Unq0rOvIaTY/AWAh4AdrSW0R5tlarfaA==
X-Received: by 2002:a05:6402:510:b0:6b4:201f:17d6 with SMTP id
 4fb4d7f45d1cf-6ba37e69ce8mr18346796a12.16.1796045802059; Mon, 30 Nov 2026
 05:36:42 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129201053.80590-1-christian.loehle@arm.com>
In-Reply-To: <20261129201053.80590-1-christian.loehle@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 30 Nov 2026 14:36:30 +0100
X-Gm-Features: Aa3M54qh1bC8maQJ-6SUK2SZ75EW1c9qUUi9PPyiK_CX_32of3m6VrO6hDBi0kQ
Message-ID: <CAKfTPtDLD9EpwKWATHKGk4Uh_Ag7q7o_U8JAcdsvS+Cy_EmiBg@mail.gmail.com>
Subject: Re: [PATCH] cpufreq: schedutil: Allow use on UP kernels
To: Christian Loehle <christian.loehle@arm.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, mehmet.fide@gmail.com, 
	linux-kernel@vger.kernel.org, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, "open list:THERMAL" <linux-pm@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

CCing Rafael and Viresh who maintain this ;-)

On Sun, 29 Nov 2026 at 21:11, Christian Loehle <christian.loehle@arm.com> wrote:
>
> Schedutil was restricted to SMP when the scheduler did not provide
> utilization data on UP. Commit cac5cefbade9 ("sched/smp: Make SMP
> unconditional") enabled PELT accounting on UP, but schedutil's Kconfig
> restrictions remained.
>
> Allow UP kernels to build and select schedutil, including as their
> default governor. Keep the existing performance default for ARM UP by
> selecting schedutil automatically only on SMP.
>
> Signed-off-by: Christian Loehle <christian.loehle@arm.com>

Acked-by: Vincent Guittot <vincent.guittot@linaro.org>

> ---
>  drivers/cpufreq/Kconfig | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/drivers/cpufreq/Kconfig b/drivers/cpufreq/Kconfig
> index edc1299098d4..da6dd2acb3ce 100644
> --- a/drivers/cpufreq/Kconfig
> +++ b/drivers/cpufreq/Kconfig
> @@ -37,7 +37,7 @@ config CPU_FREQ_STAT
>  choice
>         prompt "Default CPUFreq governor"
>         default CPU_FREQ_DEFAULT_GOV_USERSPACE if ARM_SA1110_CPUFREQ
> -       default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if ARM64 || ARM
> +       default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if (ARM64 || ARM) && SMP
>         default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if (X86_INTEL_PSTATE || X86_AMD_PSTATE) && SMP
>         default CPU_FREQ_DEFAULT_GOV_PERFORMANCE
>         help
> @@ -97,7 +97,6 @@ config CPU_FREQ_DEFAULT_GOV_CONSERVATIVE
>
>  config CPU_FREQ_DEFAULT_GOV_SCHEDUTIL
>         bool "schedutil"
> -       depends on SMP
>         select CPU_FREQ_GOV_SCHEDUTIL
>         select CPU_FREQ_GOV_PERFORMANCE
>         help
> @@ -187,7 +186,6 @@ config CPU_FREQ_GOV_CONSERVATIVE
>
>  config CPU_FREQ_GOV_SCHEDUTIL
>         bool "'schedutil' cpufreq policy governor"
> -       depends on SMP
>         select CPU_FREQ_GOV_ATTR_SET
>         select IRQ_WORK
>         help
> --
> 2.34.1
>
