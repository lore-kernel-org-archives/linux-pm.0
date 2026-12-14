Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334069;
	b=Yef5mUVYFRBb63IAxBSTS6v1MN15QJ2b14omw5WbBAM42h0LF4FlueAnZYnnbcceOgxn
	 x8ekqCYeMputYpFBGZevXepazv8KmvXtfgCG2FQ46F4YY+mdz32Lg+z+udNmQ5Wrt0L3N
	 TIKJXZhoMan58qokRfKczOEClJ89g7vbpMCOHrkTYXlJWi3xV1mGEE8FzyAxnrxGQmahF
	 vz3fRVGUT8nEpsHl0EHX0WlesgCeNK9sq8lgJW0lrkYTh8ofio3hY9wK+U4TCRV2vCUmN
	 ZyIH/TnR9zuxEVMY8CVCeIvJM8InZF2d928J3l1E9kVz9/7wDgRN885ScOrnxX+UWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334069;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=UQChGEI4pPMsq0c7nETqbqLkPmK07rb9NDGCMNC3KJc=;
	b=wA5Ea8+buC9xXWFtKpop9cax4Mz1bG6+BUyyDr4EK5iiQFCbrjORF1hrEYxCbbhxJ+rx
	 Gi0OcwzGOSBQV1BbBHST7NI31nNjbdGafVr3BLMUpXO2fVlphV0+YB2ZFjf6pJPGJFiyS
	 /jjzG6R78QuetY746rob0haCCR5au+/fxiUeHEzl9MCmkwuoxJuY/exK5saDbcYoh9MTp
	 vhidfGNZjE1zsUcO8u+b5SGE2LCzbErTiU92rL7n880zuRaYFlEp8zK1P/rS+l68mWeI+
	 +XNCJUjGnG+KYTCWFclq3pDW7/QlUHl2LkZfvI9pwIGjgnW33foJ2uF5c/z7oOZOjZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OF7jpy8D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB36606A31D;
	Tue, 15 Dec 2026 11:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OF7jpy8D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0093B1F00936;
	Tue, 15 Dec 2026 11:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797334069;
	bh=UQChGEI4pPMsq0c7nETqbqLkPmK07rb9NDGCMNC3KJc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OF7jpy8DDHy0qvYkXhQCHX+XBEWWNWD36tbJn69O3nM/mTGlbfO+8MVwbE996Vr4Z
	 zgV2QaEw1klwGVs7jB55fLIm5gxK5BGvofzfxgOMGX1+UJhjrLp022J70VtjHjjLLu
	 lH2RnZehtt3e/hupQYjqYidZHklrf1VsmsGfCLC8EbdcInJb37azshw8ZnE4wg6GNe
	 6HQrA4nLhfmNJq50hmD6OFfk6QDCaDiilaW9/MwEErGAejRi/0SxJpXDcs50qFo4aa
	 nxXa6JTs6Mkd+4GpZAVXbsHDSZib2gTdHR27szeP8jzQDmEtJ92CHAdWfxK7yV3VM0
	 4ZoQCmUbRh/0Q==
From: Mark Brown <broonie@kernel.org>
To: Han Xu <han.xu@nxp.com>, Haibo Chen <haibo.chen@nxp.com>, 
 Yogesh Gaur <yogeshgaur.83@gmail.com>, Yiwei Lin <s921975628@gmail.com>
Cc: linux-pm@vger.kernel.org, linux-spi@vger.kernel.org, 
 imx@lists.linux.dev
In-Reply-To: <20261207172003.59613-1-s921975628@gmail.com>
References: <20261207172003.59613-1-s921975628@gmail.com>
Subject: Re: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in
 exec_op
Message-Id: <179727562631.34690.10526555590884148993.b4-ty@b4>
Date: Mon, 14 Dec 2026 19:13:46 +0000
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
X-Mailer: b4 0.17-dev

On Tue, 08 Dec 2026 01:20:03 +0800, Yiwei Lin wrote:
> spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
      https://git.kernel.org/broonie/spi/c/fea2c41e4504

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

