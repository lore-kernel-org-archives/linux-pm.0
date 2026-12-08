Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720130;
	b=xEOOH48UC7LMEtvOQ/uONIyw20wpCf1QsKPgPMPRik9d9glUGWumuhfxXpdTXtBKM5VP
	 4qripc+2DrS4n68FTebCaJpyjryzJHR0FFMmS3O1XOuHRZCKFcMw6d6WaV6eRwR3vA147
	 S3klMaizr+EigkrNrFuLcD+OUgc9VoXfqA1kkgwAClb6uw1GKVaZ3o+ENzr/1yhe8/hH5
	 qMVYJqcy4BhNIM8GUwzkLPmScOXuyDMgLiiyyHlCbNdKGCormZoER2CQXsOYBCZVmZMjy
	 1mGC+Jk4u6yeCKeUynpHQRlHfaOlQHeRuhaUbTSK0Cu68kahe2PU5cwjLj8rS/b8RDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=jrWbp0D8rlAfjqTmdKGBFM86TrqKt6a+ScWzJWHP1vcYRsFB1MLNyTqwT2AzIdjjqvgE
	 3hRMLJedG1xTZfPzMprKiX6sLBNV47SxQme9SyfZFAGIcC1sSour+6SckUxKXQ8dSUw/q
	 UgSkrkm63Hycp3RLdLSlL/bQxmrQ3/Up9/SgNQHyI/3fvlsgaNMU/9bksUJrHi8sVv7i0
	 eSOxOarmh0BIxRV7sUjivILJt+Pgi4wHMpiFd1uZlQRweTQQTbQeI3zN00cv9StBR9jaf
	 O41QDkYERU/uyi8sB1yW9eetE06WKMlzTTm/FaDizCow1D1sxteLJ5zQJPPVGPElDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mi7mSfGI;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D9E606A339
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D9E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mi7mSfGI
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso7682469eec.0
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720130; x=1797324930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=Mi7mSfGILVv07ka/pE2gsH+gezWSmNlFnM7HRcWmfQ6+jOsXZjzWJDnfMNs32Vu5eC
         ik+KoE8Ed0Llm0lVDlcc4dvVC5YVHaBAHw/QtLJSofEqm5eUPC5QO2kSPG0v3dF0FeUO
         xxgZv582Qk2ejy+y4ZH7S1XMWndiPeX0q+Iv5zlxEWdFuPwoPeVW+VPaLkxn28Q3ejTw
         xlTWnabonFdYEFkJCdCHTkFR8l+lE2Tk2XuLEU8goySAIE6cTZB+HGxo9QoxjtHWUGGA
         TkEdtdWi+qsNmPVKy558fPiv/VkKSkm7uYv2JiKd6MshcNjVUr6HYawZ7Ak2plJKjdFn
         w48g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720130; x=1797324930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=BVpLFiszXvHb6e5/qDOFQQzKYqHDnExNBSAA8g5hN0zurF2YB+/gl7G8keoDva8g/g
         01fk0gXrQ+oYMjPXWWxRFaGZXO9Nl8ixQwoBtTRtD8zxAYb8DNXonD2Y4i2DQ5DEkZEo
         k9eRJjnnslhqOq5U7uuE7yUurHUPafEd4yG8xK39HJlhtjt9y/g/vEpKFrefs+0tZaCu
         PcLgdMWnJ1oBbs7nHVwtDdKfAOLEAZud1zZgyer+ty4UBCIO2JEzMEElmUt3cKviD87w
         sn2PfAIaLGOVSwIL+qauJHgB1FI0+J9XOgXK1Q754N2uXIkR/x046cSuMTS/RioVgHRv
         qxKw==
X-Forwarded-Encrypted: i=1; AL+hErHxjNJpMOzEdg+aMvZCCZQ8MjtpQ8/kES7CsdQHaKhupracZVfKO3EOn3AxadEGyrOmTIrCiwKBwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8RDd+FBOaAbB3mCcwtLxqdA3xj1B3CbalOyyVo9wChKY+pG5k
	EfeYjFcfb8jWccPmO4gv6yYjk3L6t8Ou35+oTOydlpQhbHE7RJu118E=
X-Gm-Gg: AZFdTZfdNhdiI7m7AS7/OMuEcoHNsYuFuzraF8Xr5XRBkuUOf1lNQkr+4v5AW6C6vvK
	TTZHcs42sgk405gbk8U6xN7EZTyRm+Hf22TKLL6gkhcvnJm7w2HPdqdUPV8HIGUCn0zCmNlUrYW
	C7JgUaGJLQzANgHnE2b6eVo1vm74u/6JNXs+eInG1D1u48fPsMriWVidbDNiSpV4ixhfTjd0jD1
	NBfoxi/Mm81fx6dtJBqCR8QJYFViaiboEo8IRsfH0KnF3chMOv+fmBHumwkUIZcu4Q1pBqHqztb
	MlIe/0NpU3/WibudhDVH2APWJ1RgAeAEu9WUDUQhX9hf5NzZ29+jF58v+zbjy2wO9amnKApu4Qb
	NmIrJndI4y/KSb7JBcG0aLWhkJh7pKoAMWDxa6cSEmaxeixspb6YMqgKZo3Qcd2nfn0hhgODG90
	IGxnVgLo0aSuxfEd3hr3clScitRlkexaNAu8yODQx+1vexOKfvS55kyZji6WV1CXyZ0shz8v9Ft
	hKjE1uW3tntactggRWNVwXwUOOrv24SIer+vQGOItVjPj7iYJ8eN3VOHke2rfMcAbcOn2rqliJ2
	4lOQXZsgcnBkGZVCWHsQRhmCk804mvoPJ/b7lP5p/NQNnnMRGPdRhE4Xb+RqbV1cew==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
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
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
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
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
