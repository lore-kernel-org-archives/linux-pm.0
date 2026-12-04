Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413351;
	b=XDpipQ34TPTxt1QqDMjhNXqsZqSZCx26819THeCP++cqwu0g1A98lWD1d4jSTTkSF6OD
	 YdTbaXYXSKeTT8fKwgbDMdsGWJ5VCkvtyReaQ5eHfi5ZlTMQL8GmjWh635qQFD5yowpLo
	 J9WHA9BH9R3KdBmZ8Xt9CeIPCN7XnnTzv1F8G1iFrRUAhpj2jg7MX/cKTxKhd+Y3O5BL+
	 yfSNLfZ03eddNH6QdWwKe9hZy8GGn4qrNPlR9WY1orYB/Xysg5aIufgABEOKkJqrXvRlT
	 LUstTbphwat7FV3lougeuMnXt9a6lo6HV2KO6P6LOXgtfQhsVuYxlT89HlUawJWJ4Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Pvyd8LPioR2jMo+RoPqnuAMtsTDQvJDsV0xx6EHVPUM=;
	b=dHm8Amh0vI2EUCjbqPGxeSxRAJPqbeud0/WwaOGbFLh9sxqY3w5zZq/0fB1NS2+E5hUR
	 EiNc1RmQClgVe3qcB9qH4Vkk5ezz7EvenWdafSU6r5DXZYChSUmavHt8FD6f8R9luO/Hs
	 d25LSh5Y+McceCjU0YP20hbtculdlRxX4llaxnVo2k8lvso3IszPsDKeEG6nqyDhbnPQT
	 TB2XSwSb4NcOZGLUGyC7RKPT+i22vTENxsf7xmSO/AIJEnES2RdXFv213i3oz4QYBSIbd
	 F/RB3JxSeripr4O+a7nLtEVzxEgDtKzB3JJUS+fwIE2g7Dg1ip/WI24fahMu5AiV7PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6gzOEfa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91CD606A691;
	Fri,  4 Dec 2026 19:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6gzOEfa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D50E1F0093B;
	Fri,  4 Dec 2026 19:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413351;
	bh=Pvyd8LPioR2jMo+RoPqnuAMtsTDQvJDsV0xx6EHVPUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B6gzOEfa5LHWR/7R5f3+lRliEjndN35Yrss+5W1q5EwQ2ABEJRKVUBVunbb6Ox3zq
	 ANgE11DFLvnyJFvx9/+uLjWavgAIMNw9GlAiK6igZzypRnAwW0omGgWOYvuT5Fhmf8
	 dxgCfAJ4QpRDx/oce5qHR6KE8217YKh42mx84l7SVz20I9UEjyoqjBsdKrC/I/pfF1
	 Q0MLAd/SD/ZyHf5mgDhFqgLFTJg1GP4fiSlX1VoZcGEerwVKjzGVo/qON08M8Fg2w4
	 KJ/OGuUEofteeLymzc7vmuKDd86FPKegvTWUlU1plTfXUEYHb3/OR9Qy8QBqbTVh6r
	 tMxIRWC1mUYRg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Birk Skyum <birk.skyum@pm.me>
Cc: linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: smp2p: Start over after a restore from hibernation
Date: Fri,  4 Dec 2026 13:42:06 -0600
Message-ID: <179641334337.1124094.18440149238942147966.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179158127177.70185.5691100900886332545@pm.me>
References: <179158127177.70185.5691100900886332545@pm.me>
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


On Fri, 09 Oct 2026 21:27:54 +0000, Birk Skyum wrote:
> smp2p remembers what it has negotiated with the remote processor: where
> the remote's item is, which of its entries are matched, that version
> and features are agreed, and whether the remote's last restart has been
> acknowledged.
> 
> None of that holds when a hibernation image is restored. The machine
> has been through a power cycle, shared memory has been set up again,
> the kernel that loaded the image has created a fresh item for us, and
> the remote starts from nothing.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: smp2p: Start over after a restore from hibernation
      commit: df7a6d73024939f34e0d0bfda1bfecf390928ff5

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
