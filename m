Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254390;
	b=JhQTBWGFYxgziG74xeSuS2vGJYbYA35ouViP6C15I6K+JD6HdExarHQskkDMYJ79LFTo
	 uUOob17xeJBMp2o21gHPYIcOMUfhdqH5WsrZauIfxggiP+AS33ZrGJ1knJf/fRfAmfG9L
	 tT3qxTJNCWg2bvJMXyHPsgvzqfBzNA7fPmVkxoXKWANVpdVHZrlsQGGRiaFQPdjgtvvUp
	 HhTOVylHZnRX2m6CjJT4egGOzjrAUyvZkMN7pxBjfO0fYuFm7/DBrQQY4S6fnoa6ZSmug
	 AKTfjZmavrzk6R21iIZ5vzQwJm4Q8wDIUZNl1ddnKaE6E9bMJeJH/kP2EeveUPASc0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254390;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2gicrmL6xrIGPQqZw8sefwcAy/QAIGwF/IQY29XmJB8=;
	b=OiFr5h40y8W1kjP9ZCPfMtElJqTh604vB4dO2PgcdPwiXRxXBQKlcffJgk4ZmcLXbqDz
	 k+FaB9Qa4B8Dc1gyAQ0Yenf8n4ularzhPhRuf2XHUbE3Cf78dEuNrbI6K+VnAyKOK367Y
	 j4jIZ9W5wRjon0GYMVsKqLeykb6CNtdCPAkoEolDqLfDRCUKRhlEIxM5KR8X0b4f8Yxlo
	 MTvmKd5CuUdVnaYIXkHAndNUMJaBmWkf16/B1rFS0xGaptoIZyI/OciWbpVPWZQnaNgMS
	 QXKpq1ZzEaTzGSX9YMKjISzg3rkzfcrX4mPdR4KCAq3U08zftHbEDvz+sM02LhDH7cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2rXVDx3k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05EAB606A329;
	Mon, 14 Dec 2026 13:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2rXVDx3k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA8EE1F00936;
	Mon, 14 Dec 2026 13:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797254389;
	bh=2gicrmL6xrIGPQqZw8sefwcAy/QAIGwF/IQY29XmJB8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=2rXVDx3kcM/bDy4qub7TZURAa0/JM0Cobvj6O1UOKaGcbPma9vwlDhGDrqpQD7ejl
	 vFTr+xIo1yf3JFegG5kPyiHIDs0ATFbIrPBDRQ8GOvlp0UZFFu25/Qf7pOtaK3dMhL
	 FEEboSiiiZfxXVrPxNieEqQzTFR467w0fQeOH2lc=
Date: Mon, 14 Dec 2026 14:18:11 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Georgi Djakov <djakov@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] interconnect changes for 7.5
Message-ID: <2026121401-spellbind-vitally-2439@gregkh>
References: <20261214122058.191380-1-djakov@kernel.org>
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
In-Reply-To: <20261214122058.191380-1-djakov@kernel.org>

On Mon, Dec 14, 2026 at 02:20:58PM +0200, Georgi Djakov wrote:
> Hello Greg,
> 
> This is the pull request with interconnect changes for the v7.5-rc1
> merge window. As always, the short summary is in the signed tag.
> 
> All patches have been in linux-next for a while. There are no reported
> issues. Please pull into char-misc-next when possible.
> 
> Thanks,
> Georgi
> 
> 
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/djakov/icc.git tags/icc-7.5-rc1

Pulled and pushed out, thanks.

greg k-h
