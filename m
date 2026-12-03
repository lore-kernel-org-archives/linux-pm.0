Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307854;
	b=UWImYMZAA80vqfCKp4HvKAvO0gfVGrzZcJJFdZdiw3NO/PFkt3MlAwdFS/3KM4QR+Wpk
	 AuJWHqNZ3KqT7SB/X0bGNUpCneTkQmKW2NUhSvobs7sYugS8qwJmKlRHa+gzNFJfjHWgi
	 wlUzyTzKsgJ50HsTuF7RvMmQFXzPaulqCS4pV1/TJI4uOwHDN2AvAKa/YfUTYrEWSnSo4
	 aB1Pbs0QRuTqKM6eVLNqjs2/oByFtdDCQfzP2EksqWl2XodNBQN1imwACHjPVmT+gq9hO
	 f6PESEKwVDxemx30BGOs0vbaA6rUbmbhWAVrUnOEE9JVW20EKXptMjXA0CI/Wo1utuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307854;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=/8D4+8w/E+DmSScHobGkDqM+kQ0/WDW0i7Ia5q2QPe0=;
	b=TDs2lUGjlq+ZLzoAODAngNy9vfucRneNGmL2lQ8GY6493uTdF87baeuTfxIx+bmhFL6g
	 tuxe5i7A3q6ca0CDehDHXpEDBKY8JJ80YE0ttc67wuyXcROud89qIeROcwgkflCcPgdzb
	 GAr7yJZxLIOd0CTygJLssVoBNgYincrhpwxBGPM/rpm7JjjnKupq69oQdu1gFHH0nCEPV
	 G7InS2H3GuAeeE8+ACXTZGF+ec+DtMc04l64M4BbxywqGUmjmX16O1X9qF/DPZtyNzLSL
	 5p2jBWRjZeai7Hpce7p5reD4ODo/nP5IsTvVLbmG39APCdbR5VhL/fRlGYfHVoCZKtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jpn1HuJS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F1A606A322;
	Thu,  3 Dec 2026 14:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jpn1HuJS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE4561F00893;
	Thu,  3 Dec 2026 14:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307853;
	bh=/8D4+8w/E+DmSScHobGkDqM+kQ0/WDW0i7Ia5q2QPe0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Jpn1HuJS/cNS5GFxjbfswtW2G6kPtVdoYaq8HvqylDkkNCR70ebqi5MAJxVFpuIxD
	 IRc+6qJJ0XsKSfwU1hp3Zo8ls567iBwSnuPgutO+u9F3uQ7bCNG1/kE6JFwMxe+RfP
	 MQLy8yv84vb15qgyOprTI+UpMW2m6Pzfc0DYjfWXqYFc4q5GhUdXKAx5Y5xkn27VYl
	 cPQMlyG8lOb4EOky1jPO3YcV5K1rzlJrhHSL0UueU0QRruN5tLXp1XeZ+htABb8fDh
	 v0mtq87CtI8MLYr5cmfu9DwQWmOGBkzUN389++9niAX11dEIwID2ciyCA3bQEcfMRJ
	 ME1qzU/n7RYBg==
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 1/3] dt-bindings: power: supply:
 samsung,s2mu005-fuel-gauge: add S2MU106
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Kaustabh Chakraborty <kauschluss@disroot.org>, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
In-Reply-To: <20261128-s2mu106-fg-v2-1-2c3142e05aaf@gmail.com>
References: <20261128-s2mu106-fg-v2-0-2c3142e05aaf@gmail.com>
 <20261128-s2mu106-fg-v2-1-2c3142e05aaf@gmail.com>
Date: Thu, 03 Dec 2026 15:24:10 +0100
Message-Id: <179630785007.127483.5667054817653920066.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-28 01:32 +0300, Adil Hüsrev Tepe wrote:
> The fuel gauge in the Samsung S2MU106 PMIC has the same direct voltage,
> current and state-of-charge registers as the S2MU005 one, but lacks the
> MONOUT averaging registers, so it is not fully compatible. Add its own
> compatible.
> 
> Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
> ---
>  .../devicetree/bindings/power/supply/samsung,s2mu005-fuel-gauge.yaml     | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
