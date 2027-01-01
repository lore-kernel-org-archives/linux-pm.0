Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820210;
	b=gXMcBMaMFfidCuR8b1VEsSZCvW32ZsaALryVzRzjM6dFo2CEehb+9iJ23BTY5Uqcu1VH
	 yDU4JvGfqWdgOppoyC3FikN5tbKa+efxc1SdInb+3v3KoFXYm+Yj6EvESrHVQNXLAbkUC
	 6KdB0BLLVR8nEDIwSQrmBZA6LaYJpBsXCRUCcDAphgdHyVx3POuQ3oN+6u0HZ8/ciGHgH
	 OCvpJRVzwH6DFmRVlE7lOMh3ixGbAxTzeQLqDXcv3Zj8n9yDFv4GvIJagx1BxmV3Qx+Yq
	 M4YKBfRKtHW+eCx1VbUVWFBpcoB+nBM+4gsujZLidNj9B9rFv32jfnoXvEPxz9omCfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820210;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=r38sRCb0MHDxnQ5+hNY8qvSMKY0LYpcHssekNu5t9uE=;
	b=p1XVm7qjpwXgKiaeKkZuABSTKWi3gn1yki/XIGNUPU8DFBqWxnzSnVGsuayrTQ9xl9Se
	 J+3MSS+ccOQbotnpLnHLnJStjRt1NPSCMT4zE6y5daEgVlP0BSyRrx+nalNDGHaR9BsEu
	 E9S6BwiY7buKHP1OcaoQ7mrirk2n15NM6hzPYlKL25l/zXiGDZw+8/3ZnoN5WIv+/lk/l
	 hmh+lZnr1sGcBnXH+My42s2YaQ88w8L9mtqLfy5HJ29Xhus+U8l2+B4Q4rZVm/5be1QCZ
	 QYrvZfrQAVWUfHXfddrY5kfP6A2wBg50ygJW2IvCrU/b1Sm5S5HHB7e6uSLafW11pMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFK+08u1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD73606A685;
	Fri,  1 Jan 2027 16:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFK+08u1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9561F000C4;
	Fri,  1 Jan 2027 16:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798820209;
	bh=r38sRCb0MHDxnQ5+hNY8qvSMKY0LYpcHssekNu5t9uE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VFK+08u1CMIYC36/vb8GebGCgOx2nGInA6eX1udcThtt9os+v3mSHv9DXoIVp+HBI
	 tk9NlV5/WufjdNLl4JfQrqFrqS3NmEAdXS9blbsiJzeRPhRR482rCHdHLU3Lgk51B/
	 WdmrUHpaS2H/R2NnZZ6mBW6kC188D8Kf6EVFUvae3pfth8eshECVLocGWbxA/vMIpu
	 mfeuJSoTkMvgeXbk8irPW1Vvv1szfCjm74oB3dn4O2Qt+7mXCsnyHZHGxfkVW2Z2NY
	 OlOsYIYBgJ33s/GB72EGStW3rV4GknKvU3dodOwkgF5y0xT49qz9p/5V/ijRKtrDUW
	 DpinXAt56DJ0Q==
Received: by pali.im (Postfix)
	id 354A389D; Fri,  1 Jan 2027 17:16:46 +0100 (CET)
Date: Fri, 1 Jan 2027 17:16:46 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Michael Auer <mick@yoxcu.de>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] power: supply: bq27xxx: wait for the gauge to answer
 after resume
Message-ID: <20270101161646.d7f4gngticittu74@pali>
References: <20261231231259.2475111-1-mick@yoxcu.de>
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
In-Reply-To: <20261231231259.2475111-1-mick@yoxcu.de>
User-Agent: NeoMutt/20180716

On Friday 01 January 2027 00:12:53 Michael Auer wrote:
> A bq27541 on a OnePlus 6 sometimes NAKs the first I2C read after system
> resume (twice in 2621 traced resumes, the next try 11 ms later worked).
> The driver caches the error, so for the next 5 s the battery is reported
> as missing, and the desktop starts its critical battery action.
> 
> Read the flags in the resume hook until the gauge answers, for up to
> 50 ms, and only then queue the update. Normally this is one extra read.
> If the gauge does not answer, the update reports the error as before.
> 
> Suggested-by: Pali Rohár <pali@kernel.org>
> Signed-off-by: Michael Auer <mick@yoxcu.de>

Looks good for me.

Acked-by: Pali Rohár <pali@kernel.org>

Ideally somebody else should look at this change if we are not going to
break something other which is not obvious from the first look.

> ---
> Changes in v2:
> - Read the flags in the resume hook instead of a retry in
>   bq27xxx_read() (Pali)
> - Sent alone, it does not depend on the other two patches of v1
> - v1: https://lore.kernel.org/linux-pm/20261121204137.848173-3-mick@yoxcu.de/
> 
> Tested on a second OnePlus 6 with a bq27411 (7.1-rc1 based kernel,
> s2idle), not on the bq27541 that showed the NAK:
> - 34 normal resumes: one read in the hook, 2.1 ms (median)
> - first 1 or 2 reads failed by injection: the battery stays present,
>   without the patch it was reported as missing every time
> - all reads failed: the hook ends after at most 59 ms, resume goes on
> 
> On for-next only build tested.
> 
> The analysis, code and commit message were written with an LLM coding
> assistant (Claude Code). I reviewed all of it.
> 
>  drivers/power/supply/bq27xxx_battery.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq27xxx_battery.c
> index 26349f00ebd9..e303b84f6f04 100644
> --- a/drivers/power/supply/bq27xxx_battery.c
> +++ b/drivers/power/supply/bq27xxx_battery.c
> @@ -46,6 +46,7 @@
>  
>  #include <linux/device.h>
>  #include <linux/devm-helpers.h>
> +#include <linux/iopoll.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/param.h>
> @@ -2373,6 +2374,15 @@ static int bq27xxx_battery_suspend(struct device *dev)
>  static int bq27xxx_battery_resume(struct device *dev)
>  {
>  	struct bq27xxx_device_info *di = dev_get_drvdata(dev);
> +	bool single_flags = di->opts & BQ27XXX_O_ZERO;
> +	int flags;
> +
> +	/*
> +	 * The gauge can NAK the first read after resume. Wait until it answers,
> +	 * otherwise the update below reports the battery as missing.
> +	 */
> +	read_poll_timeout(bq27xxx_read, flags, flags >= 0, 10000, 50000, false,
> +			  di, BQ27XXX_REG_FLAGS, single_flags);
>  
>  	schedule_delayed_work(&di->work, 0);
>  	return 0;
> 
> base-commit: 0573359ca7a313cfe272982d817e128af914aac5
> -- 
> 2.43.0
> 
