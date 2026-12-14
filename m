Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259033;
	b=ElqavCl94ON7dB7F7bMiAunCRhOjpTOT3IF5EGBwfiqQYVOJf7Es8A9HzgqmcNEvqdU7
	 I7BIW5OUrY2AHfUKnFC+gZ2/BHkpCa33YLM5vn9aYZoHVAD4o/M0vgO8xaTv59U80ZsLF
	 Z7AA7JI5KKIRGnykmb9N/2mS3Rll+yJ5CiENW4dGZX9c6QdrBCgoZ0EFtT0hnxEFtyoZ9
	 F8Kk4LzCYy3YalO8nnaD5DhdHoEVWFC1j7aEWE8lOYejRJr34Ir1x8ab8BSg40o249P5n
	 aY/1xuJMPln+n2wsoy7y7dfGEAauUbtI+5vj3+vNM8oJEYncAJX5cKw3h+TGkUlbYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fnt5LaP2iQ8nNv9aYwoo2lm1R3DrzUq4Cm+l1ObeP1M=;
	b=2xnt6gWOlHlEPKljz378l2ZEyCspNk37dhF09ZzVH8Hn33r5V7Z7YET54arMil1b3bW4
	 4gHtDyBFw151nHtH9/fEUz7ia5nKq7GoejXuNy7nGoUmC3teeGlDIk1g1/RdNfJxTpqdl
	 o7d+w0TmA/yKWrdq9Q5C7hQ7kR/kCrsJJ+QGZyCw08UpkLkvkMl56+etG1eoGTp6ueZle
	 rC7v2h6rLK6JLS64WHgDXZJm48ey+jrrdtu8vVl8vGT5ZcM1r9aVX54fTd2TUt0PkFUlF
	 GJzh7rVmzQGBVLPmhrNaf0am6zyHfaD27N+NYgSg8O7db4fesUXOa4MvdSJCl7TobtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIC0LnMV;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB70606A31D
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIC0LnMV
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2236020f8f.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259031; x=1797863831; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fnt5LaP2iQ8nNv9aYwoo2lm1R3DrzUq4Cm+l1ObeP1M=;
        b=MIC0LnMV3xka/WtP9W3aXtaC59hQt03mu9WYXh35WMnT8l6s22cJkR4aRlQDXmleE9
         WM5VMt+FoJ0Ldh7KHT+DgzBwG5qRs0G1fFNut0DQOnYew6UMxFwE3VHwJhbiy5XSFDYy
         igw4AHpuj+CSzKNu59mf78rS8gmCt8JaJ9SKZlPJf4FPZRNVsHDBnJ/ZuRKEEJcqxxp4
         8Q5ES7uu68VSLex99TdiIpEAfGabstuayTeBUJ52S5Wvr9oi80+koY1ylKSOsSNjb5dC
         bp2J18ObWI9oHPDXcMlWDcqvDpeL/vJLEB+TMDMQWFO5y2Wxu5cmpyEjMerLJcUeAO2O
         5kGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259031; x=1797863831;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnt5LaP2iQ8nNv9aYwoo2lm1R3DrzUq4Cm+l1ObeP1M=;
        b=kZXkpGyECyTyVlxqY9a2Rj8ZcUcOMYNgjsXTYJTV61WA9AUfH1rOXcvkKTZjKfR65l
         f39KlIRjZGawB61WeIG1y5rE1V/dp9emXKaQWMDrYASQSjszELBJSDpzdtyuwG/+kz3H
         jXGyR/5NhwzDrmX01HQqGiSH9aRlH6smiS2Zohf6/DnRTBcqhzl76v2MhOJsB0QoQJlj
         raat+lusanT7FsSkKVfcR3SQp/GQUGrHFV6KDcApHeM2V4/M69rI7pqVuAfSIzqQq4x0
         X4W0TVbyBVOWc5IDrIk1OwADxSeLvsy+/M90uAn8r7myKrzMYw44vCtUc2RIX+P7iUZX
         8elw==
X-Forwarded-Encrypted: i=1; AL+hErEbs2A+vzChDj//X6UwKxqOa3rAFcB+MMbFN0eBrookVH/pH08agL1eOXQ94qw+QVK2UHsDoEiLcA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+3rGnXyyXs7OnHWVoVHB6azECTbFTpDKjGmMontiO3+Di5L0An
	CZedkhlG4i1/MLwboHjQ4NcxtSqql7bjgCy6fla4cl/YDQQmJD0UoCSP
