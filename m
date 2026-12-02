Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180926;
	b=UpGgatW016KAsDS6TWFVXk9MCy2UbmR3s8SZuWHs3AbH+rQV0+WsBg/MgjlUeXdKi3BU
	 ay8okGHA6/HkmZpUJ54/dKhIbDrVIBqdYWDb9Q/0jBm2KDvYstspojS2YRIkSf3ZJtgK0
	 iae4D7hbRGPv6POXob3MWq3fgr1plFvlxMge0iGJsckroZCThtemrbA7AZ6iLXKwPxjjm
	 2cTCW0ty+H2s2E2gj9CgBS6K2fqoAEueZrIiX0xu4wBei5orHL6oCDvGPwmrbxkbfhHMG
	 9mDNu3QbSIfnAGa2XSS+8H8gUJrT39a01S+/QlHDWNgHjvFPQIREjxn300RMp4gA/jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180926;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=+uEy7Jm8OIGDZCFlaBs8YbuOLrs+t9RSw1RG4CpR3iQ=;
	b=YnqS0a4p+nZe7hE9XphbzlW05kx1gt017QXPmY9DcDgl3L/JZ2q9nC/VJ0A1qmnzTmQu
	 5Cs2YX/9qhjvvlyD9m/wqN8R2BRiXmFIedy5A9Prt5jxYuh7jGNSgwu250kky0806a1+j
	 RsFRQt61jrmkKxotMKZtsGwn7U76K3lmENh+B9Uhv3kcdwLFv/oOCgTKNOLzJSrZ2C9rt
	 gwAH30pSpSKCXzpMHpE0dyYJEXU2rW7L5xYLfLTIXQu8LFW55L6m6K2XU8HhAs+f5SiGz
	 eImxCpL53F5ysNmV1EC1rBZNDiQwZmvXiwpoEHth+P02JE3BxJXsLXo6krnpvTBrmYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2EA606A31A;
	Wed,  2 Dec 2026 03:08:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEC571F0089A;
	Wed,  2 Dec 2026 03:08:45 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id D43B2182060; Wed, 02 Dec 2026 04:08:43 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: sre@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130124315.74397-1-hppiscas@163.com>
References: <20261130124315.74397-1-hppiscas@163.com>
Subject: Re: [PATCH] power: supply: chagall: select REGMAP_I2C
Message-Id: <179618092385.51303.2069447212524575700.b4-ty@b4>
Date: Wed, 02 Dec 2026 04:08:43 +0100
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


On Mon, 30 Nov 2026 20:43:15 +0800, Pengpeng Hou wrote:
> chagall-battery.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but BATTERY_CHAGALL does not select
> REGMAP_I2C. The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
> 
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] power: supply: chagall: select REGMAP_I2C
      commit: 6745996126a3e0c1f91601a5c038a466451f098d

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

