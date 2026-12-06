Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523101;
	b=l90ZAIdS8ix+vkQoAj8Pm5I5RcxXoFTe34F+4xlvNSNgV2ahLAD3M8oP6dnsawLvNV5S
	 ims/UMBwdWSbeUk+brnOPg8HSgta6qi4bvMSlTnKnX8YtYD3N2nBqqNPFEBs6OlP+TaUf
	 2+cUjz14/n/6c4rLiEJGRa/PR5WyNkuJhWhVyiw5b6Qim+Gf67gFRUa5AswOAr3Ku59Tj
	 9yys/cdbGu7MvSKMVsKTJf6z1X8vpamIT/gQDWDJBsOwzfDNfDSXmD7uUgKwpJBfQZujI
	 G20UPPi/2EYDbiTQ59+qUylNKXb1Sg+bIk9E6FyMkksz1nr2PbHo8vCvvOUGufTUe+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523101;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=djGp5hghMo2Xy9S3dtkna/Qe9QU+gNbJp22CJpxoGNM=;
	b=m34wDeSLtLypXNCY+7MJzsOnl/oSGaK/mGO/cxmbhFjBs4yNOeCdsBQPNT4C4YdbrpSS
	 B5u+dZGoQ95XIVhc1boHq8lqU8fZHxrEC/STTIsnrzwp5JY23fEV7cbsWQjOqOfXbVS/f
	 dBmDC3/Cnti5M1AnEv5wEQ/Zcuje6+3rTh0mdT/EmOdbPcQsvZTGDXAOnEXloCf9a6aU7
	 H09CVKCjbWXYf4IAQZ/c575t60NkxotB4QBEtJ2C3RlxnI3gGeTakTGL99YwPzX6bn3l+
	 uuF/35rt1C59CJDA3DqZPMCxnah3I+9xuxmnyGICM9AW8p+iBb5duv2GGMRB6rNHaXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EAB0606A31F;
	Sun,  6 Dec 2026 02:11:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74EF1F0092B;
	Sun,  6 Dec 2026 02:11:40 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 617FC18205E; Sun, 06 Dec 2026 03:11:39 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Amit Sunil Dhamne <amitsd@google.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, mfd@lists.linux.dev, stable@vger.kernel.org, 
 stable+noautosel@kernel.org
In-Reply-To: <20261127-max77759-charger-fixes-v1-0-b364a0862d72@linaro.org>
References: <20261127-max77759-charger-fixes-v1-0-b364a0862d72@linaro.org>
Subject: Re: [PATCH 0/6] power: supply: max77759: UAF, charger ABI, input
 limit, and supplier fixes
Message-Id: <179652309937.323585.10630898333842050763.b4-ty@b4>
Date: Sun, 06 Dec 2026 03:11:39 +0100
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
X-Mailer: b4 0.16.0


On Fri, 27 Nov 2026 19:09:51 +0000, André Draszik wrote:
> Patches 1-5 are self-contained fixes for stable backporting with no
> external dependencies. Patch 6 fixes supplier tracking to follow the
> DT power-supplies relation instead of matching any "tcpm-source*"
> supply by name; it carries Cc: stable+noautosel@kernel.org because it
> requires v7.3+ power_supply_desc.init, the v7.4+ in-tree DTS
> power-supplies property, and the core fixes listed below.
> 
> [...]

Applied, thanks!

[1/6] power: supply: max77759: fix use-after-free of tcpm_psy
      commit: 554d65cd36b5eedc3b5f24fd9ddc2c753a2feae3
[2/6] power: supply: max77759: report charge voltage in uV
      commit: 9278323a7dc22d3a79b0bb9bab08966b4ed9f569
[3/6] power: supply: max77759: disable AUTOIBUS for CHGIN_ILIM
      commit: 08aad9254c8042dfd36cade4381a62a3157d77ad
[4/6] power: supply: max77759: notify on mode or input limit change
      commit: d4418c529e95bfc21528d2cd61e58ae8c0564edf
[5/6] power: supply: max77759: sync supplier state at probe
      commit: 94a5ec9bb11cc9fe6a02d3475068850eb3533b48
[6/6] power: supply: max77759: follow the supplier from DT
      commit: 81c89df35b437847fd5fc41dd64a474484ddbed7

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

