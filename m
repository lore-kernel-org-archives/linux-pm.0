Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509331;
	b=zusZGjX8HYw73YYMs2WNWS2G74anQlI9gsqwTUPOs2sOiwiKJHzR8jyoaEduG59cUV4G
	 F3Gza8DqwnuJqCO1OZTHS1ToaBCl49cdp37nX8/24rNJ0e71ha+ygWzzrXAtwF53VOG9w
	 MqYOGO90WZjef+RBgj/oOmRAcNT7Gwguz9BiMuCHTx+tnOiRgSM/5sUpaCb+s74upmE0O
	 DjuWRH3HVfaA7mxLzfAYzVCmQHbsvZQROMTbg5ltsNFhA2nJIPpJRsW70ddeiOyXujeFU
	 S0k/hc0jRmXSyhSsuclTWixiqtkYC+uvpCLh9EDWe0E1As9NGc8m1dlaQytXxn5GDhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509331;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=UQKasWNH5X/8jTEEQqEHwroKiH2KH05Zoa8d9r5+BBs=;
	b=V6ek4Zo1+AQVp+6oYkuGaOtGDKHybmpRfa5BIRDkuixtUck6ufi06HNZ7IV54h+T5SGv
	 ctpvm1JRmt2yxfvr4qbwHthiMNBboVcQAt7VSoQGUN21iwwxZ0yq94KCY0ZEG6lqPPFzc
	 J2FDmls1HQq0aTNP1F5tVEM2VEAqBj6y/PokriGQFdthyAXoTfRerYHR3gnquIiNPzau/
	 /vrG3E4mCUhyRlN8eecA6gqr0BsQsS2BluyCwTQGn6mAiBGe+rFaTLeuzdLR+PS7mf8tW
	 CoiAHWYs8pJ0GOMjR7jgC77NqyJdamphugUingfWaT7NsrPxNnF5Hp1zI0haY9HKSyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D3F606A336
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 22:22:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1397B1F00A07;
	Sat,  5 Dec 2026 22:22:11 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 7DDAB18205F; Sat, 05 Dec 2026 23:22:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: linux-pm@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Sebastian Reichel <sre@kernel.org>
In-Reply-To: <20261203170143.1734631-1-andriy.shevchenko@linux.intel.com>
References: <20261203170143.1734631-1-andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v2 1/1] power: supply: charger-manager: Unify the close
 of the comment block
Message-Id: <179650932950.293755.4785946329652019853.b4-ty@b4>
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


On Thu, 03 Dec 2026 18:01:29 +0100, Andy Shevchenko wrote:
> Drop unneeded blank line and unify the close of the comment block.

Applied, thanks!

[1/1] power: supply: charger-manager: Unify the close of the comment block
      commit: a851dedacb9fdf9041e56adc1da7e53f8199b65d

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

