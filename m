Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920510;
	b=f4HnPLp0IEldfqKMVnXYgtPOqT9UqhTtAN4aBkS2QIJX2k7VOCbBaFv+XTHWQAFoZhwb
	 fd9v6VfI6itMHHHSwj0tnA7lT5xgDquL8P1jNn6K7GmZA4XqTLw2JT5IaO5l1K23OZOMv
	 1tZHNQZG+bpDL4F5gXBx2omZWW/QxZLdHgv3EP2Qj3SXHbhzlcRcCTA8fE7PYAtPuAw+M
	 iXV01xzN/wNahqndoUmiG4e+nOO/I1TqgTjJI0qW+gKkAm1zyAlHJIrJ9jA8KMVp9ACjK
	 tJenWHaOX5AwkHWOgizeLr3NA3hkU3W/bg6rkq0zBJ9RP/j77lpQSx4Oj/0O6ty9Grw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
	b=LR7oQnR9kdSlNtH8XnfeQpC/viHTWl/Xg1bFo61cjQvsihVyfQjMEK0+6j35jSm05srb
	 i9qIYj4vyruvGWgILVIHKv6WtMQSWH955ArTSXJsmKv+NzO6s5WZVPX0eT5pLThbOwCH/
	 YZSiph3KjLHLL26+IGgrAIOGOREKwb/K+oyVHiku2tCII7QBVxkQDbrkKlVGM6JNDc8tw
	 qWOz2aWTQLb5eVsYoN29BLGjVFucya+Q6wkv8xQU0o/tpfTD8TNljfUFdvJlZ/0H6t+mr
	 6w8DXbOi7R2wpPEsGTVwyR4KwJneDaOsVINKvkc7CmXacOl1cBcv/9ACMjh05rfJd9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBJjbYK6;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF08606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBJjbYK6
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389abda70cbso3150673eec.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 08:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920509; x=1797525309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
        b=sBJjbYK6cwiYusid251aWpdyzccSQPXUG6EgTtkZ3wNcsMQhnvuZIQxw+X6p/UVO1N
         IvZFf1ek6LWkuXvf0yV5bbyCh2FiFdfk+U1K0kym7FeEqa+joyvgrmSBtJXmom/86BNz
         HGzkydkvkHi8BMTXC6QXjrC6+Sw8xUg8AAHZU977NUmtEfj3yrs1H/EqdUaLTEWdqBmo
         W1dX8fG3Ab7fqMaIQv7Pog1wwfQ3s47FtaCtXilYYYquchEUtU9B7n3PxlbFIgy9FLLB
         JZaqQnjAY3gdwgEhPaQx0pCFyxxZOFdVluyten0xY9IzWpS3OkkMsRco5MBMkhy7lS4+
         T5bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920509; x=1797525309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
        b=vEVcOfctmSnkKMNTHKg3IQWts0YWJbHYimEXMMKB1Egj22kC65MevX9pYwDD5FZMN7
         VazMP38KUjI/80cfeaIrzP5gLUCOhRJSEI79m5B4WtYsuE1ZD2H/vnFcwfEOoPpxDxQF
         IBD0XJ1YkBI8dvuxN5vz5+twEOQy02gpwS5Dff9Zxi3FHmam+Bb+MSxjiXRuGsV+v6P4
         iWCnxyHYABb7d586CpRYIbB2mMkkglp/8cWFQANl73Ep+uBPO0zRdIaszAS++hUq+hQo
         0V8TEwMGcC0yM+guv50nAsLV3Nir/usmeMF5eQED8YzYLTgDbSXwRUIgT+hQ2u1ilysQ
         wxFg==
X-Forwarded-Encrypted: i=1; AL+hErHZc5nR5diVbi8x+fiCKBJLwPWwnjftC3pb8bnfZypNO6N/Y9LOdsnX9VczoG4L5Y4vo8MB0wC7pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsfhwijD7ReN6wmoD4xVRZFiammkN1pmGiowQoQFcIS3n+KnYq
	rdTS1w0yyEmJzupOrH1Z8HxLfCc5cFwUkv5XCiuiCBW7Uxy4ONDZiaLd
X-Gm-Gg: AZFdTZcYC0j2hF+o4dsvwqfWeqLM2eAmaWgmcMdbeXN/35eJLRkviH23X05w+zl/hXl
	goAFSbTX7ZG4UZ5zE5rB2BjJasbpF314LPO/+Yv1PwAOVOFdqcMkagoNg2BRm9r1Bw1u2Wi8zl+
	bhrCnK0x0ML8o2pE1b5+ofp/uLFEscBSOltbWTVLbJ+lXFO7dEUpj0CHuRhGLlJoacD2e3Paijv
	V2cb8BmzjWXJy67qw5aScu2CxXoVAFkYrMFwMH5stPbytT8CcMAzZTlAX9k82A/xuN914cKyWHC
	iU0J38sEYuw1KIovSItqjc1t+lGgMTLN7VgXfbi8sF7M3geg0C7vdYohNlM3iWmVq+cicA3W5ea
	FhQex5QKrY57OENsy1o5Y7ob7fw9ufhbkR1v0RVOnF6z5fz5A4Dz53frr0SQj8JPPXusahLUrFx
	ofu6bFiTD8fSNPDF4zVrvmuXErJcUjPp/KU4YJityaXhbTo4VbzSX/dcWueah1Wpy8K94ZruvaF
	/rsyxk+bEc1ArVgPuAmQotoTC4pezhqOPh/zi7umm8+OLgLKye9t7wIxa7GSZfi4rOp+CU2aDx4
	9eqBCD9XOKLrl/drvvqB0ZyCZRzEzryDRLY60GsOKXodNO6BmBYs8zJGDCxmUZLAjQ/XFx3GiEs
	=
X-Received: by 2002:a05:7300:b08f:b0:387:4b48:637c with SMTP id 5a478bee46e88-389bc5ab929mr6375682eec.8.1796920508852;
        Thu, 10 Dec 2026 08:35:08 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm22636391eec.15.2026.12.10.08.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:35:08 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 7/8] power: supply: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 16:34:48 +0000
Message-ID: <20261210163450.1573095-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210150003.853955-8-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-8-jerrysteve1101@gmail.com>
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

Hi Jun,

On Thursday, 10 December 2026, Jun Yan wrote:
> Add a platform_device_id table with MODULE_DEVICE_TABLE() so
> the driver is auto-loaded when the parent MFD device probes.

Tested on an RK3588 laptop whose charger is described as "ti,bq25703a"
(an SC8886, per its vendor device tree), on 7.4-rc6 with this series
and CONFIG_CHARGER_BQ257XX=m: the charger module loads by itself
through the platform:bq257xx-charger modalias, with nothing in
modules-load.d, and reports what it did before
(constant_charge_voltage_max 8688000, constant_charge_current_max
2496000, input_current_limit 3000000, charging). We had carried a
MODULE_ALIAS() patch for the same thing, as the module didn't load
without it; it is reverted for this test.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

8/8 isn't covered: CONFIG_REGULATOR_BQ257XX is not set in this config.

Thanks,
Weihong
