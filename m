Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523861;
	b=uCQ/9Pd235qWohLt18+rZo3mWx2NtBG77QtMqvhNpgD/YBWjfvjXfOlG/9mlzDlMc33a
	 eIH8Dl1eMyVcUvwj5JQG1D947YAv5JevsleIShJdA8pyiETCcD2fF6hJNN7kRvejazbQq
	 R7I7NjVt01yL0r+KECuOaVA3geQ1LwypWg/W0YFlaWjFIS0o0jCu8PrUa1/ExTNWFMsnr
	 yGi4tP2mj0OAc+8SulhhdEKYGEyitvkiUd2oZYlqKtECy9TfjUUsSfP+8jIhNnElmM/jM
	 ccTVESG8koad/kJD6ElOuFwsOs+3K6IYtMEl4yWaLowqEf7BoYUA8h/iPbhH3w+3Osw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523861;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=2AwjztxOW6ppXPMOsi9ZwOtwlaadAN8j4NhODavmZ+k=;
	b=dpBK/HOnwp7M04lsVzubQbLqv1zNRqww/DgeYKx1X/zVkfI1aFqNZdXlSdLPu2NvbL9w
	 3bH05eNvcRFbHQgMb63L3dhOShQ7L0QxDxb2p/V8klaug4yAEThlJemAh65wE0xQ/NKUh
	 O2qTRbLzL4Z3G4h579N/Nkx+/V7ulgmM8/0U+neGp9gfD6TmBPStzNXOakdINvGZAX3yj
	 DUvbXqd+efmSVoH9WQX3wn4W3qEGGAvOz9nKRCovGVefuKMtdDI2Y0q68JmZkoL8AuTO5
	 ayMNoI6svuDSiVHqFJQU2VgNivKTihV+Lze5RFxv97pDkgkRkFge4LKJLLIOjpvURbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCBC606A31F;
	Sun,  6 Dec 2026 02:24:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9B71F0092B;
	Sun,  6 Dec 2026 02:24:21 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id AD8E618205F; Sun, 06 Dec 2026 03:24:19 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, Aaron Kling <webgeek1234@gmail.com>, 
 Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, linux-pm@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261026-upstream-bq24190-ntc-v1-1-fdc12d795a99@tsv-stahl-riesa.de>
References: <20261026-upstream-bq24190-ntc-v1-1-fdc12d795a99@tsv-stahl-riesa.de>
Subject: Re: [PATCH] power: supply: bq24190: Fix NTC status decoding for
 BQ24193
Message-Id: <179652385969.332082.17132165211672859262.b4-ty@b4>
Date: Sun, 06 Dec 2026 03:24:19 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Mon, 26 Oct 2026 07:25:05 +0100, Patrick Fischer wrote:
> The BQ24193 has a single thermistor input and applies the JEITA
> temperature profile. Its NTC_FAULT field in REG09 is encoded
> differently from the BQ24190, which has two TS inputs:
> 
>   NTC_FAULT  BQ24190    BQ24193
>   000        Normal     Normal
>   010        TS1 Hot    Warm
>   011        TS2 Cold   Cool
>   101        Both Cold  Cold
>   110        Both Hot   Hot
> 
> [...]

Applied, thanks!

[1/1] power: supply: bq24190: Fix NTC status decoding for BQ24193
      commit: 6fc217ab2e32f913da74dfaf979844e3e5ac6999

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

