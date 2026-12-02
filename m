Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175232;
	b=lg8niLO+Nkj3cQ9w88RyOC30xwESeqYB/656j22Kd0ufvIlvJ7C8g4iqsf61+axx9wKe
	 MZk5qmOa8It5A9hI2v2ucRhNtzK+cAiFqDkyo8Cd2cqIqmcO+rBjVcsw7GXYdXPo27XVu
	 2hWaMnT6mL2DymeME7+Avt3vwT+6kh+FnbPKOHWTlSmNeFnehA97wKaiqg5hCyrNqGp1V
	 oop6ZHbe5H6dKkGyrvXe26tXgJn8S8e/LQVOL8+Lpf6I1QUbrtfEYU0R1sUNTORpFiFbi
	 tfErE4Dmm/aucnA3qL5Kr3fZ9n1dUmM2vBzjPkCFVqprReGA+Fr7sDBS354MLKoXraQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175232;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ewJ8EFmlYCxgZ8f4j+eoXgy2UWExcE1eGDwXEh0YEnE=;
	b=z8NDPme1OraSxvYjFrcLQwcf9EHZxRKgcmCXhuzHs3ANGzgPGLAdZ9lCxjN51UsayIDl
	 l63QQx9pp9rF+JpTok3mcsA7Ycl+PKpmM4Os8kUGq7A5RptKK/flh3KbOrOOEHCHDcupx
	 IO+joIzS0hmorxaL54JuJ5haO8wOtoi8XJ7SMz/6QwhqW7sNYWyZ2OdfYVrV341cI20EO
	 c0xSB032QuJt1kbA5Uk0WzRKv2EbK8ZmxyBu/EdbqEgqIvlaGmMlSJvsIFFhDqk7ysYwd
	 R5uyB+fKPMFt9om3zzoTqO8AHqn4cadau3xrDZ0S6n3nAJuRJYU8Xb1BBBrUD+DSIgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=CyrXTc9l;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28F5606A31A;
	Wed,  2 Dec 2026 01:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D28F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=CyrXTc9l
Received: from killaraus.ideasonboard.com (M106072015001.v4.enabler.ne.jp [106.72.15.1])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 458EC2E9;
	Wed,  2 Dec 2026 02:31:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796175070;
	bh=0Ila9dLExK8wk+byvhIkYveNr/g56fwWTdF80PMoH50=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CyrXTc9lQAcUlcjCiVJ4RpfvoxOciF5jYweQzT04Qkserdl+T6UYK1Hj3sySJy6F2
	 TvXpMkauf/oZaWNrAAH3SUDn/+38t+aVGHxQppiwhzzIfTl1koccjbpGbi/Dw9gfNT
	 l5UgVd5PtxZT3gCa3J4qhBkMexPh8kPfeAdDGg3I=
Date: Wed, 2 Dec 2026 10:33:43 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-media@vger.kernel.org,
	Phong Hoang <phong.hoang.wz@renesas.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 00/13] media: rcar-fcp, vsp1: Enable on R-Car X5H
Message-ID: <20261202013343.GA406412@killaraus.ideasonboard.com>
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>

Hi Paul,

On Mon, 09 Nov 2026 22:34:21 +0900, Paul Elder wrote:
> This series is based on Geert's
> "topic/rcar-x5h-ironhide-scmi-cpg-mdlc-remapping-v4-rebased" branch [0].
> A branch including this series is available here [1].
> 
> This series enables the FCPV{B,I,D} and the VSP{B,I,D} blocks on the Renesas
> R-Car X5H SoC.
> 
> [...]

I've applied the driver part of this series, excluding the vsp race fix
that needs more work.

[06/13] media: vsp1: Support full VSPB on R-Car M3-W, M3-N and E3
        commit: f2fc5e1264f49abbe71fa21e7a2f28de6c772277
[07/13] media: vsp1: Add device info entries for VSPD on X5H
        commit: a5061a05af8591309976a1e8885daadcae9f3c7c
[08/13] media: rcar-fcp: Handle resets
        commit: cc8142c0e415a7849c356997c3039fde6e094bc2
[09/13] media: vsp1: Fix access to reserved registers
        commit: 2c7e4592dde57195d40b1662aa556b73decf35cc
[12/13] media: vsp1: Complete buffers as queued in start_streaming error path
        commit: f75bcea38973859c4b4dc430e92e68792e522b96

-- 
Regards,

Laurent Pinchart
