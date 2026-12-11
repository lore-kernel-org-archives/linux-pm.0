Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980323;
	b=JDFQ2ao1wrH0IPKbgn9KjKWGVB8CAaXjstikECWcBelJihQLCNpT6cHX9vyLAVkKyzx1
	 lyIMVvgmoxuOQjWg6P0I+NszfropQasNdPE6EhUVVcPWdu1Clo6MRFqqxd+as7/Npxzpt
	 1ctud8N8QhaCj9KP44pcUzT+G/vey+tIj/j8k7E1+FoJi0Bq426JjJlbooCmg2C8LMB2W
	 Ghe7h3CXpnwyveaG/AiMXDifzwOVL9tAYc1Mh5PgTmueH8eLyhG0iMZISZEzbU+5lQ4fq
	 WK+DlNJhfRVbS2mA7SSY1WMQYVEhMTRj5ttMpkNlmB3EV3UZCkZ2ge6hKUPjs14qGhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980323;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L/VtSscsrIn3Z4Qbc32j/+bx6+3ZZ+Nco8H8n8nN7mM=;
	b=eatZCkKGBvvPFhdzd4KQa50iwIqci56ACKMdg9J/1taBGdzSy4U07wc+O73Vh5i4AiL0
	 pj7ltRreiZxkZbjkQf4yoXwRpZdnr3Ul+nfwI5BRyw1xVw6L4dSssgoNrQTfJQzpXg+X2
	 /2X0md1WsNCPPKAkcOodQpRjFpWc+q9XtVaVEDqsKxgIBtH7Dlm9KivBWH5zx+bxMBjuS
	 0J2FLa+wCbdkAyYkZ+DlMAOqBdYyJEfq3EApXNqx1ICi6qxvPgfr8TF80Kja+7TDnhWGH
	 bBqjU9pfctxUYYIQAT2VZ3nbJHQy5GD5av/LL7sBSYcXjzQqON8oW8qJMiB7FRkiMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHONipDr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638A1606A31A;
	Fri, 11 Dec 2026 09:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHONipDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800831F0092B;
	Fri, 11 Dec 2026 09:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980323;
	bh=L/VtSscsrIn3Z4Qbc32j/+bx6+3ZZ+Nco8H8n8nN7mM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nHONipDrm7Y7M6iEcnZME/nxa9AUpIQK7+eCKmw773wW4kwWxlE8Zkh05i9Yh+yb+
	 ANUKq4nfovhVOJN0rzycTJrIh6NS+k4KpXKh+eT2sYInw9uPmkUk0jYR5kfVyYY5ca
	 4H6Wjkx4f102qHHKVZ8Djsrx1xL7l4lhIMiMTMq2wdT1t/4I18IsZSr9a5hmx5/jJu
	 InhK6w01hQYpAvrKNnSBRKgGwCeuLfuHFkkO7vd7fevgrTjiDnUQ1x1ZIYahTJPGPv
	 CpNPnaj5Y7oO6oNPUb1C4MYF9v4xUVuaq5kEQGMHasgZrI5SBw2VtDIqne+3Dekicy
	 Fe46poyzKXaSg==
Date: Fri, 11 Dec 2026 09:11:58 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Immutable branch between MFD and Regulator due for the
 v7.5 merge window
Message-ID: <20261211091158.GI49569@kernel.org>
References: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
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
In-Reply-To: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>

Enjoy!

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-regulator-ux500-v7.5

for you to fetch changes up to cd78a5e6eac2b5aa356f67aa7a24bbad41ec44cb:

  mfd/regulator: db8500-prcmu: Remove EPOD regulators (2026-12-09 15:41:52 +0000)

----------------------------------------------------------------
Immutable branch between MFD and Regulator due for the v7.5 merge window
-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsbvjoACgkQUa+KL4f8
d2GhHw//Z9MRKJ6k17SOkBEJhtSWnCpxn4Pfp/fnHkn59SBcJ2Pi2sVx6e4zvaQK
3p3+fg6wYocbJHC4JCHb9pvi7eNMXQOtrl4LmcZVvB28wI9WIt6pjJvF12V2L6I1
Mv+gR29Gf+jjhKK6543jcwPutEej0nyr6kgqUBrhcQH8JMVSD3VnHgKDGn6qcuvx
ehXGSZ+sVPY6687oNY/irE9Wp6H3gN7IQjgkCDPFcHT2PbO7Diu3V63h7X+lftje
PWTV4vFzAe3CuH5Pds/FLUtuKLj+PAgrE/ARCgXMLzmWYrceJBt1OAZ+Z6Dq4LB8
azTKJWMwPa+nGMez7Ojuay6ZV2EtBq/rr53gg5w8ubY7+4iTNM+ve40H6C7dskbU
Qce78EotW86epU9s9SP9rKwvK3Y37ibTLA7iMUeHplUzu4GJBEDpzAQ2nBYOk8pl
uwYKzqvRtfYYZ7fhdPjSiNYMsTKTS+1sqlQmnt8eDrWuYpmaTL3MkdC6XD08HGhR
H4jvB+62DaRMCcOBJodmh8tLOmXWmMI48KIcRh13bS03+mAJmRbkUG4IFLhLVFdy
nUVyZZyo7tCNUyRbIAEFH6AZN3VMasykerZE3P74NkgxE7z1hHeA+JdPBo+b5KRi
wUWn90ItgrR45rB+EcCUMIm56+YOR0b2+PjVOp6O4crohuiyzk8=
=Fg8n
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Linus Walleij (1):
      mfd/regulator: db8500-prcmu: Remove EPOD regulators

 arch/arm/mach-ux500/Kconfig            |   1 -
 drivers/mfd/db8500-prcmu.c             | 239 ----------------
 drivers/regulator/Kconfig              |  11 -
 drivers/regulator/Makefile             |   2 -
 drivers/regulator/db8500-prcmu.c       | 501 ---------------------------------
 drivers/regulator/dbx500-prcmu.c       | 155 ----------
 drivers/regulator/dbx500-prcmu.h       |  55 ----
 include/linux/regulator/db8500-prcmu.h |  38 ---
 8 files changed, 1002 deletions(-)
 delete mode 100644 drivers/regulator/db8500-prcmu.c
 delete mode 100644 drivers/regulator/dbx500-prcmu.c
 delete mode 100644 drivers/regulator/dbx500-prcmu.h
 delete mode 100644 include/linux/regulator/db8500-prcmu.h

-- 
Lee Jones
