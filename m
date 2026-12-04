Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385028;
	b=J5++eaxSTX4tyh5HpO+mTYTpo5HGUg9d2WfuykZgJ8tNOKvkMQ23O4AzK2kIE2ahayyC
	 yPG/R1u4byEPXwq/r8h1k2d5XFzngjqGsj0z0KP/W7KYz4GGEe1gsCRQfr6M24j+uROjZ
	 QRs9Q3ZFX9AnGcyfeny/4i0jbdU1GUfBtR5afYCvEMS/Md82YUnTPpYsvMis1TT2gerz1
	 oQYqxdDLPBFFonI+SP6R96BcdBQ2qbZSeqUmDUMH43h63JGRZQNagg3Epnr3bbvYOkgxT
	 SKw4ubSW+LRqPH5MqejMWe4nWoPPX5Y4xkxPcACY98iUCDXDfj68zIdvadTEDcFN2Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385028;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4uU2Xc4JwXq7XbXwS75KqSBCnRkpHRpM2NEtBTGDc/o=;
	b=RdMR2hGgVsOjIX/5GuHArtW+vJ3++A8ZM5yf4Tx0WW7IkSREQU9utmSij4D2K6jgq+tL
	 9jBD0TYexBS2xBe9/09K5k4SRj6DyfJ6DMVBM/+cJ4F6HzoX2JR9sn1zZadpTqGxToODM
	 h1ZvkSDpO1UVUT929lAj5zUDhqnwgsbOSFG0C6x/HiQrq6AB9sSZSCIBHVzjhbEJqpz6X
	 zcW9Za6PazRAMXAosEmAbyiHiR4lilGdb/sLp0l9shP1G+kmDiZSD7ivX9qeYAV/tqY1U
	 H2mcIStTd+yN+tLsaOqHIO7DJXnEM54aP9P7YZPf9bZzvjSnzHoFZJd0esqVEygl7Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=W7TvpYn0;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AB5606A32C;
	Fri,  4 Dec 2026 11:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AB5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=W7TvpYn0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796385024; x=1796644224;
	bh=4uU2Xc4JwXq7XbXwS75KqSBCnRkpHRpM2NEtBTGDc/o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=W7TvpYn0KmOEXPbeyswN2Iskeauxt+Xi8hDQeXpFMzD6xqOkmcIg06ttqMZYz582Q
	 VDDhxns0eHaB+WxlS3nf3MPieE0qgW0rebSzLAzizTDiiBIXQm9tp0ezyLH+DYmfQe
	 RlzAFH1lslAktUHg7jiD882eaEgWxvPuhGOOoL6EFyaIXHa2xgy/Iw+szE2Wo4Bq/3
	 8Ofp7S6s8GrvTkZNkyDcouysk4kIfV5luzUEuRq+lGxOeIwyg676Rw4jPJGH5al6PY
	 dD36+85ySDG8dVVVRhrjN5uZvzre2r844B52vZyTHuXCkb+JaHY2iz12gD8MudKHn/
	 MpB2i6oDyFU/Q==
Date: Fri, 04 Dec 2026 11:50:18 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/4] thermal/drivers/mediatek: Add support for setting sampling mode per SoC
Message-ID: <4wTi9K04fnCrhDgrfFSk4ukt2BrKBvZqptwSbD0tb_-fwwBdCOU6AW5ZZtTTHleOM6dmRM1OQurmQqgWNtVjcHuwe4mIEB-Tp8V9DsAVaWA=@protonmail.com>
In-Reply-To: <20261203-mt6797-thermal-support-v1-2-19595fe11814@protonmail.ch>
References: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch> <20261203-mt6797-thermal-support-v1-2-19595fe11814@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 250bbaa41cc61e6827d7d79efa8ad2234fbb3715
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thursday, December 3rd, 2026 at 2:03 PM, Ben Grisdale via B4 Relay <devn=
ull+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> The auxadc thermal controllers on MediaTek SoCs support hardware
> sampling, controlled via the TEMP_MSRCTL0 register.
>=20
> The sensors on some SoCs may suffer from a certain amount of
> jitter between readings. To mitigate this, especially on mobile
> SoCs, MediaTek usually enables this sampling functionality [1].
>=20
> Add a new member msr_sample to the compatible data for configuring
> this on a per-SoC basis. No functional change intended for existing
> SoCs as the default remains 0.
>=20
> Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/medi=
atek/thermal/mt6797/src/mtk_tc.c#L898 [1]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

This makes thermal reporting more stable on the mt6797.

Tested-by: Roman Vivchar <rva333@protonmail.com> # Xiaomi Redmi Note 4 (MTK=
)
