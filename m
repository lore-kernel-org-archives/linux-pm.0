Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460967;
	b=5tfXz+bJ9C1GvlkF4XwqBOMEBmVTjnNe5S8NLAdsqL5aoy7V4cAg8wkhWGyp/NG/zkC4
	 rsyqEA35ilm11qIzlWVmP7i4hx0OD88UJLwFRwI8e+OZNVMdR1/3jgkvsb9DYRLqioM+F
	 CRRx2AF+oDUTJF+4twTyRxNDvxFy0OxvuPlFsDgpCCbzBmEsFynLfmrkha75tqYhAPBfU
	 2dYEVGj13jGiiNw/EYDXXMIqCqm3PDYlXCDD8az3+hbzIYCqPkVGxIwct+P17iyK0X3Ix
	 uNZk73omsaoUz8Zl9yL5ENnoqPkCWogzTFDpiAtmzpAJ3NcomujZamiKr9fzTnxSJpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460967;
	h=Received:DKIM-Signature:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:Mime-Version:Content-Transfer-Encoding:References:
	 In-Reply-To;
	bh=VJoSpP7rky4Llvl88jkEAtbPAGIgA3fqtFgrnGABNgc=;
	b=ozAS1unaC6NaMYps2v/ZzUrbh/bJ9TGYxfr6iEOWczLWkqDYhH1876l24Tl7cuQapBpu
	 D0v1lrmCTjw/qpFmJPuOtDSKhIot4gtW2Qi89xoAO/yvGY7coGZj8QJgwNsvEYz1btw7M
	 5TnubdIA4ofXVpoTPKiZQsJWMODq8fMW9jsvIxALqJVQ+PtBEULi9cjptvDSnzkvE1aJg
	 bg6gSEUovTurowhN7WZbvDXxyWEosO1bMcNaJijuOESaWoliozk+AwNowjwr/rHr/Mv95
	 o1ff2rePoAFrBH6S99JtI82kYX063DePUSQhGlsRwQuB84aGZa2rPPS3Hj+U8SUjjTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVrCXWbF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D784606A31D;
	Wed, 16 Dec 2026 22:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVrCXWbF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AE6F1F00936;
	Wed, 16 Dec 2026 22:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460967;
	bh=VJoSpP7rky4Llvl88jkEAtbPAGIgA3fqtFgrnGABNgc=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=JVrCXWbFJG9L+XbJ1D1xMpcCYoHo8DxhUHE93QlDEhD5N7cRsId13Vv9tB1njms2f
	 MtiKfYvis0m7ZjaFCuqJe0OVYJs2kigPwvU2yFW2LN/RxbSClEVnuUNgQdgTXI470j
	 1+/r2whsZSDE3WAc2mnH4qGUrka9JgpdBMlGwxZ687BbcGkivLO1EWI432pqeuh2qJ
	 pD3P/Cy/5dNo9OlC4/+sPWA3PkxZLK9647ASPYgPl3BZ5pikcMmoNySrIdDERTRIlG
	 Gk6A/KKaOaEuF+qPa9Ez+XBIOOhnxHCpdzyXkirq2pcY2xjXaRGb/vdJ1E1kCum18F
	 sAFvoK+ZpaHNQ==
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 23:42:43 +0100
Message-Id: <DNMIQF7HZ6IJ.2VVVDCVPCXM5@kernel.org>
Cc: "Johan Hovold" <johan@kernel.org>, "Saravana Kannan"
 <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, <driver-core@lists.linux.dev>,
 "Geert Uytterhoeven" <geert@kernel.org>, "Brian Masney"
 <bmasney@redhat.com>, <linux-pm@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
To: "Ulf Hansson" <ulf.hansson@oss.qualcomm.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
 <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com>
In-Reply-To: <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com>

On Wed Dec 16, 2026 at 4:31 PM CET, Ulf Hansson wrote:
> On Wed, Dec 9, 2026 at 2:25=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qualc=
omm.com> wrote:
>> Ulf Hansson (2):
>>   driver core: Fix race between sync_list flush and driver cleanup

I think this patch intermediately introduces a potential UAF in
device_links_driver_cleanup() because it introduces a path that can reach t=
he
dangling entry fixed by the subsequent patch below, which seems a bit
unfortunate.

>>   driver core: Fix use-after-free for devs in the deferred_sync list

That said, it appears to me that simply flipping the order of the two patch=
es
does the trick.

In fact, this seems even cleaner since we now introduce the helper straight=
 away
and simply reuse it in the subsequent patch.

> Danilo, would it be possible to pick this for v7.5? There is no need
> to queue this for fixes for v7.4 in my opinion.

I applied it with the order flipped, please let me know if there are any
concerns with this.

Thanks,
Danilo
