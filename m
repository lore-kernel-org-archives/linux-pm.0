Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590745;
	b=rOs8B9jlJmC21W26+BH6rMvgyQQBC2ngQ4aRNAdag7IWyD2PhqIioatLYYExGVH1qOff
	 3umIgDPlsaEOCaRu97S2I6SOQnFWBEUQiHorU2JKJ3Y2lTJdBxE9ONX9kGFtvWVfqUY9W
	 A7l+mA4eJe/l7gweiej4/u4XmVcVKYtNyVBpizeUR3xZHH1stHWIZBYgeOgcAsQpbSkLO
	 CXdh1lj7UpbMMiDvOKoXeZEUUhc+PAOZQ21A71/GEbQJPiRz/cL3uVqr6rtjMocESrFW7
	 gGa3tcZPQFqZtueJSzkJyOuyov8McffRxKxS3q0p2C22qOavZqxe0SV4I6vcetPCVGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6fO/mXIpHzC17bB6fgfm66cYzgsVX5SPAhdYl+93+Ec=;
	b=2d2kJM+rFghGQh05kqX0s4cYsZiE/8/DiFSlOJMp4/uXi11H69Jem9BC4Cef1oU4tPAB
	 tZcPzXftJwQ+DmjqjXPQnYzvgh9Q2fnjTto9OS+2Q9DZio7gojl7Ae48maUvrvtaju7ps
	 DepJEJJ658PbswOee2Un5tLpmlKFBeieITzvmGfkrhI0KlZU7rKvWX3XiKKwJ2R87g0du
	 SljQAFmSXOTBjHMRgYcpvJV/NPm7dw5FvvTKnmHx4g2Jb8Fa4QLw9eiy5qC08dxZIoHCY
	 5nZv3hpU5juSlsNt/cfIi9imnRjTPQW9yG/9veI5poD+m9nvVypB6dD+bVBJ4gcro5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--shawnn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CuNKFNd6;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24B2606A324
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 20:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24B2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--shawnn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CuNKFNd6
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3507061eec.0
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 12:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796590744; x=1797195544; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6fO/mXIpHzC17bB6fgfm66cYzgsVX5SPAhdYl+93+Ec=;
        b=CuNKFNd6hKzcTtXuMwcvrk+R1H9qRCeUixfm997KhwiObhRjZUms6ec8VNi/xE0Elq
         KttRulNx+nSf2I8M3Bwr7aNffrwNKLFoXP1o+5P1PPmIhGiGY+7zV4w/NkokZVIXX9K1
         Y/Y8JLrITD6mx5fWJCS9tNV08Ju16N2+Odb9XFAQJcXnKepNhoXItytj0EJouS3M4XIM
         BJjBjY6o0MDTPgYvGwmCAW21qrc7reB50Rheodek5xVw6J+VVEoNKBYTepr9DiX9RjAq
         He8gcLQhhPD95YS7M5hKMtCI82wjihs5kFylIDh7A6+aEvfNuLg9nqQ+YisnQP9oA380
         U48w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590744; x=1797195544;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fO/mXIpHzC17bB6fgfm66cYzgsVX5SPAhdYl+93+Ec=;
        b=lt1+U7oGgruE8uNvxP5D/olUdrMLhkdEX8paM/L6j0NqiPhWl/kK3uf7w0Poi4FCSm
         KlJRk1ck9EjQcPwCsBAcfw9P4+xbf5TWuRJsOUme8BQ7NFHV8oqMN/1P2t5Ru7u3NR5q
         nVHiANduY/bHq0Jp6Nlb2oeAUQg/rgmgDSySQllrsUrZ7Xm/ATtiKXbTkgg/x/vbnXSo
         ojM0ifUBmZTbrXzD7gob7FoeK4AlKUKWSIvpe5MhXHHUVRRgdstV4FGPBD1Emcsk5KLw
         V1fV3WGRFi4wsmcEigVZ6hkfptRDSOFzckhi0NjigYiRcK43BUEF9v0praoxXDOhdu+i
         rHzw==
X-Gm-Message-State: AB4q+uFq8q5dJLXPV6Wjxa7Crv3islByc/ASuQeupPlDgJbtk9vgVAXo
	Blx+8xrgaBzkUA8wyjnUoZzbwL11eyVZaZYZ9M+GGCpbjPPE36eTs3+SpKddsdaZSfF5Iu5eBEz
	g0Ou6rw==
X-Received: from dyay11.prod.google.com ([2002:a05:693c:62cb:b0:386:a6f6:89d8])
 (user=shawnn job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9c90:b0:376:b957:bfb
 with SMTP id 5a478bee46e88-3875218d7ecmr13576428eec.17.1796590743431; Sun, 06
 Dec 2026 12:59:03 -0800 (PST)
Date: Sun,  6 Dec 2026 12:59:02 -0800
In-Reply-To: <20261005071610.885801-1-isma.ph@proton.me>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261005071610.885801-1-isma.ph@proton.me>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261206205902.1701491-1-shawnn@google.com>
Subject: Re: [BUG] Lunar Lake: 400 MHz after s2idle; PL1 Tau affects
 reproduction and recovery
From: Shawn Nematbakhsh <shawnn@google.com>
To: isma.ph@proton.me
Cc: linux-pm@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
	rafael@kernel.org, rui.zhang@intel.com, sannnagy@icloud.com, 
	srinivas.pandruvada@linux.intel.com, mario.limonciello@amd.com
Content-Type: text/plain; charset="UTF-8"

I have been running into this for months on my X1 Carbon Gen 13.  This
is a real issue in CPU FW, not the kernel.  The package energy counter
(MSR_PKG_ENERGY_STATUS, 0x611) does not advance while the SoC is in
S0ix.  Within 10 ms of S0ix exit, the energy for the whole time asleep
(45 mW times the S0ix residency) is added to it at once.  The PL1
running average takes that as power drawn in that instant, jumps far
above PL1, and the CPU is throttled until the average decays.

After 9.2 h of s2idle: 1495 J credited, 53 W over the 28 s window
against a 17 W PL1, which results in 35.6 s throttled at 400 MHz.  The
limit trips within milliseconds of exit, a second before the kernel
touches RAPL.

Briefly shrinking the PL1 time window after resume cuts the throttle
duration to 77 ms (tested over an 11.7 h sleep).

Details, data and RFC patches:
https://github.com/snematbakhsh/lunar-lake-s2idle-pl1

Is this known inside Intel?  Would a kernel workaround be welcome?

Thanks,

Shawn
