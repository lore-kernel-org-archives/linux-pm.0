Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203824;
	b=yiTjKs5aWL0Ve4tTkRnVg9O/BXAamPOUNW0fw6Uo2XUMfZirZJR9oOTc7nQNfx66NCbm
	 9cF4DfAwywVMOxfmWY7Mpv6eUrHANw5Lf2hyWIZIptKrlt+dUU3m839KhLIDXHQoGKlwm
	 kZdqEd4fzj44XotFdcdscaag1HKOeVIvcWjPmy5eKq+aO63HtAk0eGtwDbqa1JVGuZQEv
	 +NuXgta4rbDVVoKcov23NyD2xn957wrUlVlixj+HuDAmCFKYcAcwRXFO7k3ozehskMuFf
	 dfVApvsgVzjeBWBC1y4XWDROH2+yYuPzeKeFwpfVtqJKQB7lSs7KwkuXdYTUWe33m3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203824;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+sCkMMhiNwl9aG9d1Q0xQ0W3EDH2CRDE+LwI/EWhwkI=;
	b=hYZZnsvrO36hefUp93Xt4vigmObvm1T621jgxiIamGeiprQR7rizBE+cFIBXw6jeRTbg
	 +OSepoTMzzMS9mI38LLutRZiUQZg/it0xNIyjqL2D9ZE8N0nzkGcZ+dYR4dQV6+Yl6PLc
	 YX740SwvAH2i/aKPcj6ZdnhfzDbLrvu8zLFNAYCJ2Py5fRLXNzjkQQi1ca6zm2hC4CKLk
	 vO6GKLTmQBnuHJGKu8NSKs8GM0YUAMxG0ootysAcaJbgnc8pcGEL/FXRYbtqywxfBaZAm
	 FMIYgNXcpjhg5iryZbpm5b8mHYwn+WMdTEPBxlqDtLoNtRyg8BGedbtAKyOaSXktThg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=X9mhWpTi;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339D5606A327
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 09:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 339D5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=X9mhWpTi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=+sCk
	MMhiNwl9aG9d1Q0xQ0W3EDH2CRDE+LwI/EWhwkI=; b=X9mhWpTiNag2h2O0XKZT
	44jxDawboY4taX2Wu0LLlOIdOAlwd4fISr/VdnQmljtAJRAYDfkw62Z/GwldAEeA
	XWJgB1I9lmMZTDcIuv9INM4mZcyo8VkHqYzA0pPcRFLBs2QDEL+yAicgNRo4JHxe
	GrDT03zrqOsHdeV2byOoUcZf4cM5lTPXyaiuIBSipAvhpEbGadTN4psLYR1dhbUN
	gtOi4WIAaOVHfBb6+ZCZHuJwAmLJ1YKRFFOzNKkKm8T/W3BOwzBhiuAkcPh2lIuy
	He5SNaeWEs/UbN5/bBR0K7Rs5xC/oVgYkXVdH/wUuwv1VPgZwXwmle1VdGmqzA8h
	ZQ==
Received: (qmail 680251 invoked from network); 2 Dec 2026 10:30:19 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 10:30:19 +0100
X-UD-Smtp-Session: l3s3148p1@jN2YSqNh4IIujnvT
Date: Wed, 2 Dec 2026 10:30:18 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v7 03/14] clk: renesas: r8a78000: Shrink IDs to 16 bits
Message-ID: <aw_lKgQ64l0hpCae@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <14c4d0f33c38d00ba567a5aa6e0ce8292e1af42b.1796043912.git.geert+renesas@glider.be>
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
In-Reply-To: <14c4d0f33c38d00ba567a5aa6e0ce8292e1af42b.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:34PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Reduce table size by shrinking DT and fixed-rate clock IDs from 32 to 16
> bits, which is still plenty.

Fingers crossed ;) (Yes, we can change back anytime)

> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

