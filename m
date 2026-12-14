Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239430;
	b=rE6LtBlPIHJSlEDCJeue4FJelyKthX2svwJuBVpEnEM7k3qSAsbOQEn0EJe3tTEYbirj
	 bPQozLSs1AizOjfkMR8kZa3P+cgp4ruD5pam68A3UNNuQw9xLB71R6++k7bWGFr/j+gss
	 Jte7s97xVjh1/wprr6SBKNZwnLxT0M4uuUtDGyrd79Ldq0P+OPtPRhZPYhiqxu2N/yqXZ
	 trspkuASzLvoUbL2CYIKNVVt3Nuqn3UKJfHsKntpJD6pM07SgudB1p3l6tzvL4jKegOFu
	 KjwC0/28hfXOZlfYZUPp5Uegdr+KswAcH8ctmP0J432YDHX4kESBH6pPKuiKcxXXDhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8suIgqPLfjjG0n5eBUFmRtaMThR9nGNQj/6GwzExFX8=;
	b=Lzlc4S6QOnk1K/xfhC5cK3GXJpCwvdMekivPMslWcYUTe1gpBrocHli7UbET/KvotKXI
	 0Q5qNDHkjsB+ZOhS1ytpd8uUBO4+Z8qPHXk1xj96kvA8EB4iPRO0pkFzJBYu5oIWaqNqX
	 VvX45KHT/q+nss6spMq0Aw2L75ntCXC3DDtswBAsmQac45yEpeOombDKO1+eIoU9NhFCy
	 7ylhd19ybBcCT6Xf7uiHg9Gua7voCD0RvMdjbZ/WfSsBcUx2sq1nO7vQemxvLyjLozu4h
	 hTcNFtUdvy/4sMo8TEgrVyUIC2ufeDPMjgK3j1N71LvTz7+1w3aDg4cXVuGmNEBBTHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="YOFiP/CA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9F9606A33E;
	Mon, 14 Dec 2026 09:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9F9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YOFiP/CA
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0EF51201EB5;
	Mon, 14 Dec 2026 10:10:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797239427;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8suIgqPLfjjG0n5eBUFmRtaMThR9nGNQj/6GwzExFX8=;
	b=YOFiP/CAIO5xkp9urdXIJpgwnzzjnKlvT74NjI0DloIP6HcbJIuXVtn0LPGNVHULP+YIkQ
	Qfxj9qSygR/RluwQSlFPbFhqiKm/iweRirP6ZUiY9qjJEwGMq6+RdFz/mLy748IxoKoW/o
	pg0m2+dUm1WLJBvgHYpNEsh8ukopN8b5WNg93EELohYe5iIbzw9WXHt+Bp7lsfIcj0KulV
	mN+8KTDcNrJJek1Ovx+/UHz4biBiyVnReTy4fjOXaV1WH0F18ItAsQlL2W2oVYVpVcyvs5
	1DfTdYYAxrdmKEUalp9QqolyUHMSwV+gALngaDN7qlLSp1Mnf40JPMljL8Pj/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797239427;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8suIgqPLfjjG0n5eBUFmRtaMThR9nGNQj/6GwzExFX8=;
	b=R0kdkRIMVRFhTt2uD5aFCNtgbeGGTdtyaBYaJGghwzQEVkNoDQYkZwgUhCi7ts2eNO9tNV
	QGGIEACoFz+KP/7ArK3DQOhH+m2lRutQFFHW+KjJR4A4PrZNqs3Hxo0oS478fyXAleAI63
	T+OqPjUFbhHiL5c/mMbNzZ/tjQKrVkM5abSf/DXjJBCEMw7vexgtxSIEeyAH2tniJQrlgm
	LuVCdKMAezoQRQer342Z168p+RGzzsujxjFjltouRTK9NY4Jr5FmV5WrWpc48wGfk5R4i0
	upne2sZyCcs7Mfwspdi1F6pInEJeu7SamPgn1fkYAioSEkWkB9Fd9d1qx27s8Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797239427; a=rsa-sha256;
	cv=none;
	b=Fw2u3qGvc+jS0hT/irshH8xfEDvd6yEsD1VgL8fzM3MUgWNUb7fP8hBsHhHb3Hf6schEot
	yVmRyUBdcod6cFFp46684nSj1rpKoeSgYetmblPvQ96vG/V5FT7uU2Mp2L5RykAJnuPxd+
	AfwviT9r9bWaiQmkLhQ9NKIDa64yTdYXXhmNN0oLmmNggniCoBFBTHS9/IlsQ1ibp3lzy/
	OrfUIbd50+C/lilzlqSjd7Hjou6H3detGT0CFn0PcK0z20HACGbGqwlErP63smwg6u6V6p
	5pufyqiZsHDH1sy1150uK1boznz9TEWZZmtVaS6jxmh1KySLmNnqOCh1C8CZ7w==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id E25931BF719; Mon, 14 Dec 2026 10:10:26 +0100 (CET)
Date: Mon, 14 Dec 2026 10:10:26 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	akpm@linux-foundation.org
Cc: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
	Sebastian Reichel <sre@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
	avaneesh.dwivedi@oss.qualcomm.com,
	Umang Chheda <umang.chheda@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
	kernel test robot <lkp@intel.com>,
	Francesco Valla <francesco@valla.it>,
	Bradley Morgan <brads@mainlining.org>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
Message-ID: <ax-ygsVKYVAGFGU-@pengutronix.de>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com>
 <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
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
Content-Disposition: inline
In-Reply-To: <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>

Hi Greg, Andrew,

On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
> On 5 November 2026 18:22:07 GMT, Faruque Ansari
> <faruque.ansari@oss.qualcomm.com> wrote:
> >Hi everyone,
> >
> >I believe I took into account all the comments and got the different
> >reviewed-by tags from the different maintainers for the changes touching
> >the files out of the scope of the 'reset' area. Is it possible to consider
> >this series for merging ?
>
> This series looks sane enough to me. I recommend this for merging too.
>
> Let's give akpm a try because he does loads of merging.

could you please merge the PSCRR series through your tree? I wrote it
originally and asked Faruque to take it over, so neither of us has a
tree for it.

The series spans several trees, which is why it has not landed in one.

Regards,
Oleksij
