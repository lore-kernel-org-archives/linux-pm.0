Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085195;
	b=VvXP1KZGLZYS7EPGvq9yeIKNv/gfiGpXjvgMonk+Yi1ExachOk4BWLohd6fwvZw4z5/f
	 ywJJWS+z4hvAFhhtKeE4WKCDap+zfISnwBkcPtXoyKIi6xyFJFhERNJC64i8Zrb3DjDM1
	 O3dLFnqa0W6HbTYxyWlfa4PMJ5BDnbQSrskV6/I5x2+vfHBm7RTZLDCnKMquWjN5oEhpp
	 XHuFzli2Vgz6MneHxCmGBe3EImHpf7kPio9tL4NRmQDievtyrO4C7XZ6rxNjO/chZXcci
	 KvOqkmrPZ7Jp8/ISwovq9XPGAvcEAmAa935Zv4ldqO+Uquun6pDGvWCICN/0HIu0nQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085195;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=pdts0JRboewCXss3d+Qxx5r6LM32ZuGvsLkAPEOtlxo=;
	b=yTo3PUhaCKKlUzGOoi70AViUkqJp2m9qjI6LnN5k/AqgCPh5/k2Ohu+q42AkoQUl+W7x
	 4ryBJyGxcHtmtjA+dT9HmP/StZ7aZzm1zgkQIx44Midxx5RQCJ3UVqPVeNebm3HORbG7P
	 783R9UgR5/ihlBdCTrE6EHhwDQML8grRX1VNzghnH33GmaNy/iKvSOEi2qocnrZiaBu3j
	 7KW7uvZAxRaXqSkM6BzBFmTwh3P4MS4aUnsrQTihBjKGQ9EIbG7ii7szGuJ/019zPNj0y
	 2fh6/ZyIz2yWd3yv9T+OApYqq+4Dtgfq3FcF4BWkT9exkxZJ+U/kBBvTn1Um2NdTW2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB8C606A320;
	Tue,  1 Dec 2026 00:33:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77BA91F00893;
	Tue,  1 Dec 2026 00:33:14 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 1FA5D180BB6; Tue, 01 Dec 2026 01:33:12 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: linux-rockchip@lists.infradead.org, 
 Chris Morgan <macroalpha82@gmail.com>
Cc: mfd@lists.linux.dev, linux-pm@vger.kernel.org, maccraft123mc@gmail.com, 
 heiko@sntech.de, lee@kernel.org, sre@kernel.org, 
 Chris Morgan <macromorgan@hotmail.com>
In-Reply-To: <20261111205627.56652-1-macroalpha82@gmail.com>
References: <20261111205627.56652-1-macroalpha82@gmail.com>
Subject: Re: [PATCH V4 0/7] Fix Incorrect State of Charge for RK817
Message-Id: <179608519210.463519.8298119306445252901.b4-ty@b4>
Date: Tue, 01 Dec 2026 01:33:12 +0100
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


On Wed, 11 Nov 2026 14:56:20 -0600, Chris Morgan wrote:
> From: Chris Morgan <macromorgan@hotmail.com>
> 
> Users of the popular firmware RockNIX had identified a few bugs with
> accurately displaying the correct state of charge for RK817 battery
> devices. With the help of one user analyzing the code with Claude
> they were able to identify a few potential bugs along with potential
> solutions which I was then able to verify. These bugs are as follows:
> 
> [...]

Applied, thanks!

[1/7] power: supply: rk817-charger: correct spelling of coulomb
      commit: 125e04a94576b96988306d199d76f28ac4af8e93
[2/7] power: supply: rk817-charger: Fix NVRAM SoC value
      commit: 150cbcfec6632d24008b440dfc04dacb7979172e
[3/7] power: supply: rk817-charger: simplify re-initializing coulomb counter
      commit: 555e82a71a2835dcb7366e3b7f0e907ae9458580
[4/7] power: supply: rk817-charger: Resolve boot state of charge from coulomb counter
      commit: 174a9932104cafb7ee1a4742103a423724e4044b
[5/7] power: supply: rk817-charger: Expose boot voltage and OCV values
      commit: 5c9b3d51d372de17d06376757dba7e067f05b5f9
[6/7] power: supply: rk817-charger: Clear SYS_CAN_SD reg by default
      commit: 1db18194e9f2d2aa56158f12a0e0751ab8e69fc6
[7/7] power: supply: rk817-charger: Clear full charge cal on resume
      commit: 9bf363e543c976eef729c656b1a470750e6b5dd8

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

