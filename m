Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920711;
	b=DBE9xxHr6jR5RhJE2Rs/Q6qNQ9DS2j9gyPba+foXzFuHgR25Hh3JyYMKnzrrBSFtRbwQ
	 ADvRRYbP47WuIVnnuCLLiAxjOVGeU0mLDKXTLgSl367jUqWVSuuFE4hMG6/rsjusZCPHP
	 EH0mvEV8Dff5oAUSLgOgvc2RMZ2RGSp9m4jDIPS0WctcN0EeZbxX6bhteAjk1PHfNj96G
	 0BTV0i6l024V6QlZrmtpyjQBGkv6vrKjtbQMmwbza3seDqSrSI3luAubikITyiih105T7
	 7VufhwrQyTHXun6P7PP72YNN56UGrmpDvdOGAcKk3gUea+XSEmwztrb9CoTUz0RTL8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920711;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XEK9ZSOif4ZZO7rNpF3YYIHOJ76YW+PTyhc7DtIH27w=;
	b=Fhf/L3EvO7EsXNFv52FtFty79VEsyElcr0sq1onU1nw4WFdKqJRQYaXLAg89pwTrza9m
	 3rDXuc7TIZp1+PmfUD3/qtlhyUdnTQas/wEoEYk3L5fdY3ROpqZ3MCCNJ88iPjqcZa3df
	 ArCfuEdLeUGJBThKeKvUoYqvhJAqix5jtQYGg2kSubE5b8A5lSMPttZU1eG6FOFvNx8Gc
	 DTTqibMFZEjnqbGAABmJDoJE3qESoWCM3UUmOxCQIj1is8eqfdGsSiO/1cpwbj+XIRA/5
	 +JKqvTjEu8xSnXt5GiDLhzEYmgqOJAfj9tYW/E7HqyKn/K1/GGA2j4PEvMFiVTAPFrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANhtwOlY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FD4606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANhtwOlY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6B61F00A07
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920711;
	bh=XEK9ZSOif4ZZO7rNpF3YYIHOJ76YW+PTyhc7DtIH27w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ANhtwOlYQB+mLrB8qNLhTJb2vw4bvjjx82tBMCfTjvJQJyYrNFwixueB6Iqhu7EEu
	 4Slgw+N0CCW12/rfWctkB6Klsi6LoxmfdGyLKc7ec4dC1mdv8SIFiV++AEwPdSLwjp
	 qWTKM3AI6C/feC7EqrnbZoC55xYbAYIgyx16cmgUGo1j/vX//tyjtQuXt2LPKHh5/b
	 gLOfnAfBiYIWo4H2iyB3rUrtjwZgW5qlvdZPjmqbsFy2dVKI5x2KGOfpBU7LirKiPS
	 m1kk7vU7oNW7GzzQnMufOu57VOMmI/PhzgRaYl0dzDvVf1aMOMWPOI23KjNtUdypnt
	 8q9xTSUC9jWUA==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so1559567e87.2
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 08:38:31 -0800 (PST)
X-Gm-Message-State: AB4q+uGElPHxqrlNqT19IEa4SdGmE+9qGhdgwu6qAXQPsuaRss9ygR3o
	Rwe+bsdywl+4XHSAixYhNwYYXMQnnrSnmDCsEtnzpiwCmGf/USr1D+T65oM6viQXnpG2gzv3bbQ
	QkgQkcb3yWbG88cA0OhM0GVnpRbxS2l8=
X-Received: by 2002:a05:6512:3d0c:b0:5bf:a34d:5961 with SMTP id
 2adb3069b0e04-5c3b4a70e84mr1740261e87.1.1796920709611; Thu, 10 Dec 2026
 08:38:29 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <14142601.uLZWGnKmhe@rafael.j.wysocki> <179690393688.2286038.933890931959819301.tip-bot2@tip-bot2>
