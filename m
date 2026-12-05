Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449111;
	b=U9X0i/f7yaRTs7PyAtcBIKLg/aRwW0WSjrA501WAF9Fzwhzq4+iKv66h6F26v8+xpesB
	 +PNs8OhLihSkMGbDnn7UZC0KoMplO/H3eSdNE4CzooPqP9nb884joC+0pTAl+fAxfyQvg
	 bvteQkck6PPhqSlBTqmS6YpCem8Rj+HPVsup9RVAarpMAEQt1xVTxb3htQueALqSDVsLp
	 gVqEs77OWwtvlb3GXuGNjVkyYhAWLpg/BVq6qNwvYQvA8mW3qemsAepJOWxmmi4dpiG0v
	 NrBf11lix+jWYbSRjBpxAE0ZmwoacsF6hZ3kQF8kha32sHy36oTs/ebWDmgvaF79/mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GgCFkoQHq6oTF2lq+SbrOOSFPOeYXMwNrtpYxQf6e4E=;
	b=ezR2p3QaALMVvgRuUwP2ahByNJ6sQyP2VEABmc03IdSmLsg6fef8awMU2pHpdv5I2AXo
	 r40NjBfQKghBE6smTiP7QobkX3sYDLRkz2870tDMe+OkBwFvK8HsWRJ8VIltOuZ0YpMFu
	 BL7/oP5ea7OYP8rnIasYQzR5afbBTfmw8ScLlT17cvD0JxBXrZXlvhGk5wnbJgN6Xbfh0
	 I+pHNSuNJDl9cP2ND1sBq5JZbUalJZVBOnR8yRkA0ph50AcOa+Q8JfIZa3a9r1N3rK5jx
	 bTry5Gf6Elk3aoVJz9bZEc1+4T4A8TXryAR54s86CIMCCR2y1NGVkZnOUcXTwGcGjOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibL1+YjH;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8895606A32D
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 05:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8895606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibL1+YjH
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so2199624c88.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 21:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449110; x=1797053910; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GgCFkoQHq6oTF2lq+SbrOOSFPOeYXMwNrtpYxQf6e4E=;
        b=ibL1+YjHN3z7xGkolNHOdSptrevHJkb0+pU0SE3yMj8dN1HfK3StdKWmuQ8csfk5OG
         GlfHOKkF90eRASzPoD8OEtBS7oy1RJUcLO2baKqsQpf2VKqv7zbU9XufV+jwxQ+3/6kc
         VWMKqNPMt0IS1Ljz/WhSSMGJYbdV0koes1qXivRR0Lxztnr/4C3jdxxMEa0LlkS0LZNt
         lLrAZDwgCCvSAcX6XTra+ate4SK1KS7pF0VBMWILvwpJ+eUWSfV7oKtRlM8w5mWwLKp7
         dmP8HmJA48DE+v6jbADOvfCR4+yDF9a44dbV8GilD12gh/s92ikgbi/9Q7ad4YB93YMC
         gM6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449110; x=1797053910;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GgCFkoQHq6oTF2lq+SbrOOSFPOeYXMwNrtpYxQf6e4E=;
        b=x4/okSq/NWtICM1h+a3GFKnIYq9UvpYon8Bi/lJgKoLB1sStjRTi3tR/DhToqyoF52
         H1e+GWzcKXOTNj08TLnA2TcowwFShcOy6tfxzJqyObl0BOVhvXQogoGRzEJSUtQU0lvP
         pKwFHxI34YCvxTYvtlLiMaFHeEj+WQREdEtMo553CtZLZyp3lErtpZoSbTSGekxW547B
         TfCGw5Pd2RszWlzfm5c/X1i98rYCOh/w4gbpArVgmmzxe35pUgOkPdO6oMwI2qpWkhM1
         V0uBd66JLMfqzX9Gt0PbuyQPsy0+MayLxgyOG4sFYTuQ2UAIfqqM6yd0xXDwixoFIwW3
         XawA==
