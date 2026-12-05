Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796501910;
	b=zrKP7eCErYk3A8+vtqhXnhExYu6PwsU/LvvTw3zx2hEAN/Ol1xiJZX8HvC41hvMlAEto
	 unpFy/ZNenJLcMXenoc9Bc5B2iXbEULHTuNgwxLDR3k9JG1OGtq91Z1Iw41BIMqgsE6or
	 S4P2G8m3Akou7Nve6o6PKaDu5ijAO+Ii0Px2/hs1GktRRZk8EVZMTuBuwbSyhe6qw4Fr3
	 9gGTCdkLqAbmytobHeLWTzkAVb+6g1GILWINmn+6aw2hBW7eoGUKmuYUrHBYLfwR6Ugh8
	 Hv4TkV8VLRQma8znKjLMisfZHly0iUWe8/xLLPCKIq4/7I/dkc8tIohkX89xf6kzC5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501910;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=SD/60UQe+grh6/fSUrzyIrNKT6ScugmjHEg0LeyeTWA=;
	b=AHQFDP5RMS5cKZHBj1EiElXrC4MqvAl0Alfm0Rez03a8uRUqHC7mNZoXrGttZokOW33W
	 g2GXQRe8SgPygZXhzlyKuaA/iNpli/ZzToITSUv8TizEvhpXoaqj6O1x9SXH+daXhj3Y9
	 IblOP4eCtA70n/Udq3MBcmkQ5ny7vxb7WvodxxEZQUqueMm+yjHWaxRLwxaq7FjglgHEt
	 REUbKUJD57YR5lXWEL6qkWb5meOZGCmwI+24TmNJXYtoxEALYgZIlyUx0wFpNY0O8iLfL
	 IPlEnC8hTxnuPV/0+OfF6rQzD0s2lfmqsT4K5wXDvXwQqYfTwnQ98trosqwWTV6M2Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E41606A32F;
	Sat,  5 Dec 2026 20:18:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20D501F00A07;
	Sat,  5 Dec 2026 20:18:30 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 9D59E18205F; Sat, 05 Dec 2026 21:18:28 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Francesco Dolcini <francesco@dolcini.it>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Rob Herring <robh@kernel.org>, Emanuele Ghidoli <ghidoliemanuele@gmail.com>
Cc: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org
In-Reply-To: <20261127145429.2060162-1-ghidoliemanuele@gmail.com>
References: <20261127145429.2060162-1-ghidoliemanuele@gmail.com>
Subject: Re: [PATCH v1 0/2] power: reset: tdx-ec-poweroff: Add Aquila IQ8
 support
Message-Id: <179650190863.266375.17938593424169316007.b4-ty@b4>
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Fri, 27 Nov 2026 15:54:22 +0100, Emanuele Ghidoli wrote:
> From: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
> 
> The Toradex Aquila IQ8 module has an Embedded Controller from the same
> family as the one on the SMARC iMX8MP and SMARC iMX95 modules. It
> implements the same I2C programming interface, with the same power-off
> and reset commands, so the existing driver works unchanged through the
> toradex,smarc-ec fallback compatible.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: power: reset: Document the Toradex Aquila IQ8 EC
      commit: 0c48f5a3638ce240dfbf5c3147eb85f1e4058d3e
[2/2] power: reset: tdx-ec-poweroff: Allow building on Qualcomm platforms
      commit: 830cde8cbe973f400a18e90e1c0aa34ac937ea52

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

