Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180926;
	b=mD7U0VB9JZN9owlvBHsZy6oqCqabgGxVeUlVMIhs1sBVyJkKJnPHT4l/cptf0ZhhDgrR
	 Cj2uon5dz1K1ek5tASCGQvXDVfV4WGYAXJBVCRgm9/wG6wIkmWr4mKAsfX6IjqJ7z47bV
	 XfF/z7JvGsv9tTWrUQvrh9+N5r2ZJn9GdbaNPq6VfI6NCDl1vY2QD+nJO5SOMpvXqoQA1
	 U4l26kkNFrbVyu5Q1x7Fi6fC/emZMXSHfdJReaRFhv6p1YTvoXOoCf2bTjgl0ISLBxE/h
	 8BLS7vJ1KpoTiOoX3g5K9NWFWQllztWuCzZwVx25gPBWena/2uWiqB69ZpxbDxHesLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180926;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Ac7sRFIFMEcwaq4eHcrCYvgaT7/WespyNNEGKQ6I2jY=;
	b=AdIuomOIBod8YoynJJFiV1776FHISEPGQzcZPdV0XBeXDwKO/sOPLKrFJDlil/Wl/dR7
	 MM1HvV4Q0ejIhKKXPd+WjOKGcHJMcILU2VmdGN6AEttWwm0zPhFR2nDc2dsu0KWrYBikx
	 P1gSO8pRbCSVXxbyHJFyRWIcMoFCDikN50WPc8FD+iPvHFfM4KE0A1WyDQfZF2n0Mx75a
	 xcmMSzBOFUZxrZD+mP+ti6oLRf6vu/3pid5T37e8q78/iN41AuEvTqxUftqcREmda1F7G
	 DM45esV3lYm9UfEJ2rpwKaEGkglfwWqlyntYrey4/5hThGIlQpAh0SuDY6usr+IO3jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACDB606A323
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 03:08:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDDBF1F00897;
	Wed,  2 Dec 2026 03:08:45 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id C508218205D; Wed, 02 Dec 2026 04:08:43 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Linus Walleij <linusw@kernel.org>, Sebastian Reichel <sre@kernel.org>, 
 Arun Murthy <arun.murthy@stericsson.com>, 
 Anton Vorontsov <anton.vorontsov@linaro.org>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-pm@vger.kernel.org
In-Reply-To: <20261201-s2p-d93-v1-1-573698a80884@mbzuai.ac.ae>
References: <20261201-s2p-d93-v1-1-573698a80884@mbzuai.ac.ae>
Subject: Re: [PATCH] power: supply: ab8500_btemp: cancel the periodic work
 on unbind
Message-Id: <179618092378.51303.2568216241599216206.b4-ty@b4>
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


On Tue, 01 Dec 2026 02:56:40 +0400, Arina Kharlamova wrote:
> ab8500_btemp_unbind() destroys btemp_wq while btemp_periodic_work is
> still armed: the work requeues itself on every run, so a timer is
> always pending once bind has started the measurements. When the timer
> fires it queues the work on the destroyed workqueue, and after removal
> of the driver the timer, which is embedded in the freed driver data, is
> still pending.
> 
> [...]

Applied, thanks!

[1/1] power: supply: ab8500_btemp: cancel the periodic work on unbind
      commit: a1141a47165e4e361b77b775058a46038b56d1da

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

