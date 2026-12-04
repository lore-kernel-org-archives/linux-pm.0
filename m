Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413410;
	b=a1nO6Kov3ov1DaN1KPoDQ4xCeTKkYarp8rZpNxgX2dskoOYHg0/eQ6hhlNA3jh/rvBby
	 joqBImEQ6aXED6QmCjZM/vJCwNgxNSWjB/OF8B1uXQ+qhhiO4+Y+a/+qF1+XuWEbIlyK8
	 /B6O/i63ExmM3G5w8bFvYgdk9cf9SRq6Z3sQOvL2I12L0RVhrvAd5hUZPnuXV4BR1j8F9
	 BOBVZPpGg+adsjJ49XVWSqAkzXjP1nSdh70FGQQ+ezy78A/sOq6pIklsHofE4XX56nrIb
	 YTWaSp6XQIQeHqf1SacILPlBC6vpdsOQS8TCDtf/uJt2MpKgOVgY8YpFCSNWMqbH0TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
	b=idOFjJbzuT2gh4k0IBy3+YjBABu9JOZ6R6kLLqNWERoZQVDNHChWRdG71bEfQBg1fkW8
	 BwlVp8ZTE3unsKTThwF+he2ZJKfsJVArEIVWxZrxPShnLB2F2kp6kfTPOdk+YZ2GC+o9/
	 Df6leTutNYk6lyrXFmYDMmY++au9UV5T7gLz/k/Lt384sZ2Wx/fUVaRppoGvGVTynU8Jj
	 P9EMOqlJXZjkBZD6yHaxeFSiiCxDJGA103FmkqoFyzrTpH4l7U9nulST6ncvEGy4lyM1k
	 7qsaLisd+QXMtICZv1wpPOAH1cwjC3ew7+oBpDF7AepO0FWPw+wlaFRrKzQ8Sc2Dhtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E250606A6BB
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E250606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387504e1934so1426248eec.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413409; x=1797018209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=ithMdBLgBAR3TF9o6KXo6ZfgtMjr9gj0xsWHYBY9Fkwxf+mVTl2hbcoGhdKzamaMSY
         Iakq7YeDiSXgcngW3CNyTrBB7EnCI5V4ku55sNfdenT2H0TWJSIOkHYjW2VTWX8zRBbm
         /oS58sOTe3SKoBMbqfZLwektO6Vng0OweXkn5wRp0ajPF6ohpG57NrfthvV3ETfWDbrs
         gAG/Trq9IMYyaomsNsqs/PhnidepmC5os5RFAkbEW8+bAjWfGq+4OjfHrVcxXkEEsPaR
         KABM7HqoqigdYMXHJ/gDHZDHiBwSVyV4SpUrqie52wmzEV5VykqeS/mFY49Stec8Uavk
         7DRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413409; x=1797018209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=cSdo9FwO8QedpVyFcJ8xXq/kOrLs0W06R87IGJWOwe/G5mobsmYZrzXlSyKz/2JqGH
         HwJ/8bbnna1oq0uZ5eeNp84QmwX4OKmMYijRpSCHSuUUL7K6dQiJkMW5DcB02whVugZy
         aGYVl1s9kZUHjVGMZg+dTl+U8CFIJ3bPUKb6qNsGbUz57OcfO4xLOuJvzHzJH3iZWjNG
         fNVNHIUpkP+zVIhKGY5NPfCqXkHE342JdxDRLJEGM6VA4G8MRQ12xIVu/kBH0IYsm6cz
         rkb57Ap9P7RsmqNldaT0nZu6E3fNtGF+GAiB4JHtEJbvTIXu1GjPFwcUvXeVfuQtRe+k
         BXKg==
X-Forwarded-Encrypted: i=1; AL+hErF8/bCv9BBcta8udNQcdnFALbT5w3lz3My8gQydpkKk6Rn/U6AoQwBp+fvvwPWLDjZdTy4/FgUxvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjQlmesOD2wfaM/Hcp6/YAxx+uk/Z6WpU38NXPSv4mQzCMDqFb
	Kj6pvqTTVMsemWqY3a4k/cQ9V/66ZY4DNSz+DsgZmfkniR9Ebo/011s=
X-Gm-Gg: AZFdTZfJLBg96mbGrG4Jt6iEbhjsq6krOZ2++uhlgQ6asaCC8MfBQcE+AF8sQXx3VE3
	ZNlLqB4u80W22CoES6BPMaEbfFc8P7M0TPxocvrnnmPITrdij4BKAG3yJREl3nTllr8K95ILITe
	a5t2P38vnUFutRrI8qwkr7X5Zpta0DmYkw01FiesmMLejnlnXgKdMDm74ywswLuQSqUwGuFMYqQ
	+nwKYMewvRyjRx6CP/HvoKCI2sc1lmP0tw+FaCFaFUXicgamCoLRzDJbb8Dc/PLfvtJ34gxEoHi
	93w/ZW/LWyTYn4ZV5VzBolK6bH7t1q6SmzFm3+azW782gLHBzzTUZPXxN8GuX0QoPH4lsfIE4DC
	kJ8a+0liyyFerUWuFsquidQIQ0+s0gIsUiPCygM2hc28EfU4qo9EGLKkPqVoMUZmJPE5WOKHZJ3
	yuCQ38ZHe/fWUFXo3trYa/u1Mk4avqK+34giBBMdMLCtfaKl87VM1qDV9a5Fl7VKa1oB+TbLcUX
	Uu63MkL3nojfDHt+tMJkYJQVQsCSjdXEMjaFdGZINGa0za6cIJM7LKMOg2jOdbVgk39QkDHzyck
	FJjimulEawMIYWkcOP5o6IiuqGjQlv73g6B86Nj4g11peYah00G4/7Rx9iMLaQ==
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id 5a478bee46e88-3875219719emr3538675eec.27.1796413409302;
        Fri, 04 Dec 2026 11:43:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm15679300eec.18.2026.12.04.11.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:43:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
Date: Fri,  4 Dec 2026 14:43:13 -0500
Message-ID: <20261204194313.2874-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
References: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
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

> This needs a key whitelist too, AS has read-sensitive keys.

If thats the case, i will just disable reading for AS, or if you can provide
the keys that are read-sensitive i can add a whitelist.

