Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399395;
	b=NSG//1L+YWrjqS7KpanbRwyB6pQ/YOHf+GDrVVCSdc+UQL9daqvM+YT9sSN/W0wx7u+6
	 A0+oykL9I9Qi3kA5FR+HAv9CJD1RISw3eTUClXLN5E++mR0eLxD/fd2/fAaq7b5tgPvex
	 ot4s8C5Hu4C/C+p/4jWce4xLsUB2AKtRZz2R6rMcBmOH42hCNPR1U+4pWdwG69fM8tJvB
	 e6I+UCWy349CrDWXznmni/q2+gzlamr6B7638vvVzg/dhO4LZhQ6rq4ypzQpKGVIw9jak
	 zeWcmF9UzM4dZIo4ocjAOYV4oHG9cYCq6y+PvvHbVxrtRqeN7fw9caF8TF11uOF/y4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399395;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YldI8bfRHdGsW9ns0Bg2zJ/n/D78sDWp0Shn6YcDujo=;
	b=PM7N+pr+LqnWSQw17Bz9vzHtejLuGk/niFMv+dA0Zro9dYFGtSUXgAso+I1S3dnOLlv0
	 M499P2sW/Bvqa9om3zqrqsDaqxxr8lVASSxvP3bL3vfRdILq2yTkZiA266fhltEciP44W
	 pJ0vy3mxQeieJAfAoNZbjxp+77EtgjvR+lzs2r8+lBmlxlrAn9rU9IrtRQipgsJFhxRr+
	 2FhQI7iMPhbW7tBilXoCSmDAPtJCpnbZPcg9KDf8KbIDAkFSTuS4knLgPRtwW3Yaz/0kC
	 kkEXiwmO0kLU20G7YL4L/www5FXhudD6wEAmMI1tHaAb9aWlpe75iZJo5GNJkYd4b/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpsw1t+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6709C606A322;
	Fri,  4 Dec 2026 15:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpsw1t+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28F731F000C2;
	Fri,  4 Dec 2026 15:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399395;
	bh=YldI8bfRHdGsW9ns0Bg2zJ/n/D78sDWp0Shn6YcDujo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Gpsw1t+pyOyDJmwz6mGzXtPwm9jBbetde6vh8ARR49DURO4W5LWZNw4oWQqKEUcvP
	 PC1cLxfUwd3QqdvBkbG1PLJsRyjzFwy4J1OBg2Fn7irC+/vHJ5+MR6vhC7qBX9LjQC
	 R0ZsEhuozF71Ug6Kcyfnyeeb4pbenExt7XIENAHJ/uW3zpYTVw2YKOHDMd/kmBu0DD
	 BObacRGqwjn2qyuicf+BKYBo8yNZvBzRAdgQa02OB2fTKFdUx9ZqWOKo33I8VUEPKE
	 XHTEpQemp1geuNAjSzgrJHqdvKj+DVBXuV41DKYzY9znM83m4uQ82WMVv1Muo0Fi6P
	 GkLoipjIY/QSg==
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
Subject: Re: [PATCH 2/2] regulator: pca9450: Make i2c-reset a warm reset
 optionally
From: Mark Brown <broonie@kernel.org>
To: Martin Kepplinger-Novakovic <martin.kepplinger-novakovic@ginzinger.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, yibin.gong@nxp.com, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-pm@vger.kernel.org
In-Reply-To: <20261203145051.489939-2-martin.kepplinger-novakovic@ginzinger.com>
References: <20261203145051.489939-1-martin.kepplinger-novakovic@ginzinger.com>
 <20261203145051.489939-2-martin.kepplinger-novakovic@ginzinger.com>
Date: Fri, 04 Dec 2026 15:49:50 +0000
Message-Id: <179639939040.164407.13117646506938635829.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=866; i=broonie@kernel.org;
 h=from:subject:message-id; bh=hXC4IxsFDqBKyRhSaiQnJpaFbn/uLyuzooCsMQ+lh9A=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKFHsorFKbe1jzs0jtZSfT9ox1L7K0jHKctsFTfuiZGJ
 aJoZj1DRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACay4CIjw4qurr3qy/s33+4J
 My2rk5g2tyfon8Cj1Ce787iYNqpeUWNkeLTkW8aaJ0+uaS8oqH3fzx44YW97CNfP+Z+dvZdMEft
 3kRkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> When resetting via i2c-reset pin, the pca9450 does a cold reset by default
> ("Power recycle all regulators except LDO1, LDO2 and CLK_32K_OUT"). Add
> support for doing Warm Reset ("Toggle POR_B for 20 ms") instead if needed.

> +	if (of_property_read_bool(i2c->dev.of_node, "nxp,i2c-warm-reset"))
> +		pca9450->sw_reset_cmd = SW_RST_WARM_COMMAND;
> +	else
> +		pca9450->sw_reset_cmd = SW_RST_COMMAND;
> +

This is selecting based on a DT property but we have
/sys/kernel/reboot/mode which shows up in sys_off_data as mode which is
intended to allow the user to choose a warm or cold reboot at runtime.
We should pay attention to that instead of adding a DT property, if we
have something in DT it should be specifying a default or flagging an
issue that some of the modes don't work and shouldn't be tried.

-- 
Mark Brown <broonie@kernel.org>
