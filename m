Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492629;
	b=5XUMBCTePcFvNZdXuWm5q3bsqTmnqKSCByHAGLGhuy8ihR4/neD+MoKFQzU544pfcf1s
	 pLv/w2KRTkX1lv0FujXTZADdg0hs2/n3/2AGgHrmBUpoY4XAMe5yV4s3iEt8xrih8dwVO
	 rSEU9msZ3MYRWGaHqIdVsVUr4mbjwde/TQsoWijdYCMjhCZu+N225qAFdB56n07DvjGja
	 s1MAllEESYL8ZlDqldYT7BkIYr0cgUekNHa8+glotoYzG/V83dATFZ6pP2WCZMpdseT4F
	 vclyS3BjIJ0Gi5jcYd82LBJiW/05xOcqiIDOclW9eh1XQmkJgGgSBARPTq/XUJhGJKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
	b=XF3AjRC2PSw9WbmudOeK1ImMaGAqWYg7rpPFcThOinZ5oXmroUHdjIBhdPz1bsRHGVAe
	 qdlAoaPI8wmNRYnBytrD0eFZJw0HDQzPP9mcKLM10SebNUCz6L4Jw5bsNjzrKl3rdz46l
	 KGUTARMtIkIsqDlYOwgdv73X//+ImEkRmZFGydIgnhB7hjtQKXNnETkSSB9yhU1vINfe1
	 9/jrk9Y76BjQxgl8uifr+cvNMiC6294rnCUzd+yVJKDlvRUeF3kHvJJsZooWoryBq97Oe
	 DNYAQMjulpslSx+TakotBee9jvMb6Hp5mImctiEPkluzY+sTAr6PI8OiMQCk1EiZsEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+UWIAuQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6ED5606A32C
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 07:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6ED5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+UWIAuQ
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so249766a91.3
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 23:30:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797492628; cv=none;
        d=google.com; s=arc-20260327;
        b=jVs+8BYakrMgldhTNQTLoSX6syuv6x7ligsx8dfEqaTDCp3TIRXS/YYmhaqHRjpKET
         Zv+ebmvct7q6xKyX6pBtLxRkZJO1RJ9DDMo8EnGhNMpi0VLUY3FTJYWUgxOV2K1VjaqA
         5OVpku0VIGqYevyVPzWa+t3pjq4iGyYYyZMmOv9v8+aKBfarfeoQ5w7nwUXC9UU+Qfti
         gglDXQiBNlM6ImY/AXpvYaMjZMgKX30op1O7D20yR1DzZPP8VhBwTwjvToj9ITcrrfuR
         DgUpPHxNf6tEe8C0Cg5GpTWFm6HVNJEOQlQmUpONiI0yAgINDh9L2GJ29fEDuBzT6yy0
         b4ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        fh=kJP/v06Z7gFHzuYdjjWmnkFXjCwgskWLP6+0r06q2ms=;
        b=iqKlZitmgoItAyRm1lpe7YWUu4Sb7JYQ8jILFW9h9sFdNujQecYvGfjYh51ocll8UB
         MfcqNhD+kTYD99LyelNLn+s2DcM2nX7yT/rBjFfQKQpv0g4p21m32KIqXm6T9DgtCuJg
         K73qAhOwuoAuOdFZ05XRie0eps5vzEK2cbS8lTHkZQPvUBq4DiS1amLhiZvhMO5q4cBx
         iwrOocou9TDfX6cCrHkCxKsSqtJLTV5sWZXYqynnth+Cavm0IeTwC9LrUPcQZiYesspI
         ncY07yqaU88PlCGrdG3gyOFBsFaFwdQL8MbKEm1bWlAWGPWWVeanasoAwJ1emOvvMxwd
         MhkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492628; x=1798097428; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        b=Z+UWIAuQj0xuDC5AwIw4NIB0TnJpTADjrfdlvQUYylHz7Ee9uGdV4Mzg8/2OShNOLm
         TNLnQqtCoJwb/l8NJLpMLU8DRMnpEqAzb+EoMq0zxVefTJLX2gawThiHJs5k8l6M5X06
         ar2zoei7BsgUu8xny/L46sij4FACgGKfxV0qXe7ApUpYn7tEiqVAMQBtIUsjQNyoEWoE
         00XDyAcozeTOU9ldJGThioBgkwUf3Txpwn3W5y0AMAc0KhyDrO5T+ioOyJp+rovbgPWg
         Cgmrqal5bAY6AYt+YTZa1KzYZ46WRv7gpG5Ed2Vbf/bwFHoZ0BdampqvsSrFZJnRiIIH
         /IsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492628; x=1798097428;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ry6RWetbXg9Ga2yas5gD0/OGm88DtYIuh1kOtGC7SaA=;
        b=QcBtTo5E76MzX59PZR7S8q1EgVycEg5aojlWd3t9HRE+PhiC/1c3Tx3E+E7UIS4HqV
         vQ/PrEWmonP4qvYAay2s3ITdZbx9srONiIN5AubfO6kY/i5rd0g4eiuZOjebkVVP9O7w
         OR+OBF/EWTahI2pt7gcXXr33n7Gf8AVhXbmLNyfnuGwLfJV+wt63eXE4aClXlcagGk9h
         9QpOFAW4bip+87FJpBCgxXGr/OUPznF6iZrMMKRLlvazfkUX02AcHonu7EOmB4e9xyfj
         CVUFNAgvntOpskdU6CeyWcaN4z6panftVypxLWT+FrShbctKxcZZr3Dst+b2D8gVU4Vo
         dljA==
