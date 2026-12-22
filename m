Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951579;
	b=4y4MlVbb8Z2M1s8TII6RX/A4apynwhcaa6bO4KsbFbfcklpYLSFW6TaZLySQ4lCmUezh
	 uHKDFvmxqCOXsSKG2srgBZXtqhIKKsQo7eTYbVRBEsgSuAnukYGcF/VnDQqVUNRRpupXd
	 iRh64QJZQMgzqlHiyJeS7PaF3ZWf1DsRcmygLsVAWt1ct/LaFliGN1k718sVNk9orDa9X
	 7uv22eiFjYUEpUp9pmx+j6l2Rt/cIRz/3WCoGVhhdlpvPjtevs4lvf1v0YIr/Pa5jFWGm
	 301O+jKUCZhjktzX6vxQ+7QlMOAyai26TeNHyiiTlntCZcByi+a/B7gyhd9nHew8PRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951579;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=5dFWMiBeHja29aNWTrZRCzZH4z9fWDK37sidsbYlGt0=;
	b=pVWVkx802ek4NyhGvKiCvcloPwKhOABLEVndHxqSltRDOOghyJGBvnvx4vcvRAzanYCM
	 XaEt+LwEbO3uesHtX2RMlQw9IsIuG8poEK45e9QGkfMOzcFjG0kXPMwHLedVNw87WCPGq
	 jbetCFfXS1M+1OZRz33NlJn2PPRD5WRnPGw6Gytua09eLU9acUyC2T1e4nraezEC/mR1R
	 7XplZ7Z+81IB4EX2c9Y84k0mCDL6pabTZ4eixEnVvmll/4imdUrti87GyeR+C9qeR1pg5
	 J0XwbjlyB+TuPsDzDoWN9f5lUyXzEEmIVQkVnWnKr5IWf1eBKW3429HZNdDbGbGo7Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwQRwpNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979F5606A336;
	Tue, 22 Dec 2026 14:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwQRwpNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796121F000D9;
	Tue, 22 Dec 2026 14:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797951579;
	bh=5dFWMiBeHja29aNWTrZRCzZH4z9fWDK37sidsbYlGt0=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=WwQRwpNtlPP9tJNjqlTQQlEa6hobAXXcqdGG/+2Ql8K1nmlS2C8UqR1rCs/SwTUtZ
	 HcL/Y0QyCeM7KpBEYwa5U2NeHdJW7I8t8fuwiYlURkkxqTrixbphubDp1iG9H15yWF
	 DsaBlrx3LykapcVBCNBj9xnWS3LKkz737CixJZvwz3rHCUxE1E7cKFt7ipG+2ZFJyK
	 8rOfZw2uKbcrlgFRV81caKUNzUr3buEE62koakFZ+QgvGuhG7Nxq8d0i5W484BE6+Q
	 nd+eutz13OBAq6iw/ead/XqHwBksDwOY1miMzCdzEWpP7yJolqAj53dUmh4ZWckA7T
	 PJp+2efCmjK+A==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:59:30 +0100
Message-Id: <DNRCN11S77EA.3TPVIOBTSCFFD@kernel.org>
Subject: Re: [PATCH v4 1/9] clk: implement sync_state support
Cc: "Ulf Hansson" <ulfh@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Georgi Djakov" <djakov@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Russell
 King" <linux@armlinux.org.uk>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Johan Hovold" <johan@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>,
 "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>,
 "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam"
 <festevam@gmail.com>, "Matthias Brugger" <matthias.bgg@gmail.com>,
 "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, "Krzysztof
 Kozlowski" <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>,
 "Alim Akhtar" <alim.akhtar@samsung.com>, "Hans de Goede"
 <johannes.goede@oss.qualcomm.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Saravana Kannan" <saravanak@kernel.org>, <linux-pm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <driver-core@lists.linux.dev>, <linux-arm-msm@vger.kernel.org>,
 <imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
 <linux-mediatek@lists.infradead.org>, <linux-samsung-soc@vger.kernel.org>,
 "Alexandre Mergnat" <amergnat@baylibre.com>, "Jens Glathe"
 <jens.glathe@oldschoolsolutions.biz>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Xuyang Dong" <dongxuyang@eswincomputing.com>
To: "Brian Masney" <bmasney@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>

On Mon Dec 7, 2026 at 2:49 AM CET, Brian Masney wrote:
> +void clk_sync_state(struct device *dev)
> +{
> +	__clk_disable_unused(dev);
> +}
> +EXPORT_SYMBOL_GPL(clk_sync_state);

Does this need to be exported? AFAICS it is only used by driver core code.
