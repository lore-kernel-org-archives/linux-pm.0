Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420595;
	b=artgcdkvgdUlJ7nuG4M/SYuazqh0Ap6FffpIWjHf94dv5q5/p1l/39nFT/yAv5vJkLiY
	 CPVn3M4LTlVh0RSbyhDYDkxVdk+Sr8XcULNfoc8btWEWgshPWR6kJVip5TEXemELcOIJ5
	 jy/V3cbCHRFSsw2+KsO0fROoaNrQdJcEjyWfkWgIb41VLLIU/aQgaSH3vgxxyFJkD+60i
	 HvyLpvdY6AFKMdUdh7R3YrhXtEaAA6BPz1fpURiBO1G1ONUGJ9ntV/7paq4CkMAjVhrjP
	 aFOna65/P0cp4JieG3h/G9Hb8X4Up9d+QoD/IcTiGWUasic2ZAKvaTVIgoonmh+RWNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420595;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iUNhUGgIsGkVczsJPgMAp4uvY30Ys+si9NAE5dJEJoQ=;
	b=uW4l8TFg7hgwDYlAEIhzqG0ncGaE19emOoo1lz7vB9KBLSZCr9yMIN9MVJTQlgkV+F/5
	 XJ7SEIPzSUnytzROOf/s60Cvw8rd8FvHv0u0ye8KGtyEYod9nzbBb8smuw50WO/mVDcFL
	 td53hf5INcYQnjRNkoZC8OPFYS0/zAqh1bi0XIHqVZjccTqZnsLOckr2LPZkHbwGfGIkr
	 jHbPQuftrw4wiNtsRYQzHF+yAH92kPg4rWyO4Ar7WEG84PV1zQWXV25r39fTQjoY0TXNp
	 G3O3DO48KPwc1+rIbIMnQPAIwwNiS0CAV9Zm2AJr6ciNRh+aavTq/5d9qx1xar5Gzkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLSeTWDU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3FA606A322;
	Fri,  4 Dec 2026 21:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLSeTWDU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9571F0093B;
	Fri,  4 Dec 2026 21:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420595;
	bh=iUNhUGgIsGkVczsJPgMAp4uvY30Ys+si9NAE5dJEJoQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OLSeTWDUq3mOLWpWOGzbs5/qNGdzXEsRQKQ8A4pzjmOQAEqeDkRptp42AV0H4MJEU
	 CjN+oF/VYO1+4XmvNVGs6KFsZocLT+vrVbmaNXcD6UXEnAeLqKv36y0396UBukGhNl
	 9p/AMp9MpFP9nEAt/KAd9hCHQukjnhM/mS1lgm4kF5fiALmWK+dJziKhe53vycYMC3
	 zxA63KVHGtJJYQz4Mxinu0RKPje068yWQdSPTOX4RwblNBRDf4LRabRQreu6A3UXhv
	 7/fhSaJMnSHeknv5LbB/LkbDvnAj59touZHlu5K4IBtVaUSdAB/KNuy8CW8T3bSrD+
	 jee9DBVyIP0ig==
Date: Fri, 4 Dec 2026 15:43:13 -0600
From: Rob Herring <robh@kernel.org>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Jens Reidel <adrian@mainlining.org>,
	Casey Connolly <casey.connolly@linaro.org>,
	Val Packett <val@packett.cool>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v4 2/5] dt-bindings: thermal: generic-adc: Document
 #io-channel-cells
Message-ID: <20261204214313.GA1323955-robh@kernel.org>
References: <20261117-bat-temp-adc-v4-0-14d5d309ebfa@fairphone.com>
 <20261117-bat-temp-adc-v4-2-14d5d309ebfa@fairphone.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117-bat-temp-adc-v4-2-14d5d309ebfa@fairphone.com>

On Tue, Nov 17, 2026 at 09:23:12AM +0100, Luca Weiss wrote:
> Document the property to allow using this sensor with io-channels.
> 
> This means that the output of generic-adc-thermal can be used as an
> input into a different node.
> 
> As a specific example, generic-adc-thermal takes in an ADC io-channel in
> Volt, outputs temperature in degC, which can then be consumed by a fuel
> gauge driver to provide the battery temperature readings to user space.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml | 4 ++++
>  1 file changed, 4 insertions(+)

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
