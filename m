Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881464;
	b=G9/bz0Umksggbt45dGJ66wSubaOitFSOSmgYBu/1Fwy9Y7+Kf6JWhnrYV1mUBFvuzEPp
	 awbAJLU8rM9SV8X2u7VIavZhaMjWY34XZZsWII0oT5N/jhbtRsN058O9v/RscmcwAYdw2
	 1TlvQSDolS21eE3nqxgKjkInaHtUiekkmCfD6Zt7RbB3r8H5ZGKYAHMjIkp5dtDlNZYrs
	 oKCgAKLjeKKetXa0o0KEeqZwJWiFLcP1Nr7ajYLw8DK+JO9BmmKqJlxVHbRy5nFXe0ypn
	 0TywLQrVcCnCZ3pBbBwPRANZvFvcAXXOQVkzltJgBWJzPgHvFoz0U3cArE7GwFGJ25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+ZZtPCHyN2YxhwWEcZ1xRwHbo/bfYwFwY5HiXN3uU6U=;
	b=dR07l0TMjFvXpfMz3mup3N1TTStT/qEwjhZurc7a0AlLa03LUE1KuXguHm877gZSf9qu
	 VhJeYEzj6JQOdh7dlzEqhX0ikEj53qRf49vfyuGmnUUPjBCaO8FKqK3oSFKA4FAuXYf3r
	 dMLk2bJQ8/33Gn3ERC6+pnEeDRx5ybq/CpjhDk5o5VyR+z0D2vKTLiScCzH2McS6BLlLn
	 6BwLUXv8ehGHuNge7GPajk/HnPMUIVt6zvWBu5dM9h9GsvJ+z/Rwh4+KWPzi3bl4CtTeX
	 NDNUOnUnTKzcswmD+uCR8scQNCeNzUKczILGPIxiXXccBF2wHc8wGepMRe3yELcsNYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O9sUDbBy;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083E1606A330
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 19:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083E1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O9sUDbBy
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38acbc73b74so537000eec.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 11:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797881462; x=1798486262; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ZZtPCHyN2YxhwWEcZ1xRwHbo/bfYwFwY5HiXN3uU6U=;
        b=O9sUDbByPRtvUMTY50XVjeVB9ISuNyc3bGlwiredFlvog+Xt0MM4EgxN3zyqkDKRBi
         ILIDfTPXmkuZVn44Wwiun5RxfkIkthMb+9XA9PS0L4ByprYtPyLFjpd/A/q1310lAWqj
         Bsyk1jJ1vZfUH7pY+69poge9oD6Y5eUXCObMw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881462; x=1798486262;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZZtPCHyN2YxhwWEcZ1xRwHbo/bfYwFwY5HiXN3uU6U=;
        b=pdzYrj88yYXKjbDLDxj784YJX7VLt7ZNrMLhjbWMVIDGyhO5Cj4ybUtCjOUCLBC2zK
         OqRx/o1/mehhBtXMCqCytNCHig2Ng9zCKTBzJzQ52RjIG6BdAmWMDnybsjCrpUGCQ5pU
         VnIJhOtq8u73XyZ+M3jmjzzZfHuXRMZxM8ORjOdVG7WLiTqnVi6rHRIuUqJGkEoVT80j
         UHLHwJDlV3q23XNChkBPsxFdd4OLd9YhGqdaEifH7m0WhxgKailGdh0OReha/XaVhHae
         GPtPSaN59qBJ1JFigdfKB4XViPTTb7LhUZ22TT9OEQ6/gruBmKg8NeRLJzFzOLKGmtvP
         KZqQ==
X-Forwarded-Encrypted: i=1; AL+hErEW1zDNmBoYXCZFWa6ZkRWDHH7r7n7F/Vn50u3E7ZWrF/Hp8zTtM5ZqeKXzdb7Njzl9Kk8+ixBtUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHecxHGwHvLo0qfppRIHRm9tWDXw2ycWZ3TzW6yJHHbzNWbmgCS
	TgaodHAzVh8DxC/3qsYIJOQY3A8YGXF/dW+FUI+f4a5z/V+QtHljpeQY7vFZhI/9Fw==
