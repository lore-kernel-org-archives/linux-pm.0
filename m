Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742055;
	b=evWKKc2t3n9ODGGNfqLcMGO2H/X6jT/l5jiWmVpJRvXBi1qqq1Zdho4BcBnrg3pLmQoy
	 NhNXwJzjxqi3WfrKct4ij2zshB2k8dyGYYE5yr5Gd2NDm9UKf1uANzUIP1UNkLEDyu2pv
	 bO2qX/8UVrF6StACg4b88KuzA+WDgJZwh5Qy+2K4+wMPnb8vPSueh37D7FvShxjvAOdsl
	 MQx4L/KmdZTjoRcl7b6ob411Tsvvse0JApDiFJt2YWTrF5xpUYV3cdLw81D7ktAmqUxCL
	 lW/WgVzrZSttj3idCtfHqtltU2IBwHx5alF+zpt1fcBScPACba/m/PoTcjERJshc55g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742055;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=dFVlel9d1RaMaYBlrhbL+j161gbrAY7jwIsPb+sTjso=;
	b=mQqlglDhPHB1mMxYWSZLvsywR4TB5zimKmeZ/+VnWO66EgaIzsKfZApbrS0TcLgqDvnS
	 VzB5oi3m3bIJWy15AqnbV2qRvBBcpt2PglBWASVQYXeOX1jVmj3O6roYmJWUwDzHQlHfU
	 ECpPSxnaBSYSwPAY+HgJA+xSULKH3LViBGQosxueNsDCtYnems5F2IljMnwsssPe3QvQl
	 HR/I6E8MZRFlXARVZyIZQqlgy4haGQTsHxtyccb5wTNJxZ9M6aGZIbUYQfLVtETi1R/cn
	 gCi1ze5Bx2elGiKlPetnRHgd6+kws5KDf9/+3jxin3qxATXZA+the4M+MzCwdoKxRwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kq1Dr3q1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1182606A31F;
	Thu, 31 Dec 2026 18:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kq1Dr3q1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27FCC1F000CA;
	Thu, 31 Dec 2026 18:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798742055;
	bh=dFVlel9d1RaMaYBlrhbL+j161gbrAY7jwIsPb+sTjso=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Kq1Dr3q144bbvNB2lHbLwHN3NJcGwWfaRQIUdEusZ4qJb3bsKP1vD8TbNdZO1yd3B
	 WzI0aNuvo9lh8H8lrf2ir7V/OkqzzeHO+owYnmT+8tJM4J3D721idYH1UHplY+Lv2h
	 7DtRg46Z7hdKxaE8IeYbIa5BR2aVjRt7fCQWiKaxNm+jVpxYd6RuJi5IJfUhKsaCeO
	 TICLy+OSeE3g4VAcH/BpZ+chmzx20djflKUzKVCHp/bz6r+ypb0+FbzUYLMXRCPE77
	 M6AI6YURYOBNRwDhcsZ94kFdmNXksgjqa4sXHsyELn5/8C07AotnhkJu+BTI7DY2AZ
	 AdZrwt0Tyx4Tw==
Received: by pali.im (Postfix)
	id 288F255E; Thu, 31 Dec 2026 19:34:12 +0100 (CET)
Date: Thu, 31 Dec 2026 19:34:12 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: yoxcu <mick@yoxcu.de>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] power: supply: bq27xxx: retry a failed register read
 once
Message-ID: <20261231183412.jsfzjkp66j5xjdvx@pali>
References: <20261121204137.848173-1-mick@yoxcu.de>
 <20261121204137.848173-3-mick@yoxcu.de>
 <20261122120341.runjq4rjjgvob5y6@pali>
 <20261122201650.1155371-1-mick@yoxcu.de>
 <20261220120940.2488152-1-mick@yoxcu.de>
 <20261220124235.ltozjuspsesmc2ep@pali>
 <20261231181249.2228302-1-mick@yoxcu.de>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261231181249.2228302-1-mick@yoxcu.de>
User-Agent: NeoMutt/20180716

On Thursday 31 December 2026 19:12:46 yoxcu wrote:
> From: Michael Auer <mick@yoxcu.de>
> 
> Hi Pali,
> 
> On Sun, Dec 20, 2026 at 01:42:35PM +0100, Pali Rohár wrote:
> > You could also try measure how long it take normal read in average and
> > how it takes the successful one immediately after resume.
> 
> I traced all I2C transfers to the gauge for about 66 hours, with the
> retry patch applied: 2621 resumes, 99500 register reads.
> 
>                                       median    p95      max
>   first read after resume             2.4 ms    4.2 ms    6.2 ms
>   first read after > 0.5 s idle       3.8 ms    8.6 ms   16.7 ms
>   reads directly after another read   1.2 ms    2.9 ms   11.3 ms
> 
> So a successful first read after resume is not slower than other reads
> after an idle time. I see no sign of a slow wakeup there.

Yea, there does not seem to be any correlations.

> Two reads failed, both with -ENXIO, and both were the first read after
> a resume, 32 and 35 ms after it. The retry was sent 11 ms after the
> failure and worked both times. No other read failed.
> 
> > Do you have any access to vendor datasheets or erratas?
> 
> Only the public bq27541-G1 datasheet (SLUSAL6D). It has no errata. It
> says that a sleeping gauge holds the clock low, for up to 8 ms, and it
> does not mention a NAK in that case.

Well, if the device is sleeping then it will probably not react on the
i2c read. So data line stay high during reading reply if nobody reacts,
which is NAK.

> So I do not know the cause yet,
> and it may also be on the bus side. I have not asked TI.
> 
> > I think that it is better to set delay in resume hook, maybe with some
> > repeated reads instead of normal sleep, so we could finish the resume
> > hook when we know that device is up
> 
> That fits these numbers. For v2 I would drop the retry from
> bq27xxx_read() and read the flags in the resume hook until the gauge
> answers, a few times with 10 ms in between, before the update is
> queued. In the normal case this costs one read. Is that what you had
> in mind?
> 
> Thanks,
> Michael

I think that this should be fine. Reading flags during resume should not
cause issue.
