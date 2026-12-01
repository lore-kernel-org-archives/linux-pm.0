Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085195;
	b=scpyJ3MSFu2zIfWbAl9smtmclVKbvOk4kKovGfAgL1kRwvqCqQoEtRUpVTOxJh/O+urN
	 lgAyzOgdqwteWZFi9MipRFoeJHA9HKVO5MzxG9CVnpfPUsSgZN1tXJDmSx1NhEL/C12r9
	 px9ZqEdanIJhxL8ibaH2gevdgBorc3paE48EXTFJs/f/geWmmI0Njj5Rv0AirMtv3mEEZ
	 VFod7cuiUiNu6rS0PA+Pv4NxEyR3KZGTqHriJfe1IaIXx/J6EymWG4JmCTqZHcCHZh+jS
	 uD7IvZa9gjyjcuHxep7UIdJv7YwZp8vJQCs1cXHviNAXYo99O38N9PP4i84DbUb7Pgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085195;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=USmCpVNkNnszI0m2wfaTWbJfaWVt7TwGxXfEaKDBowk=;
	b=rzBvxzfL6TfPWMuTE1A0hKPrr1KfJ358EMGD4IvqDSKM74YfPw+nLew2OVAM68q/v/ak
	 utMqJQtY8U+nRt2CQDzeq25iJVgmbXqVwM8cutS6uBVj5kR7p8mJjSL1GaVHKX8/1Q0y7
	 taIfcL/Go1RL/XP4y//ihb6TVj2HKpUn8b0AgiF0JiX1/HboY8C849q2BoEqdb/qmxDNa
	 Fu7+lK4Z03k6JGYOXC9qKnnPUdbnzCaDzoyyBXkCbqN8E4S2QSyoRmgnTWc0rnw8/wdiJ
	 1FNrpAdk2hrs7xuJMRmIBxgnL5/EHzq09We31P5nRmQpdW0oMfJVLAWJpUB3hSmvqtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB02606A31A;
	Tue,  1 Dec 2026 00:33:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7035A1F000C1;
	Tue,  1 Dec 2026 00:33:14 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 24ED4180BB7; Tue, 01 Dec 2026 01:33:12 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: sre@kernel.org, 
 John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261110023140.468-1-johnerasmusmari.geronimo@analog.com>
References: <20261110023140.468-1-johnerasmusmari.geronimo@analog.com>
Subject: Re: [PATCH v4 0/2] Add LT8491 driver
Message-Id: <179608519214.463519.14282469093317359425.b4-ty@b4>
Date: Tue, 01 Dec 2026 01:33:12 +0100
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


On Tue, 10 Nov 2026 10:31:38 +0800, John Erasmus Mari Geronimo wrote:
> The LT8491 is a buck-boost switching regulator battery charger that
> implements a constant-current constant-voltage (CCCV) charging profile.
> 
> Changes since v3:
> https://lore.kernel.org/all/20261029073012.1498-1-johnerasmusmari.geronimo@analog.com/
>  - dt-bindings: add Krzysztof Kozlowski's Reviewed-by.
>  - driver: set psy_cfg.fwnode so that the power supply gets a firmware
>    node (sashiko-bot).
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: power: supply: add adi,lt8491.yaml
      commit: 6086bc27cfe93a24637a5e9f101c26a02f02758a
[2/2] power: supply: add LT8491 battery charger driver
      commit: 9a045d3274da8a3206c35bd0fb5c959c08115397

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

