Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796012987;
	b=349RixiAgvIyTft+itGR70D/0p1jQ2MqkrxBNqvlM1YmoI9CJUBN+9JqG7wDBEwX5VXy
	 R/6KMdoXEydSp5/qQawr3FIsm00XFIs+P49DWsVdq8rk0FIt4c8A6d2L3H2FS4LMKblv9
	 MxiyVq4ljsY7pIP8q8roXQNHUAMC+ZlcqrYHabUwMC6CtlG15kHFdsINGuTrrzgdUQWOg
	 acyN+Hk4YCfV4wHx6QP4g0muANb8yAl2NxK31Gz30RCkYFQ1GPAbUPqoCzkb/5n4d1fsS
	 FGgTiyEJ2RlFvsBHBzQGUPneDzzSjTGSwimV9cKyQyWrXB9sxMv/nE1iFAghSGuWtLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012987;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LB3bu/wgLtL2D8yR+v7LkybaNmIi8IwynUJ6ZULE8J8=;
	b=Y56H6DK7C1cu0AWfJ6ivcDxxWXzEFp8i6WSDYsrc3uf1gBXjrWKGdz4UY9gPLjQiCKg8
	 kkRJ+3pPmMKeoVMxPBvilIz57+D3FHDHuC5S69iTQF6qJrqnfoDQ0Y8UcGz1uEuEWfZR7
	 xqK5dEdQbH1zAXff8NE2bHoW4aYBUD1ARwQLeKcEqiuadDkQGULlDWdh/Xy4ZeDchK2NB
	 QxqB7/dC2BJhTqcqzmUMGfIShrpkNntuZhOh2eATFuUI2HiuJy60r7HwrpszM7vTy0Myn
	 IUfBIfO6Z7K6yP0UagPLaVbO2zriEQHxWln2eTW1Pcez/lfGDcLVlyU6vJK4vd5Cosg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AT+i0UMQ;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32DE3606A31C;
	Mon, 30 Nov 2026 04:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DE3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AT+i0UMQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=AT+i0UMQwtHMPs6bWXj7Gr+aXKpadQFJR9r4n5dG0P+dtOX4KNqnB1NyBMq6RJAIgn9P3/OY+ScZ1
	 Kf0fpf5NsjseoVEtjqdF3f47thRmTsz8DjYd1LGxBDNjhUgyBYWyxQtnbz599XtbePcCZ4Kg16k71d
	 bFyMm7lErnKM+3RQ=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b0cfbadc24-7818c;
	Mon, 30 Nov 2026 12:29:38 +0800 (CST)
X-RM-TRANSID:2ee76b0cfbadc24-7818c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b0cfbb0d0e-e61b2;
	Mon, 30 Nov 2026 12:29:37 +0800 (CST)
X-RM-TRANSID:2ee96b0cfbb0d0e-e61b2
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Lukasz Luba <lukasz.luba@arm.com>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Daniel Lezcano <daniel.lezcano@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal: thermal_of: fix OF node leak in thermal_of_for_each_cooling_device()
Date: Mon, 30 Nov 2026 12:29:35 +0800
Message-ID: <20261130042936.997-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <5bb03d26-f912-4c15-80c2-c070c40cafd0@arm.com>
References: <5bb03d26-f912-4c15-80c2-c070c40cafd0@arm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

On 2026-11-27 07:57, Lukasz Luba wrote:
> This function doesn't exist anymore. I has been removed with
> 94c6110b0b13c64161
>
> It's not a valid patch.

You are right - my patch was written against an older tree where the
function still exists.  Please drop it.  Sorry for the noise.

Thanks,
Zhao Feng