X-Gm-Gg: AZFdTZfmPSF2K0rlDT65X9lRb1ffUx1iQ0o8MbxEqMYgNTIDBp4sKZnyFJWVvoKmr3v
	0JAYyKPoYs5c9X+R+AKs3/a6tYwk2EM/dp/LQAvINlONXurmaNdBIl8fn8VcGLF02U0WpMEULYi
	c7u5nq8csiYzeArXgiJaoJS8Zmm7TP6D5halAmFHZL5PsIkMsPdzGlThhWK7tnjLVD0f8RaA9Vz
	N8GY2Q/zkMNtkdlLEgcguB/CVh5tvc12IpW9REukxM0l7Q0n0fTHgpF3flwbAZf7pSnklQ8x1zQ
	N7kXVoeGp2E9io9ntrLh3EQfLeEOJ9TvOx97vm8PvJih3UuP321/rAHt93r1hrA4LsqfVicyoVV
	tae20lJWgNPWD9MO3EB2AJBMzezS0toSW4jp80gP18TkgC8Blm1nFWrYRm5UaYS9Dp8SEfkDRZ/
	HpQPRIPNuL5bNp8ZMte0Ric4TCKyoYk3SGuXjPWkVe64EhO/wtLILqDOii5uGCZ/j1Fb8P6r+Ww
	tGHa2yqnXz8joUPn9+aKt14z0O8VS2hovg03QWVZNSlo9OZpqoWgrmUP/gtJQbp1KYTCKBwX0Xx
	0A+Lqf8wL6ntmvAVckPFb4ILimdcUpjKRABN+EsBv1d7PJdFbNHvTnJdaegUMhvvK3CFRWEqt5W
	Mvdd53Oh8YswXqEI=
X-Received: by 2002:a05:7022:296:10b0:1b7:ab79:3321 with SMTP id a92af1059eb24-1c8b6996b99mr861192c88.9.1797881462077;
        Mon, 21 Dec 2026 11:31:02 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:9164:bb6f:9ecf:a6e8])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1c153320c87sm27503013c88.0.2026.12.21.11.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:31:01 -0800 (PST)
Date: Mon, 21 Dec 2026 11:30:59 -0800
From: Brian Norris <briannorris@chromium.org>
To: Quan Sun <m202672221@hust.edu.cn>
Cc: broonie@kernel.org, linux-sound@vger.kernel.org,
	linux-pm@vger.kernel.org, srini@kernel.org,
	linux-arm-msm@vger.kernel.org, lgirdwood@gmail.com, perex@perex.cz,
	tiwai@suse.com, cy_huang@richtek.com, rafael@kernel.org,
	ulfh@kernel.org, dianders@chromium.org, M202572300@hust.edu.cn
Subject: Re: [PATCH v3 0/6] ASoC: codecs: Use cached regmaps in runtime PM
 callbacks
Message-ID: <ayl-c-TCgxZxN-qM@google.com>
References: <20261221033806.102-1-m202672221@hust.edu.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221033806.102-1-m202672221@hust.edu.cn>

On Mon, Dec 21, 2026 at 11:38:00AM +0800, Quan Sun wrote:
> When a codec is unbound, devres detaches the regmap entry before it
> runs the cleanup action registered by devm_pm_runtime_enable(). That
> action can trigger runtime suspend. A call to dev_get_regmap() then
> returns NULL even though the regmap is still valid.
> 
> The three WSA drivers already keep the regmap in their private data.
> Patches 1-3 use it in both runtime PM callbacks. Patches 4-6 save the
> regmap at probe time for the Richtek drivers and use it the same way.

Series looks good to me.

Reviewed-by: Brian Norris <briannorris@chromium.org>
