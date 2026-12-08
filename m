Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740055;
	b=YJj7yzoNgCrEAPiVSQEl6/TCLNQ5Rarf2hZZxChFv4tqGczPZv9d1FWl9Ys7sAnXNptL
	 PUjnCAPmk37VdXFR1kfFPQJbUJJHy3tLwGrre7Fh+3PUReACVwFNtnp9HhdGBmJfycjBG
	 nvUvYKr20tHuHSC86vm8SsYeEqqr9T9CuzfbR5rdI2ycquWF1GwdvkszTu7qWzkGAqzmf
	 T5ileAl/zUaQ9Povjjz2VbwAal4hqoMvDx+4HAfQTM21s6uu1rdM3mIfbo2iHv2q6KU8L
	 iHLCCZiDtwxZxcB5rt33yc/3jvE3Bn+1MuBX/WiGWO5/g4yHIMWJQARoYHAjublwsZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740055;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cMFWpxtPny0TWNB/RxfZ8rIYoOJv6C71gtuHzi0BpsE=;
	b=0/3q3nbC9HnZljg2JE+6G+GNv2TyGthM3Ui1dtc+j2defD5OZIjN1MnZ69pYBYkqyUAR
	 JrB67DP4nu4czW9CNutM153egqB0lwx99R76yFzyibss+4/dAsqkd6HCg8+BpxkdUqEIG
	 NrJLK0K9il75CDzbUkVpZQaWQyHKiAOa0A+nVeItxs84/LA4VqZVSeOKsK8gjRirGmlyp
	 LgJeS/wCRx7xJ7JWbc12fIUslxodzIVtytnPQ2TqmowWxC0h4rS3C7FMygqLRGKQsvOkN
	 9CUT/KPV+ogi4xI1kmwc9q5E6MioFBfRr/ZYVWb7Xe2BO4HCK+BecjOcQIUYxPqUPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=qnh6m+Ov;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0F3606A338;
	Tue,  8 Dec 2026 14:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0F3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=qnh6m+Ov
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=cMFWpxtPny0TWNB/RxfZ8rIYoOJv6C71gtuHzi0BpsE=; b=qnh6m+Ov3ZTxrcBMUMb1XMNdV6
	xTgqwSkNTiRNGyWIYgOC8KsAR9rvF5Q6kK0emDlTQQmdT3tz+LqUs0j2HxOqaq0apuMAszK4HgBBI
	HsT+Jg82pyJwrYkY4YlTFPYgv7g8iKpQujUA5+8kUHqdFegseUnIsDQyJOjcg9wYzIcpn5e4Vp+nG
	xLkCP9FQocc0HTLmCe94uBI/a1WfsYnD/qbmn8QCdmR/QNXGGDX6l950S0eahD/lt06HwB0ojmvpW
	M3SAKz6oijg0OsHS2FM4YwKN0ZFDWlXKTIzAyXGDy1ILk0TUZXB/EiCQI9wdpeKb2b3kXD2vwFa5T
	OEytGD5g==;
From: Heiko Stuebner <heiko@sntech.de>
To: linux-rockchip@lists.infradead.org,
	Chris Morgan <macroalpha82@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	shawn.lin@rock-chips.com,
	linux-pm@vger.kernel.org,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	sre@kernel.org,
	t.schramm@manjaro.org,
	xsf@rock-chips.com,
	Chris Morgan <macromorgan@hotmail.com>
Subject: Re: (subset) [PATCH V6 0/3] Add Cellwise CW2217
Date: Tue,  8 Dec 2026 15:27:18 +0100
Message-ID: <179674003494.2345310.3740687526954662529.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175202.3423121-1-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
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


On Mon, 07 Dec 2026 11:51:59 -0600, Chris Morgan wrote:
> Add the Cellwise CW2217 battery gauge driver. This driver is based on
> the sources used for Rockchip's Board Support package [1] but has
> been updated to use the regmap API and devm helpers.
> 
> [1] https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/power/supply/cw221x_battery.c
> 
> Changes Since V5:
>  - Added myself underneath the original author in the header.
>  - Removed cw2217_get_chip_id() since it only really contains
>    one specific function.
>  - Corrected M to m for the abbreviation because we're dealing with
>    milliohms not megaohms.
>  - Replaced i2c_set_clientdata() and i2c_get_clientdata() with dev_set
>    versions.
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro
      commit: 89e4c72e8bb2074b71d030320aeb9c24705453b3

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>
