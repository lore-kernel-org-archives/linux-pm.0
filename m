Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833213;
	b=KQUdCUPaSo/WkuAiqvbvPJj/Nq3y3TyTBPC6ey6Nw33yR8BQ+hiBUQytIuCuRdSvh68e
	 PWfX/FXkdMKawK2tPF22lHaO/TrwXj8PAh1eRIyGw+H9Ldum2JDU+5oB0TzC5AcX91VyF
	 H7WvgidGAPLy4PQcpHSX+RUN6gv6jPXov70nQ+69/5X8aodhBiYGjcWNYPASzeYFbA0Jy
	 K1b3Zw/ubHknzD1D20YUI8nIp56sK3laAJheynPjSm28J88Qpof/c9UNlTpZ/lOLTCv8P
	 jW3NbxiV3wx/uiQPqbwi0xRaEw/WMGxDi54UKyOUazgGKhGwn0mfuQ8AQTThEPxEpyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833213;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=p9Wk0IghuP1mEyGp8puGxjvO79psRZpIh5nm51QGY5Y=;
	b=Fro6mBPniPAEGJo3cLfmzOd/7WEzOaUz4sNDAbglKMBsIRZ+ZIVQSCZfCDYtELDRrbWV
	 rKw06rv/ZEsIRa7lpdOVnmCbGxKAkjf/Zxum3p2oewycjzUs0Wg6wwxQjuDrHziQ3jy+b
	 hCeF4yo2xZm6nUGoQiIZvBMVY6k80JaR472QtXnZw34WVvCycOR4vOpFZiz1fobh8d01g
	 bEDXamxL2L65Cz+zSOq4yqGF91g33u5GoQscNlIegq1q4iyOaKhSuiZRF3S9W32QVr8ws
	 eQpKNkkT9xzat+T/6tP8wrQW05jxinjEWAGe+tJd9Sg+bGslUmPJzZbI8W01hgDLqNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PLqe/LAz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EF6606A335;
	Wed,  9 Dec 2026 16:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLqe/LAz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD3F1F0092B;
	Wed,  9 Dec 2026 16:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833213;
	bh=p9Wk0IghuP1mEyGp8puGxjvO79psRZpIh5nm51QGY5Y=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PLqe/LAz9NExt94rDw6eSGmFoe926eciYtPD4Ts+qf5Aeh7QYUxol9Zt+af1CjKDb
	 uFYbnBdhigG+8Yy1XQVIEdHFGKpKRlDLfsIdlyyeWud0PqkbEqCV5t99kHpFVZ0Qyg
	 u2X3r9W+btWpGy8Erm7KuKG4lraLPmluTZnVWeyJ4t6ta/BkVIRr07BNKq821BHMw1
	 /sPyhTIMFL/ULT95cGTqGpE31eBz/GDws9I0XcYL5bgT+iLZzfbB7BJeaSww9RQEoX
	 7d5UpOggFLjre8xq/916ScTVrF+T29uhiTI6jpCmTO4guphTkTy4hlVSbNkn9Sgs+B
	 lLMdwNKSnJ//g==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
 Ulf Hansson <ulfh@kernel.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Linus Walleij <linusw@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
Message-Id: <179683320689.90236.9542022765678895560.b4-ty@b4>
Date: Wed, 09 Dec 2026 16:20:06 +0000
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
X-Mailer: b4 0.17-dev-80538

On Sun, 22 Nov 2026 21:32:25 +0100, Linus Walleij wrote:
> This is another of these big upfront design binding and driver hoards
> that is the consequence of adding new SoC support.
> 
> My stake is to be able to boot and test a full featured Cortex-A7
> system and the BCM6846 XG6846B is one such system on my desk.
> 
> It's been cooking for a while in various prototype forms.
> 
> [...]

Applied, thanks!

[1/6] dt-bindings: mfd: Describe the BCM6846 PMC complex
      commit: d26e66e5b7d3fa7bd30e260d412403398d6d4cf0
[2/6] mfd: bcmbca-pmb: Add a shared BCMBCA PMC3 PMB transport
      commit: c18d82452f2d36cdc1b2a5e42455f4b3862bc36b
[3/6] pmdomain: bcm: Add BCMBCA PMB power domains
      commit: 5c9ef8259a920f6eb202635f35afbf33dc108bd8
[4/6] reset: Add BCMBCA block resets through the PMB
      commit: cc44d6ff598735aea99d210b69c592798b27e4bf
[5/6] clk: bcm: Add BCMBCA PMB clocks
      commit: df90afa04a10eb8b2a0e89b12c8a158af0e53094
[6/6] hwmon: Add Broadcom PMB PVTMON monitoring
      commit: 4efdb1cfdcac615db6f06325aa37a0a8fda4dcb6

--
Lee Jones [李琼斯]