In-Reply-To: <179690393688.2286038.933890931959819301.tip-bot2@tip-bot2>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 10 Dec 2026 17:38:16 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gEso86hG0nHDG6jOt8DzmfL_zc7yuoDLi5t25s+6XerQ@mail.gmail.com>
X-Gm-Features: Aa3M54q-xRJwu8Bq_WWNo8RJlHrKycQxgzs6EBCN1WzzjhigB68TdgIQWNksCvw
Message-ID: <CAJZ5v0gEso86hG0nHDG6jOt8DzmfL_zc7yuoDLi5t25s+6XerQ@mail.gmail.com>
Subject: Re: [thermal: thermal/linux-next] PM: runtime: Add memory barrier
 before reading last_busy
To: linux-pm@vger.kernel.org, daniel.lezcano@kernel.org
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Brian Norris <briannorris@chromium.org>, 
	Ulf Hansson <ulfh@kernel.org>, Lukasz Luba <lukasz.luba@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Daniel,

Why is thermal-bot sending out messages for all of these commits
present in my linux-next branch?

Is that because you have merged my linux-next branch into your
linux-next branch?

I hope you realize that my linux-next branch is going to be re-merged
and the material sent in my pull requests will be still merged
differently?

My linux-next branch is only for merging into linux-next, nothing else.

If you have merged it into your linux-next branch, please undo that.

Thanks,
Rafael


On Thu, Dec 10, 2026 at 12:59=E2=80=AFPM thermal-bot for Rafael J. Wysocki
<tip-bot2@linutronix.de> wrote:
>
> The following commit has been merged into the thermal/linux-next branch o=
f thermal:
>
> Commit-ID:     747588f60342a50462aa97378419869dc9db89aa
> Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/li=
nux.git//747588f60342a50462aa97378419869dc9db89aa
> Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> AuthorDate:    Tue, 24 Nov 2026 16:31:51 +01:00
> Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> CommitterDate: Tue, 01 Dec 2026 21:48:53 +01:00
>
> PM: runtime: Add memory barrier before reading last_busy
>
> The users of pm_runtime_put_sync_autosuspend() and
> pm_runtime_put_autosuspend() can expect that the autosuspend delay of
> the device will be respected after calling one of them because they
> both invoke pm_runtime_mark_last_busy() upfront.  However, that may not
> happen due to a leftover autosuspend timer running when the last_busy
> update takes place, in which case rpm_suspend() triggered by the timer
> may run in parallel with the lockless last_busy update.
>
> Namely, the last_busy access in pm_runtime_autosuspend_expiration()
> called by rpm_suspend() may be reordered before the initial read of the
> device's runtime PM usage counter in rpm_suspend(), and if last_busy
> gets updated between those two reads, the update will be missed and the
> device may be suspended right away.
>
> To prevent that from occurring, add a read memory barrier before the
> last_busy read in pm_runtime_autosuspend_expiration() along with a
> comment explaining the reason for adding it.
>
> Fixes: b3db492e8335 ("PM: runtime: Mark last busy stamp in pm_runtime_put=
_autosuspend()")
> Fixes: e24e0630b5ba ("PM: runtime: Mark last busy stamp in pm_runtime_put=
_sync_autosuspend()")
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> Reported-by: Brian Norris <briannorris@chromium.org>
> Closes: https://lore.kernel.org/all/awC0tcqgq2KvCyxO@google.com/
> Reviewed-by: Brian Norris <briannorris@chromium.org>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Link: https://patch.msgid.link/14142601.uLZWGnKmhe@rafael.j.wysocki
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> ---
>  drivers/base/power/runtime.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
> index 0b15c71..c295acf 100644
> --- a/drivers/base/power/runtime.c
> +++ b/drivers/base/power/runtime.c
> @@ -186,6 +186,13 @@ u64 pm_runtime_autosuspend_expiration(struct device =
*dev)
>         if (autosuspend_delay < 0)
>                 return 0;
>
> +       /*
> +        * Prevent last_busy updates occurring before the rpm_drop_usage_=
count()
> +        * invocations in __pm_runtime_idle() and __pm_runtime_suspend() =
from
> +        * being missed if the last_busy access below gets reordered befo=
re the
> +        * initial usage counter check in rpm_suspend().
> +        */
> +       smp_rmb();
>         expires  =3D READ_ONCE(dev->power.last_busy);
>         expires +=3D (u64)autosuspend_delay * NSEC_PER_MSEC;
>         if (expires > ktime_get_mono_fast_ns())
>
