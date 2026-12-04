Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415907;
	b=mzjlZCFLMP+JPjNpfFzq934mopiJzcJdf0uTDkM5N7s6fp2kTv0M/zJLk5YCpa1D0+0G
	 hecNPKQ7/d6kILZl8LtqkcCwqu2gNLzrEIMnKx3f+XOccouNZZmiTBFrA2sXteFglxoFR
	 qkccQjy9jJvbT7QmEsNYTAc4gI6GA1CovJ8e3kesShYcdVmMhi/w49An9QWqMtfjVWNyr
	 wz6p506khac5sIvwmfzK2nXd6XOMZ8H18wOq4oeYinkvPlDXW9CH2lit1+X8scKXF5zm/
	 Ko8lCrpXv47Ihp/EWNGq820cXzXKK4Oi5uHhRf/3TAFnKTkMN7VvsvyJBqQw0SEK+vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415907;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uU6ExYbaCrd4at2LQJnEAWJbBhIfb3UgGfd2zlxxZC4=;
	b=s0HG0elfM3OG3iK/l6i7aeq1i7WFpNCqMb/UvP3tf0cOj9RG3HS9t4wrUcQxO1YDdJ35
	 IHFVuGS9m0IijwJh0Lqn5/gMiJHXaJwx0stlo2M6qwW14uFSrcfpqETnXFlag5IXZnWr9
	 oR3VudUzN0i9okuKYaxD0frbIPhe8srsezO5hDcTBNeEx8hCxDNeRKIVK0qXGkkORfkUK
	 KiL1jRGBCgfffSNeAKAnikUmRsSBz2iWmKkwt8+yYAkTjF3m1n8Y8+RNhhgF2Ozo3PB7K
	 slOEAdS5tlFmQHJCnp0Sj9rCAxtBJhDg3Uenn6+JpnYQc0J8Ev7Q2J/I0i3hak0AZuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLnzXQNV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9A3606A32F
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 20:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLnzXQNV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F41E1F00A11
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 20:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796415906;
	bh=uU6ExYbaCrd4at2LQJnEAWJbBhIfb3UgGfd2zlxxZC4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PLnzXQNVIiwHbR0ST1qSP9dWHSWAs2NeaErBH9/wO/C2VikITbYRtPvFVlHsmP71T
	 tNffA/1bqGj6BULJ8sE0Z9koiEsGqrzWBlWkjnzSDdx2DD2DR56G4cE//Novs7Fkxn
	 clqZUo4vZeEtCrNxwWSy6iefimNQDClPeHDfCRK3m08i4j8o+r7sswW5QvhMJjDa9j
	 FyGllIIti9TfAiE7M+maXuX3DfABuLOqzpyXOKLMY+laJycxLh3AvB/V+fHM32mErj
	 yfHYBVzPnPOzxRtLs+XyshHcqKOCe/312sOuqhcyQkM3b6oOUxsSUKlIn0XCgMaQwy
	 9a74U9adkWcVg==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c335ff461aso649519e87.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 12:25:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFncsBCWNyKLE6wcUdTS7Y3g7a9q3ai83cXGcs6S4/dIBobmuhyeiKg+ZnH6Fb7ZDG1T+5+Cd2zfQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8rUDU8f7+ouNOj+Pe03Vd0PbrgjM8ZLDdGr9eHVTIIHYG3yKZB
	Suo+GP8nd6fVL870z6YrfYSoImq+9d0dkOAzmX6BPJ0zzQxQmN9LsoP+UZ4dpKXxPHkF8vGZloI
	xN8YuS35EJkCFrYjB48ckciBTdmwqDug=
X-Received: by 2002:a05:6512:2255:b0:5c1:4e4c:359c with SMTP id
 2adb3069b0e04-5c3861a027fmr815793e87.36.1796415905116; Fri, 04 Dec 2026
 12:25:05 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-4-lee@kernel.org>
In-Reply-To: <20261203195529.3063246-4-lee@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:24:53 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gqci3ap5aKY8fzX5CWy5M8613mwt8AQ1FzAwgQMa595w@mail.gmail.com>
X-Gm-Features: Aa3M54rnp7gK_8aujT_hud501lr3U3qRbUNwBI7DnNf77BgidvZAsifGzZVP8Y4
Message-ID: <CAJZ5v0gqci3ap5aKY8fzX5CWy5M8613mwt8AQ1FzAwgQMa595w@mail.gmail.com>
Subject: Re: [PATCH 03/10] thermal: int3400: Clean up ODVP attributes after
 unregistering thermal zone
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Matthew Garrett <mjg59@google.com>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:55=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> int3400_thermal_remove() calls cleanup_odvp() before
> thermal_zone_device_unregister().  A concurrent sysfs mode write can
> still invoke int3400_thermal_change_mode() -> evaluate_odvp(),
> recreating the odvpN sysfs attributes before priv is freed and leaving
> dangling attributes that trigger a use-after-free in odvp_show().
>
> Move cleanup_odvp() after thermal_zone_device_unregister(), matching
> the probe error path.
>
> Fixes: 006f006f1e5c ("thermal/int340x_thermal: Export OEM vendor variable=
s")
> Closes: https://sashiko.dev/#/bug/linux-fb387528-ad8f-418c-b2af-878f7ad81=
af1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/thermal/intel/int340x_thermal/int3400_thermal.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c b/dr=
ivers/thermal/intel/int340x_thermal/int3400_thermal.c
> index 5d70301d4a3d..7cd533414973 100644
> --- a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
> +++ b/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
> @@ -668,8 +668,6 @@ static void int3400_thermal_remove(struct platform_de=
vice *pdev)
>                         priv->adev->handle, ACPI_DEVICE_NOTIFY,
>                         int3400_notify);
>
> -       cleanup_odvp(priv);
> -
>         if (!priv->rel_misc_dev_res)
>                 acpi_thermal_rel_misc_device_remove(priv->adev->handle);
>
> @@ -678,6 +676,7 @@ static void int3400_thermal_remove(struct platform_de=
vice *pdev)
>         sysfs_remove_group(&pdev->dev.kobj, &uuid_attribute_group);
>         sysfs_remove_group(&pdev->dev.kobj, &imok_attribute_group);
>         thermal_zone_device_unregister(priv->thermal);
> +       cleanup_odvp(priv);
>         kfree(priv->data_vault);
>         kfree(priv->trts);
>         kfree(priv->arts);
> --

Applied as 7.4-rc material, thanks!
