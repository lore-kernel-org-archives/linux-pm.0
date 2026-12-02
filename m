Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180926;
	b=Jsr8aii5ZJ3cC9sfL9UvVwdCLTfYW3KHZ3Dg8nZeClhPMdxp0YFwCyvjM8IIV7Oy0mNZ
	 h0cjCX+6scuhhOJyqmv8QUWNyHFXHuyNCk7NVGObTGXwcrsDID/JCZimIIrB4qpBoynl8
	 kyFF7rcrFIVy9jukbPlHUWSh7Pr4SUpJ22oy6Dg7VLlk4XpvxGAWCkLHhnAopbCcSdmyl
	 m938yROCgI+2XvBoJnE6lgSXMavM7EnYL5blcX8Krey/g4TNI9M+Glan1ZF6sqHRiF2rm
	 jwRYOuV84Vk/PibpL3a8t3WhAob4Rmht6mUBtC4uQtG1UZl0VnU62j7nWQYuWU08Cow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180926;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=AsLAwJZlq3dPt4C68PpoCp2LRB4B6KfdjZGQ4Djm1+4=;
	b=WNPInHZCS5f5H82WdPFaL4jvmygEWV+JO1i0QdJ7z/Di47qH3xazWiSvk28gzF/mb9Gr
	 jOfDEIvDoUG/uDpNA26h5K/xwl3+2vSv1P2ZqYI6m7OHrBzuUyFWw3J6VknxkYnvgAH+Q
	 qo4gdN7e4Uu9mX4ew/gfIXg/jjeIi2R2v3mwsAAGfeuO2s22rPwFxFWgH1o21csQJgqIb
	 LtZIl/Y/8Eea5tzV6d3YB5jSAtdEgcra6wNG8EdBSR+epHlweyG0Vi7qQvTVwrF0GoyUR
	 wCXN+zLL/Kc0xUgOXw5wFooiqvYUg1RjPn7JrDklJo/1ji3GTc5ZvA0T0wnIblHlBJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D11A606A32C;
	Wed,  2 Dec 2026 03:08:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E267A1F00899;
	Wed,  2 Dec 2026 03:08:45 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id DA54C182061; Wed, 02 Dec 2026 04:08:43 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, Alexey Charkov <alchark@flipper.net>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261116-bq28z620-status-recheck-v1-1-e3ef211c7fd9@flipper.net>
References: <20261116-bq28z620-status-recheck-v1-1-e3ef211c7fd9@flipper.net>
Subject: Re: [PATCH] power: supply: bq27xxx: Recheck the status after an
 external power change
Message-Id: <179618092388.51303.2448963439243848223.b4-ty@b4>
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


On Mon, 16 Nov 2026 14:41:51 +0400, Alexey Charkov wrote:
> The status of the signed-current gauges follows the sign of the current
> they measure, and that only flips once the gauge's next measurement picks
> up the charger change. A BQ28Z620 behind a BQ25798 charger shows positive
> current up to 0.8s after the charger reports charging, and negative current
> about 1.1s after its input goes away. The single check 0.5s after the
> change often sees the old sign, raises no uevent, and leaves the status to
> the next poll, by default 360s later, so userspace that only watches the
> battery (upower, for one) keeps showing the old status for minutes.
> 
> [...]

Applied, thanks!

[1/1] power: supply: bq27xxx: Recheck the status after an external power change
      commit: 13322da1b24e4b8e1487829926e8bcb8014c66fc

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

