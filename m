Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830925;
	b=GfpehbMrJcC11FfjRIMv/rxG727gJIH5kH8t58+jzmnROtlLazqVIrWcLcXDBR6SUMWP
	 YpDg+RDZlbgHy2NZ8nYRfpiFQh7cVJWSxIU893k+TyXunCcwo329LDDl7fCXd3Y0v+bI4
	 Pl6+wW9VoEwopte5rrcRhP4o7zuv3QikPJcioVGipyfsv+YkgUwXOLjgDMtcYb2AVidMa
	 r3ecRN49Hjs/j4ge4IoQb1TxstnEmTwJPgJyY9Jo0wt4ah3git3fhDRbNCEzoNsr4DwPh
	 NR/tSP9JaJQpVZDniIeHdHfOpcRUsko2IidXdS0IH+uOQY23SUURtVL5L76zhu+oWlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830925;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=4JinpXKa1xpoAJ+5CmkUI9kq7EniCvfKvV3XdLuqRTg=;
	b=x/iyD1dXm9a6Q/dC25SNVm3BHBl2oNJvINtvCpYnhVi4Lg3r8ai7nOoiIMOoWRZn41tv
	 UmExmpAHb31Eo5tNlDN5EWf/Er8bf4MkttBWIva6WYRGLxtXmCVLUoSqupLxptCStxCFM
	 gyF5eneQix2uECX7RZiW/GsP4G0/WtdpZAtDKkJquyAVt6z1LXKKwiy0QtJ46vs5mbP7N
	 63KRJmdrWBwtu1b1B3Ld7X+ibuFUjb5e7HLsaOT6kb8snYtN9OJBqkfzAOti1PevgSDut
	 Ir8n8ZmsF1O4RFPTRLhkQBXilaGpeGpqOi0OTHspp6vz+07mf9ifa++I/VdsgiBaQBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+BvQ4tk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3226606A31D;
	Wed,  9 Dec 2026 15:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+BvQ4tk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6CE41F00A04;
	Wed,  9 Dec 2026 15:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830925;
	bh=4JinpXKa1xpoAJ+5CmkUI9kq7EniCvfKvV3XdLuqRTg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=W+BvQ4tkKzWdng2QbL4QlgApFrTWEoNTLYfsHP+c66TtpOCvIUXwVVChks92uYhlj
	 qikdC9tqvOWzc0f7Kg0yuoOhnenvHaDarafBQrHa3U832uucwotDG7sGtRsZnYe9M/
	 aGsLvSspzkAIOhfEVOtFUr8SNlkaN3Nv41BjwEk0fvAHxGScVp6GHVTBODeZ+wAIG3
	 z4LVDUJy4byQK6N44Fv2xWEArkJfx4cMtG7Qy2FORCuHiM0vyWUsdB7ByKTa46d1xs
	 XvwYTt6FAS4n9P45wdYmefANX/lKdyyvdUw+TD5kJ7jDhR8EiTgWsonpG0REPyH2/t
	 ///skkx2HTSnQ==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Ulf Hansson <ulfh@kernel.org>, mfd@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
References: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
Subject: Re: (subset) [PATCH v3] mfd/regulator: db8500-prcmu: Remove EPOD
 regulators
Message-Id: <179683092204.84586.11895971374255634255.b4-ty@b4>
Date: Wed, 09 Dec 2026 15:42:02 +0000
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
X-Mailer: b4 0.17-dev-80538

On Wed, 02 Dec 2026 11:05:19 +0100, Linus Walleij wrote:
> Remove the obsolete DB8500 PRCMU regulator drivers.
> 
> Drop the regulator build hooks and the db8500-prcmu-regulators MFD
> cell now that EPODs are power domains.

Applied, thanks!

[1/1] mfd/regulator: db8500-prcmu: Remove EPOD regulators
      commit: cd78a5e6eac2b5aa356f67aa7a24bbad41ec44cb

--
Lee Jones [李琼斯]

