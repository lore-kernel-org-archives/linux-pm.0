Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842652;
	b=rKMf3vKoAhCOZA3A5gk2/C243eVSgzxd3XAx6ySG8NgBQ3mry1wL2Egtvd8+qvj0Aagp
	 A6DCzXc73Ggb4O2HtK19EGVO1X1zG4zsH6vlI+cUAzoPbwhMDKg1QbtuJtaQ3ISqmxOe2
	 hsyMnfIzYvbYmq3YvtoBJXW3wpyZyyc+zCr+bkmIxuwkMzg061DR6OgLF5z9tWKxD2afK
	 /sQTJ8qmORknhtOn9+kBFQeFhxrcpZdBI4YKycyoJLoHMVsq3Cz8k56+2zjPspHBLdnE7
	 wS+zpM0ucRyFVjLHMtJkvwPVC1IBaQDLj6sFXXp+f55Ya01n4/51sdwGFniBgN+o09g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pNNJsiKfXrx87gxnnKbscUo2XLBP5Vt9jeycnonlF4E=;
	b=KM9+RJk6e8WX6Ss8UcRWE73YdSxsA45UYw9ysRWv5WGDh1VtTT23Qiyq9XMTL0Z38aCT
	 dl1jsoaw1JdgM9IxvGOJivc6DpCqbj/3wQ5GFIgbM19JNrd9RFJM0VWXpz0BZXj2izVk4
	 Y0wEuE2B1O5vxSi75MOhNrfNa+9EdjhfD3NMPYiAIpx/5JNx3yJIuMOPjnI0qHEAZrHUZ
	 F+De8FlvktEbc5yPsGiSMOvz36Wj3fqaqaxhaemaFrWmt5t7qeZSmDgehtBdi6TL2dRbQ
	 hp0j3uvxZPStkynaiK9K8cQjWbAGLiX5L6c3WDsayPL6C6f5mi7fGN06qhb5tS9bZ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1IOyzHv;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FB5606A31A
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 18:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1IOyzHv
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa5103so720604f8f.2
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 10:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842651; x=1797447451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNNJsiKfXrx87gxnnKbscUo2XLBP5Vt9jeycnonlF4E=;
        b=d1IOyzHvtbwGOwldqXpBFjvapvebhz8UzQY3f/FJeOQO8ZW82G3iACh3K/eV5OY8y+
         htyu9zuAjuzF1rK5ibf8xNKOzf+0zxa7Wt1CTDSYLF17hyqD9md7h1tvmwIk85qQRHy+
         rwtJhkrypjUVa4ZBUjhmMjqYEDLX6mvgiAxRNsXFn7/XAyYx/2wo92cDFrVkNJXVd6hg
         oDJUNQ+MAdJOAQXuwnBN3YNET/g21rawUzmPh8XdV12f5njJFuSGlWi3jVm3UyAhcRNy
         cvGTspX8quCUFsIBPA1zyV0ThZEwy2De+7VCgDOZccoWfKpDpwn9BipjB9rsojeaMHTT
         hztQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842651; x=1797447451;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNNJsiKfXrx87gxnnKbscUo2XLBP5Vt9jeycnonlF4E=;
        b=lYKB7uRxCUIkP3h3OzpgDYOypmFSTiISRsxyaF0ixNyqDHgyexsA0eMSNgu8D0ty0k
         E6y3Bb5tuOXf08AYAax+1jJBUjEvybVV+dGmBz20ALwk0almOZoZ0dsXqGjuwd4xhbwc
         GNYjlSyhMxXDQjjB4rI4gAJVo77YEr6eFV/o33V/k2S7AQ9bTT9FsHaYnllKwbsRYAG8
         1z6tM6Hw4agd7IbpICeMLvjIklxFJAMPj9hrdIiJHiwXIiYXJ5lvNkqhqNeExxc5ca/P
         HSmi2wd3951iV3ilbohlvtRB+0Ez+78iMZNYq0DDVxpAxouNqZHmvRu3qbYK3FLkupPU
         +e4g==
X-Gm-Message-State: AB4q+uGhrhVDKIqdLgWbhKwlKr3JVmHMNH2I0SAWec0Y2GwsgtSII4uV
	HWGmgn62cIPvdh5azFzgfAQtjSjNNZDLOSXCpdw+9+Jtl5W5jgFYG00Q
X-Gm-Gg: AZFdTZdTFLEVOYcg0EEfjY6P7GxBlgNeWH9bH1uDp7vrGk1nhx2zC1V/+NManJLVkGR
	/J5iH2bkGI/8xSQdIcNwEKYCpOm2hrnr0wJmJGGBCNEzeqUkRbsLyDeLB/0qYUeMDadpvPG0djv
	DBOyYY2ujoEwnU6eQI3woo/SRKtmswmBUBSceBg1TI71hmmFx/4t3cpQTzbiEOHGZhlZ98tKKT8
	V66qhqHy268eIK14ID9wVlCs+kQAxXyhLZw+IBVcXeTifF4gYRJEZiWNkPEYr8DVXrhdP7rpK+v
	61/yz9TGjDyzeJirTrcm0LHd4zzwdb7fQBUAS5BDXhtZ51pg0W5LUiUU//06Yv/DM+AWWO4j2Mt
	UMAbUs7RSNrDNz8NqvUw5oBbITaxdzmxxrWWEH0ilXHqmC14ggvxVXUnXG5r8ccmjCbiLVGbxXd
	QPMK+EDu/i74BEy0G4TVsVjf4vNX6T6qIvW0+rkKtpKAoC7jaxzzXYPk2e2q+oIOa1Ilvr/z1xb
	wYEHXpipS7KdEP+SONt5IDkSHucmPsVKlp9m5VCnUr1Y1fPJPE1n1O93wBz0U1VIvHgjES6nnUr
	gGMQJOyjD8AJzqMhqvtFyzQbTzmro9/0cIg+enlcMS+/Da8engJ4UYWzz4I9uDxf/OKbcZEAodF
	sc/5zZKFnFyjzsmIUXUA8V1FOA2TkImtHYM3CbNr8k4vok1nVgl1tt/zEtyTSYsQlqQ==
X-Received: by 2002:a5d:5589:0:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4e04912d27fmr5185766f8f.45.1796842650473;
        Wed, 09 Dec 2026 10:57:30 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm7371487f8f.20.2026.12.09.10.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:57:30 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] power: supply: surface_battery: handle battery event 0x1a
Date: Wed,  9 Dec 2026 19:57:06 +0100
Message-ID: <20261209185708.361698-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209183431.319317-1-ramonjesusmiranda@gmail.com>
References: <20261209183431.319317-1-ramonjesusmiranda@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Max,

A quick follow-up on the point I left open: I have now logged the
battery events while plugging and unplugging the charger, two cycles of
each, with the system otherwise idle.

- Each transition gives one 0x17 (adapter), one or two 0x16 (BST) and a
  few 0x53 (DPTF), all within about a second of the change.
- Plugging in and unplugging give the same set.
- 0x1a did not show up in any of the four transitions.

So far 0x1a has only appeared when the system draws more than a weak
charger can supply, as described in my previous mail.

Thanks,
Ramón
