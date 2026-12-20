Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768579;
	b=ahULRA9z9Yh+utT9p/dlS77hGfUjs/Mz7OKLvm7gHzJJDxa59kJ4sJVPzm1WkgC2dglx
	 e+JEui0F9emXqzbeP82Nmm0VwjLCl+waj9BeV8lOmEuZwUBGAGk65P7gNjiIPwzvIabjk
	 UVC5KQbzoOzOrSWGZRLyUlT0SicFK0Dz5C1xyKJo++L+FNNqyO26fAbx3hCob3cGtDqME
	 0aDUhVqgDP0D/LEk8DGQsziE282dWM42c6T4XAACJtvkocMT1MZ8QqWQeRsncWrQgg6t+
	 /QxR6CLcAQRSfjsZex+dhae0p5VGVB2DqqL/Flx2apkJy+zre44xZ6b014/QLKO/1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768579;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=QJeDmNSRTYyQ86kxXocitCqHgcZJo4GxbdA6jblgr4c=;
	b=AOtoEjzAfcK8duQN2bkf0LWHYn4ORUacr0FN9rS6T8U7hGaPYo2y8NmU3FkgEujSr0oe
	 dYds0CkxFIbLMwQrPpqYh1KxdH2EeFwmhUARn3qDqatM7sIY62qgRPA955pJjDq3qmNKi
	 7s50+NY//5FCnmFGE+sBo431hUrd2adcAE+0k+uZetVSqO9ihlTcWf2Q/GBUjQRlDsTVA
	 UPFaeDzkO5sq1jyIfhOyg7vlAyFU0BQ6E1eguzKWxZHUTbXB+uHuk1LIyEIVovr+8tGY2
	 nzq1J+ngX76fzmKALC9r+1oQCVmpjB+W80CHOo2dYrX+Yb2tH98Lhq7CbjF4mloeb4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=DN0+1eXt;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D12606A31A;
	Sun, 20 Dec 2026 12:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=DN0+1eXt
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0B04E1D87D4F;
	Sun, 20 Dec 2026 13:09:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1797768577; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=QJeDmNSRTYyQ86kxXocitCqHgcZJo4GxbdA6jblgr4c=;
	b=DN0+1eXtxZVHvldodCUewA7SULAhCw3suU50YMVgyOld7vd0M3ESiPAcp4YGtGOC0TdzqK
	IOJv5cGu1tsTsTIPCQ8Vi+vxsojyLdjz7ur+pfQiJoRSsSvzVjpxmkgLZj2sPcxl1nZgAP
	q/EZtFmFwD+PvVTy87Xx9i2Zqog5SNBAxOfKOOzmV9ECWF0d/DXJ77XSj20uS1T4ok+o01
	0/egNjWtBZz1SWXAewn0qcz2uFs88F7RjSng5WpQ5GbmCduDUz3w5Z2ZsP0ZQWLmS5xMPT
	KdzVquGdSSuJ3gkGMtaBPItJimRAs53l4O5wYQzSqgaU0cWInXLkrMTJo5YR9A==
From: Michael Auer <mick@yoxcu.de>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Georgi Djakov <djakov@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Mike Tipton <mike.tipton@oss.qualcomm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] interconnect: qcom: bcm-voter: Clear the ALC vote left by the bootloader
Date: Sun, 20 Dec 2026 13:09:31 +0100
Message-ID: <20261220120933.2488113-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123210146.1465862-1-mick@yoxcu.de>
References: <20261120122152.198114-1-mick@yoxcu.de> <6e30e65c-3fa7-409c-90da-2740f7bf0a24@yoxcu.de> <b11d2e6b-8802-4450-8eb1-7984034d5c4e@oss.qualcomm.com> <20261123210146.1465862-1-mick@yoxcu.de>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Konrad,

Gentle ping on the question in my last mail: is the active-only (12, 0)
plus sleep (0, 0) rpmh_write() variant what you had in mind? If so, I
will send it as v3.

My phone has been running that variant since 11-23 without problems.

Thanks,
Michael
