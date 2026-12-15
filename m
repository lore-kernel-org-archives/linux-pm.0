Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374379;
	b=j8ATrbVFG9V0psE6MXGoKCaL49XVDGIMu4jfQjEkFm5UjAAvxCkghdYCwS4XC9nfujYz
	 N/5khsixbHWnk6Jyi9ULVObxtqqlpx7Qrn6JwSJJ6gd4JNqlPDLscCHVISKQdjtBAPV7r
	 bHWF9829xzrlBz+RAk8HtXtfwjqGxOuAUuNbNw3KefZ4k5+H8iBbV/b4aopO+7X1QHekM
	 XJHaC2X2jNMHg0niOpzb4t5kiYhNKxwmSvOLvaerGvBZtcYJUAI70YWnCC+IrUTdIxLY/
	 tVw8VmS6Adqjn2PB9bEYg6Q/jTt7yzBl1aHIOM+xNB7suJSKA28/dXg5nEqFAZMD2EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=agg93I6MFqVXnZYZzzAnvMWvQl5H3jhsT+zQEh+fNhU=;
	b=vUxgrhNStPjfjqKdCJouXVBpYd4oxoHO/6mGmf/2E7Q0wzvAQR6mc66CdoL1yyQq1oDn
	 SY7rVvrf5zjyoW1I1RV+sz06YdWPGM5rbuSvwTH2ClzWsExaEeoH4MyLwh+ywnEAJYVPv
	 DYqcmWbTLUsTgK06ib89w426xttBjwMSB+UcCPppmt7Pc3+/91e0tDHpAb7ZHzvxLR363
	 nR1zFTIOd0rVwlWjbCA7FdFCRQfd3d3ScEQPsneDOapQwXd8VJ+yFSQnCTr+eAnJf75Mv
	 +DkElIyqIgJUl6OBYIch970UISWYjJfygNgl3Rqlzaze75ncD3O2FOwjEL7sGwDiApA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RUUe/ITX";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68281606A33B
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 22:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68281606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUUe/ITX
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so960292f8f.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374378; x=1797979178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agg93I6MFqVXnZYZzzAnvMWvQl5H3jhsT+zQEh+fNhU=;
        b=RUUe/ITXX3fnhtU1tygBVbGTvEnbImSQ+R8Wtq91G9KqUs49qOY57WlBO5GlJNo8ib
         TQs2qKBj1KNY5zSE4U2w4Nu8y/MdMBOZbURrMFfao2/AodHO8usZKK2toMrVfpNPjH8S
         A3A6Gr4YNZMdM7EsYcJB+d5BEDY7/++dSRizaXbQd6ThlfCDu0p0+m8Iyfrj3CX45oYd
         AFb/kCAEatD1sF6o6yfvB8pCTdg+REK27ocntPRwOj0tCWR5WlP8diqSl5O8O8M96TTt
         f6YyaITv9Vz9caVczzSVmbBFbH/98RsbIs0kcZ4S2HNvH7HKBWXpobKxxngR8G6x5CrW
         9iug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374378; x=1797979178;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agg93I6MFqVXnZYZzzAnvMWvQl5H3jhsT+zQEh+fNhU=;
        b=WSPGB25hnmbbkzkc32CcWPx+PWB80yxWskuL8zYXDf8SZX6HFxoC+s3N8PzUg9HAR+
         yfpP9+oneoPx4aNztyGCJ/6h+I8jLFxGhY8Ny4UVv5h8SxviSPMDtbChbSAxNO1N4BOu
         tCETHsmIct3FpxNpoNmL4k0aDa8Q1XN89kT0gq8BYqAaP7TtBhQgI097W8+nk+aggPXJ
         4gOGuzcI39EIM2hzMu7WYJEJHZ30Rk23butqWoiFZe4YxPYmNclSdXxKfUEAfaEXv2c8
         4VxDCOUl/ow1GKGSP4c460jNpvu71ouCbRQxiI7rBgmqcpjh47J766ZcgBcDmL0vf4uH
         pljw==
X-Gm-Message-State: AB4q+uEou8TuiwCHYqnlW9zaMIb/BMvzfLaYhfi4Wpwouw0LKSve8D7c
	5C8dZ9mouDCFqO7qKeuuAQC/YZ3aCALclDtSJqQ3btK9yp7px6NSBNTo
X-Gm-Gg: AZFdTZdxFabeY3NhlsSJF3jNskFG0lOGLF1lX3/z0szgoP+duOf4ueAIaXDRfDWYTVR
	rvGWRiMFYu1bFQ1m/OcIIc69TS+BRYJbw3wDw+UaBbqyH8Wv/pQm11KMVq/5ahvINb4sk1uiBEH
	QtGKjALlqer2zaI39FDx8MrlTBo4YNOr4N/Xke22V7hmzqMdFopSmUe3H1GPNNGIPhneQe0DOwK
	GojxQZmRn2LtLyOXEt+4w0V+p/Mnl0ews9rC8eZ/RU5B+B3e6z7RJL12PjKZTtpLaPwvUCYnqt9
	KphnecN0cZyK+r0w46Rpc/IKBqcS2BLJWV6Z4TduOyTZEYt3nP/qeRssvSncybTeGwSeCLNE7Is
	wAbMewrlUAft9ohN5aZNy9Nd4gf8EGqNK7GRCCcjajcnZ+Z1bCcJUe061Mkah5TOX+xtHw6eAxm
	CqqXUADB1M5fzWBRwRagTeQWaL8J1VPAXArb+U8BF4U+sqoxdNzan8NRlbOt2PaLSIpozTxdkij
	styJGlxsG1KLnaDqle/5eedK4fyN7SjkcxR+WZD5iT+0Cto/VKvDBIewJxM1krXVft18PbDy7IB
	lKl+X+buUCV/LooU4AnI/OLPhI8=
X-Received: by 2002:a05:600c:674d:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bd92d3d312mr12837525e9.25.1797374377842;
        Tue, 15 Dec 2026 14:39:37 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm96583215e9.0.2026.12.15.14.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:37 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-pm@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [RFC PATCH 03/25] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Tue, 15 Dec 2026 23:39:34 +0100
Message-ID: <20261215223934.178701-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266738@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-4-wafgo01@gmail.com> <sashiko-outbox-266738@kernel.org>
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

Thanks, fixed in v2:

- bcm_pmb_probe() checks the return value of pm_genpd_init(), and the
  -ENOMEM path for a domain also goes to err_remove now.
- bcm_pmb_pmc3_op() polls with a 1 us delay instead of 0.

In v2 the three PMB patches go as their own series to the pmdomain
tree.

Wadim
