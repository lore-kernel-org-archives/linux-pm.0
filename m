Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680732;
	b=2k9+42kVRwA5CD1t5XKGU0J0xaw3/ecRw0PYMfkF4lqPPwRIzeBcJMREDHAnloxyqkMy
	 2wbjZC9H6ioH0vK62wmOv5sIXKioCToKWLF8gwQXK5L6vo73kCoZ0vlFI18ynR5dEW49b
	 ZzRfts458SY/wMFjjR4SmiP4Xas4Rxpk+FlSeHIH52B/MSl9RTCYFw++Pvn9VikAZHH69
	 22R7aar6QA8HPv4T8RagWbDTEk8YAv88g34bwLmWon9mjmGipwcBCpKQKkHI5tWQFHQrn
	 ZcNm+GIz6DPQedN5mYlhxUt0V+lErHvmKWbR5DkayxlcEDkB1VZ97qD5BSX90sUR+5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680732;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=k6V5fWfygnryb2fTF9Z6QkdVX8/JjmC2hR/U47VjGPg=;
	b=3HtuHo0CiaznD519AGy+q1lBUOwwt1/DxtADCEohqB7x+xZyfPKaIY/ccP/pkAqyPX5O
	 FAZMxWOl5lbr3aymgSHpyiGEexBJDbRD+on6AdhfB/QjJeoKqrM14aQRLloIrjYx6ozWv
	 hSKJf19JhAA8ipZOsmT8ki8suMOflJmvaa9Qm1qICDfETzjLEpOtCf1ftIn3tdCvOKzWA
	 14eC3jFAC7rj6036z47XRl3Q55MPkUu8elVvzTtfmmPMtH2MW20KQECK87e+LdPYmHKa2
	 SiIjfpRcX3upcxSYH1l6OWK0T0dbuKBFDpSv4QjrW3lWrPKU9Khl/RQuYiz3ulAaqFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TsXe9Y8V;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4879B606A31C;
	Mon,  7 Dec 2026 21:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4879B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TsXe9Y8V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=k6V5fWfygnryb2fTF9Z6QkdVX8/JjmC2hR/U47VjGPg=; b=TsXe9Y8VSNTiPHSRWXi4quznwc
	hb2+tYeeuOA6hjFsEqkf1pg0QcpyNcnajo5Yac7iD7aWFQRXr19JLzOnrLTPAHSP2+CfNHCcXNoeX
	raKBhoeG2e0H+ewCDViTMm4IrZSJtOej4MjkPGRGa7SfXnq6dDEWG0gedvHh2/3j7cXenpCLq70Ns
	J47CVGqj56HXTmSQ9PIzBUniFltldAjmjvhMn8Swbn9bRMXwLx/Cc2V+PMNZ/H/K70H4WXJ0YOP9h
	pJTRo+kwyhlzrwXcOEenZ+XWttE2c799q8fWfzf/O9VQ3R6L9pTK4FQwS50M6QXswNgKN762ZPy+T
	bHW98fNQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 1579567540@qq.com
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Cunhao Lu <1579567540@qq.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: thermal: rockchip: Add RK3572
Date: Mon, 07 Dec 2026 22:58:43 +0100
Message-ID: <Lu3nTtw6S8aj8gvZxvt2kg@sntech.de>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-1-2f1032e09890@qq.com>
References:
 <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
 <20261203-add-board-ok3572-c-thermal-v2-1-2f1032e09890@qq.com>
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

Am Donnerstag, 3. Dezember 2026, 08:10:26 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Cunhao Lu via B4 Relay:
> From: Cunhao Lu <1579567540@qq.com>
>=20
> Document the rockchip,rk3572-tsadc compatible and include RK3572 among
> the TSADC variants that allow per-sensor child nodes.
>=20
> Signed-off-by: Cunhao Lu <1579567540@qq.com>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>


