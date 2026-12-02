Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180926;
	b=TaH+TBPMshFMvVBOm1u9U+2VXd97IHkYMN4S5FjjIxXuoSfhMFeEfRJUJUr9bTYMYs3c
	 KcJlXdKVwpGU/2UM18dL8X6CGHjWwE75eIsdbdC2VjsHREiG4a1JIy+fQC9fIMDGLIzKf
	 fEM29XJ8nwrBMc9FVPyMiAQBQW76GHHoF+dz3l+P+dk0Gjv1eAKhRKIfhyyhUBm1N5y8J
	 Q/E4pi6MFarpRzG2/x3nkl/uygc8kBl0pKpHYA/oAU9Nchz+suBaAKxxeSp/74S5SzzYL
	 /sCEj+ObDVEKC4PvCVWp1ucQClfYttxv+p/SJVYo031yg1Zq5188HwTCA4zkO7y9Pgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180926;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ErU11JCuH3W3gh0FXzEjoDVhiqjW/K5p3HdHWMAuyes=;
	b=qbtNdmdzKV0YIS9+St9Q42sUwWd9KWWZAhZIl2o7zsWJFlBK05ktiogafuQrEWQHcPXf
	 jX0Bb8dp4y2kWDWA5ohh/nPYEx2amk8E+LRWTrWsHhpcFQgr+PlMWFh9MWb3tA0vAt17N
	 qvVMPYkREq9q9Iv8Aws95Gs9Q0O/F2X326IUQ3jryosI05+8MZVGaJ3ogZU3rKD+iy1hl
	 3QVNJ5xvUag1BFGr1ah8s0yFD4EUA2O8B9KRna1F88zy5VZ1cMNVmctCFteBCSDG6mYJS
	 JnxJiib49zcNsXd2w2SYfl3couQR27hCQGC0zoz4mh1GcMsk4rZCZw3YJSFrli4QnKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3AC606A322;
	Wed,  2 Dec 2026 03:08:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2911F00896;
	Wed,  2 Dec 2026 03:08:45 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id CF79018205F; Wed, 02 Dec 2026 04:08:43 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: sre@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: mazziesaccount@gmail.com, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130124436.74649-1-hppiscas@163.com>
References: <20261130124436.74649-1-hppiscas@163.com>
Subject: Re: [PATCH] power: supply: bd99954: select REGMAP_I2C
Message-Id: <179618092383.51303.16212673834853489919.b4-ty@b4>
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


On Mon, 30 Nov 2026 20:44:36 +0800, Pengpeng Hou wrote:
> bd99954-charger.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but CHARGER_BD99954 does not select
> REGMAP_I2C. The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
> 
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] power: supply: bd99954: select REGMAP_I2C
      commit: 2369ee4940af1484e19b07ae2a4d9636c5287478

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

