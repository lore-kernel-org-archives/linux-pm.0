Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453178;
	b=f13bAjLaXl3LYKvXxb8MrcrpQJasSylYtmqLEoWadLaMP59dZpXhBHg9q1VJysFD9acR
	 +avxaKX4yiUyD2ulybcGngxKsKoxSF1qr99lfCLOyyu6YfDnVLlVlIs19CrWdTCaC83Yp
	 5EQmSuNt515AHkj/bL+GcEILbUjs06iQVL2jPjLjUzkiCWuKIvUXo2lBTlYrWyi+yos5u
	 w72sREltDJkWUOzbU7EinS6X5oWjrWRb1N/EuyNPtOxtFZ7p2FyARy/0pKiKJhTcqTPKP
	 KXuJfqD/H1l93zS8+TNPvugoYk3X0qFaeEbxjZ24a/UeCP0D54sWLAJn2qqI3IsiyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nPq4GwEjGdtTDexM+7tVo8JLVCi3zA3dXewikSvYwi0=;
	b=JY+Y6oG1WdG7fm9NA+Z/nx06BwazSfj5tLmEQQeNvRkAOW4ytnwoWoZ+o65nVZOpxHyq
	 1AeNPTqNVASpNk20sjC5XHHwE3nq3+2AaLy64njxL9QpMyXsPmOcRQ81m9x9v7y8kb/2b
	 XjIu/LObKD44+1C0zBOKhMPNcNaDgiJ5bSK/1NCaAIqJoRA90vvHJQq/KCjisJdZfDFX4
	 /6rSOdSwO2I2912VznZOZIyU2oy++n6076j0xs3jDeSPz1ljLz7kTUpxGR8JWUex0LtIf
	 ataC7vtzG+vv+C8zDB4NYG5HhadgvCK6JG0u5ZRnk5gylf7iaDk9e19nr8b3a6IZ/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DUV/1Ayl";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE1460A2615
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 20:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE1460A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUV/1Ayl
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so2079941a12.2
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 12:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453176; x=1798057976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nPq4GwEjGdtTDexM+7tVo8JLVCi3zA3dXewikSvYwi0=;
        b=DUV/1AylrEFY5SfkzS6s+QD7ZyO9yA2g9w0cEUvkJERmNmvRWjZpC6jh50UtGNQejM
         WW7dOBsjPpQIXvF8FGNY86EbPFQz2AXtQWk8Ko8ETWlDUZAZRNHzc/uiwBP03qfdGuCX
         KQkKxBBn4/FJD2NToLO1PmNThyIrntqjn+2/Rixs99hlkF71LKCT1fZDtbhjoEiGoSev
         MvgyCVp7vdAAcMUiCKOQxNAYIzbCFr1MkfvURdcXGyYfaIICegCweHAd0vOtxsrHRFzL
         gux9+03GePGr1LbpZ7P4HCtpU0rAn8vi6J+3pvjT2PljebkaFUWIOKVBor0eUYnr6bsW
         iV0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453176; x=1798057976;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPq4GwEjGdtTDexM+7tVo8JLVCi3zA3dXewikSvYwi0=;
        b=rjxgDavSondH9qjunxLECmLYJbgNVPvIpzNfHN7jsfbhBdl1JqyMhKXTFmbYoSVeK+
         bxFhaImD5O0MZjhv02ITpejybK8BfpYZ7tzd7mvDbvuGW9ay4l6hLZQh1lN49UyKjKcQ
         QDYOWgCVToMEtZsIeiu7E9ZBpkWJuxnAVMNnz+SatC/02gjbEYAFcm5ghNxbs/ZSOxrW
         SfifyENXHRd/YChboX0JPyJ5lXv/xUo449xjO6Ef7yFzZT108sJB+aAZmnICnIhE2mLZ
         Vz+I6OwdD5i7ckG7h1kqWNOQkAZwrJYqGLOs9I9n40TTULj167Rk1MMEp2ze9TDqRI5s
         DkUQ==
X-Forwarded-Encrypted: i=1; AL+hErHu/OnVeoI8106OWgVZaN7NFFTwogzgKoUkW7OdX6qZvaKhZRsVik6ZM0p+Rshki/cxWk5FLg2ZYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFc2SXygMh+CVnESx2kiTfdudhjCw4tPSwUoF+w3qN/EChwlznf
	PE+GDCTR6A9yZo1DTCsYinBu75Qawum+j5+ByR0kkFRt7TvlUUB5R2x0
X-Gm-Gg: AZFdTZfP0v2MdKNPQVKuWAG4fH1zjHX6lPOhpqGYFGvPAihL49vwXGvLZastL9Xi9kG
	HU1oaIrtzq6eiDRrAh6OOyyFVkduwDv6YbKWV2SPAgv4nBX3um0dHIBNNMHW+cdsjygq75BlF1T
	+ti0Odbp9Lm6Gwp0eCEZZ9hxHCkw3HzZmoAHILxu5IIZ6qgmPPe8CjRmZE2kixLfxiH9puACibg
	sIMie4QdmbUGgdYTmzBiz0Fnfv1hgtcQcpiUcADUtvjxXmAmufIFFgcr/wb2DvVxVWoqsJJ3WVz
	TzIsb9DvcBViZC5GhO0CsVMaDB3kAMFRYVWZPN0gKE8YHp//0jfl0Kii7m2CEHMOelEvBT2d3zF
	MGsFze8VIHwUqM2a7qTZ50ar4+dE0OxkoHjn8YUqlUKkyVqAZtxuAIEFjo5tF4q/kE+2v0t9Hy9
	5FRANqAYmvTsRAH8qVDQjers/vJuTU5qQkAXYVUU9jBoviaMnGHdnO6BSi5JMbkHFwIVwdjP4Qx
	dWdtGx3CY782gqyWggsZeS373gYfGQNUFiwp6QJVahz/IDIHJ9wF936R7bXKSEQgAeq3/VH5JHy
	t5TPyZLczbwNcc8CJ8+Iu+4jAQ5R/3L++bb64tqbygwnXpPO
X-Received: by 2002:a05:6402:2423:b0:6b4:86e1:cc67 with SMTP id 4fb4d7f45d1cf-6c9619c5687mr2543720a12.27.1797453176148;
        Wed, 16 Dec 2026 12:32:56 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f4ddsm2107633a12.24.2026.12.16.12.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:32:55 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Wed, 16 Dec 2026 21:32:54 +0100
Message-ID: <20261216203254.124181-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223856.177803-1-wafgo01@gmail.com>
References: <20261215223856.177803-1-wafgo01@gmail.com>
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

Hi Ulf,

please drop this series. Linus' bcmbca-pmb driver (in Lee's immutable
branch for v7.5) already has the PMC3 keyhole and the PMB power
domains. I did not know about it when I sent this. I will add the
BCM47622 WLAN domains to that driver instead and send it in the next
cycle.

Sorry for the noise.

Wadim