X-Forwarded-Encrypted: i=1; AL+hErFRUtSzgUWj+nm+o3udpvAtFggvdKKXnOiWUzR2CrDCAmSmtzuF087HXC0YG7786/CSuGSAGWtugw==@vger.kernel.org
X-Gm-Message-State: AB4q+uETjn20uyPqSPid1tFNheTFRTOK5t2iwRw5vVmJQ7Dq37APOUg3
	O4UfHRqWxcYwJNwg2CdH2H666mazStPRG3mNvkbgnVuRSsMvrIvW9vmX
X-Gm-Gg: AZFdTZc29wn0t6QO5YJGkIqth59MVSUr1VyC0/OXpYdCiQnKbLpJBHtRSEixnEysuRb
	Kuvq5CAdWLcZsztKE8Sk6IWPIe28kLZBxLAcliM5k1h4HaSLnDRT5Xqf6pHx2y7gpd4fLA0JvO4
	i9PnsBRKFiF6VP5DqnaagQfFSDPEuB47pVqdIZydhTmfwQBenuptazGbrfUMclmdFiU6kzzJvlI
	e27gNUPyBISDnQoZNgnx6K3LvpMADQPG4aRyhR1iNpKAWU77ekoxPupqq239UZR409CkOIACl09
	0IHguBpCrItEH9lCDO8D6wW8WoX0KFsnAP2l4h5MAD4YfmlAssU5eGOBcIj2OVSFtp+1o0LG4ai
	3L6uCn4sPqEy/Wn/AJf/9pM5hTWe4Swrj6uv2baFgqA9TtqCFun00+ZF+RsvKiQsqOvz2/pRa9X
	q0hb3qT63tICDKMfRyMjdVD453aPKoV8lmz0Idthd8Qa1D28MmJtpuU1ugUDzGXwpuQ72iMFuEi
	dUFwdqraJLyUZybPhXikJft8ryFy4MLJueXRBvxdgsp31IEaewRNuIZff6af5qP5c0P+1qKkTTq
	omXPQQ39K8ZhY+2wOqkCQ6xQr3nndPv8n6K86s60aoZxn2VkRj9Nlnryeb7AEX8tH2maOGOS990
	qQsoJYM1XbExBdwvrZxLd5n8=
X-Received: by 2002:a05:693c:2214:20b0:387:44b1:3b3b with SMTP id 5a478bee46e88-387521ec52dmr4177719eec.42.1796449109821;
        Fri, 04 Dec 2026 21:38:29 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm16629675eec.21.2026.12.04.21.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:38:29 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Niklas =?utf-8?q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
 Lee Jones <lee@kernel.org>
Cc: Rafael J. Wysocki <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 06/10] thermal/drivers/rcar: Free IRQs before cancelling
 delayed work on remove
In-Reply-To: <20261204171528.GA3999746@ragnatech.se>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-7-lee@kernel.org>
 <20261204171528.GA3999746@ragnatech.se>
Date: Sat, 05 Dec 2026 13:38:24 +0800
Message-ID: <179644910405.2811168.2333848709570991116@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Niklas, Lee,

Thanks for looping me in.

disable_delayed_work_sync() prevents further queuing of priv->work and
drains a running instance, but it does not unregister or synchronize
with rcar_thermal_irq().

Since the IRQ is shared, the handler can still be invoked by another
device even after this device's interrupt sources have been masked.  It
still accesses common->base and walks common->head.

Also, devm_request_irq() runs before the per-sensor priv allocations, so
leaving IRQ teardown to devres can allow those objects to be freed while
the handler is still registered.

I therefore agree that the IRQs need to be explicitly released before
the sensor state is freed.

One small ordering detail in the current patch: an in-flight
rcar_thermal_work() can call rcar_thermal_irq_enable() between the first
rcar_thermal_irq_disable() and cancel_delayed_work_sync(), which can
leave a brief window after devm_free_irq() where the hardware interrupt
source is re-enabled until the second rcar_thermal_irq_disable().  I
don't have R-Car Gen2 hardware to check whether that matters in
practice, so I won't send a competing revision while Lee's patch is
being reviewed.

Thanks,
Yaohan
