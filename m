Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209131;
	b=YklVtoFZUEk9d1BmcqPxhY4K37fvAmbi0E9nf1QHsP5qy6tumpMcOY40seDgOAgm7er7
	 4YTD9BsngBw5DG+VfLJlFa22VWvizuJTMOnhdiGn559tMJvhtdZzXpFCac01HVjSqLsY3
	 rkd2GDOb7ZvruqpMXXWwQulutwWzJfPuywgQPmSNrGoWqe8ZcH8gwRKD/7Z8PV2yAHQWu
	 2DFlWXnK9aoWbImhL15cWh9UCqR5U3s2B8Q0jv43I+WopihKVxBpDUD6KWk7J+3uiTAkA
	 WWNYG7BJG7De2/HfWAon2HIuQbKmMpEYevs0oJ02akFMKzlR3M4OhrQd8MWg5kvTtKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209131;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dKgppn0U8WgkUU3x9RtM2ogIk/hfHRFl2bwUni+NMm0=;
	b=dBmbP4ydrjZgADyz7EfHz0VD5Nv7go2e+6sEyWCancx0yiEJ1CJ6EX0DpIlDfQYnlbRm
	 8QRIjEUf1pfo5fCpie/MuNHNOeSQ0S4SeqKvwLPa4DzswAqoGiVcNQxoJNkmg/86xjCxW
	 nOTwy8ftTYNRHtcLWkl87L6DxQ8uxW/VLqKaJEi4d736fAF6JRxM7NsAcyYKin7MsCXfb
	 FQBId1+vXf1AOBKVVAWHNFTYI9SkeHIPzdeN3s7Q2wWeW/K3BwJ56Vl44ql6vl7+gUhSl
	 iAJG8Ao+dn7xUp/AJOEmvfo+yHCmOB2I0SNkTDKIGkIpoeC/teiHxBBg2QlizFBGOUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=HDcOdNVi;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC3A606A325
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 10:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC3A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=HDcOdNVi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=dKgp
	pn0U8WgkUU3x9RtM2ogIk/hfHRFl2bwUni+NMm0=; b=HDcOdNViSj1wNjb0KK+H
	iol/eqIcRpNRn81ZPidkuDLJ2w4xnbWnfvOXTOu5QvjdeeX+zoiWyNOp0T2H4i4p
	nGYyXBOForDBKXRV/83RDZEF2S23Vjvr/1dvkGI7CAol3agP98Mz91mF3AemGwDy
	5b6M3NWxhdmjTW+OM//B7tYKYE72e0GXRp8Q5WEam4mcRVvv1tqPDQmAnXsOT5QX
	IrQh90pDIf3sy9s9vF3Qw5I2JkqQn+G1KeUh0q/Ze3ZSHZUzAeTJh5jSqyvfBsj6
	Ecf/CCJSBZ4RPO+jy/FD7PfbFbcFIulQs7CcfjoZHaAx6HkrZnq/xYlh0mn3fEhV
	iA==
Received: (qmail 716919 invoked from network); 2 Dec 2026 11:58:48 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:58:48 +0100
X-UD-Smtp-Session: l3s3148p1@mEkFh6RhMLcujnvT
Date: Wed, 2 Dec 2026 11:58:48 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Vinod Koul <vkoul@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping
 support
Message-ID: <aw_55_fD-XbwhzjA@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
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
In-Reply-To: <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>


> > Dependencies and merge strategy:
> >   - A targets the renesas-clk tree,
> >   - C depends on B, so both target the pmdomain tree,
> >   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to be
> >     postponed.
> 
> Are you happy to take patches 6-13 through the pmdomain tree?
> Thanks a lot!

Agreed, these patches are good-to-go from my side as well!

