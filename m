Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686914;
	b=v7m6M3Rbbsmluw2H/fDdZ959fjWWuQcHx93Py5y+HVfVlivFt6r9oGXGXevp0eaRMiGA
	 nnOlHterfwKx6HYP4rFtZm0rVWDNpcelqlOKpSItI0OzUD1qJexcRxBD1szCD2GQpGs0G
	 c2p1s1Qub3lb9HUVVvASklilqc6fMBvKYIuPJRrqB2lRhYUoB6wgfJRe9aBOIpxxOH0+2
	 ngui+yBqEwouOJ+1365X1v1JqgMBTCciG6Pdu2B7YvuRdcUxU1VBQ9lNLvyabPRSUAbS9
	 eS7CMq4dMelsFz2NJSfUa4FcsuuAvzQrIQLuqdempz0XC3v5NmgTE04lzWQ/uXkfTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686914;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F8HMpSzCva38+meQwhvQVL3WtY2pgrYPnPpOR1g9Uz0=;
	b=BPwJX8BhxNFaakn4leEUWZ9mqbeZLLfTMeHihCaIMSNLdNoWuXQcME9JshobvLh+E161
	 vq5RHCIeJfio4iUiuljPKsIuQvsPDH3pM3Q/x9nHFjnudhYOsagt/dFeDd+nkqX1mysjV
	 6hXzIYoXlt26cG1gyPnJbwlR8iUWVbmkKNqVXt3TN4kwWM7QQKLkva47Y4yyWMBxlBPVB
	 Ns0Kkcku9lCxAkaoghWfdD8GO7RLIh9N507sFmjaQHdusCloirPCs1mdrrZQ1jsoHOY4s
	 Es6dqm1QOd4ijc9avJT8hYJCiVlmzgWCKcJW3/gqVXDSunn2E5iE4UbvcEHzWeGwtfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="zwN9bhR/";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73608606A339;
	Mon,  7 Dec 2026 23:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73608606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=zwN9bhR/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=F8HMpSzCva38+meQwhvQVL3WtY2pgrYPnPpOR1g9Uz0=; b=zwN9bhR/6ZZeSJz/xbezhLWIV1
	PGYhBD3SgNExPV2UINbWFSPpEyL2vvDPrQnAWT+xco0ke+0R2Tury5Nl/+HdclInOzvv1IkRTG4g4
	0TjcEFaz3Yxx+iWyEWVq9RoMyI/8g9SSX+Kym3i9dL7icesOJ87yXMLXlZ+bnDHE2vE2BIW6sRPQL
	m09WhaUVCS7aWwuNOT7AyiRnn3bHM6UnULYirpK2TNI+vhxxBRmR0TPob7JaKPOnvpnj0CB6AAcBU
	pgH1eCnaHIvXASmryrUpdk3ugaLc7xNpJueCIYCHHLWYHsjicRS0dsT4HpLiosDik7MsUy9W0w4EX
	ObHh38Zw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Christopher Hoover <ch@murgatroid.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org
Subject: Re: (subset) [PATCH 0/4] Add RK3308 TSADC support
Date: Tue,  8 Dec 2026 00:41:20 +0100
Message-ID: <179668688584.2247511.3663706992271420404.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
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


On Sun, 29 Nov 2026 22:01:43 -0800, Christopher Hoover wrote:
> The RK3308 TSADC is not supported upstream: there is no compatible, no
> driver data and no node in rk3308.dtsi.  It is an RK3328-style TSADC
> with two channels (channel 0 logic, channel 1 CPU), as in the Rockchip
> vendor kernel.
> 
> Patch 1 adds the compatible to the binding, patch 2 the driver data,
> patch 3 the TSADC node (disabled) and thermal zones to rk3308.dtsi,
> patch 4 enables the TSADC on the Radxa ROCK Pi S.  Patches 1 and 2 are
> for the thermal tree, patches 3 and 4 for the Rockchip tree.
> 
> [...]

Applied, thanks!

[3/4] arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
      commit: 4d773982cf9916686988660cefbceb8dd36f6b02
[4/4] arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s
      commit: eaa63d19b97a5c7e7788afb1a78754ab2c6588a1

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
