Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509331;
	b=nYAhNXCv/4LTEFnCtA2zNjkCssKpkGJNBPI+h5fvevFMZfoM5yF1kqa8YibmTJfGa1sT
	 IqPVi4dZjoRuGowi9dCaHsdaSImNKsEmULSU9RaWhTwwAAHQlqeQ1CRW5Vf3eQH1ljxhZ
	 mYoKvZkBg0I3rCPCRFSwE2DCMbYQHIglTi3bEFRQqSYWD+7ZACTv7lOce/r0wztUDggMy
	 3FRjc39xuVHonOuT8rrcn7QfYCzx1Ic6zI7PWkOBaazlSkuVTyFRn0271zZznhnX4DNnG
	 4l2r6qDuAToWtzKz3Gh+CLV0Oh1k083HZmt7KRjSvkUtQNl0JpPxqPlLsqp4fY3gWyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509331;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ELQnKRL2rZwXmhfYjJvlgL1HSOAFPOeCsavUsO7OG8M=;
	b=1PERqtVWY7AvKI3RTTlsaoFAhknHNaPChY9RJ8ViX1bTZYrSclJ+/pcQEy6tqoZlOYEp
	 /EhAl4SuPZ86bHMsAx9duofiqw3mRbMuC9+qiPEK3pzdPWoZHRxl0eiL6o2lcsFcJMS6V
	 uBejjpK/ylgwXezKdHVfbdoEvvb8XPAxk/Sn2HqLxAz7uQwpz4c8LiSBXMb8A3NPK3Cio
	 WZOrNjp6FxRbg8ptcMzvRmzLQq+bP9Ek4T2FrqAMnOSWI5BbYWszXPRght9Xfz1M0VWO8
	 5OZiTVrxN3IZCljNyKB6OhA5M2GR4knL9suQDXLzUDwbsLPAB/TpfA+a6UrAyTLkqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D874606A330
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 22:22:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12F501F00936;
	Sat,  5 Dec 2026 22:22:11 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 7993B18205E; Sat, 05 Dec 2026 23:22:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Serv Pol <servpol@tuta.io>, Sebastian Reichel <sre@kernel.org>, 
 Geert Uytterhoeven <geert@kernel.org>
Cc: linux-pm@vger.kernel.org, Geert Uytterhoeven <geert+renesas@glider.be>
In-Reply-To: <dfa0b288f4ab6075986c76b85989fe3488955394.1796373577.git.geert+renesas@glider.be>
References: <dfa0b288f4ab6075986c76b85989fe3488955394.1796373577.git.geert+renesas@glider.be>
Subject: Re: [PATCH] power: supply: BATTERY_GL_E750_MCU should depend on
 ATH79
Message-Id: <179650932947.293755.16487142492707754146.b4-ty@b4>
Date: Sat, 05 Dec 2026 23:22:09 +0100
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


On Fri, 04 Dec 2026 09:41:30 +0100, Geert Uytterhoeven wrote:
> The GL.iNet GL-E750 MCU is only present on GL.iNet GL-E750 travel
> routers, which are based on a Qualcomm Atheros QCA9531 SoC.  Hence add a
> dependency on ATH79, to prevent asking the user about this driver when
> configuring a kernel without support for Qualcomm Atheros SoC support.

Applied, thanks!

[1/1] power: supply: BATTERY_GL_E750_MCU should depend on ATH79
      commit: 796332f5c18c970f6041f5c4c6e725774af11a73

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

