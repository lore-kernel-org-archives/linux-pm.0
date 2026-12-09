Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800956;
	b=aDQJzrk7jRHh28rmww5qwATBguq/2u4D5Uo6LFpjPGUHUIlvjD+fdmLuOyexpTa2k4zN
	 k702e5NCK6bvv0ZSNU8MaEChFOsLKIslVsZCYl0Yn10lmCSypV/uML6Ai3EAngaPiaqwQ
	 s9zadu/Hka1Acyh68aRy8ALR+7TfMUK5k7LMDGo8l+rx1vnuvA8p80J83oNdgOioHuT6Y
	 VOy40shePM4uGt3uRTXndUHTDmR8WmU6YYfaq+fITeaZlAky8KYf+dshEtrLnOAQE3j+g
	 qrq9doVxEYv4XPnJkRJwRU8LrKVl+ab9ZyU9S539HWoP0h8oTyecpQMg9cTxyn37i/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800956;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mf16HQiUudMmdNgeZmlr9ty1Uw0rImjVXSlGmPK4n0M=;
	b=YakT540dvxwY2O4I4uLR0EvYejmelMRJSoTPOdV2WpNkpXS2IC2muPUKvbigHeiypNv+
	 n0ZzYIGle/sp3sRbevzEtW8+XCLbZ2UvsMku13Wkz6jhVULG0F1rkqD4VWRzmp1RxB52c
	 sN0zUTywCxjFod7/5y+BtVqU/XaEAU+laeI31SHyyULvri+fVFs1N0SnzE/9akGYMnLUD
	 IQJwJLRM3NGjr7UkLH/FAcrPwPh8+LNIwm/pBHXK05yp9Lk4PLbJMrfjXyCmTTup49wyJ
	 LkdMjTdk3FQKaPY61MhQ5CJwpY/WI0mLXNJuhQkZcD6jDHhO580mifgN2MLRy1dTxxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvKZOZ00;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E61C606A31D;
	Wed,  9 Dec 2026 07:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvKZOZ00
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9695B1F0092B;
	Wed,  9 Dec 2026 07:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800956;
	bh=mf16HQiUudMmdNgeZmlr9ty1Uw0rImjVXSlGmPK4n0M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HvKZOZ00LQKKhKwWRYMIHlfBdsXhU+c5b/la8m5b1SD1WR52F+urZ2X5IiTWUCxYJ
	 p8QTzQSf+WA+v0ts5rIHkv6PgoA10plWjQ5+cqiHqjifXX5cA0RqBil3qPjwa4EfvD
	 +QMyJhAqKD2Iorj8uRJKYSXa6HjioxfWXxO8NeqgwgqqXtm/5+pVBTGMn7q+V63tLk
	 lly4gWxN5+VxRWV6V1Mr56hXGWhCbL3JrmSe+EiIFSjtSxxiMKL7gQoYOZoCJvq4X1
	 i4Y1fmv30uq/p+9z5fWZtfYEFbceGPw8RQJCepTi3NH6iiKmYPl7TXSCXoINCaNtyk
	 rfbVudSqYgnvw==
Date: Wed, 9 Dec 2026 07:22:33 +0000
From: Yixun Lan <dlan@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via
 device link
Message-ID: <20261209072233-GKC92780@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
 <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
 <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>

Hi Troy,

On 05:51 Fri 04 Dec     , Troy Mitchell wrote:
> Hi Ulf,
> 
> On Wed, 2 Dec 2026 17:09:44 +0100, Ulf Hansson wrote:
> > > +       device_link_add(dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);
> >
> > To properly track the consumer, we need to use base_dev instead of
> > dev, as dev may be the virtual device that is created when attaching
> > by genpd_dev_pm_attach_by_id().
> 
> base_dev makes sense, but the consumer is then unbound from
> device_del(&pd->dev) in of_genpd_del_provider(), under gpd_list_lock.
> A consumer that is itself a genpd provider takes that lock again in its
> remove, e.g. imx8m_blk_ctrl_remove() (disp_blk_ctrl consumes
> pgc_dispmix on imx8mm), so unbinding imx-pgc deadlocks.
> 
The problem here: imx-pgc creates another device link between its parent.
But I've not checked further about this deadlock, as I can not test for
imx-pgc platform. But even it's true, that I believe it should be solved
in device link core framework..

Speak for K3 platform, we should not encounter this deadlock issue,
because the pmdomain act as provider only.

> The return value of device_link_add() is also ignored.
> 
I checked comments from drivers/core/base.c, if flag DL_FLAG_AUTOREMOVE_CONSUMER
is used, the core will handle removal of link automatically, so the
return value is only checked to indicate if the link is created or not,
 which is not that useful in my opinion.

-- 
Yixun Lan (dlan)
