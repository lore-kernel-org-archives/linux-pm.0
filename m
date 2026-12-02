Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180928;
	b=1GX+kUoivGlyEe9kqZAy3sLGSSu4GGMHld94CVn5wls6onvtgrntjtqXIcZVtmcnDIwE
	 S+VaIRNmYH8Epm7Dj8NWCR/q/oyarPuNsGssOnsG3xfKdGtR6e6fR1KCNZuy1SzScOBhA
	 z9uR8w65zte+re0lGSNaW3Ilr3rhmZ4s1tMZ7zw7EWuXyoro8RRdK4CnzANNRXodlBWWL
	 x/L/sRAs6KJ1gs3YCty02//TotBWuZwpVPnf3NnQ/t9yLLHazxW1tAEqBmQb14N87qeNe
	 b8qT0B+zvawRX/tZ8OHrdEMhQT+cyxX3aIWBn9c7Nhanhdk968kb1e6b20N05L9/5kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180928;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=dZleNSqlvHRCKZ+r+dS8SSpLROU0irZlJ2sCBD2lJ1c=;
	b=f9C+tNESZIm2O9WPhBpgRxBuszhchjxXf2sYscYDqXgES4lFp5Ujtcznkh1Y8fLoaOGf
	 lBVttuFljya1bYpP/LVUwfGX5XbtfY7us/zKHVOlVMkN18Za3dKVJOzYgRJy2gzm42HTn
	 TOWaQudUc7TjrqAMd/QSlLkVSnRs9wEP66WcuXxQcoUGcTqXd1xdjamaBxmdplXV9/6CR
	 0Eb6ePjb04HHRkhhR4aRTSw7giWE/iphF7UZhafuRVm//0cLZ9ERx8gDZIxybQxFf1gsA
	 X8hdQYP4BbsUyGowgDM9DNEggCfa2kRaFy2twjTaKK4tRAVPlczs2tIikhpn+cM7Qlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210C5606A69F;
	Wed,  2 Dec 2026 03:08:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C24CB1F00931;
	Wed,  2 Dec 2026 03:08:47 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 08BB4182064; Wed, 02 Dec 2026 04:08:44 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Dmitry Osipenko <digetx@gmail.com>, 
 Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, 
 Bruce Robertson <brucer42@gmail.com>, 
 =?utf-8?q?Martin_J=C3=BCcker?= <martin.juecker@gmail.com>, 
 Mithil Bavishi <bavishimithil@gmail.com>, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261121-upstream-smb347-apsd-v1-0-ca46b92bfd44@tsv-stahl-riesa.de>
References: <20261121-upstream-smb347-apsd-v1-0-ca46b92bfd44@tsv-stahl-riesa.de>
Subject: Re: (subset) [PATCH 0/3] power: supply: smb347: Set the USB input
 current limit from APSD
Message-Id: <179618092402.51303.9725734557417833298.b4-ty@b4>
Date: Wed, 02 Dec 2026 04:08:44 +0100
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


On Sat, 21 Nov 2026 10:30:19 +0100, Patrick Fischer wrote:
> The SMB347 driver programs the USB input current limit once at probe
> from "summit,usb-current-limit-microamp". Boards either leave it at the
> chip's NVM default, which is 900 mA on the Nexus 7 (2012), or set it to
> 1800 mA (exynos4412-p4note, omap4-samsung-espresso10). The first makes
> the original 2 A charger no faster than a PC port, the second loads PC
> ports with 1.8 A.
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: power: supply: summit,smb347: Clarify the USB current limit
      commit: 8fab7bdb3ab2f67f9aeaa1c007c59835012051a1
[2/3] power: supply: smb347: Make the APSD and AICL registers readable
      commit: d0ba35a63e51360030abaf5c28366244bb1a4ed4

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

