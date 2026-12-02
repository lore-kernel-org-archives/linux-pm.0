Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180928;
	b=gsP3zxDSHq/l8LF4gM+k58kBdFFV5p9sszozZT5b0ulfYJChUvPEbu55xb7tJXyfmrBy
	 zQdAVPKLN1OB5AhbSWBNxPVrsCYe5ohO/0zQ6YNU7sfUfsQOchFeL5MEgy1fCR4xqcmkJ
	 X/wu9TlCiLs0zSW4AMDCYMPAC0sakwwcGB1ox3JuNXZFe5gxsPshdGJFZ80NnTp1/r15z
	 pbdX5FfDyHOgB/U2yGLLUCX5eMB8ao37bIQk9a3f9fYxG/s6LzyV6m0KH18oGpzhrnY8H
	 H13r7KeJCPQh/6vWgQRRMH4SCQDwDKj/rUjYmm3KiDiDz9HVThnR+p2nLBicvA+8lzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180928;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=4Y3JDcZgIlCoZB3IzchEw2Ac0K+RyxrdVLkwd979tjA=;
	b=hKU/avF/NLH/MUXepstvtgXtR6k3Y6aPcY5T3kDhw7LBv4QbxyRmYp23s9UYBm1t8Mk7
	 z0b03qp8HSlQzHWLEU86Fc7INI3vhpGaSqXSPI6pXLWk4VYut/XD9pig8SMOh21/NA1es
	 FAkDAUsBhl7WCr6lYniA7IO5DQA3AwU9hkasrng2GS+i3tPBM+NbYiPfxP1dJbGg8RiVh
	 rOB4KXNGQMhgDzYlQGz5Dv/kmbLZPR8GhntkESyTFJ8Wj0r54PaczZ3yCPdPOEWx7SKgA
	 +6a3/rWfmUA+K1R8Qcw9Z7OCLvgfMAnxr+4tBr+VEWirLdKaKj9FlTW19ITFwnx0udg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51107606A6A7;
	Wed,  2 Dec 2026 03:08:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66141F00927;
	Wed,  2 Dec 2026 03:08:47 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id E1B45182062; Wed, 02 Dec 2026 04:08:43 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Maximilian Luz <luzmaximilian@gmail.com>, 
 Sebastian Reichel <sre@kernel.org>, Ricky Sorrell <rmsorrell@gmail.com>
Cc: linux-pm@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261116-surface-battery-suspend-v1-1-71862c94435f@gmail.com>
References: <20261116-surface-battery-suspend-v1-1-71862c94435f@gmail.com>
Subject: Re: [PATCH] power: supply: surface_battery: Defer AC-triggered
 update across suspend
Message-Id: <179618092391.51303.3493375846589812302.b4-ty@b4>
Date: Wed, 02 Dec 2026 04:08:43 +0100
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


On Mon, 16 Nov 2026 20:49:39 -0700, Ricky Sorrell wrote:
> When the AC adapter is plugged in or removed, spwr_external_power_changed()
> schedules a battery state update after five seconds, on system_wq. That
> workqueue is not frozen for system suspend. If the system starts to
> suspend within those five seconds, for example when the charger is
> unplugged and the lid closed straight away, the work runs after the
> Surface Aggregator controller has been suspended. The request then trips
> the WARN_ON() in ssam_request_do_sync_with_buffer() and fails:
> 
> [...]

Applied, thanks!

[1/1] power: supply: surface_battery: Defer AC-triggered update across suspend
      commit: 7b4221256a4ed1d0b90de3d1ea00ade25c29670b

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

