Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206325;
	b=0UUPMzkeI+nYv8AaBQm8JcoyzgSYwDn99OvjPDWuDzHs7v/S8rpAvrUq4Q7ImVw/dc2L
	 NkseasVVoR9WrSot/NM5YmzzmJfVq1S/mqhdhnia3X5oe1TlSi29fJxJZctbutfzHJeS2
	 VNQfbhzEeqRyOS79EIqlI/U6AXG2beXPBqAY9G42P4d99ZL0ECnyhX/drVmEK7XUqz9Jw
	 tS2U4ypKa8z89b1gEBmYORAIao0HrC8v+RTwvi5NlSrpHU2RexcpOBFPO9AJP4UVi7tfx
	 8cLjSnbI7OTxw9E4vuS/gTrWOyew1ifZTDVFeQzGxkwePRqIxjpxSngW6emvoRvimBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206325;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=MzeGJkdJlwBLzzJHx0S66rVGOeBJjmOjqB3gu0YzBeo=;
	b=4bOtMkUUak66LaG+tlt7BoH+yjMIA32KMUeUb0FS1Hn/kA/HkSOTE92UJQKvunvzI4Nr
	 e0LjK0XF81wAxYyH/u+sJ3genuAERei1H3vOy+lVSFtN+hHLu8SBbZdCu00G78hjguS2/
	 R4I9awA3GMMaI0D2c/03KHkWRpm6RROcX/VElS2SNSDzrCG5jCAaACmeUceuTPFiCecHX
	 HKOrU78oPiO+RYj98LAVxIQ9XTt0gOusOQcTEe8SI+L708IkXl9UAV4BPpotiD3RCn9B0
	 Bo3li1Tz/IigN9hPqGxZ5DxgXsJfRrPyo4b85MidY9t2pRm3oviSIiYnXb3uayQJXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LbAEQF4z;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D42606A331
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 10:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D42606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LbAEQF4z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=MzeG
	JkdJlwBLzzJHx0S66rVGOeBJjmOjqB3gu0YzBeo=; b=LbAEQF4zO0kqUJprn/Cq
	g6HpMQUJIiFOsQES5WKCDPo6uh3nNHrcgpBe2hbNEePYht4L/nyjYNWGLnc4bDuJ
	Memk8fjSC+VDXRMpf16PXf5K/E8Tl5avXUfIYOCjti7eIqLKNGTQy0mtSkzKadMl
	4miU4pKx8RGE/BhDAe5KkaouW3J8xS/1EezTTdvpGHESp5Jvp1cV18cuJIf5ukhY
	63Ikm6yT7SRGp49tfpnX/oOVuZnbrF1TR6/IlW1CAKOJxnN1mAxPRKEPM7AJURXE
	k0I0egkSzzW/uUrfNy+6ZSfKmXBls5huCDduTU9P+If3lMj3SBQ47o6AKAlM39Nb
	eg==
Received: (qmail 698775 invoked from network); 2 Dec 2026 11:12:01 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:12:01 +0100
X-UD-Smtp-Session: l3s3148p1@+zO936NhYIIujnvT
Date: Wed, 2 Dec 2026 11:12:01 +0100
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
Subject: Re: [PATCH v7 09/14] pmdomain: Make genpd_get_from_provider() public
Message-ID: <aw_u8WmoYpQzlk9A@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <f331a6a00ba13d198bc173f2cf1e67d8b18d747a.1796043912.git.geert+renesas@glider.be>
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
In-Reply-To: <f331a6a00ba13d198bc173f2cf1e67d8b18d747a.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:40PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Unlike the corresponding function in the clock subsystem[1],
> genpd_get_from_provider() is private, and thus cannot be used by PM
> Domain drivers.
> 
> Make it public, so the R-Car X5H Module Controller driver can call it.
> Add an "of_"-prefix for consistency with public genpd function naming.
> 
> [1] of_clk_get_from_provider().
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

