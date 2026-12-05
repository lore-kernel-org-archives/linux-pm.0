Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796501910;
	b=SiCa+dGtVy9sefKgvC2gB3mzvge2njDsgkEXRSb6b6ngKWpwCn+yN6EPU+VvNTLv6iVJ
	 7Q5lbieCr+Lm9Q5Sdh6USiJRXrImuskn6a7xR4VIMYxNv7KZDR901745Ntk2mikwcwPTS
	 mD8eYBLBU7Z4xpYM6e0GBUj46LmWFPc4eCwVUlgCJy1C9qmJM+ue302y0LpNMwsPXUQyt
	 f6WLzup935FrL19Z1kpt1vDIJNoNXu5s3TJ416miNMVB/smfmzAPGpYZJ7pgvEF8I1Hfs
	 bhPZ9Ox6ArhBq2uMGGio5xUt/bzEIz+G9OStO0KmJlZnsI2Bu4sUgijMdjDDSoULOYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501910;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=erXW8EpjdXVcWjqrCa2C53dYt+ixogaD7eMIqNzPmTk=;
	b=xx1DROI0Z4iRFVsk5ZnXZQVdMozULUEwNhr817kUDiKK6drCJVC3CemQH73QrTXhvr6o
	 hx45wTMXZgupDWUnwFinF/L4hH6yomPXggs/RQOP10mvW83Ka0AhK7WTTFpfNfSStZJUK
	 CfVjRv1AEXKhGZ1pUmCF6bUL4npaw07OuN49FZjpLvbll5boZmCtbO7X4RM/bJj+iubwg
	 kLt9+geBey3IKHsWcyi+BRArLkgxRGbXOKqGy/u7dr6LononGo3RiDOg0noQioHWIByWt
	 13l/8e8SwQI3NzVVDqWX4EaQCBrCntVRBMCQKuuK7rxfiA5XllhOofqEG0srHzdREeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CF8606A31F;
	Sat,  5 Dec 2026 20:18:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384FB1F00A10;
	Sat,  5 Dec 2026 20:18:30 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id AAC2D182060; Sat, 05 Dec 2026 21:18:28 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: lkp@intel.com, linux-pm@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Sebastian Reichel <sre@kernel.org>, Markus Elfring <Markus.Elfring@web.de>
Cc: sashiko-reviews@lists.linux.dev, llvm@lists.linux.dev, 
 oe-kbuild-all@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
 kernel-janitors@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Christophe Jaillet <christophe.jaillet@wanadoo.fr>, 
 Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
In-Reply-To: <ac17f1db-e8db-41d7-922b-6cb32c7096ec@web.de>
References: <ac17f1db-e8db-41d7-922b-6cb32c7096ec@web.de>
Subject: Re: [PATCH v2] power: reset: at91: Use devm_clk_get_enabled() in
 three probe functions
Message-Id: <179650190868.266375.5596099422710117334.b4-ty@b4>
Date: Sat, 05 Dec 2026 21:18:28 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Wed, 25 Nov 2026 11:36:12 +0100, Markus Elfring wrote:
> * Reuse existing functionality from devm_clk_get_enabled() instead of
>   keeping duplicate source code.
> 
> * Delete a clk_disable_unprepare() call on error handling paths
>   and in the implementation of three remove functions.
> 
> * Omit the label “clk_disable”.
> 
> [...]

Applied, thanks!

[1/1] power: reset: at91: Use devm_clk_get_enabled() in three probe functions
      commit: 5b631acaccd3de1a9250f9bef44d3ae92161b4e1

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