X-Gm-Gg: AZFdTZdeEDrSdT453kvl5iocP49jTvMkgUYGNwMP91UlTYH6q6da5FHZ7xT78LFk1cH
	b4/SrpGEKBQF3wDyrfxVmrjAKSCivXEe5B2ELJQs9k5sLBlljpqo5oRSfbR1rJegEmCxbQ/PMrw
	UaLraCjCaz/TrFBVcQOGBNiq79l46pok8t5PQiDmdzMtgKPV7NLs9ZRmCLDZ4YFvJGoHg7QG3Ug
	F1UXxtPGe4XVY2OvIhS99pTspL2GtngJbS7rBes5Af+VJJMsrDY9ztUn/WN8ZSAdzfFnslCoFbF
	CvXxTd9ZGrUNpG2zw3br+zUCAnIiwvr1A1oO3lUycrRTB4nYof8wDqTaZJjWbHNLsCtUbzI25RB
	r68hecXrLccAp4d4RJTbOf4GRBaaNwKlu4G8E4fyc4ioQK7x9N9dZnR0EeRIUTt2/FSrgvkOZuz
	ahv5wU9Ctp2ex0Bo7BZj1kmKHA5Z5mpBPAqz7ictbKbs3NzPh0rFsXgHWr4ITEkNDZJ59hQMrfM
	rbwedJu428YqXCncEFMgUh574euutEcSeBw7Z6hycBUSL0JRA5HEBoJwQ1TxyIt4Y6GVxMDd5z/
	F1bAgSJADFLBeGCi1JRnbwM=
X-Received: by 2002:a05:600c:83c7:b0:4bc:355e:a1e7 with SMTP id 5b1f17b1804b1-4bc36818cebmr112368405e9.4.1797259030832;
        Mon, 14 Dec 2026 06:37:10 -0800 (PST)
Received: from buildbot ([2a00:1098:3142:e::8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm3834695e9.4.2026.12.14.06.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:37:10 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:08 +0000
From: Dom Cobley <popcornmix@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Abel Vesa <abel.vesa@oss.qualcomm.com>, Pavel Machek <pavel@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] PM: sleep: Do not mark devices without PM callbacks
 active on resume
Message-ID: <ax//FEXqGfWk0NfO@buildbot>
References: <20261102-b4-pm-sleep-hibernation-fixes-v1-0-51fac96d080d@oss.qualcomm.com>
 <20261102-b4-pm-sleep-hibernation-fixes-v1-1-51fac96d080d@oss.qualcomm.com>
 <CAJZ5v0i4ZpQJQ_9kgfdT=h=UQj6L83G4d3_eqtxLGhjidwLr-A@mail.gmail.com>
 <CAJZ5v0g3zU51Q4sQvmTNH-Jtycu1D5Qm9c6r2t_DCp03ePzV-g@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJZ5v0g3zU51Q4sQvmTNH-Jtycu1D5Qm9c6r2t_DCp03ePzV-g@mail.gmail.com>

On Fri, Nov 6, 2026 at 9:05 PM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
> So yeah, smart_suspend should not be set for devices with existing
> runtime PM callbacks even if they have no system-wide PM callbacks.
>
> Please try the attached patch (untested).

We hit the same problem on suspend-to-RAM on a Raspberry Pi 5 with the
pcm512x codec (HiFiBerry DAC+), which has only runtime PM callbacks:
https://github.com/raspberrypi/linux/issues/7844

The codec is runtime suspended when the system suspends. On resume
device_resume_noirq() sets it to RPM_ACTIVE without running
pcm512x_resume(), the next runtime suspend fails with "unbalanced
disables for 3v3", runtime_error is left set, and every later open of
the sound card fails with -EINVAL. direct_complete doesn't help here,
presumably because the sound card device, a consumer of the codec, has
system sleep callbacks.

The same pattern is in a number of other I2C/SPI codecs (wm8804,
da7213, max9860, cs35l33/34, cs43130, ...), so fixing it in the core
looks better than patching each driver.

Your patch fixes it: repeated suspend/resume cycles with the codec
idle, playing, and just after playing all work, with no warnings.

Tested-by: Dom Cobley <popcornmix@gmail.com>
