Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027853;
	b=2LroNT04ZeV8KCaAvxEieLIu2p7C79UbQHbeABzu+hX7zLBtjSc2focXNBWUPOZy/kWj
	 /lG3DlaPVrpyXMQIyeud9t5grkzAI4UegPYpMlVSgFLUDAOGYFWq5DIiCn1d7FHGEL2+l
	 5lqs6aZU10R97VoltbyBIZS5ndDPdrgJyKPUkKMCL+huKyxS/IUZMJk+zdbu4Zv6vejxy
	 RcRqUyFiTR85hfwpf9VKPve4cngUn+2WHn2sBf7XCCpdmyjWuEv3fS8sFY57w1U4JCUtV
	 qJoBTBKgLVxzu3JTOQifhPn9bzi2xA7SGFa9/OFvBxhevGw049N8ziy679ZRFJwn6wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
	b=Mb/MU12OF9dIo97+hCZ3XkMQt/z8D5xCNcPNYWxjrEYfHBbLU2agWZ994pX7o1gXsrX+
	 f5kLqQ+Toi70SJz7fzakpXmXRTI6f8eItPZ6NMm+220UCYgCB9ljJBDYfX1j+mvIauxVd
	 Co3iCU7hWhFCFA9sPHYeeOF5PkhvwGGMGP9000EZR8bOW/6xdYUqe6Mzj0OBg1HQTB97U
	 9bQwhYlxbHk65/BqIopoXiEncm4M1J1vwgEW7bZOwAtX0JDyX31/G5o7HhdqkZ86YqZ3I
	 yRXkkvxi9vZcTc83i+XAUOA1YQJ5ApRBFoq/O3KDWPeyfIAexf3Hl603/0JpboHCP9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XJZARPNG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63C8606A325
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 08:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63C8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XJZARPNG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso91373885e9.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 00:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027851; x=1796632651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
        b=XJZARPNGW6PHHU7JWTjL2/ikK0xo+pe8MrLRG2yTt7WZkMGM+A7IaFT0LjZbq88B1h
         W7KOSKiXsEUA2N0xoCSEu6aE2bVAStK69LwQz1HDWGG1MneBUVsTy4fQ4iS/ZF3AfhE1
         AvNgebw7zC0kNj34iAopISo0leo79baEqbu69EL6kAJUCZR5sOK/qrvaf2Ei1qvA1kl5
         YArM9NCfbgohoWV8p5S3wp8/FheYX6iq9jTgZrhj/5l0kNBzvXa8+4ll3I3SriB1xaPC
         R/oWU0dld8EuaQKPJ2n+T2ZRxdZjotG2pkYqtlTPNJgQR17wEhwJojRtDe5MwtNUHmZz
         ifIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027851; x=1796632651;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PKF9zLjK1ei6TadSCuL6gnBy4/qQ30Ce+1luqlrT+o=;
        b=kqaeT5WIvlKmqvgTo1xjrR6GP+RH8u6H1eSag1cidiJXSm0VH7OmTWaa3Mz+u9+9xx
         N/gZSDKOK4/PB3NizOY5GBA7Ut4LwW7DQFPWgGdWAGB+FyuWYOXTZZiIMsXV6q/ZPXx+
         cny3yv/EI6NVvV763uytiHd7fl5vBF7Rk0gSwyqEM8bSfPbg4p1QAQ/PoyAVnjcQ/zGi
         Au0p8yz1xUybPOk8qDptSC2ggo0CM6JvLzq9IZEHsoK1M13tnDpXFA5foWcvkhTQ10Aw
         c/WYiX7L+i59KAR52Wl89m/E5wGT2nLJS9ceZ/enpV6wpJmf8xiKyvj1ZOe8S3SS8NTk
         cARw==
X-Forwarded-Encrypted: i=1; AL+hErGnVVHAKzZq6wmA5dn6nvAh2lQNylhlsrpKX7njUiCErOUIOk0cWU0tjwvUmpnveJ0y/eYK1Ph/xA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZpdO14CBRv0u2hp76bkT2vWakn/Usj+kW34N3SiMY3s3Z+eiW
	wte651N2CcR1X7GFfFShBIJRdCHJ3GXwRKy19/ebiOHY9Ikou6A58VhhFHx7Vz86Wi8=
X-Gm-Gg: AZFdTZfvKTgXRPakwcjjXEo36YPs+0pb+F1hPZ8dn8kAVMOfTUeZcXoWPlxFL8wVQii
	Cnjtffew6o15vtygYcIZCE/TC1nL5tLJtdGzoULd9B6SZ4YfoRX43GmPASb/11qzOw4zFX1zuMt
	FhaKWkxLBxZ15B1hD6S/QwmcLQGdCt2lee4L2SZ+MShIoZH8XA73QltaWJyLF/Qmo3acTehRkNt
	wUcFb9iumvQBP2ZJjQOUUqWPdS52BvuTNyXZFUBicu+I+KhU9ZB4gmTVccjC1bObfxrApijhSh1
	iYttedgUzgPr6WhlNRCuv+t+T5F6krgV7SffRiky7yelEDdYnSsbt5lVeB6TJC3xbBuhcdBwbH1
	6k1OLQ721Z2U1euIeEw7CWJjXJ7xs8CgMzG/5FCMKFxlABd4setjhpSNfmOODTOg/6I0LZogaDv
	c2bWbw9AX0/wuQz5yqbVytIIt8J8fjojrsHB0s2Ri2xc97ulTVoZf7ba44TBCJl8Cfnup6O1niF
	YRm0DAPqQ3s2eY0UXnnvLctbOdWCFmZvCug91ikpqOjvscqx+IOFmRfaRB0k9yC5dqVqnIiFODQ
	tT+eQ7J5/6fCFJ+llkGe8BwO0d7OSZrPVri2fMxu8dbZ1vBGBtE=
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bb88804d58mr749435125e9.9.1796027850962;
        Mon, 30 Nov 2026 00:37:30 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, Ulf Hansson <ulfh@kernel.org>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org
In-Reply-To: <20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com>
References: <20260722-a9-pm-v1-0-1fe20a44bf2d@amlogic.com>
Subject: Re: (subset) [PATCH 0/3] Power: Add power domain for A9
Message-Id: <179602785027.1116420.12436969011085611399.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:30 +0100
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
X-Mailer: b4 0.15.2

Hi,

On Wed, 22 Jul 2026 08:39:30 +0000, Xianwei Zhao wrote:
> Add power controller driver support for Amlogic A9 SoC.

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[3/3] arm64: dts: amlogic: a9: Add power domain controller node
      https://git.kernel.org/amlogic/c/c12d57bbfb3b1e15bdf31f1f7eb931251eec1e1e

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil

