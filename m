Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305261;
	b=ftMAAaa1yWTj4R3JU+7Yuw1v+m8bttJqG/TUrkaZ/VHZgDm5q8jXuFrE4P+18C+Ti6Sd
	 AkM+Z8rcN4u2x61MY85GxPXYrUAwIsJoUsS3IPhB3sCl81OAMcPe9+kWc5otOKzUiVlK8
	 4xJX8Xe9LiENTBGNKEZLfMH/VklxLC9pzZFHN3P0o9Dvb5P1lg7j7rYIS1DsVDlWNhXpg
	 ifN0NYn9KALGwiFejcHUf7qDIHdlJ8pNqhWFM1i8wZQaNaeus0khET1NFlhwz2cXazhvM
	 jtYUpo0jON9ayYy0fmueVKNTK3nh6/OTD9DnxN+G+FfXrJOA2C3yKv/K4sYSvlQnalw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305261;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=+rfioGrFspHYgCnWfzxNjDm6AWnex/rfuZ21b6UdNkg=;
	b=VRhEEMk/7zVTdKMnOwaETzNBlPQJbw0SqugvaR2iiMemIhiziD5Y4s29Jb8131JCxFI3
	 k+yNvYZlNQftVkGmONeNBLQmlqQcXFTJtQb1UkN8r2kxs4xRL8z+wEpFWs4N7gx8EW/5D
	 kjM0GAgoOWsssuH7XrlcXtNst1V9IvBtcOWVf0SYQN6kreCDIO7uV0Rv9lu1JUfCbwm5x
	 C5bPx+curEXRHzTm0Lvp8tJPk7BzwohcTP6S1JWKPrm7kwpssPbKtGdbzQG5yWIwYzDQU
	 E7d9MmanHlg3Kt2YifENn+PJn49mlwFw1kpKfiEM7e70Qde6KZn+wwGdEemVQTVUxmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a36f7wPq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F19606A332;
	Thu,  3 Dec 2026 13:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a36f7wPq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4598F1F00898;
	Thu,  3 Dec 2026 13:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305261;
	bh=+rfioGrFspHYgCnWfzxNjDm6AWnex/rfuZ21b6UdNkg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=a36f7wPqq+PYDfwe9J/AA3K3bVNETJYE4zQHC5eLQs97+nGgLMJDkebGxYWROHYqC
	 HUXAxKRrGsvhMFI2WvuyqMlg54gCvxviXU2Xd46461p2HdlEkXIzQG1UL2/Jpn96NP
	 v2jCfas3QuFp4pKTfGArKqCnec3bj7mxzxwPfpGFBO6nmrButCU/TAqTQU7B2FZ5yT
	 miILpK9bmbZIHeIQKo8JLQ5Mn+NN5iQwB1YtcQrIajQYMpKPgvzMsDoOry7SZmQL+J
	 O1Q0YgcXZT7eQMuGHcL/ABXXFbq6vHjUbHs2X+0gAANbvuzrfrc5X1S8KXNKkp/BP+
	 SlvPNNy0PMJMg==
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
Subject: Re: [PATCH v2] dt-bindings: thermal: qcom-tsens: Document the Seca
 Temperature Sensor
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com>
References: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:40:57 +0100
Message-Id: <179630525743.127483.4498258982260539674.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 17:45 +0530, Yadu M G wrote:
> Add qcom,seca-tsens compatible string for the temperature sensor
> in Qualcomm Seca SoC.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
> Seca is a Qualcomm automotive SoC.
> 
> The Seca SoC device tree using this compatible will be posted
> separately, once the bindings are in place.
>

Same questions.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
