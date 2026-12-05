Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494190;
	b=VvTc8APPYo1qCy+dhGtRJp2t3infScqW8PtcmOOIj01g2UP2Ulpnh8Utem3RIPjCz9s1
	 95QkqPNeXVWiC5ExXUxYBu1IAOJPLv1JGD72jc4kWIcxVdeazB8k+NqO8JqIAhOFd6OGh
	 9O6Pc7kUpZstr7eELhKoWBSu4dWwj8VnMYK8XCLMbaj2TcpaXxGQ/ulAFQsModyBtj8xe
	 ng4hVzcF1vgTxACDJ85SElYe6pXJ8YpQ+XNiqSC9EJaWV656U+sV599N1hEdZNicCAqYq
	 caq3w1xZqNifA1rTfTZld3Qmloj5F3l9dGWO7bgxUkRFfG7eQpKaHVRzUHQMz23vc4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494190;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=1A0WwMMCBEvqr0k9sM4Z0hyGo+NVdxm5i38/B4h0M3o=;
	b=Ntj2pGaekM4lOarI6C9X7KvDiiY6FIIxzoBdlLOLLcFDr/MByUnDvmdN84koeHZvIQhq
	 oD4j+9J1jGrGSOTZsTajM/CPotcVrRNxaNB6F9Ue16asUpx2w552aq68uyvEllRNzqB58
	 ZPzKcEbWgu1ydZtOnuUrQZ+eH+GFf4bY8NEnnZ2OuMLDhWq8sQtjAvsYUM8ye7QH/1Cue
	 cSRY6U0+TmrD6qjvx5TIjxq/TGkhcUjkVMS/T9Bg99ytZyKJqQJqLR9MKLZtKpBKuZ96A
	 0rdCAAJJqLPUFeQ8gD4oT6GqeZ0j2NLmCjCC51tpU7CJisa7PZrkP9WCtwkwD9aBk4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE41606A322;
	Sat,  5 Dec 2026 18:09:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484B61F00936;
	Sat,  5 Dec 2026 18:09:50 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id A0D4F18205F; Sat, 05 Dec 2026 19:09:48 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, 
 Jerome Berclaz <jerome.berclaz@proton.me>
Cc: linux-pm@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Jethro Bull <jethrob@hotmail.com>
In-Reply-To: <20261123-surface-rt-ec-charge-behaviour-v1-1-26b33fdbcd06@proton.me>
References: <20261123-surface-rt-ec-charge-behaviour-v1-1-26b33fdbcd06@proton.me>
Subject: Re: [PATCH] power: supply: surface-rt-ec: add charge_behaviour and
 report "Not charging"
Message-Id: <179649418864.224255.2069697850496962070.b4-ty@b4>
Date: Sat, 05 Dec 2026 19:09:48 +0100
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


On Mon, 23 Nov 2026 19:19:50 -0800, Jerome Berclaz wrote:
> The Surface RT's Windows firmware has a "Battery Thermal Limit" _DSM
> (4c2067e3-887d-475c-9720-4af1d3ed602e) on its battery device. Function 1
> takes a value from 0 to 100, which Microsoft documents as the percentage
> of the maximum charge rate, with 0 meaning that charging is stopped. The
> firmware writes it with an SMBus byte write to EC register 0x00 when the
> EC firmware major version (register 0x04) is 10 or later, and to
> register 0x0d otherwise.
> 
> [...]

Applied, thanks!

[1/1] power: supply: surface-rt-ec: add charge_behaviour and report "Not charging"
      commit: 762c882e7f8323952759bdc57513b70259f65190

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

