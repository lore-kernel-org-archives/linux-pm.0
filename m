Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042409;
	b=WUgeuZFpa9xUd5gWQ1jFzgvHhfMHAip7spWfz1vfSVmUdCr1ZyfoqBU+Gb+aEOc7xlXE
	 crq6wbF78VbC/WB3MSESXLpFbpCnH6xWwWJfXKl0lvrd4mIQyJuiHmu/CknT0tz4PoBCD
	 fakSP96DiThxcxeY//HAAdSuVUMRhy/ZNiJ5pk6LbbOIGjazU6gXYrd12lPBpCmKaXAO/
	 BYOkC0yf1qfVqo49Abv//jjJTeTxgmQzaZky0Srv0fJBGi55Ubggcer117wAHmmttsCmt
	 78QDvQ/AufCB+rvGB2eK+uquB0ntsFiPRhQG6HYgAqSUmXDgKPQBxku0OUUCz6Yadiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042409;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gUgzBAKoYPq+rpTyjLn3APBhYtn0hWamorQuUhMirrU=;
	b=sSEI5O9BDMT+6w/0ln0QdGDzZSr/110aGsIEgV+iYB2WcBayoe5LhEizSMggdRxt5avv
	 NdVbk3nm+G/HgzufA794y0eW0WqYwd/bAhvIVjKaeLyArfbTMZM8HJd0aRR8ZHh+FJFHA
	 zIwJ7lDiS5znAXW/8Hg6BZXvkCb4Ikycv5vFq+fMz2q3pI3T1PstmJN+dEee1ciVwMTSi
	 327ThKk3QGXdvHnFm5Ddn6g73bUsWb2Ge6DRPVOE7fJ/P8Eo+Cuh87t44Y+nNk7OdUp93
	 cMYPWEjv2m5qHUHPHM79YfkbSzwWPQ/nKrjSCRp/LM1JSkx9TW5n+hkmCR9BMFtbTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+HRkOB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD2B606A31C;
	Mon, 30 Nov 2026 12:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+HRkOB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8301F00896;
	Mon, 30 Nov 2026 12:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042408;
	bh=gUgzBAKoYPq+rpTyjLn3APBhYtn0hWamorQuUhMirrU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A+HRkOB2llkqge5m0V1JBthYFix7/3+bf28FlzCPWyc95dOJzJ22MqQcnsD9LUwfc
	 3tKwKZuMsgLUv4KUX05TXr/n9r/3qqqfrERymW/xOLCUe6nTNWeU4B4dIJnjV2MF1E
	 6wMhAjuRqtZZnv3V1QcgsDH8RA6HZkwpP53Sm/PS3GyGNmmRhHQhyiFMVLyrtoUOua
	 cgiXZiDif1vsEPHgXCBTuGq2Uojz2WVNGEyyTnX0urTqzMESzlJm74i6+gIIMGpAY5
	 eTUamHwWCZs7PLVWz9n7Vs3CCSxbSMI3FWK5sodtvOdHnXAFdJOHP1PH0TWT36DRcW
	 l+RUMbUJIL3ow==
Date: Mon, 30 Nov 2026 13:40:04 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Anand Moon <linux.amoon@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Sebastian Reichel <sre@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Radim =?utf-8?B?S3LEjW3DocWZ?= <rkrcmar@ventanamicro.com>, Aurelien Jarno <aurelien@aurel32.net>, 
	"open list:RISC-V ARCHITECTURE" <linux-riscv@lists.infradead.org>, open list <linux-kernel@vger.kernel.org>, 
	"open list:I2C SUBSYSTEM HOST DRIVERS" <linux-i2c@vger.kernel.org>, 
	"open list:SYSTEM RESET/SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:RISC-V SPACEMIT SoC Support" <spacemit@lists.linux.dev>, Alex Elder <elder@riscstar.com>
Subject: Re: [PATCH v2 1/3] i2c: spacemit: Avoid sleeping during bus reset in
 atomic context
Message-ID: <aw1uf5q9qpJBRbuC@zenone.zhora.eu>
References: <20261118104935.1716-1-linux.amoon@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118104935.1716-1-linux.amoon@gmail.com>

Hi Anand,

On Wed, Nov 18, 2026 at 04:19:13PM +0530, Anand Moon wrote:
> The spacemit_i2c_conditionally_reset_bus() function uses usleep_range()
> to wait after triggering a bus reset request. However, this function can
> be invoked during atomic I2C transfers (such as power-off or restart
> handlers running in atomic notifier chains), where sleeping is illegal.
> 
> Replace the sleep operation with the driver's internal helper,
> spacemit_i2c_delay(), which conditionally uses udelay() when running in
> an atomic context, avoiding "scheduling while atomic" bugs.
> 
> Fixes: 5dd75dac1b35 ("i2c: spacemit: introduce pio for k1")
> Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> Cc: Alex Elder <elder@riscstar.com>
> Reviewed-by: Alex Elder <elder@riscstar.com>
> Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
> Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> Signed-off-by: Anand Moon <linux.amoon@gmail.com>

I just took this patch 1 into i2c/i2c-fixes.

Thanks,
Andi
