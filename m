Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178506;
	b=NpfIn2tYzNA/PiuCK37zf+9/T7qrVhnbzP+gbarfQ5/tBcxHAgMwHanXlfHP3c3rDdoh
	 5whIiGq0kUBXIvBUk/68AzMSBUloKgWez7PkY0cAZArti3U1p/YiGh5w2/hVsmkM9LQ9w
	 18uGsWrH3Z31yPSnpcxuMVyDoOcQOzEri+vczHKqMX2XQWurE5a02Q/GxIQN0GT0pv7Ff
	 6+ia3aFXj3L2NL/PtJnGvvw5Hpwp2kIQzGzCaAJPUtTfWwDZvjRkyDrnomMJjHnfj3LgZ
	 q+0pKQRl02eyPo41mwwQUJ2PemDFurYItgcJR/rsIEi5YnrVEOwzS6wmv/vqjmvv8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9NYEIIZksBY+vASggaaE6eWesjeNvAmasde9H1dRZy4=;
	b=K1ll6p1AFjOrwNW1QiH6DUpTNpJvH1xS/GMfws2jmpWkqlQQ/6fsmOBvdsIqQl6LHV3i
	 3BJGAjOUoMwGITkSDkbdMZHhOZt5PtmC0JXvwB831Zxw5YD4Of24MYK7zkXVHsHA6S+ch
	 4QBpu/NMrla3qLxtn0wGhOnRf3PoWjmE3vBd+36gr19I/2722arbI0lx4Df2pReYxkpj7
	 9iED//FlClu01lSxVrvADGvpphif9v4DY6sF0C9Mlr1+TDGRh39GAnBsWmj+j1cdkAuSQ
	 yXyEOkvvXYJknYYf6UwMNh953MW91BvdUGJ9P3u15gi8feOZTVrMZisuWRDjGU7Sgug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiiabIR+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6162D606A681;
	Sun, 13 Dec 2026 16:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiiabIR+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71D21F0157F;
	Sun, 13 Dec 2026 16:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178505;
	bh=9NYEIIZksBY+vASggaaE6eWesjeNvAmasde9H1dRZy4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NiiabIR+NRnSSJHcjK2Isstjm34EEGu0P18Xy7+um1S/suv4sZQJXtMEvI4gbVa1D
	 wXB0iJuZv4Hq3d9GINltRUf6Y4YX0n6n2Rf1dhwQyfBGGNfXXnZj/Lmvy9mtZH3vok
	 UhjDJcPvVxQq3kgnxs/4Uk/UgxpNcecApL9ArnfJAeVVXKvmBe10WbXIW76ZC1ztE5
	 chQjf5qJs/lxFuxZika3wF4r5Sx4LhCn7G8b5H4/2s2Yz/TbWSxlaLGaCLCLCflSXJ
	 iBk9DY6w9puttQ2F5a4CMfPF4k6W/KqOnURacOYByrS7ZiGlZEzFOsZvJW/XY3TQGw
	 alKTxuJ+ODrLg==
From: Bjorn Andersson <andersson@kernel.org>
To: Sebastian Reichel <sre@kernel.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Dimitri Fedrau <dima.fedrau@gmail.com>,
	Thomas Antoine <t.antoine@uclouvain.be>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Heidelberg <david@ixit.cz>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] power: Enable MAX17201 fuel gauge for Pixel 3 / 3 XL
Date: Sun, 13 Dec 2026 10:14:39 -0600
Message-ID: <179717849275.1234987.6109720993460020504.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-pixel3-max1720x-v1-0-827edcc51ca5@ixit.cz>
References: <20261208-pixel3-max1720x-v1-0-827edcc51ca5@ixit.cz>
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


On Tue, 08 Dec 2026 17:44:32 +0100, David Heidelberg wrote:
> Pixel has two fuel gauge drivers, this one is used as the primary one.

Applied, thanks!

[2/2] arm64: defconfig: Enable Maxim MAX1720x fuel gauge
      commit: 45afa0f4341538f9b434d29cd6a6acb4d9f41872

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
