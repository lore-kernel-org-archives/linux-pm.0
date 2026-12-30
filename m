Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624271;
	b=NpEdquWdyw1jONKwKuzIP+iZYXoGbrYQV4sowRi6UgTmaQ1ARhicwaNEWs0rpqUHyTNf
	 DGK/VIKCDFfi9cwGiMdIdAyHve3OzAP6seU+f/HBpAHulRydqOHNUeX58gz5iZqdBj+uw
	 M78hrP5oWY/JB/WZUzt98ZkwJnjyHTvEygQzH8dcx4DE/5cWLk5hjIv0hKOmVhXd4VREn
	 +c6j2u3GaGcSCQWvUOGTtaKVk3J90X6WLct/oZP1Mu2RkOk7CxFL8qVDAXpbfIUYCbsYA
	 6QybLnLU6oMwAwhMz1Japl6ZVA6PG7iPj1v8mCeiOFJf6S3OCnqwfH9K5h1+BdG+ozQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624271;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+zJKZ5tr5yT+pREd5mM+9DzUr09NT0G8sAtj4wANXgY=;
	b=n3gDV0TgGh8w9xvcN/EuKQTc1PhCBGqCsYPQOojdMtNVJLadv9ODJN7Aa6486Kv/yS+3
	 qiQSqVOpOnjKRe8ITZMMVBzZcXlns9HOcdhH281gfkcHqYqrMtQ0/MiTHcNwU4VO6O8b9
	 uzESFym4tu/s4aYrTR4JjmIVkAbgzogQVIGneMoyLKQH9NnYRPcwMrCIMNdm3FsfM05WE
	 uDquq+q1QIy6wGK98xVaX0g+AFeHFwnLsSyTZ/L4bz2AjRGKzh4TECOzxEsTXAu8ZiSKS
	 5qkIfACJU3KMLMgiG9gUHmZZFYz/SV0T62jD43iJyCYOcX2462vFqrIJbIfkAaI0HGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EslFstjF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCEA606A31F;
	Wed, 30 Dec 2026 09:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EslFstjF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550D01F000DA;
	Wed, 30 Dec 2026 09:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624270;
	bh=+zJKZ5tr5yT+pREd5mM+9DzUr09NT0G8sAtj4wANXgY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=EslFstjFtbFRcrjWf8GmkGJTkJpVPoLo+n+NBYOfdxAR6PHZFGQ4AxEzd4Jr2fPx6
	 7hrkUhgdqQbvVEsRacYeufxS8CrG6FtxjEAtlhzFaxgbtUirNzZkJ7lwAKRTRbzlAC
	 GWVtZ0YMef+gl2Jv36be6bL6HDrYm1baOjkwz91503P+sFJl28685isXqbtWicXn7f
	 BAWdqrw6VRhMcC43r774zcb+JvCyzNfhQ1ptQU48vvmKS6C6ZzlcRYVP/YLmTdSfJL
	 43IxJCqXIRfFnzCZnEbBjCNbxgNjtBNOw+kV8XlcatbxY5rxlPIs6hKDXKSfHlM/7s
	 6iy0Dost4Y9OQ==
Message-ID: <243908d9-433d-495d-ac7a-d4f14f12da04@kernel.org>
Date: Wed, 30 Dec 2026 10:51:06 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2] ALSA: hda: ensure PM runtime autosuspend is enabled on
 rebind
To: Joshua Crofts <crofts@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, "Rafael J. Wysocki"
 <rafael.j.wysocki@intel.com>
Cc: linux-pm@vger.kernel.org, linux-sound@vger.kernel.org,
 German Pacenza <germanp1982@gmail.com>
References: <20261230-sound-autosuspend-fix-v2-1-76dce9916fd9@kernel.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261230-sound-autosuspend-fix-v2-1-76dce9916fd9@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Dec-26 10:10, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call
> pm_runtime_dont_use_autosuspend() on reinit()"), driver core disables
> autosuspend on driver exit (unbind or probe failure).
> 
> For HD-audio codecs, autosuspend is configured by the controller via
> snd_hda_codec_set_power_save(), not in the codec driver's probe() callback.
> When a codec driver is independently unbound and rebound (for example via
> sysfs reconfig), snd_hda_codec_cleanup_for_unbind() calls
> pm_runtime_disable() so pm_runtime_reinit() clears use_autosuspend, and
> snd_hda_codec_register() later re-enables runtime PM without re-enabling
> autosuspend.
> 
> As a result, pm_runtime_put_autosuspend() suspends the codec immediately
> on every PCM close instead of waiting for the configured autosuspend
> delay, causing repeated resume delays during PCM probing (e.g. ~10 s
> PipeWire/WirePlumber startup delays).
> 
> Track whether autosuspend was enabled via snd_hda_codec_set_power_save()
> and restore pm_runtime_use_autosuspend() in snd_hda_codec_register().
> 
> Fixes: d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()")
> Reported-by: German Pacenza <germanp1982@gmail.com>
> Closes: https://lore.kernel.org/all/CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com/
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> ---
> Changes in v2:
> - Make use_autosuspend a separate bool to prevent tearing neighbouring
>   bitfields (Sashiko)
> - Add a mutex to protect power management operations (Sashiko) 
> - Fix typo in commit
> - Link to v1: https://patch.msgid.link/20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org
> 
> To: Jaroslav Kysela <perex@perex.cz>
> To: Takashi Iwai <tiwai@suse.com>
> To: Joshua Crofts <joshua.crofts1@gmail.com>
> To: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> Cc: linux-sound@vger.kernel.org
> ---

German, any chance you could test the v2 as well?

Thanks!

-- 
Kind regards,
Joshua Crofts