X-Forwarded-Encrypted: i=1; AL+hErHCqmNcgwGP5bn1H15Da838nq0tz7/2Tn0iyd8S9DB3w4SrdQasIdczKguQypaNEUEBdjtfit8Lhg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0pZLg2X6RIl14M5g8gf8PRaR04WQht0MqKVaYzgKpuIyKUYE/
	BuRkboWobnyHrhs7+5resuUqE7p+lWOOCLYezNmdvv1dbhnbaSNXhG2T/8cyVbE0s/7zh2Qa069
	CxwICfIbjYH4xeXYiTRvr6PnvrD3DPl0=
X-Gm-Gg: AZFdTZcGpKYsfKV34I/WHoR0PfJ5piFhVepwjDzdrVhvdFfXtWcFO2cTi9ckx3RI7LA
	CXeD8Y/5IIDtKHWFjlTxWkYN7LDdCyX2xChDmUm8+5XYIlS5Qzhu2kcPIpkQ3FXvZoLC4YIXFQ+
	W2ajndEvJFMTh68Tu9a1i/0Szr57v2sI47YMVSFx3s/pKVtAxc2VKjAKOQv1KIcXvRBg/2uesvI
	3mLCUPVpPOHtQhpCQ1ix51gzuZ1Lq4Uq4rEvmfTxcYk8gLou2ScLeJE1vamJfarBSAEpPV8xaIV
	ZSMGJo2l95f2XaQerveqq4XhoPnVplMmt0PsiteI6K/C0WYE+tR1OTiVFMx6OvuQWBdymSuE/K4
	n0ghBGcVz/pGJRO5MMFqU72esLOXaope6yYxnmlUjz53chUsNHO7fxcJYirYb6Z+gu+5Iel0Ysz
	GvwRHb8ToIJJcEo1Jy
X-Received: by 2002:a17:90b:4c89:b0:3b5:728d:2d18 with SMTP id
 98e67ed59e1d1-3b96f55add6mr843295a91.2.1797492628151; Wed, 16 Dec 2026
 23:30:28 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com> <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de> <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
 <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com> <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev>
 <ayHt_maLIjz7onaH@saturn> <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
In-Reply-To: <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
From: Matti Vaittinen <mazziesaccount@gmail.com>
Date: Thu, 17 Dec 2026 09:30:17 +0200
X-Gm-Features: Aa3M54o1ljZwJ-jqRKh6UvZq8LcpRiPZtAlYEX3YYRXvykRTxHkdO0iZVT_6NBU
Message-ID: <CANhJrGPT=OcZzDW8bb-mMNS-m_vUgFWSZNscQE9Z-W+hdHS=vQ@mail.gmail.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>, 
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org, 
	Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Guenter Roeck <groeck@chromium.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev, 
	avaneesh.dwivedi@oss.qualcomm.com, 
	Umang Chheda <umang.chheda@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>, 
	kernel test robot <lkp@intel.com>, Francesco Valla <francesco@valla.it>
Content-Type: text/plain; charset="UTF-8"

to 17.12.2026 klo 8.31 Faruque Ansari
(faruque.ansari@oss.qualcomm.com) kirjoitti:

> Sashiko feedback, the ABI Documentation timestamp and copyright-year
> updates to January 2027,

I have never quite understood the copyright year updates. Why that is
done? I have always thought the copyright year is the year of the
first publication. Year when the copyright begins. I might understand
updating the copyright year when major changes are done, if it is to
avoid copyright expiring. However, my understanding is that the
copyright expiration is something like 70 years? Thus, to me it feels
we should keep the first date just to avoid the hassle if someone has
copied the work and published it _before_ our advertised copyright
year. So, to me updating the year is counter intuitive. Well, I am no
lawyer and there may be reasons I am not aware of. Hence this genuine
question why the date should be updated?

Yours,
  -- Matti

-- 

Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~

Discuss - Estimate - Plan - Report and finally accomplish this:
void do_work(int time) __attribute__ ((const));
