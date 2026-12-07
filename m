Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680082;
	b=rj1v7VQeBaFlezuMpXNft7Zhd5CbkPhwvus77xlu9HKYIrZ2HQV5aRNnoVAoxDAd6+f6
	 xI23aaXbp6veMnaIqCjOpV97TyTFAa+kM2M9Gr1s/fcq5d6t6f/o8My0wfyLFPBWpQwP/
	 BLsOIYlCoerfzH8aSQ9dIQHifjNfOFL69x4C5MBXbb3M2tRiN16ZM2srSex450E5ESlsP
	 b2+ETTvjGYI7mPeM+1LF0EiAfYVmAuR44EN/u7WYTKJ73WntuSuyh1Vn1pT3ykjWcdhsP
	 NjvjTXnpBHpeTZX1iJZgqZR88Oqq+tIEUuh9niENKZNCO7lZgMHNSetlTxzL1GraqFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680082;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=us00uDXyYKrxwf+LMdKEyV4+58HU+D0hy/eOnnsthH0=;
	b=JOZmWkPxGYRjnG2SLW6tL5q83ZGjB+hUepwOx90jtFHcxD0+NokzelVlQat/GSwGinK3
	 7LBp0C8C8EeOdZFl/UQRTQknG/YdzKq2Ho39stGanzTuLiutmBlYa6Q2BDYRc/mt6sv0B
	 vLuTPkjHoulEWYMVvwTOEMe1rpNa2aRj1TKu3WLO2kQLX24mEJmZUHOxzeXKuPN8uCUr7
	 6lgn52IhN5spoHVrk8A463FDAeJmomvCSnfG/3xLQ1WirmcB7M/tEGLIwTVl0Xt1kmq4g
	 KYXf/ZeKJiFNnKk5hgziSaM2ZOtRM5MmTc2xcYnbUs0N48dT2ksRFtm5ZD6lVlhq9Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=aqfEGiUK;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21A0606A31C;
	Mon,  7 Dec 2026 21:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21A0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=aqfEGiUK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=us00uDXyYKrxwf+LMdKEyV4+58HU+D0hy/eOnnsthH0=; b=aqfEGiUKuo48hIfnQGV9rJNt26
	2b5lOtgsGTL+UwlyHggP9I+l9rymH/ZeJJ6DSvBqmmZul2lG4wVJ+DYwEbyrdBf6BBmr2qt8raO5E
	KfpwufRZj0RrEBjdm+GE2oPIYI5P+o1BFRkzIfYbIrLsTFH4ZYax1P/J2oKwaxp9lqVV4T1ggZjQb
	6uV31Z5AQjUdvq0DkXhLpRl6+6UtMNCAkyEwU3/jQ6OZstDaSbyJ8HUn9k+rg6kKKmsFLqX/mxIB/
	/nOUYEBr+yB1FD/ySvhlT7OkHyT9Fw/EhKC0S24WRPsKTzyUurqWBDc5yJlpZgnRCgUPATJTFwfMQ
	tKj+S8vg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 Christopher Hoover <ch@murgatroid.com>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Christopher Hoover <ch@murgatroid.com>
Subject:
 Re: [PATCH 2/4] thermal/drivers/rockchip: Support RK3308 SoC in the thermal
 driver
Date: Mon, 07 Dec 2026 22:47:55 +0100
Message-ID: <XKIKNX7RSZuS3B2Klkaitg@sntech.de>
In-Reply-To: <20261130060147.4048953-3-ch@murgatroid.com>
References:
 <20261130060147.4048953-1-ch@murgatroid.com>
 <20261130060147.4048953-3-ch@murgatroid.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Montag, 30. November 2026, 07:01:45 Mitteleurop=C3=A4ische Normalzeit sc=
hrieb Christopher Hoover:
> The RK3308 TSADC has two channels: channel 0 senses the logic domain
> and channel 1 the CPU, as used by the Rockchip vendor kernel.  It uses
> the same register layout and code table as the RK3328 TSADC.
>=20
> Add the RK3308 data, based on the RK3328 data with two channels.
>=20
> Signed-off-by: Christopher Hoover <ch@murgatroid.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>


