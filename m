Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216002;
	b=RmgRYgwzeYdfCLcloyFI7GpCsLMW0Gp62XGlHLF0fgNEIklpt2fEy3nP4mza/YBGhCiq
	 Dmj7izQCBDReDCLB2MUd1m8Oi2hKw/ljsdmtq+Y3UnNZMw/HfFMGZMbP9N7u8Aeb/JCxH
	 icqjHWp+UBH8e0V3u46J4u3nzSIuSinrEbQqw4V6c+Qkm2LnR9gnDPTWJhoosWTgn6Xjw
	 WoFGUUE9ZGLYd5cFA/njvYngF1jqfqyCulwN+MYaVViK5p34sdioBwcYFi+fjmzSScOMh
	 u8APp8QSMuitKCh1lF2kCwuZQpaZ52VeDfQOXjgG/XoZikC9G2WUTeLVK5yJ3PsXzYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216002;
	h=DMARC-Filter:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:
	 Subject:In-Reply-To:References:X-Debian-User;
	bh=CyY+TzopCf1KtoSn7S2dKm/8fikHHp9MYjMioBOx9c8=;
	b=tg5NomInBvxCJMxuJeJkzVolxXdcozbvGN4XfQrAd3wGDclH2SvW3G6+MRMe6exbjju2
	 pn/cpPrwDitCedY2poNsffef5uxOF0sOY/kB7dm84tFw4Iq0VL0jbVeMBqpvpOawOT49X
	 gMOQ4/asP4BvUVqHqrbSPgQHYZL6kDTkHi1Rn3vQXzrv39rg7voWUevjTtdu75qXd8Z9y
	 YjtYTpcWLPAin+agOLiHdTUnZVZuiMlOp/WotkYSplXN/hftMRKx18u5rFFfUJVKj11jn
	 djt9BtlBO1LE+YUedyx+QkmbgU7YfmxNOwFp2CmeCCHTtTQNf+IoJ370M701UDIqirQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=h5c94jg7;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7448E606A31D;
	Mon, 14 Dec 2026 02:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7448E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=h5c94jg7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:References:In-Reply-To:Subject:Cc:To:
	From:Message-ID:Date:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=CyY+TzopCf1KtoSn7S2dKm/8fikHHp9MYjMioBOx9c8=; b=h5c94jg7g+XHRUfK2d2dYzgoEO
	uYyi3YiJTsAnMkAasLNXjTbJZ2d/A+hem7IiUuJGxrpKVpFfv9ZJEM5UIO87t0f1POw0boEiO3i9u
	jilxz6mY+QCR7LlTffqtgBIlv6VoserO/xOPkF1DDhMpnkP/5KurKiQ4RGrDhwpwGYzX70sWBvzPL
	JxJZplx8ISJlDuBR4xB8L/Xr9yL39gxh1JarMQy9RIVKB1/6zghOVnoddZ1SKUOUtGSbfL9Tku4AS
	U8lvviZDGDgc3MqWw8TgIL3lHSPJgj7gwP6qCSQ2KtDRPzA1s7xd0V/zDxsyY2GbFbsYXStDt8C5A
	iHjnN08A==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xcvyp-003Mbv-2T;
	Mon, 14 Dec 2026 02:40:00 +0000
Date: Mon, 14 Dec 2026 10:39:55 +0800
Message-ID: <f092ed2eccea1fb0fd9766d1a8a16e25@debian.org>
From: Emfox Zhou <emfox@debian.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Maximilian Luz <luzmaximilian@gmail.com>, linux-pm@vger.kernel.org, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] power: supply: surface_battery: report the UEFI battery limit
In-Reply-To: <642130c9-d5b1-4840-8b14-f3b8842580a3@gmail.com>
References: <20261212093809.505987-1-emfox@debian.org> <642130c9-d5b1-4840-8b14-f3b8842580a3@gmail.com>
X-Debian-User: emfox
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

Hi Haipeng,

Thanks for testing on the Pro 11 Snapdragon and for the review.  I sent a v2:

  https://lore.kernel.org/all/20261214023745.1772069-1-emfox@debian.org/

It reads the limit once at probe, keeps only the read-only charge_type
(no charge_types), returns -ENODATA when the variable is absent or cannot
be read, and drops the unrelated BAT_PROT change.

Could you give v2 a try on the Pro 11?  If it works, a Tested-by would be
appreciated.

Thanks,
Emfox
