Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215842;
	b=z0Eltnopk2lBqhjmUGYjzb40ZOYKMLB4KVU2iJHnjDNZGlEy5BLG1LMHB3tDUrqeBbOd
	 BUuKH4meiIpDlWoR13Z0z/7Z/vdBrJ6xzBJQNzMElV6Pi74s/DF0iuk2xe7f09scMWDnv
	 EidNlvJQXpovBggEpMyWN4aiHU/FJh6Rx1cjy9/J346w2wT1wto824f5CgfbAuylB+S6J
	 YaWAJIwLK27JumfQ7CM74R7mJMkW6axVy/VHJ3IL6Ft64e9IYiafHw5SSLhvsnlSO0+VP
	 8UpxF91v7qqCBT5SbKOdek0H2+h3svogK2nLgBi7K+df5s6eOkQhx3XxUWWeuMIzPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215842;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=kYptOrZv53dzyXPjyHufRitg3BW53w13F6m0NS8KX9U=;
	b=4Ja86+O/FT4yAs7UprMd567jG+X22k2SeUBAzL8RJUs/KUk1OjnVdKzuj3h4K26Jw0iu
	 2rKmDQPQDpq1xpNfuIApK/1OqvXqcj2YMVkod1jNY0aFSMiaHNFwvosn3zblKo8y6rX0D
	 t3H1Gmi/x20mDXHoRVx3fx+4IRXmK7oGt7zFx+kXxMYglXUXmVswXfPw8CROc+jhyKf2U
	 WZ/xoan/8lYUsrno+BNRxkzou7V4Waq/xvq0ojYbkr2D+mSshOrxgeCeNDHrBGLJ4VL5I
	 vvAowQzZ6BrpC3CL5Zjj9lrQAIh3A613EjlyTF21jMj1NOJJvibqaeMGwIFH8/Lc0YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=yVb3hkj6;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FEC606A33C;
	Wed,  2 Dec 2026 12:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FEC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=yVb3hkj6
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfd0F72LSz8sZN;
	Wed, 02 Dec 2026 13:50:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796215838;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kYptOrZv53dzyXPjyHufRitg3BW53w13F6m0NS8KX9U=;
	b=yVb3hkj6BsvPkIGzJGWm/ZsD85DEGxfdlBXHAfJiXfffGMebZQB/ZOx4SdmcFu7hZ4FtyO
	K2XPGynBDEJbZ+Rud8kd+4AjCB75c6+4qaH8JBfexTaEfwFa//osSCSxWTmh6Qg30WyunR
	g9ixPfqFOrtSI7WNNiML8rPZAKeKhHgBuJdusjJr0P/KzkgbGuLMQdn4rvjE2VkIp8QW7/
	udkQqLrX6H23TGbBYuX5C3HhTMEzte06Ag0RjWXyIHbP4ilGGaPElm5ZKSXIvDe855F3Kb
	Wq4t+DkdN9pQEPE2QvBRH+zsmqbnNZoMvLE+Hdqa+0k2LFuULI+HRh9vi1Avog==
Message-ID: <f8110a00-5983-40bd-be83-ad2a72d24002@mailbox.org>
Date: Wed, 2 Dec 2026 13:48:39 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 06/14] reset: Extract
 __reset_control_get_from_provider()
To: Geert Uytterhoeven <geert@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
 Paul Elder <paul.elder+renesas@ideasonboard.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 Cristian Marussi <cristian.marussi@arm.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Geert Uytterhoeven <geert+renesas@glider.be>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <336d4e8588ede24f659e070824b6981a677f8c5a.1796043912.git.geert+renesas@glider.be>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <336d4e8588ede24f659e070824b6981a677f8c5a.1796043912.git.geert+renesas@glider.be>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: jwr4kyn6japjq5ybk44856njza59nsfg
X-MBO-RS-ID: a615998b3956e3a8d93

On 11/30/26 2:12 PM, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Extract the code to create a reset_control structure from a given
> provider into its own function, so it can be reused later.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
> Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
