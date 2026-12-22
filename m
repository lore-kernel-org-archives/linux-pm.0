Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951695;
	b=RiN5EeHo29IIvJzsGhbAilMQC8KuyVBYgBAu6h9Ot7zgvhj5w8uwwvfJcuFy7QiR136Y
	 FxvH2RdjRp3CaY1XYNcncUF9esAcDFiIAtM0JGyKfSNyn01dMC/BnzTuhetBmsO3YvY6k
	 Lqem2YV59aoMZNFpP5MPxR9wrXCMiA+6JhkdGBps1JoEkIKIHMyEYIM52zZ+1QGPEl+PP
	 fydCJ6E7MG87NZtYBRgzBd+y+PB64Rv1+zUGGVdD+F7MX0E1cVPs3EN2EtSPupsFR6KCK
	 Qp75OlQIwoNOMlbycvfIqTxUMjl5pA2IUClEEqMkOm1rgZFwV4RwjorHw/feu9QAskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951695;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=2+ltXq6A2C/4pd/na/MM9ANbScEm+AgcGmZ2UEyGH4s=;
	b=GIDrDxmvNMHe9gTzVww1uKLqXZtU7pWhsjiuZrOmt0+fwwmeTV9/4PXeFohGqDWpOasz
	 s5L8489d+6kXK5B8FZbP3QcXYR5VQaDifozaUkrG4Ikplke3LMY/qO0Kbfe1KnvtZkpor
	 ewg0OL2YsgEXI2dsJGHUsMd+T5GtIaCg5rKeyJ/aV9OqiP7PR3+rfdxawq9d/tkS1GJ89
	 exgjYOhW8K8ohsB6j5G0MC2zmoE3Yir2alaQhlhUHDo2U3m6jGF20Z0Xo/LJoeih4GVco
	 9A/gNpFORiegXO1Z2IxR57R2gSO9ZOYGWBPdmkorTtBfMCWJueeDVvCTu+AbiXeATUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+iCwXgh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB599606A31A;
	Tue, 22 Dec 2026 15:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+iCwXgh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD5D71F000D9;
	Tue, 22 Dec 2026 15:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797951694;
	bh=2+ltXq6A2C/4pd/na/MM9ANbScEm+AgcGmZ2UEyGH4s=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=G+iCwXghMTufGRfs0S8wtuPUt3RHvzWn5G+s45WHpcAW33dUd/UM6R2bjqv5P44D3
	 L2klP8oKJ8C26r03XCUliSD05wB0kkXp0BObs8ao1CLAZ+OIX6UWSWArk/UKKx4bVL
	 ktpiPx9sqzyA6D4xb1SzVmN8oP97DHHDsFViZJuE/7UwU7pBloZfqHro30Xa4Hk/cx
	 vDemSAg3G23s+9CHEuQGXvqVCRDqOz2Iq2d/eOUdiSemvjaMle1KH2z+ost31WSUJX
	 MaxYeAnIyXkN9814ntRLTBrgOkhlmr1c1BfrTTNX2Zpli98retSuS7+YqYxbvwvBWU
	 chH1sQmorCdwA==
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
Date: Tue, 22 Dec 2026 16:01:27 +0100
Message-Id: <DNRCOINO3PEC.3J7Y36N0X3RIQ@kernel.org>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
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
 <linux-mediatek@lists.infradead.org>, <linux-samsung-soc@vger.kernel.org>
To: "Brian Masney" <bmasney@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>

On Mon Dec 7, 2026 at 2:49 AM CET, Brian Masney wrote:
> +void genpd_sync_state(struct device *dev)
>  {
>  	return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

Same here, do we really need to export it?
