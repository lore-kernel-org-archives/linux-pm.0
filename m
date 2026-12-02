Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206611;
	b=hx8Ii9spJpheS0xV2EHjo4XkdTghZM/Vq0XE1Zfdrer0VT8U+5bSMB8tn7b7fmOJcHkO
	 JJPcczwsOhx+S8rexP09ECwe1CHAcYPLVfVU6VcuFplWX76eQAF170vpgVEX4/GgooWHn
	 dqbuNOS8CEEdtdbHwy3BSdQrIYXmxizXwC07WaGJaxdZ/9xyUI2kc5d7JBm5b/pCXnHyt
	 zzdQfv+ewb5BObVYnH8IOIPafReH6gZOzxFgIfQI/00alfi+O4+I4PEdRZiHX/VMRRbIf
	 UqBFF+JF9WhKefFJwnIuf2OUCL7p0kqzBoXfY545/lpDtAYhrImZAut8nZI8WpeXJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206611;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PdBZfkGJEebNUg9gqJMW32VlE7AmEa6NC5DlolLmvCw=;
	b=5GZgqR5Hcynva5exv6uybVbMEmTSBjQGU4kHatY54NJyqTLyJ+pZgPyYJ7KWAJzXKQmy
	 xoGFGaiP+uJK9Rrw73ccENXqtEVRwfjj6kVgR/pWKY6U4pz39rP5/vSf6jJhp13rVaGjk
	 Z6EdqJfdPMQB5ko5AWYz7/AF2Sm7P6yfdKLfGNwaw9ftpfwrxejoLGQZgacnkD7x69Fkm
	 hYMzV6JcAiJJ7D/fS2afgnJqsFYWXY5fdgaMjUsfpQyLnfMDW7wCPPaYSq1WILdwuey8l
	 u0C+ACK/8e11HqM5gMZoJ9aOK3IDKc0M25a55aInRbKptIyVPr4boZKAY8WDQ+lqxfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="fX6/qwWb";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C48606A325
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 10:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C48606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=fX6/qwWb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=PdBZ
	fkGJEebNUg9gqJMW32VlE7AmEa6NC5DlolLmvCw=; b=fX6/qwWbJyPtgkch8Sl/
	qDFgzHLX8HjvqvS1xlui4paKW3pzV24+fwPmFEgsxcs/2xGej3kpWxhhRryH27/x
	RED1JHCWvCQQ88dM1lTAvgWNNNdl3KDnk3oM4Q0LlPzzFrLGRv/ywd138ZOuTpRd
	mO8GCEfaquLYCSiFgcuvgi3bhNJuC/RdXMi8koGmvWQeP3lcNhzBicSeihYwL9Lb
	muhLnsPWcSem95WZ+QVAD2i8htljJWc79CuMUULK4qgS8qHmX+Qv7I6gDxjtGksT
	K4hPTvbJOhdymfb+JmCYT9HIjOV33LmMJR42BMNjmFyIKxtXRMVBm43bck8JzExk
	GQ==
Received: (qmail 700749 invoked from network); 2 Dec 2026 11:16:46 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:16:46 +0100
X-UD-Smtp-Session: l3s3148p1@Xr218KNh9ugujnvT
Date: Wed, 2 Dec 2026 11:16:46 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v7 10/14] pmdomain: renesas: r8a78000: Drop MDLC name
 comment
Message-ID: <aw_wDqvFJvm0XmBC@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <01bff2aa5bf2814c0a75042979ab496de6921020.1796043912.git.geert+renesas@glider.be>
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
In-Reply-To: <01bff2aa5bf2814c0a75042979ab496de6921020.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:41PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> There is no need to document Module Controller base addresses in
> mdlc_info tables, as a mod_map initializer already contains the Module
> Controller's name.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

