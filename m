Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942333;
	b=PSigjvs1+Iy+V4Ft6ww7/gMQxle1NLFg3b1qFj8gRYJlY4ZIsEhEjU/gLLjBUuTRno/x
	 mups+cJcqtURhdgiDqVZ/bmW/BkcPIe0dNVf4ctF+tMdyZTqjoHLPCqL6rjo4FcblF+QB
	 kVHE21Klkb/5DvhqhO1E91hrkfIGf4n9diVFZKWatfwrHzINgof2rO9U/Im2dgazh70Rm
	 tt1QGC3tYAZDtFDUmFXeVHx71Z8MiPU+C6mFeTck9pB0WkyN09UYqMVdqF0LjXo9Sc6mu
	 pG4+AgTPSCTkUuqYglXHlyPKdcL0jvLM/T10NkNsNaip1V0fAdEnsIrF54uXbGZqdbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942333;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=3H8et49FR611QO3xfnRkxm2O1SJBmGxpgym9wsoBEJg=;
	b=Atz2dYq6Z+FfarS2PTnC+7Q2vu8Qo6RwUmU65fFNK+3w2iQ6ttG/B4dI21IyHsTuLqXV
	 P4pvqWs0wsUJO8zJ7uC+XPAiWD5tqlkmnnEJl14kIQxlSmAHlHElHWVt+r2cfERHI/g7Z
	 GresYEpvz68CU/Xm49+2VtisLpEVw5mUBi5RjhtMcnHYkoQz7cCjFHRVRaIHSP/11Zgum
	 TNNSo3nwFx4y0pIkwBhbgOcgn/DABInecaF83yHXJ/J3zA2w/UAKunIVmbBtJOV9b3nBF
	 JUKXlJnpRbAlda0DM02HckFUCLr7qh7p/a84noxu/1ETyY4cvzr2wOCz3bkeGnrx+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RkPuCTdl;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D46560A2603
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 12:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D46560A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RkPuCTdl
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d932172;
	Tue, 22 Dec 2026 20:25:29 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH 1/3] mfd: max8925: Release the IRQ domain on probe failure and removal
Date: Tue, 22 Dec 2026 20:25:28 +0800
Message-ID: <20261222122528.1097163-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179683367072.91509.8631107255857960731@kernel.org>
References: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn> <20261209130439.4178606-2-liguangshuo@mail.sdu.edu.cn> <179683367072.91509.8631107255857960731@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29db6bfa803a1kunm289eb87a1410b6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHh8dVk5OSE0YShoeGEJCTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=RkPuCTdl5Ww+FlwLZOOD3eGpFQ0NswVpaZImq6pELO/cXOIlgIi6LAPvNj6A/jTpsTvebTox1FBtpv2+Br5CizV2Cq5heYeFT5xdZTSuzSQBmoagXtXyT+VUIVUVrzN3R+thNXzs7fIz5XEcqxMdAmO5XWxXaYP/xnIYCx05asY=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=3H8et49FR611QO3xfnRkxm2O1SJBmGxpgym9wsoBEJg=;
	h=date:mime-version:subject:message-id:from;

Hi Lee,

On Wed, Dec 16, 2026 at 12:37:03PM +0000, Lee Jones wrote:
> --- checkpatch.pl (1 issue) ---
> Line 123: WARNING: suspect code indent for conditional statements (16, 0)
> ----------------------------------
[...]
> Not: For new additions, please declare loop counters inside the for()
> statement:
>
>     for (int i = 0; i < MAX8925_NR_IRQS; i++)

Thanks for the review.

In v2 I declared the loop counter inside for (int i = 0; ...), checked
for a valid parent IRQ before allocating descriptors, and adjusted the
blank-line context in max8925_probe() so checkpatch.pl passes cleanly.

Best regards,
Guangshuo
